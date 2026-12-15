#!/usr/bin/env python3
"""Independent exact reconstruction of Scherbak disk/cubic and gap-three margins."""
from fractions import Fraction as Q
from math import factorial

def trim(p):
    p=list(p)
    while p and p[-1]==0: p.pop()
    return p
def add(a,b):
    n=max(len(a),len(b)); r=[Q(0)]*n
    for i,x in enumerate(a): r[i]+=x
    for i,x in enumerate(b): r[i]+=x
    return trim(r)
def neg(a): return [-x for x in a]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    if not a or not b: return []
    r=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): r[i+j]+=x*y
    return trim(r)
def scale(c,a): return trim([c*x for x in a])
def power(a,n):
    r=[Q(1)]
    for _ in range(n): r=mul(r,a)
    return r
def div_scalar(a,c): return scale(Q(1,c),a)
def positive(p): return bool(p) and p[0]>0 and all(x>=0 for x in p)
def binom_poly(n,j):
    p=[Q(1)]
    for i in range(j): p=mul(p,sub(n,[Q(i)]))
    return div_scalar(p,factorial(j))
def compose(p,q):
    out=[]
    for c in reversed(p): out=add(mul(out,q),[c])
    return out

def schur_start(b):
    n=[Q(0),Q(1)]; B=[binom_poly(n,j) for j in range(b+1)]
    raw=[mul(B[j],scale(Q(1,2**(b-1-j)),power(n,b-1-j))) for j in range(b)]
    prod=[Q(2,factorial(b))]
    for j in range(2,b): prod=mul(prod,sub(n,[Q(j)]))
    raw[-2]=sub(raw[-2],scale(Q(1,2),mul(prod,n)))
    raw[-1]=sub(raw[-1],mul(prod,n))
    factor=Q(factorial(b)*2**(b-1),{4:8,5:24,6:16}[b])
    Hplus=[Q(b+1),Q(1)]; q=[]
    for p in raw:
        assert p and p[0]==0
        q.append(compose(scale(factor,p[1:]),Hplus))
    return q

def schur_margins(p):
    out=[]
    while len(p)>1:
        a,c=p[0],p[-1]
        out.extend((sub(a,c),add(a,c)))
        p=[sub(mul(a,p[i]),mul(c,p[-1-i])) for i in range(len(p)-1)]
    assert len(p)==1 and positive(p[0]),p
    return out

def badd(a,b):
    r=dict(a)
    for m,c in b.items(): r[m]=r.get(m,Q(0))+c
    return {m:c for m,c in r.items() if c}
def bneg(a): return {m:-c for m,c in a.items()}
def bsub(a,b): return badd(a,bneg(b))
def bmul(a,b):
    r={}
    for (i,j),x in a.items():
        for (u,v),y in b.items():
            m=(i+u,j+v); r[m]=r.get(m,Q(0))+x*y
    return {m:c for m,c in r.items() if c}
def bscale(c,a): return {m:c*x for m,x in a.items() if c*x}
def bpow(a,n):
    r={(0,0):Q(1)}
    for _ in range(n): r=bmul(r,a)
    return r

def check_small_schur():
    expected={
      4:[[75,30,3],[150,60,6],[114,49,5],[36,18,2]],
      5:[[1080,540,90,5],[2160,1080,180,10],[1800,960,170,10],[784,476,94,6],[168,122,28,2]],
      6:[[108045,61740,13230,1260,45],[216090,123480,26460,2520,90],[185220,110250,24570,2430,90],[88200,57540,13980,1500,60],[24960,18832,5228,632,28],[3840,3488,1144,160,8]]}
    for b in (4,5,6):
        p=schur_start(b)
        assert [[int(c) for c in q] for q in p]==expected[b],(b,p)
        margins=schur_margins(p)
        assert all(positive(q) for q in margins),(b,margins)
        print(f"b={b}: {len(margins)} Schur margin polynomials have positive constant and nonnegative remaining coefficients")

