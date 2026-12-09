from c5_review97 import *
M,B=mask_data()
F=Formula({0,1,2})
for c in (0,1,2): F.cuts(0,c,B)
T=F.thresholds('budget',[x for c in (0,1,2) for x in F.hit(0,c)],14)
F.add([-T[14]])
F.write('budget_nosym')
F=Formula(set(Q));T={}
for i,c in product(Q,repeat=2):
    F.cuts(i,c,B)
    T[i,c]=F.thresholds((i,c),F.hit(i,c),7)
    F.add([T[i,c][4]]); F.add([-T[i,c][7]])
for i in Q:
    for a,b in combinations(Q,2): F.add([T[i,a][5],T[i,b][5]])
F.add([F.varmap[0,0,0,1]]); F.add([F.varmap[0,0,1,2]])
F.write('allprofile')
# Completely direct CNF (no auxiliary cuts), simple global color normalization.
F=Formula(set(Q))
F.add([F.varmap[0,0,0,1]]); F.add([F.varmap[0,0,1,2]])
F.write('direct')
