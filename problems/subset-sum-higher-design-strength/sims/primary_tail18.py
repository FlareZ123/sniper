"""Finite invariant-factor tail for zero-target unique-involution classification."""
from math import comb
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from collections import Counter

def H(K,l):
    n=K//l
    return n*(K+1)-l*n*(n+1)//2

def logp(k,p):
    L=0
    while p**(L+1)<=k:L+=1
    return L

def vp(z,p):
    assert z>0
    n=0
    while z%p==0:z//=p;n+=1
    return n

def F(m,p,d,k,eps,v):
    M=m//d;j=k//2;a=k//d;b=j//d;h=p**v;P=p*h
    X=k+1;R=X-d*a;C=lambda n,l:(n%l)*(l-n%l)
    Z=(M-1)*((2*M-1)*((p-1)*R*R+p*C(X,h)-C(X,P))-2*a*(p-1)*d*R)-(p-1)*d*d*a*(M-a)
    L=(p-1)*(j*(M-1)-d*M*b)+(j%P-p*(j%h))*(M-1)
    val=Q((-1)**a*comb(2*M-1,a)*Z,(M-1)*(2*M-1))+Q(2*eps*(-1)**b*comb(M-1,b)*L,M-1)
    return val/(2*P)

def contrast(part,p,k,eps,f=1):
    m=p**sum(part);E=max(part)
    return sum(p**sum(min(i,f+v) for i in part)*(F(m,p,p**(f+v),k,eps,v)-(F(m,p,p**(f+v+1),k,eps,v) if f+v<E else 0)) for v in range(E-f+1))

def run():
    counts=Counter(); hits=[];maxrank=0;maxS=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        lim=100*p if p<=13 else p*p
        pc=Counter()
        for k in range(p+1,lim,2):
            L=logp(k,p);j=k//2
            for E in range(2,L+2):
                q=p**E;h=q//p
                if k<h:continue
                for eps in [-1,1]:
                    C=H(k,h)-H(k,q)+eps*(j//h-j//q)
                    assert C>0
                    Rmax=L+vp(C,p)
                    maxrank=max(maxrank,Rmax)
                    for rank in range(2,Rmax+1):
                        # Group type is a sorted tuple of exponents.
                        for pre in combinations_with_replacement(range(1,E+1),rank-1):
                            part=pre+(E,)
                            if q>k and pre[0]<E:continue # nonhomocyclic lower band already classified
                            S=sum(part);m=p**S
                            if k>=m-1:continue # ignore middle and invalid sizes
                            maxS=max(maxS,S);pc['tested']+=1
                            if contrast(part,p,k,eps)==0:
                                hits.append((p,part,k,eps))
                                print('HIT',hits[-1],flush=True)
        counts.update(pc);print(p,dict(pc), 'cumulative',dict(counts),flush=True)
    print('maxrank',maxrank,'maxS',maxS,'hits',hits,flush=True)
    assert not hits and counts['tested']==64192 and maxrank==10 and maxS==48
if __name__=='__main__':run()
