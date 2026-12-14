"""Optimized fixed-b cubic replay, with symmetry-lifted cap and twin motif."""
from cone_small_complement73 import *
from cone_cubic_crossdensity_search73 import spectral_cubic,diagonal_gate,lifted_cubic_gate
from cone_bitdiv73 import candidates_fast
import sys

def twin_motif_gate(X,b,k,V,primes):
    if X<=6:return None
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-4;v0=k*(b+1)//u
    Lam=G+(u+1)*ci+a*c;L=Lam+3*ci;H=Go+b*c+2*v0*co
    A=Q-X*U;Z=D-U-A;dd=1/L-A;sw=Z-3*ci/L**2;K=c*c/(H*L**2)
    lower=(1-F(50,9*X))*dd + max(F(0),(1-F(50*b,9*X))*K*a,(1-F(50*(X-b),9*X))*K*F(a*(X-b),b))
    if not lower>sw/9:return None
    for ell in primes:
        z=val(Go,ell);r=min(val(b*c+v0*co,ell),val(co,ell));gam=val(c,ell);al=val(ci,ell);m0=min(val(U,ell),val(D,ell),val(Q,ell))
        if z<r and min(val(Lam,ell),2*gam-z)>al and -2*z+min(r,2*gam+m0)>val(W,ell):return ell
    return None

def search(b,lo=6,hi=None):
    tot=[0]*10;rem=[]
    for X in range(lo,21*b if hi is None else min(hi+1,21*b)):
        f=3;kind='cubic_lift';u=X-4;q=b+1
        if X%2 or b>=X or b*q>=X*u or q==u or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
        tot[0]+=1
        J,allowed,r0,M,ok=prune(kind,X,f,b)
        raw=prod(v+1 for v in setup(kind,X,f,b)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0;tot[1]+=raw;tot[2]+=new
        np,pp=candidates_fast(X,f,b,J,allowed,r0,M,feasible,polyval) if ok else (0,[]);tot[3]+=np;tot[4]+=len(pp)
        for k in pp:
            V=evals(X,f,b,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
            for ell in primes:
                while den%ell==0:den//=ell
            assert den==1
            if pole_gate('cubic',X,f,b,k,V,primes):tot[5]+=1;continue
            if diagonal_gate(X,b,k,V,primes):tot[6]+=1;continue
            if lifted_cubic_gate(X,b,k,V,primes):tot[7]+=1;continue
            if spectral_cubic(X,f,b,k,V):tot[8]+=1;continue
            if twin_motif_gate(X,b,k,V,primes):tot[9]+=1;continue
            rem.append((X,f,b,k))
        print(X,'divisors',raw,new,'candidates',np,len(pp),flush=True)
    print('b',b,'counts',tot,'residuals',rem,flush=True)
    return tot,rem
if __name__=='__main__':
    args=list(map(int,sys.argv[1:] or [5]))
    got=search(*args)
    expected={5:([38,5709914980,462206472,45,45,43,0,0,1,1],[]),
              6:([38,21313046496,821009424,31,21,19,0,0,1,1],[]),
              7:([58,26954151008,1995041996,50,50,47,0,0,1,1],[(24,3,7,260)]),
              8:([19,985230464,29400240,11,11,9,0,0,0,1],[(16,3,8,44)])}
    if len(args)==1 and args[0] in expected:assert got==expected[args[0]],got
