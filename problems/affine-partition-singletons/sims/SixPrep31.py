from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement
P=17
inv=lambda a:pow(a%P,-1,P)
mask=lambda a:sum(1<<t for t in a)
elems=lambda b:[i for i in range(P) if b>>i&1]

def read(n):
    out=defaultdict(list)
    for l in open(f'local{n}.txt'):
        a=list(map(int,l.split())); k,d=a[:2]; roots=a[2:2+d];q=a[2+d:5+d];z=a[5+d:];out[k].append((roots,z))
    return out

def reps(n):
    m={mask(a) for a in combinations(range(P),n)}; out=[]; orbit={}
    while m:
        K=min(m);out.append(K);a=elems(K)
        for u in range(1,P):
            for v in range(P):
                b=mask([(u*x+v)%P for x in a]);orbit[b]=(K,u,v);m.discard(b)
    return out,orbit

def canon(E,z):
    a=(z[1]-z[0])*inv(E[1]-E[0])%P;b=(z[0]-a*E[0])%P
    d=[(s-a*x-b)%P for x,s in zip(E,z)]
    if not any(d):return None
    u=inv(next(x for x in d if x))
    v=[-1]*P
    for x,s in zip(E,d):v[x]=u*s%P
    return tuple(v)

L6,L7=read(6),read(7);R6,O6=reps(6);R7,O7=reps(7)
print('reps',len(R6),len(R7))
counts=Counter()
f=open('allow.txt','w');print(len(R6),file=f)
for A in R6:
    S=elems(((1<<P)-1)^A);a=elems(A);prof=defaultdict(set)
    def add(roots,E,z):
        if len(roots)>5:return
        d=canon(E,z)
        if d is not None:prof[tuple(sorted(roots))+ (17,)*(5-len(roots))].add(d)
    for roots,z in L6[A]:add(roots,S,z)
    for m in S:
        K=A|(1<<m);k,u,v=O7[K];T=[x for x in S if x!=m];X=elems(((1<<P)-1)^k)
        for r,z in L7[k]:
            roots=[(u*x+v)%P for x in r]+[m];zd={(u*x+v)%P:s for x,s in zip(X,z)};add(roots,T,[zd[x] for x in T])
    # Genuine quadratic conics permitted only p<=1.
    for roots in [()]+[(t,) for t in range(P)]:
        E=[x for x in S if x not in roots];add(roots,E,[x*x%P for x in E])
    # Hyperbola with an excluded pole: W*D must vanish to order >=5 at pole.
    for t in a:
        for roots in [(t,)*4]+[(t,)*4+(v,) for v in range(P)]:
            E=[x for x in S if x not in roots];add(roots,E,[inv(x-t) for x in E])
    for t in S:add((t,)*5,[x for x in S if x!=t],[inv(x-t) for x in S if x!=t])
    counts.update({'A':1,'signatures':len(prof),'profiles':sum(map(len,prof.values()))})
    print(A,len(prof),file=f)
    for roots,ps in sorted(prof.items()):
        print(*roots,len(ps),file=f)
        for d in sorted(ps):print(*d,file=f)
f.close();print(counts)
