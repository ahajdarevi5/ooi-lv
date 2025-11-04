# Adna Hajdarevic 19402, Elma Hodzic 19305
function rasporedi(M)
    M2=copy(M)
    brRed,brKol=size(M)

    for red in 1:brRed
        minVrRed=minimum(M2[red,:])
        M2[red,:].-=minVrRed
    end

    for kolona in 1:brKol
        minVrKol=minimum(M2[:,kolona])
        M2[:,kolona].-=minVrKol
    end
    nule=M2.==0
    while any(sum(nule[i,:] for i in 1:size(nule,1)).>1) || any(sum(nule[:,j] for j in 1:size(nule,2)) .> 1)
        # redukcija po redovima
        for r in 1:brRed
            if sum(nule[r,:])>1
                continue
            else
                maxVr,indeks=findmax(nule[r,:])
                nule[:,indeks].=false
                nule[r,indeks]=true
            end
        end
        
        # po kolonama
        for k in 1:brKol
            if sum(nule[:,k])>1
                continue
            else
                maxVr,indeks=findmax(nule[:,k])
                nule[indeks,:].=false
                nule[indeks,k]=true
            end
        end
    end
    return nule,sum(nule.*M)
end


# primjer 1
M1 = [80 20 23; 31 40 12; 61 1 1]
matrica,F=rasporedi(M1);
println("Matrica rasporeda: ",matrica)
println("Vrijednost funckije cilja: ",F)

# primjer 2
M2 = [25 55 40 80; 75 40 60 95; 35 50 120 80; 15 30 55 65]
matrica,F=rasporedi(M2);
println("Matrica rasporeda: ",matrica)
println("Vrijednost funckije cilja: ",F)
