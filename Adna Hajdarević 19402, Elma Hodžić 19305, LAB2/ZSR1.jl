# Adna Hajdarević 19402, Elma Hodžić 19305
using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK
m=Model(GLPK.Optimizer)
@variable(m,x1>=0)
@variable(m,x2>=0)
@variable(m,x3>=0)
@objective(m,Max,4x1+4.7x2+3.5x3)
@constraint(m,constraint1,0.125x1+0.15x2+0.1x3<=40)
@constraint(m,constraint2,0.0005x1+0.0005x2+0.0005x3<=0.15)
optimize!(m)
print(m)

termination_status(m)
println("Rjesenja glase:")
println("x1 = ",value(x1))
println("x2 = ",value(x2))
println("x3 = ",value(x3))
println("Vrijednost cilja:")
println(objective_value(m))


# Fabrika pravi tri vrste mješavina grickalica. Za različite mješavine potrebno je različito vrijeme pripreme
# mješavine. Za prvu je potrebno 0.125 sati, za drugu 0.15 sati, a za treću 0.1 sata za svaku kesicu. Svaka
# kesica je iste zapremine koja iznosi pola litra. Troškovi proizvodnje kesica su 3 KM za prvu, 3.5 KM za
# drugu i 3 KM za treću mješavinu. Mješavine se skladište u prostor veličine 0.15 m3
# i šalju u prodaju jednom sedmično. Mašina za miješanje može raditi do 40 sati sedmično. Potrebno je napraviti sedmični
# plan proizvodnje kojim se ostvaruje maksimalna zarada (vodeći računa i o troškovima proizvodnje) ako su
# prodajne cijene jedne kesice 7 KM za prvu, 8.2 KM za drugu i 6.5 KM za treću mješavinu.