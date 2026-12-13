#!/usr/bin/env python3
from itertools import product
from collections import deque,Counter

EXPS=(6,4,2)

def check(p):
    mods=tuple(p**a for a in EXPS)
    def H(u,v):
        return frozenset(tuple((i*x+j*y)%m for x,y,m in zip(u,v,mods)) for i in range(p**4) for j in range(p**2))
    # all candidate normal forms from cases A/B/C
    a={}
    for tag,u,v in [('A1',(0,1,0),(p**4,0,0)),('A2',(0,1,0),(p**4,0,p)),('A3',(0,1,0),(0,0,1)),('B1',(p**2,0,0),(0,0,1)),('B2',(p**2,p,0),(0,0,1))]:
        a[tag]=H(u,v)
    for alpha,beta,lam in product(range(p),range(p**2),range(p)):
        a[('C',alpha,beta,lam)]=H((p**2,alpha*p,beta),(0,p**2,lam*p))
    # elementary shears and diagonal unit generators, full automorphisms
    mats=[]
    for i in range(3):
        for j in range(3):
            if i==j: continue
            c=p**max(EXPS[i]-EXPS[j],0)
            mats.append(lambda x,i=i,j=j,c=c:tuple((x[k]+c*x[j])%mods[k] if k==i else x[k] for k in range(3)))
        for c in ([-1,5] if p==2 else [2]):
            if c%p:
                mats.append(lambda x,i=i,c=c:tuple((c*x[k])%mods[k] if k==i else x[k] for k in range(3)))
    seen={}; counts=[]
    for tag,hh in a.items():
        if hh in seen: continue
        n=len(counts); todo=[hh]; seen[hh]=n; count=0
        for h in todo:
            count+=1
            for f in mats:
                nh=frozenset(f(x) for x in h)
                if nh not in seen:
                    seen[nh]=n; todo.append(nh)
                else: assert seen[nh]==n
        counts.append(count)
    by=Counter(seen[h] for h in a.values())
    print('p',p,'orbits',len(counts),'subgroups',len(seen),'expected subgroups',p**4*(p+1)**2,'expected Ringel orbits',p+17)
    print('orbit normal forms, sizes:')
    for n,c in enumerate(counts):
        tags=[k for k,h in a.items() if seen[h]==n]
        print(n,c,len(tags),tags[:10])
    return seen

if __name__=='__main__':
    check(2)
    check(3)
