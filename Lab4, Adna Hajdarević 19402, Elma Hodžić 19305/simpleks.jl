# ADNA HAJDAREVIĆ 19402, ELMA HODŽIĆ 19305
using LinearAlgebra

# Kreiranje simpleks tabele
function simpleksTabela(A, b, c)
    if size(b, 2)!=1 || size(c, 2)!=1 || size(A, 2)>size(c, 1)
        return "Ulazni parametri nisu ispravni."
    end
    tabela=hcat(reshape(b,:,1),A)
    dopunske=Matrix{Float64}(I,size(b,1),size(b,1))
    tabela=hcat(tabela,dopunske)
    posljRed=[0;c;zeros(size(b,1))]
    tabela=vcat(tabela,transpose(posljRed))
    baza=zeros(Int,size(A,1))
    for i=1:size(A,1)
        baza[i]=size(A,2)+i
    end
    return tabela, baza
end

# Gaussova eliminacija
function gaussova_elim(tabela,vodRed,vodKolona)
    pivotEl=tabela[vodRed,vodKolona]
    tabela[vodRed,:]/=pivotEl 
    for i=1:size(tabela,1)
        if i!=vodRed
            faktor=tabela[i,vodKolona]
            tabela[i,:]-=faktor*tabela[vodRed,:]
        end
    end
end

# Pronalazak vodece kolene
function najveciURedu(tabela)
    posljRed=tabela[end,:]
    max=posljRed[2]
    vodKolona=2 
    for i=2:length(posljRed)
        if posljRed[i]>max
            max=posljRed[i]
            vodKolona=i
        end
    end
    return max, vodKolona
end


# Rijesi_simplex funkcija s randomizacijom
function rijesi_simplex(A,b,c)
    cMax=1
    tabela,baza=simpleksTabela(A,b,c)
    for i=2:size(tabela,2)
        x=findmax(tabela[1:(end-1),i])[1]
        if (x<=0 && tabela[end,i]>0)
            return "Neograniceno rjesenje."
        end
    end
    while cMax>0
        cMax,vodKolona=najveciURedu(tabela)
        if cMax<=0
            break
        end

        kolicnik=zeros(Float64,size(A,1))
        for i=1:size(A, 1)
            if tabela[i,vodKolona]>0
                kolicnik[i]=tabela[i,1]/tabela[i,vodKolona]
            else
                kolicnik[i]=-1
            end
        end

        tmax=kolicnik[1]
        vodRed=1
        for i=1:length(kolicnik)
            if kolicnik[i]>=0
                randomBroj=rand(1:10)
                if (kolicnik[i]<tmax || tmax==-1) || (isapprox(kolicnik[i],tmax,atol=1e-10) && randomBroj>5)
                    tmax=kolicnik[i]
                    vodRed=i
                end
            end
        end
        baza[vodRed]=vodKolona-1
        gaussova_elim(tabela,vodRed,vodKolona)
    end
    optRj=zeros(Float64,size(tabela,2)-1)
    for i=1:length(baza)
        optRj[baza[i]]=tabela[i, 1]
    end
    return "Rjesenja glase X = ",optRj, "Funkcija cilja iznosi Z = ",-tabela[end,1]
end



# Primjer iz predavanja
println("Primjer 1: ", rijesi_simplex([0.5 0.3;0.1 0.2], [150, 60], [3, 1]))

# Sirovine
println("Primjer 2: ", rijesi_simplex([30 16; 14 19; 11 26; 0 1], [22800, 14100, 15950, 550], [800, 1000])) 

# Drugi primjer sa laboratorijske vjezbe 3
println("Primjer 3: ", rijesi_simplex([6 9;2 1], [100,20], [2000, 3000])) 

