"""Independent defining-series diagnostic, not interval certification."""
import mpmath as mp

def calc(L,b,x):
    with mp.workdps(int(2.4*L/mp.log(10))+80):
        L=mp.mpf(L); b=mp.mpf(b); x=mp.mpf(x)
        e=mp.exp(-L); a=1+e; T=L+3*mp.log(L); t=T+x
        d=1/(T+b); beta=a+e*d
        terms=[]
        # Use actual Gamma at each term; truncation far beyond the cancellation peak.
        for k in range(int(10*t+100)):
            terms.append((-1)**k*mp.exp(a*k*mp.log(t)-mp.loggamma(a*k+beta)))
        Q=mp.exp(t+(beta-1)*mp.log(t))*mp.fsum(terms)
        model=1-mp.exp(x)*(b+3-x)
        return float(Q),float(model)

if __name__=='__main__':
    for L in (20,50,100,200):
        for b in (-3,-2,-1):
            x=b+2
            q,model=calc(L,b,x)
            print(f'L={L:3} b={b:2} x={x:2} Q={q: .10f} limit={model: .10f}',flush=True)
