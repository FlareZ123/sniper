#!/usr/bin/env python3
"""Independent literal membership and residue-template all-defect comparison."""
from itertools import product
from functools import lru_cache
import sys

@lru_cache(None)
def comp(n,d):
    if n==1: return ((d,),)
    return tuple((i,)+u for i in range(d+1) for u in comp(n-1,d-i))

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def up(a,i): return a[:i]+(a[i]+1,)+a[i+1:]
def down(a,i): return a[:i]+(a[i]-1,)+a[i+1:]

def residue_seeds(n,d,mixed,R):
    products=[((0,)*n,0)]; S={(0,)*n}
    for h in range(1,R+1):
        S={add(a,b) for a in S for b in mixed}
        products.extend((a,h) for a in S)
    seeds={}
    for r in product(range(d),repeat=n):
        ss=set()
        for a,h in products:
            c=tuple((x-y+d-1)//d for x,y in zip(a,r))
            g=h-sum(c)
            if g>0: ss.add((c,g))
        seeds[r]=tuple((c,g) for c,g in ss if not any((c2,g2)!=(c,g) and g2>=g and all(x<=y for x,y in zip(c2,c)) for c2,g2 in ss))
    return seeds

def template_profiles(n,d,mixed,R,kmax):
    seeds=residue_seeds(n,d,mixed,R)
    out=[set() for _ in range(kmax+1)]
    @lru_cache(None)
    def gain(q,r):
        return max([0]+[g for c,g in seeds[r] if all(x<=y for x,y in zip(c,q))])
    for q in product(range(R+1),repeat=n):
        for r in seeds:
            g=gain(q,r)
            t=sum(q)+g
            if t+1>kmax: continue
            good=True
            for i in range(n):
                if r[i]+1<d:
                    good &= gain(q,up(r,i))==g+1
                else:
                    rp=r[:i]+(0,)+r[i+1:]
                    qp=q[:i]+(min(q[i]+1,R),)+q[i+1:]
                    good &= gain(qp,rp)==g
                if not good: break
            if good:
                E=sum(r)-d*(g+1)+1
                assert E>=0
                kr=range(t+1,kmax+1) if R in q else (t+1,)
                for k in kr: out[k].add(E)
    return out

def literal_profiles(n,d,A,kmax):
    out=[set() for _ in range(kmax+1)]; S={(0,)*n}
    for k in range(1,kmax+1):
        S={add(a,b) for a in S for b in A}
        before=set(); cur=S
        for E in range((n-1)*(d-1)+1):
            cand={down(z,0) for z in cur if z[0] and down(z,0) not in before}
            if any(all(up(u,i) in cur for i in range(1,n)) for u in cand):
                out[k].add(E)
            before,cur=cur,{up(z,i) for z in cur for i in range(n)}
    return out

def check(n,d,lo=0,hi=None):
    pure={tuple(d if j==i else 0 for j in range(n)) for i in range(n)}
    mixed=sorted(set(comp(n,d))-pure)
    R=(n-1)*(d-1); K=n*R+n-((n-1+d-1)//d); kmax=K+1
    count=0; pairs=0; maxstab=0
    for mask in range(lo,min(1<<len(mixed),hi if hi is not None else 1<<len(mixed))):
        M=tuple(x for i,x in enumerate(mixed) if mask>>i&1)
        actual=literal_profiles(n,d,pure|set(M),kmax)
        formula=template_profiles(n,d,M,R,kmax)
        assert actual==formula,(n,d,M,actual,formula)
        assert actual[K]==actual[K+1]
        stab=1+max([0]+[k for k in range(1,K) if min(actual[k])!=min(actual[K])])
        maxstab=max(stab,maxstab); count+=1; pairs+=kmax
    return count,pairs,maxstab

if __name__=='__main__':
    if len(sys.argv)>1:
        print(*check(*map(int,sys.argv[1:])))
    else:
        ni=0; np=0
        for n,d in [(2,d) for d in range(1,8)]+[(3,1),(3,2),(3,3)]:
            c,p,s=check(n,d); ni+=c;np+=p
            print(n,d,c,p,'max vstab',s,flush=True)
        print('PASS',ni,'ideals;',np,'all-defect power profiles')
