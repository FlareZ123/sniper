"""Exact weighted-sup Schur bound for symmetric half-arc integral operator."""
from math import isqrt
from time import monotonic
S=10**50
Rlo=isqrt(3*S*S);Rhi=Rlo+1
H=268*S//1000; E=S//10**12

def ceil(a,b):return -((-a)//b)
def su(n):
    z=isqrt(n);return z+(z*z<n)
def refl(a,b):
    # q=(1-p sqrt(3))/(sqrt(3)+p), decreasing in p and sqrt(3).
    return (S*(S*S-b*Rhi)//(S*(Rhi+b)),ceil(S*(S*S-a*Rlo),S*(Rlo+a)))
def pp(a,b):return (a,a*a,(S*S+b*b)*su(S*S+b*b))
def qq(c,d):
    return (S*S-Rhi*d+d*d,c*max(0,S*S-Rhi*d),c*c*S*S,d*d*(Rhi-c)**2,(S*S+c*c)*isqrt(S*S+c*c))
def J(P,Q):
    a,a2,p=P;u,v,w,n,d=Q
    B=a2*u+a*v+w
    assert B>0
    return ceil(n*p*S**3,8*d*B*isqrt(B))
def grid(lo,hi):
    a=lo;ls=[a]
    while a<hi:
        a=min(hi,ceil(11*a,10));ls.append(a)
    return ls
def certify():
    g=grid(E,H);u=sorted(set([0,S//10**14,E]+grid(S//10**14,H)))
    ps=[(a,b,pp(a,b),pp(*refl(a,b))) for a,b in zip(g,g[1:])]
    qs=[(qq(c,d),qq(*refl(c,d)),2*(su(d*S)-isqrt(c*S))) for c,d in zip(u,u[1:])]
    worst=0;worstp=None;t0=monotonic()
    for i,(a,b,P,Pr) in enumerate(ps):
        n=0
        for Q,Qr,W in qs:
            n+=(3*(J(P,Q)+J(Pr,Q))+4*(J(P,Qr)+J(Pr,Qr)))*W
        v=ceil(n*su(b*S),3*S*S)
        if v>worst:worst=v;worstp=(a,b)
        if i%50==0:print(i,len(ps),v/S,'worst',worst/S,flush=True)
    print('max',worst/S,'at',tuple(x/S for x in worstp),'seconds',monotonic()-t0,flush=True)
    assert 5*worst <4*S
    print('PASS weighted norm <4/5 for p>=1e-12',flush=True)
if __name__=='__main__':certify()
