#!/usr/bin/env python3
"""Exact certificates for continuous rank-lag MLR phase boundaries.
Uses the pinned spectral_rank_lag87.py integer ring and d-recurrence.
"""
from spectral_rank_lag87 import *


def cert(f,box,strict=False):
    if box=='derivative': num,den=x*(1+x*y),1+2*x
    elif box=='narrow': num,den=x*(1+2*x)*y,1+3*x+x*x
    else: raise ValueError(box)
    g=subst_homog(f,y,num,den)
    assert g and g.degree(z)==0
    lows=[min(mon[i] for mon in g) for i in range(3)]
    g=R.from_dict({tuple(mon[i]-lows[i] for i in range(3)):c for mon,c in g.items()})
    ds=tuple(g.degree(v) for v in (x,y,z))
    for i,d in enumerate(ds):
        out=defaultdict(int)
        for mon,c in g.items():
            v=mon[i]; mult=c*(2**(d-v) if i==0 else 1)
            for k in range(v,d+1):
                mm=list(mon);mm[i]=k
                out[tuple(mm)]+=mult*comb(d-v,k-v)
        g=R.from_dict({m:c for m,c in out.items() if c})
    assert g and all(c>0 for c in g.values())
    if strict: assert g.get(ds,0)>0 # all parameters in narrow box are positive
    return ds,len(g)


def laurent(nmax):
    L=[{0:R.one},{-1:y,0:1-y,1:y}]
    for n in range(2,nmax+1):
        p,h=L[-1],L[-2]
        L.append({k:(1-y)*p.get(k,R.zero)+y*x**(n-1)*(p.get(k-1,R.zero)+p.get(k+1,R.zero))+y*(1-x**(n-1))*(1+y*x**(n-2))*h.get(k,R.zero) for k in range(-n,n+1)})
    return L


def identities(L):
    # beta_2 root quadratic; remainder of F_4/a modulo it.
    p=(1+x)*(1+x*x);b0=x*(1+x)
    f=((1-y)*L[4][1]-y*L[4][0]).exquo(y)
    aa=[R.zero,R.one];bb=[R.one,R.zero]
    for j in range(2,f.degree(y)+1):
        aa.append(bb[-1]-p*aa[-1]);bb.append(b0*aa[-2])
    rem=sum(c*x**i*(aa[j]*y+bb[j]) for (i,j,k),c in f.items())
    T=p*(2+3*x+x*x-x**6);S=x*(2+3*x+4*x*x+2*x**3-x**6-x**7)
    assert rem==x*x*(1+x+x*x)*(S-T*y)
    assert S*S+p*S*T-b0*T*T==-x**3*(x**8-x**6-x**5-x**4+x**3-x*x-x+2)
    assert ((1-y)*L[3][1]-y*L[3][0])==y*(1-y)*(b0-p*y-y*y)
    # Narrow envelope a=V=Nv/Dv: lower bound on limit's negative correction.
    Nv=x*(1+2*x);Dv=1+3*x+x*x
    v=Nv*Nv*Dv*(1-x**3)-(x*Dv-Nv)*((1-x*x)*(1-x**3)*Dv*Dv+Nv*Nv*x)
    assert v==x**4*(1+5*x+9*x*x+7*x**3-3*x**4-13*x**5-16*x**6-7*x**7-x**8)
    # Exact derivative tail sum, using telescoping 16(n^2+5n+8)/2^n.
    for n in range(1,40):
        assert Fraction(16*((n-1)**2+5*(n-1)+8),2**(n-1))-Fraction(16*(n*n+5*n+8),2**n)==Fraction(16*n*(n+1),2**n)
    assert Fraction(16*(14**2+5*14+8),2**14)==Fraction(137,512)
    assert Fraction(1,2)-Fraction(137,512)-Fraction(1,2048)==Fraction(475,2048)


def high_field_series():
    cutoff=12
    def trunc(f): return R.from_dict({m:c for m,c in f.items() if m[0]<cutoff})
    ap=x-x*x+2*x**3-6*x**4+19*x**5-64*x**6+224*x**7-808*x**8+2985*x**9-11239*x**10+42973*x**11
    W=[]
    for k in (0,1):
        w=R.one
        for h in (1,2):
            term=trunc(ap**(2*h)*x**(k*h+h*(h-1)))
            for i in range(1,h+1):
                for j in (i,i+k):
                    term=trunc(term*sum(x**r for r in range(0,cutoff,j)))
            w+=term
        W.append(w)
    assert not trunc((1-ap)*W[1]-(1-x)*W[0])


if __name__=='__main__':
    L=laurent(14);K=1+y;total=ns=0
    def check(name,p,box,strict=False):
        global total,ns
        ds,n=cert(p,box,strict);print(name,ds,n,flush=True);total+=n;ns+=1
    for n in range(2,15):
        K*=1+y*x**(n-1)
        f=(1-y)*L[n][1]-y*L[n][0]
        check(f'derivative-{n}',-2*(f.diff(y)*K-f*K.diff(y))-x*K*K,'derivative')
    # Narrow-box central adjacent monotonicity at ranks >=4.
    z0=x**10
    H=P0*(P1+C1)*(1-delta-z0)+C*P1*(1-z0)
    N=(P0*b+C*(1-z0))*(P1+C1)
    Z0=delta*N+b*H
    ss={'M<=Q':x*H-N,'r9>=M':D[9]*H-N*(1-x**9)*D[8],
        'r10>=M':D[10]*H-N*(1-x**10)*D[9],
        'F9(M)>=M':H*(delta*Z0+b*(1-z0)*N)-N*(1-x*z0)*Z0,
        'A-atM':N*(1-z0-delta)-b*H}
    for s in range(2,9):
        v=df[s]-df[s+1]
        ss[f'd-{s}']=rpoly(v)
        ss[f'G-{s}']=rpoly(v+cf*(sigf*df[s]-xf*df[s-1]))
    ss['edge-odd']=rpoly(df[1]-df[2]+cf*(sigf*df[1]-xf**4)-cf*xf**9)
    for name,p in ss.items(): check(name,p,'narrow')
    for n in range(5,10):
        check(f'central-{n-1}',L[n][1]*L[n-1][0]-L[n][0]*L[n-1][1],'narrow',True)
    identities(L);high_field_series()
    print('certificates, positive nonzero coefficients:',ns,total)
    print('exact root comparison, envelope, derivative budget and Taylor identities: PASS')
