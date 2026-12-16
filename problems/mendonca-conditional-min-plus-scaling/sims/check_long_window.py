"""High-precision diagnostics, not a proof. Uses literal truncated CDF recursion."""
import mpmath as mp
mp.mp.dps = 140

def run(b, lam, lazy, initial):
    beta=abs(b); s=mp.mpf(0); prod=mp.mpf(1); L=mp.mpf(0)
    a=(1+b)/2; d=(1-b)/2; k=4
    F=[mp.mpf(0)]+[mp.mpf(1)]*k
    F[1]=initial
    c=[mp.mpf(0),mp.mpf(2)]
    for i in range(2,k+1):
        c.append(1+mp.sqrt(1+(1-b)/(1+b)*sum((c[l]-c[l-1])*c[i-l] for l in range(1,i))))
    steps=0
    while beta*s<lam:
        R=mp.mpf([1,0.5,0.25,0.75][steps%4] if lazy else 1)
        R=min(R, lam/beta-s)
        if s<=1/beta: L+=R**2/(1+s)
        prod*=1-beta*R
        F=[mp.mpf(0)]+[(1+b*R)*F[i]-a*R*F[i]**2+d*R*sum((F[l]-F[l-1])*F[i-l] for l in range(1,i)) for i in range(1,k+1)]
        steps+=1; s+=R
    if b<0:
        lead=[c[i]*prod*beta/(1-prod) for i in range(1,k+1)]
        second=[-c[i]*prod*beta**2*L/(1-prod)**2 for i in range(1,k+1)]
    else:
        lead=[c[i]*beta/((1+beta)*(1-prod)) for i in range(1,k+1)]
        second=[-c[i]*beta**2*prod*L/((1+beta)*(1-prod)**2) for i in range(1,k+1)]
    err=max(abs(F[i]-lead[i-1]-second[i-1])/(beta**2*prod) for i in range(1,k+1))
    return steps, mp.nstr(prod,5), mp.nstr(L,6), mp.nstr(err,6)

if __name__=='__main__':
    for beta in ('0.05','0.01','0.003'):
        for sign in (-1,1):
            for lam in (1,20,100):
                for lazy in (False,True):
                    # exact rational decimal inputs and high precision preserve tiny transients
                    print(beta,sign,lam,lazy,*run(sign*mp.mpf(beta),mp.mpf(lam),lazy,mp.mpf('0.7')),flush=True)
