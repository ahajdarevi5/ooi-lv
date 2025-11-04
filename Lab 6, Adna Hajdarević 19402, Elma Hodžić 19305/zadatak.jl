# Studentice: Adna Hajdarević 19402, Elma Hodžić 19305

using Pkg
Pkg.add("Infinity")
using Infinity

function minimalnaSuma(M,preth,j)
    minSuma=Inf
    prethCvor=1
    for i in 1:j-1
        if M[i,j]!=0  
            trenutna=preth[i]+M[i, j]
            if trenutna<=minSuma 
                minSuma=trenutna
                prethCvor=i
            end
        end
    end
    return minSuma,prethCvor
end


function najkraci_put(M)
    redovi=size(M,1)
    kolone=size(M,2)

    # cuva udaljenosti od pocetnog cvora do svakog drugog
    putevi=fill(Inf,redovi,kolone)

    # prvi mora imati stepen jednak 0 
    putevi[1,1]=0  
    putevi[1,kolone]=0

    prethodnici=zeros(Int64,redovi)
    # sluzi za prethodne cvorove
    putanja=zeros(Int64,redovi)
    putanja[1]=1

    # pratimo da li je cvor obradjen
    obrađeni=falses(redovi)  
    obrađeni[1]=true

    while !all(obrađeni)
        for i in 2:kolone
            if !obrađeni[i] 
                # trazimo najmanju sumu od prethodnih cvorova do i
                minSuma,prethCvor=minimalnaSuma(M,prethodnici,i)
                putevi[prethCvor,i]=minSuma
                prethodnici[i]=minSuma
                putevi[i,kolone]=prethodnici[i]
                putanja[i]=prethCvor
                obrađeni[i]=true 
            end
        end
    end
    return hcat(1:redovi,prethodnici,putanja)
end


# testni primjeri
M1=[0 1 3 0 0 0; 0 0 2 3 0 0; 0 0 0 -4 9 0; 0 0 0 0 1 2; 0 0 0 0 0 2; 0 0 0 0 0 0]
put1=najkraci_put(M1)
println(M1)
println(put1)

M2=[0 6 0 2 0 0; 0 0 3 3 1 0; 0 0 0 4 0 3; 0 0 0 0 1 0; 0 0 0 0 0 2; 0 0 0 0 0 0]
put2=najkraci_put(M3)
println(M2)
println(put2) 

M3=[0 16 11 7 4 1; 16 0 5 10 13 15; 11 5 0 4 8 3; 7 10 4 0 3 6; 4 13 8 3 0 2; 1 15 3 6 2 0]
put2=najkraci_put(M3)
println(M3)
println(put3)


