"""Exact regression for the K4 last-supply-two smoothing theorem."""
from functools import lru_cache
from itertools import product
from math import comb
from clique3_certificate_agent149 import add, scale, mul, h, shift, C, R, S, triangle, signed_parts, schur_positive

def D(a,b,j):
    if j<0 or j>b:
        return {}
    if j==0:
        return R(a,b-1)
    if j==b:
        return h(a+2*b-1)
    return mul(S,R(a+2*j-1,b-j-1))

def Q(a,b,j):
    A=a+2*b
    if j==b-1: return scale(h(A),-1)
    if j==b: return {(A,0):-1,(0,A):-1}
    if j==b+1: return mul(mul(S,S),h(A))
    if j==b+2: return add(scale(h(A+3),2),shift(mul(S,h(A)),1,1))
    if j==b+3: return h(A+4)
    return {}

def E(a,b,j):
    return add(mul(h(3),D(a,b,j)),mul(h(4),D(a,b,j-1)),
               scale(shift(D(a,b,j-2),2,2),-1),Q(a,b,j))

@lru_cache(None)
def direct(a,b):
    # All six two-unit distributions on the three outgoing edges.
    return add(mul(S,add(triangle(a,b),triangle(a+2,b),triangle(a,b+2))),
               mul(C,add(triangle(a+1,b),triangle(a,b+1),triangle(a+1,b+1))))

def split(a,b,j):
    if j==0 and b>=2:
        return [mul(h(3),D(a,b,0))],{}
    if j==1 and b>=2:
        ds=[mul(h(4),D(a,b,0))]
        r=add(mul(h(3),D(a,b,1)),Q(a,b,j))
        if b==2: return ds,r
        return ds+[r],{}
    if j==2 and b>=2:
        ds=[shift(mul(h(3),D(a,b,0)),1,1)]
        if b==2: return ds,add(E(a,b,j),scale(ds[0],-1))
        for alpha,w in [(3,2),(4,4),(5,3),(6,1)]:
            if b==3 and alpha==6: continue
            ds.append(scale(R(a+alpha,b+3-alpha),w))
        return ds,{}
    if j>=3 and b>=j+1:
        u,v=a+2*j-1,b-j-1
        ds=[mul(S,R(u+2,v)),scale(mul(S,R(u+1,v+1)),2),
            scale(mul(S,R(u,v+2)),2),mul(S,R(u-1,v+3))]
        if b==j+1: return ds[1:],add(ds[0],Q(a,b,j))
        return ds,{}
    return [],E(a,b,j)

@lru_cache(None)
def smooth(a,b,m):
    return add(*(scale(direct(a+k,b+m-k),comb(m,k)) for k in range(m+1)))

@lru_cache(None)
def c2_leaves(a,b,r,s):
    if r:
        return add(c2_leaves(a,b,r-1,s),c2_leaves(a+1,b,r-1,s))
    if s:
        return add(c2_leaves(a,b,0,s-1),c2_leaves(a+1,b,0,s-1),
                   c2_leaves(a,b+1,0,s-1))
    return direct(a,b)

def main():
    cases=parts=0
    for a,b in product(range(1,13),repeat=2):
        ps=[E(a,b,j) for j in range(b+4)]
        assert all(all(i+k==a+b+j for i,k in p) for j,p in enumerate(ps))
        assert direct(a,b)==add(*ps),(a,b)
        for j,p in enumerate(ps):
            ds,r=split(a,b,j)
            assert add(*ds,r)==p and schur_positive(r),(a,b,j)
            parts+=1
        cases+=1
    sm=0
    for a in range(1,7):
        for b in range(1,a+2):
            for m in range(13):
                assert schur_positive(smooth(a,b,m)),(a,b,m)
                sm+=1
    gr=0
    for r,s in product(range(8),repeat=2):
        for a,b in [(1,1),(2,1),(1,2)]:
            p=c2_leaves(a,b,r,s)
            by_bins=add(*(scale(smooth(a+i,b,m),comb(r,i)*comb(s,m))
                         for i in range(r+1) for m in range(s+1)))
            assert p==by_bins and schur_positive(p),(a,b,r,s)
            gr+=1
    print(f"PASS: {cases} K4 two-supply identities; {parts} homogeneous pieces/boundaries; "
          f"{sm} binomial smoothing cases; {gr} recursive degree-prefix difference families.")

if __name__=="__main__":
    main()
