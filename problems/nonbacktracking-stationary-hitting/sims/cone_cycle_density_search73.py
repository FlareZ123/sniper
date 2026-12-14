"""Extend exact cycle search with two-sided density gate and bitsets."""
import cone_small_complement73 as sm
from cone_small_complement73 import *
from cone_bitdiv73 import candidates_fast
from cone_primecert73 import factorcert
sm.factors=factorcert

def fejer_gate(X,b,k,V):
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;v0=k*(b+1)//(X-3);A=Q-X*U;Z=D-U-A;L=G+X*ci+a*c;H=Go+b*c+2*v0*co
    B=Z*L*L/2-ci
    if B<=0:return True
    for m,aa in [(b,F(a)),(X-b,F(a*(X-b),b))]:
        for K in range(m,X):
            lhs=c*c*aa*(K+1-m)/(2*H);rhs=F(K,2)*L*(A*L-1)+B*F(1936*K*(K+1)*(K+2),49*12*X*X)
            if lhs>rhs:return True
    return False

def run(lo=31,hi=70):
    tot=[0]*9;rem=[]
    for X in range(lo,hi+1):
        f=2;u=X-3;kind='private';left=[]
        for b in range(2,X):
            q=b+1
            if 10*X>=61*min(b,X-b) or b*q>=X*u or q==u or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
            tot[0]+=1;J,allowed,r0,M,ok=prune(kind,X,f,b)
            raw=prod(v+1 for v in setup(kind,X,f,b)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0;tot[1]+=raw;tot[2]+=new
            np,pp=candidates_fast(X,f,b,J,allowed,r0,M,feasible,polyval) if ok else (0,[]);tot[3]+=np;tot[4]+=len(pp)
            for k in pp:
                V=evals(X,f,b,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
                for ell in primes:
                    while den%ell==0:den//=ell
                assert den==1
                if pole_gate(kind,X,f,b,k,V,primes):tot[5]+=1;continue
                if simultaneous_gate(X,b,k,V,primes):tot[6]+=1;continue
                if real_gate(X,b,k,V):tot[7]+=1;continue
                if fejer_gate(X,b,k,V):tot[8]+=1;continue
                rem.append((X,f,b,k));left.append((b,k))
        print(X,tot,'left',left,flush=True)
    print('TOTAL',tot,'residuals',rem,flush=True)
    expected={(31,35):[71,682696080,43532448,37,30,30,0,0,0],
              (36,45):[176,3555970968,160445952,54,52,51,1,0,0],
              (46,53):[175,6115614576,248579696,41,38,37,0,1,0],
              (54,55):[51,1746532896,82179312,18,17,17,0,0,0],
              (56,60):[133,11657448168,456178992,28,26,26,0,0,0],
              (31,60):[606,23758262688,990916400,178,163,161,1,1,0],
              (61,65):[140,15314006464,463150512,16,16,16,0,0,0],
              (66,70):[155,17302350640,551157216,34,31,31,0,0,0],
              (31,70):[901,56374619792,2005224128,228,210,208,1,1,0]}
    if (lo,hi) in expected:assert tot==expected[lo,hi] and not rem,(tot,rem)
    return tot,rem
if __name__=='__main__':
    import sys;run(*map(int,sys.argv[1:]))
