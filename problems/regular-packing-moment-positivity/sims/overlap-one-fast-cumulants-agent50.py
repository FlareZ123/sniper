"""Overlap-one fast exact recurrence and cumulant/normalization diagnostics."""
from itertools import accumulate
from math import comb, factorial
from fractions import Fraction as F

def moments(a,b,c,N):
    row=[1]
    out=[1]
    for j in range(1,N):
        n=j*b+1
        g=[row[k]*comb(j*(a+c)+k+a,a) for k in range(len(row))]+[0]*b
        for _ in range(c):
            g=list(accumulate(g))
        row=[v*comb(n-1-k+b,b) for k,v in enumerate(g)]
        out.append(sum(row))
    return out

def slow(a,b,c,N):
    d=a+b+c
    row=[1]; out=[1]
    for j in range(1,N):
        new=[0]*(j*b+1)
        for h,v in enumerate(row):
            t=h+b
            for hp in range(t+1):
                new[hp]+=v*comb(j*d-t+a,a)*comb(t-hp+c-1,c-1)*comb(hp+b,b)
        row=new; out.append(sum(row))
    return out

def cumulants(x):
    k=[0]
    for n in range(1,len(x)):
        k.append(x[n]-sum(comb(n-1,j-1)*k[j]*x[n-j] for j in range(1,n)))
    return k

def ldl(x,n,shift):
    L=[[F(0)]*n for _ in range(n)]; D=[]
    for i in range(n):
        for j in range(i):
            L[i][j]=(x[i+j+shift]-sum(L[i][h]*L[j][h]*D[h] for h in range(j)))/D[j]
        D.append(F(x[2*i+shift])-sum(L[i][h]**2*D[h] for h in range(i)))
        if D[i]<=0:return (i+1,False)
    return (n,True)

def compact(a,b,c,N):
    import mpmath as mp
    mp.mp.dps=max(160,N+100)
    d=a+b+c
    R=mp.beta(1+mp.mpf(a)/c,1+mp.mpf(b)/c)**c
    A=moments(a,b,c,N+1)
    factor=mp.mpf(factorial(d+1))/factorial(c+1)
    factprod=mp.mpf(factorial(a)*factorial(b))/R
    q=[mp.mpf(v)*factorial(c*(r+1)+1)/factorial(d*(r+1)+1)*factor*factprod**r
       for r,v in enumerate(A)]
    for mode in (0,1):
        t=q[:] if mode==0 else [mp.log(q[i]/q[i+1]) for i in range(N)]
        smallest=mp.inf
        for k in range(len(t)):
            m=min(t); smallest=min(smallest,m)
            if m<0:
                print("FAIL (numerical)",(a,b,c),mode,k,t.index(m),mp.nstr(m,30))
                break
            t=[u-v for u,v in zip(t,t[1:])]
        else:
            print("PASS (numerical)",(a,b,c),mode,N,"min",mp.nstr(smallest,12))

if __name__=="__main__":
    for a in range(4):
        for b in range(4):
            for c in range(1,5):
                assert moments(a,b,c,10)==slow(a,b,c,10)
    print("64 exact recurrence comparisons pass")
    for v in [(1,1,1),(1,1,2),(1,1,3),(1,2,3),(2,2,3),(3,3,3),(1,1,10),(1,10,3)]:
        k=cumulants(moments(*v,31))[1:]
        assert ldl(k,15,0)[1] and ldl(k,14,1)[1]
        print(v,"exact shifted cumulant LDL pass",k[:4])
    for v in [(1,1,3),(1,1,4),(1,2,3),(2,2,3),(3,3,3),(1,10,3),(1,1,10)]:
        compact(*v,500)
