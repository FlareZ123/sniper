"""Numerical diagnostics only; not a substitute for the analytic proof."""
import math

def calc(n,k=6,mode='constant',lam=1.5):
    R = [1.0 if mode=='constant' else (0.25,1.0,0.75,0.0,0.5)[j%5] for j in range(n)]
    A=sum(R)
    F=[0.0]+[1.0]*k
    beta=I=L=s=0.0
    for j,r in enumerate(R):
        if r==0: continue
        b=lam/A if mode=='constant' else lam*(1 if (j//max(1,n//3))%2==0 else -0.75)/A
        I+=math.exp(beta)*r*(math.expm1(b*r)/(b*r) if b*r else 1)
        beta+=b*r
        L+=r*r/(1+s); s+=r
        F=[0.0]+[(1+r*b)*F[h]-r*(1+b)*F[h]**2/2+r*(1-b)*sum((F[i]-F[i-1])*F[h-i] for i in range(1,h))/2 for h in range(1,k+1)]
    c=[0.0]
    for h in range(1,k+1): c.append(1+math.sqrt(1+sum((c[i]-c[i-1])*c[h-i] for i in range(1,h))))
    pred=[ci*math.exp(beta)*(1/I-L/I**2) for ci in c]
    err=A*A*max(abs(f-g) for f,g in zip(F,pred))
    err1=A*A*max(abs(f-ci*math.exp(beta)/I) for f,ci in zip(F,c))
    return A, L, err1,err

if __name__=='__main__':
    print('mode lambda A L max(A^2 first-order error) max(A^2 two-term error)')
    for mode in ('constant','varying'):
        for lam in (-1.5,0.,1.5):
            for n in (1000,10000,100000):
                A,L,e1,e2=calc(n,mode=mode,lam=lam)
                print(f'{mode:8} {lam:5.1f} {A:9.1f} {L:8.4f} {e1:12.5f} {e2:12.5f}')
