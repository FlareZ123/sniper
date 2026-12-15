"""Exact certificate and minimal-order check for MO 504554.
Only Python standard library. All search states are integer or Eisenstein pairs.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd

B = [6,8,10,11,13,14,15,17,40,44,47,66,98,105,128,130,131,132,134,135,136,137,139]
PLUS = [(2,0),(2,11),(2,13),(2,15),(2,17),(2,26),(2,30),(2,32),(2,34),(2,47),(3,10),(3,40),(3,60),(3,66),(5,6),(7,8),(7,14)]
MINUS = [(3,34),(3,48),(5,26),(5,32),(5,38),(7,0)]


def check_certificate():
    n = 210
    coeff = [0]*n
    for sign, cycles in [(1, PLUS), (-1, MINUS)]:
        for p, k in cycles:
            assert p in (2,3,5,7) and 0 <= k < n//p
            for j in range(p):
                coeff[k+j*(n//p)] += sign
    assert coeff == [int(i in B) for i in range(n)]
    assert len(B) == len(set(B)) == 23 and 0 <= min(B) <= max(B) < 140
    A = set(range(n))-{b+70 for b in B}
    assert len(A) == 187 and set(range(70)) <= A
    assert mask(n,A)>candidate(n,len(A))
    return A


def mask(n, A):
    return sum(1 << (n-1-i) for i in A)


def candidate(n, m):
    if m%2 == 0:
        return mask(n, list(range(m//2))+list(range(n//2,n//2+m//2)))
    best=0
    for k in range(n//3):
        A={k,k+n//3,k+2*n//3}
        for i in range(n//2):
            if len(A)==m:break
            if i not in A and i+n//2 not in A:
                A|={i,i+n//2}
        assert len(A)==m
        best=max(best,mask(n,A))
    return best

# eta = exp(2*pi*i/6), eta^2 = eta-1. Coordinates x+y*eta.
ETA=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]

def prime_factors(n):
    ans=[]
    d=2
    while d*d<=n:
        if n%d==0:
            ans.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:ans.append(n)
    return ans


def options(n, r, h, p, i, u):
    # Global indices h+r*(i+j*p), j=0..5. Residual in Q(eta)
    # after extracting the primitive p-root factor is eta^(u*i)*sum eta^j.
    # When p=1 only i=0 is present; then the same code applies with u=0.
    data=defaultdict(dict)
    for bits in range(64):
        jset=[j for j in range(6) if bits>>j&1]
        res=tuple(sum(ETA[(u*i+j)%6][k] for j in jset) for k in range(2))
        weight=len(jset)
        score=mask(n,[h+r*(i+j*p) for j in jset])
        data[res][weight]=max(data[res].get(weight,0),score)
    return data


def combine(a,b):
    out={}
    for w1,s1 in a.items():
        for w2,s2 in b.items():
            w=w1+w2
            s=s1|s2  # disjoint index groups
            if s>out.get(w,-1):out[w]=s
    return out


def component(n,r,h,p):
    u=0 if p==1 else pow(p,-1,6)
    opts=[options(n,r,h,p,i,u) for i in range(p)]
    if p==1: return opts[0][(0,0)]
    common=set(opts[0])
    for opt in opts[1:]: common.intersection_update(opt)
    out={}
    for res in common:
        d={0:0}
        for opt in opts:d=combine(d,opt[res])
        for w,s in d.items():out[w]=max(s,out.get(w,-1))
    return out


def all_optima(n):
    f=prime_factors(n)
    assert n%6==0 and len(f)<=3 and f[:2]==[2,3]
    p=1 if len(f)==2 else f[2]
    r=n//(6*p)
    out={0:0}
    for h in range(r): out=combine(out,component(n,r,h,p))
    return out


def check_short_arc():
    # Intersection of the first five rotated residual sets for p>=5.
    for u in (1,5):
        common=None
        for i in range(5):
            poss={tuple(sum(b[j]*ETA[(u*i+j)%6][k] for j in range(4)) for k in range(2)) for b in product((0,1),repeat=4)}
            common=poss if common is None else common & poss
        assert common=={(0,0)}
    for b in product((0,1),repeat=4):
        if all(sum(b[j]*ETA[j][k] for j in range(4))==0 for k in range(2)):
            assert sum(b)%2==0


def check_minimum():
    count=0
    for n in range(6,210,6):
        opt=all_optima(n)
        for m in range(2,n-1):
            c=candidate(n,m)
            assert m in opt and opt[m]==c,(n,m,opt.get(m),c)
            count+=1
    return count


if __name__=='__main__':
    check_short_arc()
    A=check_certificate()
    print('Exact signed-cycle certificate: n=210, m=187, first 70 indices included')
    print('Exact DP:',check_minimum(),'cases below n=210 agree with the conjecture')
