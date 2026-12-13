# Enumerate affine conic subset representatives in AG(2,17).
from itertools import combinations
q=17

def orbit_subsets(points, maps, n):
    seen=set();reps=[]
    for C in combinations(range(len(points)),n):
        mask=sum(1<<i for i in C)
        if mask in seen:continue
        reps.append(tuple(sorted(points[i] for i in C)))
        for g in maps:seen.add(sum(1<<g[i] for i in C))
    return reps

def mkmap(P,f):
    D={p:i for i,p in enumerate(P)}
    return tuple(D[17*(x%17)+y%17] for p in P for x,y in [f(p//17,p%17)])

cases=[]
P=[17*x+x*x%17 for x in range(17)]
M=[mkmap(P,lambda x,y:(a*x+b,a*a*y+2*a*b*x+b*b)) for a in range(1,17) for b in range(17)]
cases.append(('parabola',orbit_subsets(P,M,8)))
P=[17*x+pow(x,-1,17) for x in range(1,17)]
M=[mkmap(P,lambda x,y:(a*x,pow(a,-1,17)*y) if not rev else (a*y,pow(a,-1,17)*x)) for a in range(1,17) for rev in [False,True]]
cases.append(('hyperbola',orbit_subsets(P,M,8)))
P=[17*x+y for x in range(17) for y in range(17) if (x*x-3*y*y)%17==1]
assert len(P)==18
M=[mkmap(P,lambda x,y:(a*x+3*b*sgn*y,b*x+a*sgn*y)) for a,b in [(p//17,p%17) for p in P] for sgn in [1,-1]]
cases.append(('ellipse',orbit_subsets(P,M,8)))
# Parallel pair: normalize each 4-set independently under translations;
# then common scaling and swapping the two rows.
def cantrans(C):return min(tuple(sorted((x+b)%17 for x in C)) for b in range(17))
T=sorted({cantrans(C) for C in combinations(range(17),4)})
D={C:i for i,C in enumerate(T)}
scale=[[D[cantrans(tuple(a*x%17 for x in C))] for C in T] for a in range(1,17)]
R=[]
for i in range(len(T)):
 for j in range(i,len(T)):
  if any(tuple(sorted((g[i],g[j])))<(i,j) for g in scale):continue
  R.append(tuple(T[i])+tuple(17+y for y in T[j]))
cases.append(('parallel',R))
# Intersecting axes: no selected point at their intersection; independent scalings.
T=sorted({min(tuple(sorted(a*x%17 for x in C)) for a in range(1,17)) for C in combinations(range(1,17),4)})
R=[tuple(sorted(tuple(17*x for x in X)+Y)) for i,X in enumerate(T) for Y in T[i:]]
cases.append(('cross',R))
with open('conic-orbits32.txt','w') as f:
 for k,(name,L) in enumerate(cases):
  print(name,len(L))
  for S in L:print(k,*S,file=f)
