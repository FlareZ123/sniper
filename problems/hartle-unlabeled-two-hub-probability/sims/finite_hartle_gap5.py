"""Exact checks for the all-unrooted-nucleus potential and weighted moment bound.
Run with Python 3 and networkx. No randomization; all nonisomorphic trees of
orders 4..14, nucleus <= 6, five rational shifts. This is supplemental testing.
"""
from collections import Counter
from fractions import Fraction as Q
from math import ceil, prod
import networkx as nx


def code(T,v,p=-1):
    return tuple(sorted(code(T,w,v) for w in T[v] if w != p))


def data(T):
    deg=dict(T.degree())
    hubs=[v for v in T if deg[v]>=2]
    L={v:sum(deg[w]==1 for w in T[v]) for v in hubs}
    orb={}
    for v in hubs:
        orb.setdefault(code(T,v),[]).append(v)
    groups=list(orb.values())
    return deg,hubs,L,groups


def potential(d,a,k):
    deg,hubs,L,groups=d
    eps=a/(6*k)
    t=sum(x>0 for x in L.values())
    pos=[g for g in groups if L[g[0]]>0]
    if t==2:
        return 1+2*eps/(1+a), 'two', None
    if len(pos)==2 and sorted(map(len,pos))==[1,t-1]:
        g=next(g for g in pos if len(g)>1)
        singleton=next(g for g in pos if len(g)==1)
        m=L[g[0]]; M=L[singleton[0]]
        return 1+eps/(m+len(hubs)+a), 'repeat', (m,M)
    return Q(1),'low',None


def constants(a,k,p):
    eps=a/(6*k); c0=(1+a)/(1+k+a); F=1+2*eps/(1+a)
    eta=min(a/2,eps*c0/F)
    C=2*(k-1)+max(a-1,0)*k+a*k
    B=max(3*C+3,2*a+eta+1)
    A0=(2*k+B)*max(1,1/a); A=a*k*A0
    C0=max(a*(k-1),B+1-a,1)
    c=ceil(max(C0,1,4*p*k*eps*A0/eta))
    rho=min(Q(1),eta/(4*F*A))
    return eps,F,eta,C,B,A0,A,C0,c,rho


def rise(z,p):
    return prod(z+i for i in range(p))


def check(T,a,k=6,p=3):
    d=data(T); deg,hubs,L,groups=d
    j=len(hubs); n=len(T); D=n-max(deg.values())
    eps,F,eta,C,B,A0,A,C0,c,rho=constants(a,k,p)
    f,kind,mm=potential(d,a,k)
    ell=sum(L[g[0]]>0 for g in groups)
    l=a*ell
    moves=[]
    for group in groups:
        v=group[0]; weight=deg[v]+a-1
        U=T.copy(); U.add_edge(v,n)
        fp=potential(data(U),a,k)[0]
        Dp=n+1-max(dict(U.degree()).values())
        moves.append((weight,fp,Dp-D))
    W=l+sum(w for w,_,_ in moves)
    assert W<=n+B and W*A0>=n+B
    assert l*(n+B)>=2*a*W
    assert l*(n+B)<=A*W
    if kind=='low' or (kind=='repeat' and mm[1] in (mm[0],mm[0]+1)):
        assert l*(n+B)>=3*a*W
    plus=sum(w*max(fp-f,0) for w,fp,_ in moves)
    if kind=='low': assert plus<=j*eps
    else: assert plus==0
    drift=sum(w*(fp-f) for w,fp,_ in moves)-l*f
    assert drift*(n+B)<=-(2*a+eta)*f*W
    qd=sum(w for w,_,inc in moves if inc)
    assert qd*(n+a-1+C0)<=(D+C0)*W
    z=D+k-j+c
    g=rise(z,p)
    same=sum(w*fp*rise(z+inc,p) for w,fp,inc in moves)
    assert same*(n+B)<=W*g*f*(n+B+p-2*a-3*eta/4)
    # The upper bound on the cross-level term allows arbitrary next-level f<=F.
    leaf=0 if j==k else l*rho*F*g
    assert (same+leaf)*(n+B)<=W*g*f*(n+B+p-2*a-eta/2)
    return kind, len(moves)


def main():
    shifts=[Q(1,5),Q(1,2),Q(1),Q(2),Q(5)]
    states=0; transitions=0; classes=Counter()
    for n in range(4,15):
        for T in nx.nonisomorphic_trees(n):
            j=sum(d>=2 for _,d in T.degree())
            if not 3<=j<=6: continue
            for a in shifts:
                kind,num=check(T,a)
                states+=1; transitions+=num; classes[kind]+=1
    print('PASS',states,'tree/shift states;',transitions,'hub transitions;',dict(classes))

if __name__=='__main__': main()
