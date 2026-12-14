"""Finite cubic fixed-b obstruction using the X < 21 b bound."""
from cone_small_complement73 import *
import sys

def spectral_cubic(X,f,b,k,V):
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;v0=k*(b+1)//(X-4)
    A=Q-X*U;Z=D-U-A;L=G+X*ci+a*c;H=Go+b*c+2*v0*co
    dd=1/L-A;sw=Z-3*ci/L**2;K=c*c/(H*L**2)
    assert dd>0
    if sw<=0:return True
    for bb,aa in [(b,F(a)),(X-b,F(a*(X-b),b))]:
        if (1-F(39,10*X))*dd + (1-F(39*bb,10*X))*K*aa > F(17,40)*sw:return True
    return False

def diagonal_gate(X,b,k,V,primes):
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-4;v0=k*(b+1)//u
    g=G+u*ci+a*c
    for ell in primes:
        z=val(Go,ell);r=min(val(b*c+v0*co,ell),val(co,ell));gam=val(c,ell);v=val(g,ell)
        if z<r and v<min(val(ci,ell),2*gam-z):
            if val(D,ell)<-v or -2*z+min(r,2*gam-v)>val(W,ell):return ell
    return None

def lifted_cubic_gate(X,b,k,V,primes):
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-4;v0=k*(b+1)//u
    Lam=G+(u+1)*ci+a*c
    for ell in primes:
        z=val(Go,ell);r=min(val(b*c+v0*co,ell),val(co,ell));gam=val(c,ell);al=val(ci,ell)
        m0=min(val(U,ell),val(D,ell),val(Q,ell));C=max(al+int(ell==2),val(Lam,ell));j=m0+al-C
        if z<r and 2*gam-z>C and -2*z+min(r,2*gam+j)>val(W,ell):return ell
    return None

def search(b):
    tot=[0]*9;rem=[]
    for X in range(6,21*b):
        f=3;kind='cubic';u=X-4;q=b+1
        if X%2 or b>=X or b*q>=X*u or q==u or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
        tot[0]+=1
        J,allowed,r0,M,ok=prune(kind,X,f,b)
        raw=prod(v+1 for v in setup(kind,X,f,b)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0;tot[1]+=raw;tot[2]+=new
        np,pp=candidates(X,f,b,J,allowed,r0,M) if ok else (0,[]);tot[3]+=np;tot[4]+=len(pp)
        for k in pp:
            V=evals(X,f,b,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
            for ell in primes:
                while den%ell==0:den//=ell
            assert den==1
            if pole_gate(kind,X,f,b,k,V,primes):tot[5]+=1;continue
            if diagonal_gate(X,b,k,V,primes):tot[6]+=1;continue
            if lifted_cubic_gate(X,b,k,V,primes):tot[7]+=1;continue
            if spectral_cubic(X,f,b,k,V):tot[8]+=1;continue
            rem.append((X,f,b,k))
    print('b',b,'counts',tot,'residuals',rem,flush=True)
    return tot,rem
if __name__=='__main__':
    expected={2:([18,35800812,4414898,28,22,21,0,0,1],[]),
              3:([18,109044176,10098624,63,63,60,1,1,1],[]),
              4:([19,558099888,29230264,23,19,19,0,0,0],[])}
    for b in map(int,sys.argv[1:] or [2,3]):
        got=search(b)
        if b in expected:assert got==expected[b],got
