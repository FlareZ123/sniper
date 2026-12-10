from fractions import Fraction as F
from math import comb, lcm
from functools import reduce


def numerator(n, a, P):
    vals = [P(F(k)) for k in range(n+1)]
    A = []
    w = F(1)
    for k in range(n+1):
        A.append(w * vals[0])
        vals = [y-x for x,y in zip(vals, vals[1:])]
        w *= (a+k)/(k+1)
    S = [sum(A[k] * (-1)**(j-k) * comb(n-k,j-k) for k in range(j+1)) for j in range(n+1)]
    den = reduce(lcm, (x.denominator for x in S), 1)
    return [int(x*den) for x in S]


def scaled_eval(a, p, q):
    v = a[-1]; qp=q
    for c in reversed(a[:-1]):
        v=-p*v+c*qp; qp*=q
    return v


def sign_grid(S, s, t, lo=-150, hi=500):
    while S[-1] == 0: S=S[:-1]
    want=(-1)**s; pts=[]
    for e in range(lo, hi+1):
        for u in range(32,64):
            v=F(u,32)*F(2)**e
            if scaled_eval(S,v.numerator,v.denominator)*want>0:
                pts.append(v); want=-want
                if len(pts)==len(S)-s: break
        if len(pts)==len(S)-s: break
    assert len(pts)==len(S)-s, (len(S)-s,len(pts),s,t)
    assert all(x<y for x,y in zip(pts,pts[1:]))
    assert all(scaled_eval(S,v.numerator,v.denominator)*(-1)**(j+s)>0 for j,v in enumerate(pts))
    return len(pts)


def check(a,m,L,endpoint=False):
    if endpoint:
        P=lambda x:x**m*(x-1)**2*(x+a)**2*(x-L)**2
        n=m+6; s,t=2,1
    else:
        P=lambda x:x**m*(x-L)**2
        n=m+2; s,t=1,0
    S=numerator(n,a,P)
    assert all(v==0 for v in S[:s]) and S[s]>0
    assert all(v==0 for v in S[n-t+1:]) and S[n-t]>0
    z=sign_grid(S,s,t)
    print(f'a={a} m={m} L={L} n={n} zeros_at_0={s} degree={n-t} alternating_samples={z} PASS',flush=True)


if __name__=='__main__':
    for a in map(F,['1/5','1/2','1','3/2','7/3','5']):
        check(a,80,F(5,2))
    for a in map(F,['1/2','3/2','7/3']):
        check(a,100,F(7,2),True)
