from itertools import combinations
from time import perf_counter

def scan(p,m):
    full=(1<<p)-1
    ban=[[1<<((-x-y)%p) for y in range(p)] for x in range(p)]
    pm=[[(1<<x)|(1<<y) for x in range(p) for y in [(-z-x)%p] if x<y] for z in range(p)]
    out=[]; nodes=0
    def f(avail, chosen, mask, k):
        nonlocal nodes
        nodes+=1
        if k==0:
            out.append(mask); return
        n=avail.bit_count()
        if n<k: return
        # Each fixed z gives a matching of forbidden pairs; at least one
        # endpoint of each edge must be omitted.
        if chosen and n-k<=n//2:
            for z in chosen:
                if sum((avail & q)==q for q in pm[z])>n-k: return
        bit=avail&-avail; x=bit.bit_length()-1; tail=avail^bit
        f(tail,chosen,mask,k)
        forbid=0
        for y in chosen: forbid|=ban[x][y]
        f(tail&~forbid,chosen+(x,),mask|bit,k-1)
    # Prime p: any set of size >1 has a nonzero element, dilate to 1.
    f(full^2,(1,),2,m-1)
    allm={sum(1<<((d*x)%p) for x in range(p) if mask>>x&1)
          for mask in out for d in range(1,p)}
    return allm,nodes,len(out)

def orb(p,A):
    return {sum(1<<(d*x%p) for x in A) for d in range(1,p)}

for p,expected in [(11,7),(17,10),(23,11),(29,14),(41,20),(47,23),(53,26),(59,29)]:
    t=perf_counter(); m=(p+7)//3; S,n,norm=scan(p,m)
    A=[(2*i-(m-1))%p for i in range(m)]
    O=orb(p,A)
    assert len(O)==(p-1)//2
    ex=([0,1,3,4,5,9] if p==11 else [1,2,4,8,9,13,15,16] if p==17 else None)
    if ex:
        assert len(orb(p,ex))==2 and not (O & orb(p,ex))
        O |= orb(p,ex)
        assert all(len(set(ex)&{(x+d)%p for x in ex})<m-1 for d in range(1,p))
    assert S==O and len(S)==expected
    for mask in S:
        B=[i for i in range(p) if mask>>i&1]
        assert len(B)==m
        assert {sum(t)%p for t in combinations(B,3)}==set(range(1,p))
    print(p,m,'total',len(S),'normalized',norm,'nodes',n,'orbits match',S==O,'time',round(perf_counter()-t,3),flush=True)
