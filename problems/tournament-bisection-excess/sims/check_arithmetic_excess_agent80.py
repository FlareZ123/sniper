from math import log
from itertools import product

def score(n,s,t,l):
    k=(n-1)//2;a=2*s+1;b=n-a
    assert n==(2*s+1)*(2*t+1)+2*l
    v=[s+t]*a+[k+s]*(b-abs(l))+[k+s+(1 if l>0 else -1)]*abs(l)
    assert len(v)==n and sum(v)==n*k
    v.sort();z=0
    for j,x in enumerate(v,1):
        z+=x;assert z>=j*(j-1)//2
    d=10**100
    for r in range(max(0,k-b),min(k,a)+1):
        for e in range(max(0,k-r-(b-abs(l))),min(abs(l),k-r)+1):
            z=r*(s+t-k)+(k-r)*s+(e if l>0 else -e)
            d=min(d,abs(z))
    assert k-2*d<=s+t+abs(l)

def moments(M,eta_num,eta_den):
    L=M*eta_num//eta_den;D=int(M**(2/3));h=int(M**(1/3+0.12))
    lo=(M*M-4*D*D-1)//2-h
    hi=((M+L)**2-D*D-1)//2+h+2
    delta=[0]*(hi-lo+2);P=0
    for m in range(M,M+L+1):
        for d in range(D+(D%2==m%2),2*D+1,2):
            z=(m*m-d*d-1)//2;delta[z-h-lo]+=1;delta[z+h-lo+1]-=1;P+=1
    x=s1=s2=supp=0
    for a in delta:
        x+=a;s1+=x;s2+=x*x;supp+=bool(x)
    assert s1==(2*h+1)*P
    assert supp*s2>=s1*s1
    ratio=s2/((2*h+1)**2*D**2/4*log(1+L/M))
    return M,L,D,h,round(supp/(hi-lo+1),6),round(ratio,6)

if __name__=='__main__':
    cnt=0
    for s,t in product(range(1,21),repeat=2):
        for l in range(-(s*t)//2,(s*t)//2+1):
            n=(2*s+1)*(2*t+1)+2*l;score(n,s,t,l);cnt+=1
    print('PASS score sequences',cnt,flush=True)
    for M in (500,1000,2000,4000):
        print('moment diagnostic',moments(M,1,10),flush=True)
