# Adna Hajdarević 19402, Elma Hodžić 19305
function nadji_pocetno_SZU(C,I,O)
    brRed,brKol=size(C,1),size(C,2)
    transport=zeros(brRed,brKol)
    potr=sum(O)
    aloc=0
    red=1
    kol=1
    
    while aloc<potr
        trPon=I[red]
        novaPotraznja=O[kol]

        if trPon>novaPotraznja
            transport[red,kol]+=novaPotraznja
            aloc+=novaPotraznja
            I[red]-=novaPotraznja
            kol+=1
        elseif trPon==novaPotraznja
            transport[red,kol]+=trPon
            aloc+=trPon
            red+=1
            kol+=1
        else
            transport[red,kol]+=trPon
            aloc+=trPon
            O[kol]-=trPon
            red+=1
        end
    end
    trosak=sum(transport .* C)
    return trosak,transport
end

# Primjer 1
I=[20,15,40]
O=[20,30,25]
C=[2 3 1;5 4 8;5 6 8]
nadji_pocetno_SZU(C,I,O)

# Primjer 2
I=[100,120,140]
O=[90,125,80,65]
C=[8 9 4 6;6 9 5 3;5 6 7 4]
nadji_pocetno_SZU(C,I,O)

# Primjer 3
I=[90,50,80]
O=[30,50,40,70,30]
C=[8 18 16 9 10;10 12 10 3 15;12 15 7 16 4]
nadji_pocetno_SZU(C,I,O)


