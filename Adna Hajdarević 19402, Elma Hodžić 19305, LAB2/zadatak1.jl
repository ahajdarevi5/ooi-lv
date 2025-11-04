# Adna Hajdarević 19402, Elma Hodžić 19305
using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK
m=Model(GLPK.Optimizer)
@variable(m,x1>=0)
@variable(m,x2>=0)
@objective(m,Max,3x1+2x2)
@constraint(m,constraint1,0.5x1+0.3x2<=150)
@constraint(m,constraint2,0.1x1+0.2x2<=60)
print(m)
optimize!(m)
termination_status(m)
println("Rjesenja glase:")
println("x1 = ",value(x1))
println("x2 = ",value(x2))
println("Vrijednost cilja:")
println(objective_value(m))

# Neko preduzeće plasira na trzište dvije vrste mljevene kafe K1 i K2. Očekivana zarada je 3
# novčane jedinice (skraćeno n.j.) po kilogramu za kafu K1 (tj. 3 n.j./kg), a 2 n.j./kg za kafu K2. Pogon
# za przenje kafe je na raspolaganju 150 sati sedmično, a pogon za mljevenje kafe 60 sati sedmično. Utroseni sati
# za przenje i mljevenje po kilogramu proizvoda su dati ovako:
# PRZIONICA - K1(0.5 h/kg), K2(0.3 h/kg)
# MLIN - K1(0.1 h/kg), K2(0.2 h/kg)
# Formirati matematski model iz kojeg se moţe odrediti koliko treba proizvesti kafe K1 a koliko kafe K2
# tako da ukupna zarada bude maksimalna.