#!/usr/bin/env python3
"""Find/replay literal sharp-rank instability witnesses in elementary 2-groups."""
import itertools, json, random
def mask(s):
    v=0
    for x in s:v|=1<<x
    return v
def check(n,A,B):
    assert len(set(A))==len(A) and len(set(B))==len(B)
    occ={a^b for a in A for b in B}
    assert len(occ)==len(A)*len(B)
    assert all(any(a^x in occ for a in A) for x in range(n))
def examine(n,A,tries,rng):
    D={a^b for a in A for b in A}
    adj=[mask(x^d for d in D) for x in range(n)]
    full=(1<<n)-1
    # Known maximal independent sets of size two whenever difference basis projects.
    for b in range(1,n):
        if b not in D and adj[0]|adj[b]==full:
            S=(0,b);break
    else:S=None
    res={} if S is None else {2:S}
    for _ in range(tries):
        cov=0;B=[]
        while cov!=full:
            z=full^cov
            # arbitrary random greedy, including greedy maximum/minimum coverage
            if _%3==0:
                x=rng.choice([v for v in range(n) if (z>>v)&1])
            else:
                vals=[((adj[v]&z).bit_count(),v) for v in range(n) if (z>>v)&1]
                target=(max if _%3==1 else min)(t for t,v in vals)
                x=rng.choice([v for t,v in vals if t==target])
            B.append(x);cov|=adj[x]
        res[len(B)]=tuple(B)
        if len(res)>1:
            B,C=list(res.values())[:2]
            check(n,A,B);check(n,A,C)
            return B,C
    return None
def run():
    rng=random.Random(170062)
    recs=[]
    for n,ks in [(32,range(6,9)),(64,range(9,17))]:
        for k in ks:
            found=None
            for i in range(6000):
                if i%2==0:
                    A=[0]+rng.sample(range(1,n),k-1)
                else:
                    # Random transversal of a fixed two-dimensional center subgroup.
                    A=[4*x+rng.randrange(4) for x in rng.sample(range(n//4),k)]
                    a=A[0];A=[a^b for b in A]
                ans=examine(n,A,30,rng)
                if ans:
                    B,C=ans
                    found=dict(n=n,k=k,A=A,B=B,C=C)
                    print("WITNESS",json.dumps(found,separators=(",",":")),"trials",i+1,flush=True)
                    recs.append(found);break
            if found is None:print("NO WITNESS FOUND",n,k,flush=True)
    for r in recs:check(r["n"],r["A"],r["B"]);check(r["n"],r["A"],r["C"])
    print("TOTAL",len(recs),"/11",flush=True)
    open("elementary-two-witnesses17.json","w").write(json.dumps(recs,separators=(",",":")))
if __name__=="__main__":run()
