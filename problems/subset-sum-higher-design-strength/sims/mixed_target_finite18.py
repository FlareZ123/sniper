"""Exact nonzero-target checks on the order profiles produced by mixed_target_cutoff18.py.
For each direct cyclic coordinate use valuation-normalized targets (unit automorphisms).
Check spatial contrasts via exact-order character sums; no floating point.
"""
from collections import Counter
from itertools import product
from functools import lru_cache
from math import comb,prod
from mixed_finite18 import char_types,char_k
from mixed_target_cutoff18 import run as order_screen

def residues(K,d,weighted):
    arr=[]
    for x in range(1,d+1):
        n=max(0,(K-x)//d+1)
        arr.append(n*(K-x+1)-d*n*(n-1)//2 if weighted else n)
    return arr

@lru_cache(None)
def coeff(m,d,k,weighted):
    N=(2 if weighted else 1)*m//d
    out=[0]*d
    for i in range(1,k//d+1):
        c=(-1)**i*comb(N,i)
        for h,v in enumerate(residues(k-d*i,d,weighted)):
            out[h]+=c*v
    return tuple(out)

class Problem:
    def __init__(self,m,A,k,eps):
        self.m=m;self.A=A;self.k=k;self.eps=eps
        self.mods=[p**e for p,part in A for e in part]
        self.zero=(0,)*len(self.mods)
        self.pts=[]
        for idx,d in enumerate(self.mods):
            for x in (1,d-1):
                u=list(self.zero);u[idx]=x;self.pts.append(tuple(u))
        self.terms=[]
        for ex in product(*(range(part[-1]+1) for p,part in A)):
            d=prod(p**e for (p,part),e in zip(A,ex))
            if not 1<d<=k:continue
            tests=[];off=0
            for (p,part),e in zip(A,ex):
                if e:
                    K=char_k(p,part,e);L=char_k(p,part,e-1)
                    tests.append((K,L,[(off+i,p**min(e,f),p**min(e-1,f)) for i,f in enumerate(part)]))
                off+=len(part)
            T=coeff(m,d,k,True);R=coeff(m,d,k//2,False)
            W=list(T)
            for i,v in enumerate(R,1):W[(2*i-1)%d]+=eps*v
            if any(W):self.terms.append((d,tests,tuple(W)))
    def value(self,u,t):
        k=self.k;eps=self.eps
        raw=sum(k-h+1+(eps if h%2==0 else 0) for h in range(1,k+1)
                if all((h*x-y)%mod==0 for x,y,mod in zip(u,t,self.mods)))
        ans=self.m*raw
        for d,tests,W in self.terms:
            for h,w in enumerate(W,1):
                if not w:continue
                v=1
                for K,L,part in tests:
                    s=K if all((h*u[i]-t[i])%mod==0 for i,mod,_ in part) else 0
                    s-=L if all((h*u[i]-t[i])%prev==0 for i,_,prev in part) else 0
                    v*=s
                    if not v:break
                ans+=v*w
        return ans
    def check(self,t):
        assert t!=self.zero
        first=self.value(t,t)
        neg=tuple((-x)%d for x,d in zip(t,self.mods))
        for u in [neg,*self.pts]:
            if u!=self.zero and self.value(u,t)!=first:return False
        for u in product(*(range(d) for d in self.mods)):
            if u!=self.zero and self.value(u,t)!=first:return False
        return True
    def targets(self,prim):
        vals=[tuple([0]+[p**i for i in range(e)]) for p,part in self.A for e in part]
        for t in product(*vals):
            if t==self.zero:continue
            if any(x%self.A[0][0] for x in t[:len(self.A[0][1])])!=prim:continue
            yield t

def run():
    rows=order_screen()
    counts=Counter();hits=[]
    for p,k,eps,prim,m,fac in rows:
        counts['order_profiles']+=1
        fac=tuple(tuple(x) for x in fac)
        for A in char_types(fac):
            if max(s**part[-1] for s,part in A)>k:continue
            counts['group_profiles']+=1
            P=Problem(m,A,k,eps)
            for t in P.targets(prim):
                counts['target_profiles']+=1
                if P.check(t):
                    hits.append((p,k,eps,prim,m,A,t));print('HIT',hits[-1],flush=True)
        coeff.cache_clear()
    print(dict(counts),'hits',hits,flush=True)
    assert counts==Counter(order_profiles=738,group_profiles=740,target_profiles=1430)
    assert not hits
if __name__=='__main__':run()
