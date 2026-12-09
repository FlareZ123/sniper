"""Finite diagnostics of the sharp ordered-rank correction; no proof premise."""
from math import exp, expm1, log, factorial
from random import Random


def params(r,x):
    E=[sum(x**k/factorial(k) for k in range(j+1)) for j in range(r+1)]
    return [0.]+[(1+x)*E[j-1]/E[j] for j in range(1,r+1)],log(E[-1])


def correction(r,q,m,S2,M,Jtot,Kw,Jpre):
    z=Kw/M;alpha=S2/m;avg=Jtot/M
    H=(r-1)*z*(1-z)/2 + (r-1)/(2*(r+1))*(Jpre/M-avg*z)
    B=r*(r-alpha)/(2*(r+1))
    return -q*z-q*alpha/(2*(r+1))+q/M*B*z+q*q/M*H


def residual(c,h,r,a,q):
    pref=[0.];jpre=[0.];tok=[0];sq=0
    for j in c:
        pref.append(pref[-1]+a[j]);jpre.append(jpre[-1]+j*a[j])
        tok.append(tok[-1]+j);sq+=j*j
    M=pref[-1];m=tok[-1];J=jpre[-1]
    R=correction(r,q,m,sq,M,J,pref[h],jpre[h])
    total=0.;tail=0.
    for i,j in enumerate(c):
        A=int(i>=h);mm=m+r*A-1;ss=sq+1-2*j+r*r*A
        MM=M+a[j-1]-a[j]+A*a[r];JJ=J+(j-1)*a[j-1]-j*a[j]+A*r*a[r]
        Rp=correction(r,q,mm,ss,MM,JJ,pref[i]+a[j-1],jpre[i]+(j-1)*a[j-1])
        v=a[j]*exp(q*(A-1)+Rp-R)/(-expm1(-q));total+=v
        l=(tok[i]-tok[h])/m+1-A
        if l>1/8:tail+=v
    return total-M/q,tail/total,M/q


def main():
    rng=Random(20261203);count=0;worst=0.;minv=1e10;maxv=-1e10
    for r in range(2,9):
        for x in [1e8,1e16,1e32]:
            a,q=params(r,x)
            for k in range(16):
                j=rng.randrange(1,r+1);N=max(20,int(q*max(30,r*8)/j))
                c=tuple([j]*N) if k%3==0 else tuple(rng.randrange(1,r+1) for _ in range(N))
                h=(rng.choice([0,1,N-2,N-1]) if k%2==0 else rng.randrange(N))
                val,tail,ratio=residual(c,h,r,a,q)
                count+=1;worst=max(worst,abs(val-r/(r+1)));minv=min(minv,val);maxv=max(maxv,val)
                assert abs(val-r/(r+1))<2,(r,x,N,h,val)
    print(count,'sharp-generator samples PASS; range',minv,maxv,'max deviation',worst)


if __name__=='__main__':main()
