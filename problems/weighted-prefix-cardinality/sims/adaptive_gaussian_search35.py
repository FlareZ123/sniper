import numpy as np
from scipy.fft import rfft, irfft, rfft2, irfft2
from scipy.special import ndtr
import argparse, time
N=2048; dx=.05; x=(np.arange(N)-N//2)*dx
g=ndtr(x+dx/2)-ndtr(x-dx/2); g/=g.sum()
Gh=rfft(np.fft.ifftshift(g));
M={0:1,1:1,3:1,5:1,7:2,8:1,9:1,10:1,11:1,12:2,13:2,14:2}

def convg(a): return np.fft.fftshift(irfft(rfft(np.fft.ifftshift(a))*Gh,n=N))
def make_policy(rows):
    D=len(rows); A=np.zeros((D+1,N));B=A.copy();R=np.zeros(N);R[N//2]=1
    for t,(lo,hi,o) in enumerate(rows,1):
        Q=convg(R);Q=np.maximum(Q,0)
        if t==D: hi=lo
        low=x<=lo; high=x>hi;mid=~(low|high)
        if o==0:A[t]=Q*low;B[t]=Q*high
        elif o==1:B[t]=Q*low;A[t]=Q*high
        elif o==2:A[t]=Q*(low|high)
        elif o==3:B[t]=Q*(low|high)
        R=Q*mid
    return A,B

def demands(A,B,marker=26):
    D=len(A)-1;T=max(15*D,marker*D); L=1<<(T+1).bit_length()
    a=np.zeros((L,N));b=a.copy();a[:D+1]=np.fft.ifftshift(A,axes=1);b[:D+1]=np.fft.ifftshift(B,axes=1)
    fa=rfft2(a);fb=rfft2(b)
    h=np.zeros_like(fa);p=np.ones_like(fa)
    for i in range(15):
        if i in M:h+=M[i]*p
        p*=fa
    h*=fb
    if marker: h+=fa**marker
    P=np.fft.fftshift(irfft2(h,s=(L,N)),axes=1)[:T+1]
    P=np.maximum(P,0)
    return P

def evaluate(A,B,marker=26):
    P=demands(A,B,marker);R=np.zeros(N);R[N//2]=1
    best=(-1,None,None,None); worststock=(-1,None,None,None)
    stock=R.copy()
    for t in range(1,len(P)):
        V=np.maximum(convg(R),0);pt=P[t];mass=pt.sum();vt=V.sum()
        dt=np.cumsum((pt-V)[::-1]);idx=dt.argmax();value=dt[idx]
        if value>best[0]:best=(value,t,x[-idx-1],dt[idx]/max(1e-16,np.cumsum(pt[::-1])[idx]))
        stock=convg(stock)-pt
        dt2=-np.cumsum(stock[::-1]);ii=dt2.argmax()
        if dt2[ii]>worststock[0]:worststock=(dt2[ii],t,x[-ii-1],stock.min())
        if mass>=vt:R=np.zeros(N)
        else:
            cs=np.cumsum(V); idx=np.searchsorted(cs,mass)
            R=V.copy();R[:idx]=0;R[idx]=cs[idx]-mass
    return best,worststock,A.sum(),B.sum()

def random_policy(rng,D):
    rows=[]
    for t in range(1,D+1):
        c=rng.uniform(-2.5,2.5)*t**.5;w=rng.uniform(.1,2.5)*t**.5
        o=int(rng.integers(0,4)) if t<D else int(rng.integers(0,2))
        rows.append((c-w,c+w,o) if t<D else (c,c,o))
    return rows

def main():
 p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=200);p.add_argument('--seed',type=int,default=35);p.add_argument('--maxD',type=int,default=5);p.add_argument('--marker',type=int,default=26);a=p.parse_args(); rng=np.random.default_rng(a.seed)
 best=0;ws=0; start=time.time()
 for it in range(a.trials):
    D=int(rng.integers(2,a.maxD+1));rows=random_policy(rng,D);A,B=make_policy(rows);b,w,pa,pb=evaluate(A,B,a.marker)
    if b[0]>best+1e-10:
      best=b[0];print('BEST',it,b,w,pa,pb,rows,flush=True)
    if w[0]>ws+1e-10:
      ws=w[0];print('STOCK',it,b,w,pa,pb,rows,flush=True)
    if it%100==0:print('at',it,'elapsed',time.time()-start,'best',best,'stock',ws,flush=True)
 print('done',time.time()-start,best,ws)
if __name__=='__main__':main()
