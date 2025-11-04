# Adna Hajdarević 19402, Elma Hodžić 19305
using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK
m=Model(GLPK.Optimizer)
@variable(m,x1>=0)
@variable(m,x2>=0)
@variable(m,x3>=0)
@objective(m,Max,8x1+16x2+29x3)
@constraint(m,constraint1,x1+3x2+5x3<=40)
@constraint(m,constraint2,x1+2x2+3x3<=30)
@constraint(m,constraint3,3x1+8x2+14x3<=100)
optimize!(m)
print(m)
termination_status(m)
println("Rjesenja glase:")
println("x1 = ",value(x1))
println("x2 = ",value(x2))
println("x3 = ",value(x3))
println("Vrijednost cilja:")
println(objective_value(m))

# Neka radionica namještaja želi da proizvodi stolice, stolove i ormare, koje ima namjeru prodavati po cijeni
# od 25 KM, 60 KM i 100 KM po komadu, respektivno. U proizvodnji će biti angažirana dva majstora:
# stolar i lakirer. Za izradu jedne stolice potreban je jedan sat rada stolara, jedan sat rada lakirera i 3 kg
# drveta. Izrada stola zahtijeva tri sata rada stolara, dva sata rada lakirera i 8 kg drveta, dok izrada ormara
# zahtijeva pet sati rada stolara, tri sata rada lakirera i 14 kg drveta. Naknada za rad stolara iznosi 10 KM po
# satu, a za lakirera 7 KM po satu rada. Drvo ne košta ništa, jer se nabavlja iz interne pilane. Plan je da se
# sedmično utroši najviše 100 kg drveta. Pored toga, stolar ne smije raditi više od 40 sati, a lakirer više od 30
# sati sedmično. Napraviti optimalni sedmični plan proizvodnje koji će obezbijediti najveću zaradu (pri
# čemu pod zaradom smatramo ukupan prihod od prodaje umanjen za neophodne troškove).