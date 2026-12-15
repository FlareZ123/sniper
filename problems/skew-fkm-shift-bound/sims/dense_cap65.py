"""Exact integer certificates for the dense overlap cap-four obstruction."""
from fractions import Fraction as F
from math import comb, factorial as fac

def rising(a,n):
    z=1
    for j in range(n): z*=a+j
    return z

def hook_eval(p,q,d):
    return sum((-1)**h*comb(d,h)*rising(d+1,q-h)*rising(p+q+2-h,h)
               for h in range(min(d,q)+1))

def coeff_bounds(n=1376):
    # C(w)=2F1(-5/2,-1/2;3/2;w); B=(1-w)^(-9/2) C.
    # Exact l1 bound: sum_{j>=1}|C_j| = 35*pi/64 - 3/4 < 31/32.
    scale=10**40
    cf=F(1);ef=F(1);C=[scale];E=[scale]
    for k in range(1,n+1):
        cf*=F((2*k-7)*(2*k-3),2*k*(2*k+1))
        ef*=F(2*k-11,2*k)
        C.append(cf*scale//1);E.append(ef*scale//1)
    D=[scale]
    for k in range(1,n+1):
        D.append(-sum(C[j]*D[k-j] for j in range(1,k+1))//scale)
    eps=F(n,scale)
    # ||C^-1||_1 <32.  ||C_hat^-1||_1 <= 1/(1/32-eps).
    # Residual ||C_hat D_hat-1||_1 <= eps; hence ||D_hat||_1 <33.
    assert (1+eps)/(F(1,32)-eps)<33
    # ||C D_hat-1||_1 <= eps+33 eps, so ||D_hat-C^-1||_1 <1088 eps.
    # ||E_exact||_1<32, ||E_hat-E_exact||_1<=eps, giving final error <35000 eps.
    err=35000*eps
    H=[sum(E[j]*D[k-j] for j in range(k+1)) for k in range(n+1)]
    bound=err*scale**2
    for k in range(2,n,2):assert H[k]>bound, (k,H[k],bound)
    assert H[n]<-bound
    return n,F(H[n],scale**2),err

if __name__=='__main__':
    count=0
    for q in range(1,24):
        for p in range(q,q+12):
            for d in range(q+1):
                assert hook_eval(p,q,d)==(-1)**d*fac(q)*comb(p,d)
                count+=1
    n,val,err=coeff_bounds()
    print('PASS:',count,'hook node identities')
    print('Dense cap-four first negative even row count:',n)
    print('Coefficient interval:',val-err,val+err)
