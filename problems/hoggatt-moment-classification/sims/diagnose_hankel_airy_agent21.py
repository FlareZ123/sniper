import math, time, sys
import mpmath as mp
import numpy as np
from scipy.linalg.lapack import dpbtrf

mp.mp.dps=38

def row_logs(d,N,a=1,b=3):
    # log binomial(n+d-1,d), and its cumulative sum
    lc=[mp.mpf('-inf'),mp.mpf(0)];lf=[mp.mpf(0),mp.mpf(0)]
    for n in range(1,N):
        c=lc[-1]+mp.log(n+d)-mp.log(n)
        lc.append(c);lf.append(lf[-1]+c)
    arr=[]
    for n in range(a,N+1,b):
        p=n//2;q=n-p
        mult=mp.mpf(1 if p==q else 2)
        s=mult; term=mp.mpf(1)
        for k in range(p,0,-1):
            term*=mp.exp(lc[k]-lc[n-k+1]);s+=2*term
            if term<mp.mpf('1e-33'):break
        arr.append(lf[n]-lf[p]-lf[q]+mp.log(s))
    return arr

def first_fail(d, m, W=80, a=1,b=3):
    logs=row_logs(d,a+2*b*(m-1),a,b)
    W=min(W,m-1);ab=np.zeros((W+1,m));ab[0,:]=1
    for v in range(1,W+1):
        for i in range(m-v):
            ab[v,i]=float(mp.exp(logs[2*i+v]-(logs[2*i]+logs[2*i+2*v])/2))
    _,info=dpbtrf(ab,lower=1,overwrite_ab=1)
    return info

if __name__=='__main__':
    b=3;t=mp.findroot(lambda x:2*b*b*mp.log(mp.cosh(x/2))-x,(mp.mpf('.3'),mp.mpf('.5')));alpha=2/mp.expm1(t);L=float(alpha/(2*b));s=float(-mp.airyaizero(1)*(alpha*(alpha+2)/(2*b*(b*b*mp.tanh(t/2)-1)))**(mp.mpf(1)/3))
    print('prediction',L,s,flush=True)
    for d in map(int,sys.argv[1:] or [50,100,200,500,1000,2000,5000,10000,20000]):
        m=math.ceil(L*d+(s+10)*d**(1/3)+30);st=time.time();info=first_fail(d,m)
        print(d,m,info,(info-L*d)/d**(1/3) if info else None,'seconds',round(time.time()-st,2),flush=True)
