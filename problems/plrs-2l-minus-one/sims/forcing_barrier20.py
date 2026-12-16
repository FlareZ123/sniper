from math import prod, isqrt
from fractions import Fraction

def prime(n):
    if n<2: return False
    if n%2==0: return n==2
    return all(n%d for d in range(3,isqrt(n)+1,2))
def nextprime(n):
    n+=1
    while not prime(n):n+=1
    return n

def parameters(k):
    p=[5]
    for i in range(k):p.append(nextprime(p[-1]))
    P=prod(p); S=sum(p); A=3**k; s=[3**i for i in range(k+1)]
    ell=A+sum(si*(pi-1) for si,pi in zip(s,p)); v=nextprime(4*S+100); q=A*v; D=v*ell
    # No D<P assumption is needed as long as T remains positive, but use it in the theorem.
    if D>=P:return None
    a=[]
    for i in range(1,k+1):
        c=2 if i<k else 3
        b=0 if i<k else -4
        residue=((D*pow(P//p[i],-1,p[i])-b)*pow(c,-1,p[i]))%p[i]
        a.append(4+(residue-4)%p[i])
    for j in range(6):
        a1=a.copy();a1[0]+=j*p[1]
        K=sum(a1)
        num=sum(2*ai*(P//pi) for ai,pi in zip(a1[:-1],p[1:-1]))+(3*a1[-1]-4)*(P//p[-1])-D
        assert num%(P//p[0])==0
        T5=5*(q-K+2)+num//(P//p[0])
        if T5%6==0:
            a=a1; C=T5//3;break
    else: raise AssertionError('no congruence solution')
    assert C%2==0 and q-1<C<=2*(q-1)
    assert sum(a)<q//4 and min(a)>=4
    assert (sum(a)-2+C)*P-sum(2*ai*(P//pi) for ai,pi in zip(a[:-1],p[1:-1]))-(3*a[-1]-4)*(P//p[-1])-2*C*(P//p[0])==q*P-D
    return p,P,A,s,ell,v,q,D,a,C

def pen(t,p,a,k):
    return sum(ai*(t%pi in [0,pi-1]) for pi,ai in zip(p[1:-1],a[:-1]))+(a[-1] if t%p[-1]==(p[-1]-1)//2 else (a[-1]-2 if t%p[-1] in [0,p[-1]-1] else 0))

def crt_pair(x,m,y,n):return x+m*((y-x)*pow(m,-1,n)%n)
def first_neg(p):
    x=[0];m=1
    for pi in p[1:-1]:
        x=[crt_pair(y,m,z,pi) for y in x for z in [0,pi-1]];m*=pi
    t=min(crt_pair(y,m,(p[-1]-1)//2,p[-1]) for y in x)
    assert t*(t+1)%m==0 and t>0
    return t

def convgeom(R,step,count):
    out=[0]*(len(R)+(count-1)*step)
    for j in range(len(out)):
        out[j]=(R[j] if j<len(R) else 0)+(out[j-step] if j>=step else 0)-(R[j-count*step] if count*step<=j<count*step+len(R) else 0)
    return out

def divgeom(R,p):
    # exact division by 1+w+...+w^(p-1)
    out=[]
    for j in range(len(R)):
        out.append(R[j]-(R[j-1] if j else 0)+(out[j-p] if j>=p else 0))
    assert not any(out[len(R)-p+1:])
    out=out[:len(R)-p+1]
    assert min(out)>=0
    return out

def coeff(R,j):return R[j] if 0<=j<len(R) else 0
def check_polys(p,A,s,a):
    R=[1]*A
    for pi,si in zip(p,s):R=convgeom(R,si,pi)
    assert min(R)>0 and max(R[i]-2*R[i-1] for i in range(1,len(R)))<=0
    Q=[divgeom(R,pi) for pi in p]
    hmax=0
    for t,r in enumerate(R):
        # off-active forcing when c=1
        h0=r-coeff(Q[0],t)-coeff(Q[0],t-p[0]+1)
        assert h0>=0
        h=(sum(a)-2)*r
        for i in range(1,len(p)-1):
            h-=a[i-1]*(coeff(Q[i],t)+coeff(Q[i],t-p[i]+1))
        h-=a[-1]*coeff(Q[-1],t-(p[-1]-1)//2)+(a[-1]-2)*(coeff(Q[-1],t)+coeff(Q[-1],t-p[-1]+1))
        assert h>=0
        hmax=max(hmax,h)
        assert (h==0 and h0==0) if t==0 else True
    return len(R),hmax

if __name__=='__main__':
    for k in range(2,17):
        z=parameters(k)
        if z is None:continue
        p,P,A,s,ell,v,q,D,a,C=z
        t=first_neg(p);L=q*ell;n=q*t+(q-1)//2
        assert pen(0,p,a,k)==sum(a)-2 and pen(t,p,a,k)==sum(a)
        print(k,'L',L,'n',n,'P',P,'q',q,'ell',ell,'K',sum(a),'C',C,'t',t,'n/L',round(n/L,3),flush=True)
        if k<=7:print('forcing',check_polys(p,A,s,a),flush=True)