def check_cubic_margins():
    k={(1,0):Q(1)}; h={(0,1):Q(1)}; one={(0,0):Q(1)}
    b=badd(k,{(0,0):Q(4)}); n=badd(b,h)
    D=bmul(badd(b,one),badd(b,{(0,0):Q(2)})); A=bmul(h,bsub(h,one))
    L=bscale(2,bmul(D,bpow(h,2)))
    L=bsub(L,bscale(2,bmul(bmul(D,b),bmul(n,h))))
    L=badd(L,bmul(bmul(D,bpow(b,2)),bmul(n,bsub(n,one))))
    L=bsub(L,bscale(2,bmul(bpow(b,2),A)))
    L=bsub(L,bmul(bpow(b,4),bmul(badd(n,one),n)))
    M=bmul(bscale(2,bmul(D,bpow(b,2))),bmul(n,bsub(n,one)))
    M=bsub(M,bscale(4,bmul(bpow(b,2),A)))
    M=bsub(M,bscale(4,bmul(bmul(D,b),bmul(n,h))))
    M=badd(M,bscale(4,bmul(D,bpow(h,2))))
    M=bsub(M,bmul(bmul(D,bpow(b,2)),bpow(n,2)))
    expectedL={(3,2):1,(2,2):8,(1,2):18,(0,2):12,(4,1):2,(3,1):27,(2,1):128,(1,1):240,(0,1):128,(5,0):1,(4,0):19,(3,0):142,(2,0):520,(1,0):928,(0,0):640}
    expectedM={(4,2):1,(3,2):15,(2,2):74,(1,2):132,(0,2):56,(5,1):2,(4,1):40,(3,1):306,(2,1):1104,(1,1):1824,(0,1):1024,(6,0):1,(5,0):25,(4,0):256,(3,0):1372,(2,0):4048,(1,0):6208,(0,0):3840}
    assert L==expectedL and M==expectedM,(L,M)
    print("cubic L/M: exact displayed coefficient polynomials verified")

def check_gap_three_margin():
    k={(1,0):Q(1)}; h={(0,1):Q(1)}; one={(0,0):Q(1)}
    H=badd(h,{(0,0):Q(2)}); b=badd(badd(H,{(0,0):Q(3)}),k); n=badd(b,H)
    E=bsub(bmul(bmul(n,bsub(n,one)),bpow(badd(b,one),2)),
       bscale(2,bmul(bmul(badd(H,one),badd(H,{(0,0):Q(2)})),badd(bmul(n,badd(b,one)),badd(H,{(0,0):Q(2)})))))
    assert E.get((0,0),0)>0 and all(c>0 for c in E.values()),E
    Dlhs=bsub(bmul(bmul(bmul(b,bsub(b,one)),n),bsub(n,one)),
       bscale(2,bmul(badd(H,one),badd(H,{(0,0):Q(2)}))))
    Drhs=bmul(bmul(bsub(b,{(0,0):Q(2)}),badd(n,one)),
       bsub(bmul(badd(b,one),n),bscale(2,bsub(b,one))))
    assert Dlhs==Drhs
    print(f"gap-three lower-radius numerator: {len(E)} strictly positive coefficients; denominator cancellation exact")

def check_rational_bounds():
    cases=0
    for b in range(7,101):
        for m in range(3,b-1):
            lo=Q(m-1); hi=Q(b-3)
            for h in {lo+Q(1,10**6),(lo+hi)/2,hi}:
                if h>hi or h<=lo: continue
                n=Q(b)+h; rho=h/Q(b+1); s=(h+2)/Q(b+1)
                z=2*h/(n*(b+1)); C=(n-1)/(2*n)
                assert n>9 and s<1 and rho<s and z<Q(1,b+1)<=Q(1,8)
                inner=n*(n-1)*(b+1)/(2*(n+1)*(h+1)*(h+2))
                assert inner>1 and (2*h+1)*(h+4)>2*(h+1)*(h+2)
                assert C>Q(4,9) and n>=2*h+3
                assert n*(h+2)/((b+1)*n-2*b+2)>s
                cases+=1
    assert Q(343,20736)>Q(1,64)
    assert Q(1,14)+Q(3,2048)<Q(1,8)
    assert Q(68,945)<Q(3,4)**8
    print(f"gap-three strict inner/outer Rouché inequalities: {cases} exact rational cases")

if __name__=="__main__":
    check_small_schur(); check_cubic_margins(); check_gap_three_margin(); check_rational_bounds()
    print("PASS: independent exact disk and gap-three coefficient certificates")
