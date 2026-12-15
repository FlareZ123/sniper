#!/usr/bin/env python3
"""Independent exact rational critical brackets for crossover comparisons.
Uses positive plane coefficient bound f_n,t_n<=6^(n-1) and the A7 E(2/5)<=1/5 majorant.
"""
from fractions import Fraction as F

CENTERS={
7:("0.23869886150210673","0.5542719364988813"),
8:("0.2386888036187228","0.5542139524094911"),
9:("0.23868640026642324","0.5542000425033323"),
10:("0.23868582639751706","0.5541967164285087"),
11:("0.23868568940603616","0.554195922068797"),
}
BOUNDS={8:F(23216,10000),9:F(232179,100000),10:F(23218463,10000000)}
Q=2**100
def lo(x):return F((x*Q).__floor__(),Q)
def hi(x):return F((x*Q).__ceil__(),Q)
def expbox(x):
    assert 0<=x<=1
    z=F(1);ss=z
    for k in range(1,33):z*=x/k;ss+=z
    z*=x/33
    return lo(ss),hi(ss+z/(1-x/34))

def counts(N,m):
    t=[0]*(N+1);f=[1]+[0]*N;bt=[0]*(N+1);t[1]=1
    H=[[0]*(N+1) for i in range(m+1)];H[0][0]=1
    for n in range(1,N+1):
        for k in range(n,N+1,n):bt[k]+=n*t[n]
        f[n],r=divmod(sum(bt[j]*f[n-j] for j in range(1,n+1)),n);assert r==0
        for k in range(1,min(m,n)+1):
            H[k][n],r=divmod(sum(f[d]*H[k-j][n-j*d] for j in range(1,k+1) for d in range(1,n//j+1)),k);assert r==0
        if n<N:t[n+1]=sum(H[k][n] for k in range(min(m,n)+1))
    return t,f

def certify(s):
    m=s-1;N=72;t,f=counts(N,m)
    B=[F(sum(d*t[d] for d in range(1,n) if n%d==0),n) for n in range(1,N+1)]
    def E(x):
        val=sum(B[n-1]*x**n for n in range(1,N+1))
        return lo(val),hi(val+F(1,5)*(x/F(2,5))**(N+1))
    def forest(z):
        val=sum(f[n]*z**n for n in range(N+1))
        return lo(val),hi(val+(6*z)**(N+1)/(6*(1-6*z)))
    def evalp(x,y):
        e=E(x);S=(expbox(y+e[0])[0],expbox(y+e[1])[1])
        inp=[None,S]+[forest(x**j) for j in range(2,m+1)]
        out=[]
        for k in (0,1):
            h=[F(1)]
            for j in range(1,m+1):
                val=sum(inp[i][k]*h[j-i] for i in range(1,j+1))/j
                h.append((lo if k==0 else hi)(val))
            out.append((x*h[m],x*S[k]*h[m-1]))
        return out
    r0,y0=map(F,CENTERS[m]);re=F(1,10**10);ye=F(1,10**8)
    rl,rh=r0-re,r0+re;yl,yh=y0-ye,y0+ye
    assert evalp(rl,y0)[1][0]<y0
    a,b=evalp(rh,y0)
    assert a[0]-y0>ye*max(abs(a[1]-1),abs(b[1]-1))
    assert evalp(rh,yl)[1][1]<1
    assert evalp(rl,yh)[0][1]>1
    qlo=rl*expbox(yl+E(rl)[0])[0]
    assert qlo*BOUNDS[s]>1
    print("SCALED_OLD_UPPER_PASS",s,str(BOUNDS[s]),"upper display",float(1/qlo),flush=True)

if __name__=="__main__":
    import sys
    for s in map(int,sys.argv[1:]):certify(s)
