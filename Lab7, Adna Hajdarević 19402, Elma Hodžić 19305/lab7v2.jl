# Adna Hajdarević 19402, Elma Hodžić 19305
using LinearAlgebra
function matricaPovezanosti(A,P,T)
    cvorovi=size(A,1)+2
    M=zeros(Float64,cvorovi,cvorovi)
    for j in 1:size(P,1)
        preth=P[j]
        if preth=="-"
            M[1,j+1]=T[j]
        else
            for prethodnik in split(preth,",")
                indeks=findfirst(x->x==prethodnik,A)
                if !isnothing(indeks)
                    M[indeks+1,j+1]=T[j]
                end
            end
        end
    end

    for i in 2:cvorovi-1
        if all(M[i,:].==0)
            M[i,cvorovi]=1
        end
    end

    return M
end





function najkraciPut(M)
    udalj=fill(Inf,size(M,1))
    udalj[1]=0
    odred=fill(0,size(M,1))

    for j in 2:size(M,1)
        povezani=findall(x -> x > 0,M[:,j])
        if !isempty(povezani)
            maksVr,maksIndeks=findmax(udalj[povezani].+M[povezani,j])
            udalj[j]=maksVr
            odred[j]=povezani[maksIndeks]
        end
    end

    return hcat(1:size(M,1),udalj,odred)
end

function nadjiKriticniPut(rez,A)
    kritPut=String[]
    trIndeks=size(rez,1)
    while true
        prethCvor=trunc(Int,rez[trIndeks,3])
        trIndeks=prethCvor
        if prethCvor==1
            break
        end
        push!(kritPut,A[prethCvor-1])
    end
    return reverse(kritPut)
end

function CPM(A,P,T)
    M=matricaPovezanosti(A,P,T)
    rez=najkraciPut(M)
    trajanje=rez[end,2]-1
    kritPut=nadjiKriticniPut(rez,A)
    return trajanje,kritPut
end


#PRIMJER
A = ["A", "B", "C", "D", "E", "F", "G", "H", "I"]
P = ["-", "-", "-", "C", "A", "A", "B,D", "E", "F,G"]
T = [3, 3, 2, 2, 4, 1, 4, 1, 4]
trajanje_projekta, kriticni_put = CPM(A, P, T)

#KNJIGA 121, A-B-C-G
A = ["A", "B", "C", "D", "E", "F", "G"]
P = ["-", "A", "B", "A", "D", "E", "C,F"]
T = [25, 30, 60, 1, 50, 4, 6]
trajanje_projekta, kriticni_put = CPM(A, P, T)

#KNJIGA 11.0, B-E-G
A = ["A", "B", "C", "D", "E", "F", "G", "H", "I"]
P = ["-", "-", "-", "A", "A,B", "C", "D,E,F", "C", "H"]
T = [2,5,4,4,2,2,4,1,2]
trajanje_projekta, kriticni_put = CPM(A, P, T)

