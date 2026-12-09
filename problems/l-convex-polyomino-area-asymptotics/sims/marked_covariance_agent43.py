import math
from fractions import Fraction

def geom(c,h,d):
    c=c.copy(); h=h.copy()
    for i in range(d,len(c)):
        h[i]+=h[i-d]+c[i-d]
        c[i]+=c[i-d]
    return c,h

def moments(N,m=0,l=0):
    # b_k(q;x q^l), with first x-derivative at x=1.
    count=[0]*(N+1); height=[0]*(N+1); width=[0]*(N+1); cross=[0]*(N+1)
    qshift=m*l+l
    kmax=(N-qshift)//(m+1)
    if kmax<1:return count,height,width,cross
    def limit(k): return N-qshift-(m+1)*k+1
    def add(k,b,h):
        d=qshift+(m+1)*k
        w=k+l
        for i,(v,z) in enumerate(zip(b,h)):
            j=d+i; H=(m+1)*v+z
            count[j]+=v; height[j]+=H; width[j]+=w*v; cross[j]+=w*H
    b0=[1]+[0]*(limit(1)-1); h0=[0]*len(b0)
    b1,h1=geom(b0,h0,l+1); add(1,b1,h1)
    if kmax<2:return count,height,width,cross
    b2,h2=geom(b1[:limit(2)],h1[:limit(2)],l+1)
    b2=[2*v for v in b2];h2=[2*v for v in h2];b2[0]-=1
    b2,h2=geom(b2,h2,l+2); add(2,b2,h2)
    for k in range(3,kmax+1):
        N1=limit(k)
        c,d=geom(b2[:N1],h2[:N1],l+k-1)
        e,f=geom(b1[:N1],h1[:N1],l+k-2)
        c=[2*x-y for x,y in zip(c,e)];d=[2*x-y for x,y in zip(d,f)]
        b3,h3=geom(c,d,l+k)
        add(k,b3,h3)
        b1,h1,b2,h2=b2,h2,b3,h3
    return count,height,width,cross

def main():
    gamma=13*math.pi**2/24
    egamma=0.5772156649015328606065
    for m,l in [(0,0),(1,0),(1,1),(2,1)]:
        C,H,W,HW=moments(2500,m,l)
        if m==l:
            assert H==W
        if (m,l)==(0,0):assert C[1:11]==[1,2,6,15,35,76,156,310,590,1098]
        print('m,l=',m,l)
        for n in (100,400,900,1600,2500):
            t=math.sqrt(gamma/n); L=math.log(1/t)
            cv=float(Fraction(HW[n]*C[n]-H[n]*W[n],C[n]**2))
            psi=lambda k:sum(1/j for j in range(1,k+1))-egamma
            pred=(1-(2*L+2+math.log(2)-2*psi(l))*(2*L+2+math.log(2)-2*psi(m))/(2*gamma))/t
            lead=-2*L**2/(gamma*t)
            print(n, 'cov=%.8f'%cv, 'first-order=%.8f'%pred, 'leading=%.8f'%lead, 'scaled-diff=%.6f'%(t*(cv-pred)))
if __name__=='__main__':main()
