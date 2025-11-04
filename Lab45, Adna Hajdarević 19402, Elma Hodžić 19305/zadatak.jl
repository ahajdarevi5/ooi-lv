# ADNA HAJDAREVIC 19402, ELMA HODZIC 19305 
using LinearAlgebra

# trazi najveci element u redu
function NadjiNajveci(ST,m,vjest,goal)
    posljdRed=ST[size(ST,1),:]
    maxElement=posljdRed[2]
    vodKol=1
    for i=2:size(posljdRed,1)
      if(!(i-1 in vjest))
        if(posljdRed[i]>maxElement)
          maxElement=posljdRed[i]
          vodKol=i
        end
      end
    end
    return maxElement,vodKol
end

function PrilagodiNegativnoB!(A, b, csigns)
  for i = 1:size(b, 1)
      if b[i] < 0
          A[i, :] = (-1) * A[i, :]
          b[i] = (-1) * b[i]
          csigns[i] = (-1) * csigns
      end
  end
end

function rijesi_simplex(goal,A,b,c,csigns,vsigns)
    if(size(b,2)!=1 || size(c,2)!=1) 
      rjesenje=zero(0)
      return "Parametri nisu odgovarajuceg formata"
    end
    # ako je b negativno, mijenjamo znakove
    PrilagodiNegativnoB!(A, b, csigns)
    # formiramo simpleks tabelu
    tabela=Int[]
    tabela=reshape(b, :, 1)
    tabela=hcat(tabela,A)
    m=size(A,1)
    n=size(A,2)
    baza=zeros(m)

    # def ogranicenja
    ogrjednakoNula=false
    ogrveceOdNula=false
    vjVarijable=zeros(0)

    #bazne
    for i=1:m
      baza[i]=n+i 
    end

    # obradjujemo ogranicenja
    pomBr=1
    for i=1:size(csigns,2)
      #ogr je =
      if(csigns[i]==0)
        pomVektor=zeros(m)
        pomVektor[i]=1
        tabela=hcat(tabela,pomVektor)
        ogrjednakoNula=true
        push!(vjVarijable,n+pomBr)
        baza[i]=n+pomBr;
      #ogr je >=
      elseif(csigns[i]==1)
        pomVekt1=zeros(m)
        pomVekt2=zeros(m)
        pomVekt1[i]=-1
        pomVekt2[i]=1
        tabela=hcat(tabela,hcat(pomVekt1,pomVekt2))
        ogrveceOdNula=true
        push!(vjVarijable,n+pomBr+1)
        pomBr=pomBr+1
        baza[i]=n+pomBr;
        #ako je ogr <=
      else
        pomVektor=zeros(m)
        pomVektor[i] = 1
        tabela=hcat(tabela,pomVektor)
        baza[i]=n+pomBr;
      end
      pomBr=pomBr+1
    end

    # ZA VJESTACKE
    if(ogrjednakoNula || ogrveceOdNula)
      pomRed=zeros(size(tabela,2));
      for i=1:size(baza,1)
        if(baza[i] in vjVarijable)
          pomRed=pomRed.+tabela[i,:];
        end
      end
      for i=1:size(vjVarijable,1)
        pomRed[convert(Int64,vjVarijable[i])+1]=0
      end
      tabela=vcat(tabela,transpose(pomRed))
    end

    # dodajemo ciljnu u tabelu
    cTrans=transpose(vec(c))
    if(goal==min)
        cTrans=(-1)*cTrans
    end
    posljdRed=hcat(hcat(zeros(1,1),cTrans),zeros(1,size(tabela,2)-m))
    tabela=vcat(tabela,posljdRed) 

    prvaFaza=false;
    drugaFaza=false;
    trecaFaza=false;
    vodRed=1
    tNajveci=0

    #neog rjesenje
    if(size(tabela,1)==m+1)
        prvaFaza=true
        x=findmax(tabela[m+1,2:end])[1]
        if(x<=0)
            return "STATUS 3 - Rjesenje je neograniceno"
        end
    end

    # glavni simpleks kod
    while(!trecaFaza)
        najveci=-1
        najveciM=-1

        # trazimo vodecu kolonu
        vodKol=0
        if(!prvaFaza)
            najveciM=findmax(tabela[m+1,2:end])[1]
            vodKol=findmax(tabela[m+1,2:end])[2] + 1   
            if(najveciM<=0)
                prvaFaza=true
            end
      end

      if(prvaFaza && !drugaFaza)
          rj=NadjiNajveci(tabela,m,vjVarijable,goal)
          najveci=rj[1]
          vodKol=rj[2]  
          if(najveci<=0)
              drugaFaza=true
          end
      end
      if(prvaFaza && drugaFaza)
          trecaFaza=true
      else
        # najveci red
        vektorKol=zeros(0);
        for i=1:m
          if(tabela[i,vodKol]>0) 
            push!(vektorKol,tabela[i,1]/tabela[i,vodKol]) 
          elseif(tabela[i,vodKol]<0)
            push!(vektorKol,-1)
          end
        end
    
        tNajveci=vektorKol[1]
        for i=1:size(vektorKol,1)     
            if(vektorKol[i]>0)
                random=rand(1:10) 
                if((vektorKol[i]<tNajveci || tNajveci==-1) && random>5)
                    tNajveci=vektorKol[i]
                    vodRed=i
                end
            end
        end
      end
    
      # pivotiranje
      if(!trecaFaza)
        baza[vodRed]=vodKol-1
        pivotElement=tabela[vodRed,vodKol]
      
        for j=1:size(tabela,2)
            tabela[vodRed,j]=tabela[vodRed,j]/pivotElement
        end
        for i=1:size(tabela,1)
            if(i!=vodRed)
              faktor = tabela[i,vodKol]
              for j=1:size(tabela,2)
                  tabela[i,j]=tabela[i,j]-faktor*tabela[vodRed,j]
              end
            end
        end 
      end     
    end

    rjesenje=zeros(size(tabela,2)-1)
    for i=1:m
        rjesenje[convert(Int64,baza[i])]=tabela[i,1]
    end

    funkcijaCilja=0
    if(goal==max)
        funkcijaCilja=-tabela[size(tabela,1),1]
    else
        funkcijaCilja=tabela[size(tabela,1),1] 
    end 

    degenerisano=tabela[:,1]                       
    for i=1:size(degenerisano,1)-1
        if(degenerisano[i]==0)
            return rjesenje,funkcijaCilja,"STATUS 5 - Rjesenje je degenerirano"
        end
    end

    dopustivoRj=false              
    for i=1:size(baza,1)
      if(baza[i] in vjVarijable)
        return "Dopustivo rjesenje ne postoji."
      end
      if(baza[i]<=size(c,1))
        dopustivoRj=true
      end
    end
    if(dopustivoRj==false)
      return "Dopustivo rjesenje ne postoji."
    end

    if(tNajveci==0)                               
      return "Rjesenje ne postoji."
    end

    posljdRed=tabela[size(tabela,1),:]                     
    for i=1:size(rjesenje,1)
      if(rjesenje[i]==0 && i in baza)
        offset=size(c,1)
        if(i+size(c,1)>size(tabela,2))
            offset=i+size(c,1)-size(tabela,2)
        end
        if(posljdRed[i+offset]==0)
            return rjesenje,funkcijaCilja,"Rjesenje nije jedinstveno"
        end
      end
    end
    return rjesenje,funkcijaCilja
end

println("Rjesenje je: ",rijesi_simplex(min,[2 3; 1 1; 2 1.5],[1200, 400, 900],[200, 300],[1 -1 1],[1 1 1]))
println("Rjesenje je: ",rijesi_simplex(min,[0.28 0.1; 0.51 0.5; 0.59 0.39],[6.10, 2.27, 2.27],[0.43, 0.53],[-1 0 1],[1 1 1]))
println("Rjesenje je: ",rijesi_simplex(max,[0.28 0.1; 0.51 0.5; 0.59 0.39],[6.10, 2.27, 2.27],[0.43, 0.53],[-1 0 1],[1 1 1]))
println("Rjesenje je: ",rijesi_simplex(max,[0.28 0.1; 0.51 0.5; 0.59 0.39],[6.10, 2.27, 2.27],[0.43, 0.53],[-1 -1 -1],[1 1 1]))
println("Rjesenje je: ",rijesi_simplex(max,[30 16;14 19;11 26;0 1],[228000 141000 15950 550],[8000 1000],[-1 -1 -1 -1],[1 1]))





