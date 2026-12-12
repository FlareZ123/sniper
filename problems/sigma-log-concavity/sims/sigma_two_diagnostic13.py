#!/usr/bin/env python3
import itertools, math, random

def comp_types(n,edges,S,w1,w2):
    p=list(range(n))
    def root(i):
        while p[i]!=i:
            p[i]=p[p[i]]; i=p[i]
        return i
    for k,(i,j) in enumerate(edges):
        if S>>k&1:
            i=root(i); j=root(j)
            if i!=j:p[j]=i
    marks={root(i):0 for i in range(n)}
    for i in range(n):marks[root(i)]|=(1 if i in w1 else 0)|(2 if i in w2 else 0)
    return [list(marks.values()).count(i) for i in range(4)]

def stir(n,k):
    return sum((-1)**(k-j)*math.comb(k,j)*j**n for j in range(k+1))//math.factorial(k)

def direct(q,n,edges,w1,w2,t,u):
    return sum(math.prod(q-2+(x[i]==x[j]) for i,j in edges)*(q-len({x[i] for i in w1}))**t*(q-len({x[i] for i in w2}))**u for x in itertools.product(range(q),repeat=n))

lo=[(3,2,2,2),(3,2,2,1),(3,1,2,1),(3,2,1,1),(3,1,1,1)]
hi=[(4,3,3,3),(4,3,3,2),(4,2,3,2),(4,2,3,1),(4,3,2,2),(4,3,2,1),(4,2,2,2),(4,2,2,1),(4,1,3,1),(4,3,1,1),(4,1,2,1),(4,2,1,1),(4,1,1,1)]
# Zero variants for 2+2,3+1,1+3,3+2,2+3,3+3 union-four palettes.
zero=[(4,2,2,0),(4,1,3,0),(4,3,1,0),(4,1,2,0),(4,2,1,0),(4,1,1,0)]

def test(n,edges,w1,w2,t,u):
    m=len(edges);a,b=stir(t,2),stir(u,2);c,d=stir(t,3),stir(u,3)
    sums=[0]*(len(lo)+len(hi)+len(zero))
    for S in range(1<<m):
        counts=comp_types(n,edges,S,w1,w2)
        for k,wt in enumerate(lo+hi+zero):
            v=math.prod(x**j for x,j in zip(wt,counts))
            sums[k]+=v*(1 if k<len(lo) else 2**(m-S.bit_count()))
    A,B,B1,B2,B12=sums[:5]
    C,D,C1,D1,C2,D2,C12,D12,E1,E2,F1,F2,E12=sums[5:18]
    Z12,Z1,Z2,ZF1,ZF2,ZE12=sums[18:]
    p3=direct(3,n,edges,w1,w2,t,u);p4=direct(4,n,edges,w1,w2,t,u)
    lower=3*(A+2*B+4*a*B1+4*b*B2+4*a*b*B12)
    exact=4*C+12*D+24*a*(C1+D1)+24*b*(C2+D2)+24*a*b*C12+96*a*b*D12+24*a*b*Z12+72*c*E1+24*c*Z1+72*d*E2+24*d*Z2+144*c*b*(F1+ZF1)+144*a*d*(F2+ZF2)+144*c*d*E12+432*c*d*ZE12
    assert p4==exact,(n,edges,w1,w2,t,u,p4,exact)
    assert p3>=lower
    assert 4*C<=3*A*A and D<=A*B
    assert C1+D1<=A*B1+2*B*B1 and C2+D2<=A*B2+2*B*B2
    assert C12<=A*B12 and D12<=B1*B2 and D12<=B*B12
    assert E1<=B1*B1 and E2<=B2*B2 and F1<=B1*B12 and F2<=B2*B12 and E12<=B12*B12
    assert lower**2>=3*p4

if __name__=='__main__':
    rng=random.Random(13)
    for _ in range(1000):
        n=rng.randrange(1,7);pairs=list(itertools.combinations(range(n),2));edges=rng.choices(pairs,k=rng.randrange(8)) if pairs else []
        w1=set(rng.sample(range(n),rng.randrange(1,n+1)));w2=set(rng.sample(range(n),rng.randrange(1,n+1)))
        t,u=rng.randrange(1,7),rng.randrange(1,7)
        test(n,edges,w1,w2,t,u)
    print('PASS: 1000 deterministic independent direct color-count profiles; exact P4 formula and 12 product/combined inequalities.')
