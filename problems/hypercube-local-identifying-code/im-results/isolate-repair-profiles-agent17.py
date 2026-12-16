"""Exact integer necessary-profile census for the isolate-repair theorem."""
from functools import lru_cache
from math import isqrt

def T(s):
    return (isqrt(8*s+1)-1)//2

@lru_cache(None)
def f(s):
    if s<=1:return 0
    return max(f(u)+f(s-u)+min(u,s-u) for u in range(1,s))

@lru_cache(None)
def B(s,alpha):
    if s==0:return 0
    if alpha==1:return 2 if s==4 else 1
    opts=[]
    for t in range(s//3+1):
        z=s-3*t
        if T(z)>alpha:continue
        for p in range(z//2+1):
            if z-2*p+T(p)<=alpha:
                opts.append(t+z-p)
    c=max(opts,default=0)
    if alpha==2:
        for r in range(5,T(s)+1):
            c=min(c,1+B(s-r,alpha))
    return c

@lru_cache(None)
def repairs(n,s,Omax):
    if s==0:return ((0,0,0),)
    delta=2*Omax-n*s
    if delta<0:return ()
    diff=n*s-4*f(s)
    if diff>0 and delta==0:return ()
    J0=1
    if diff>delta:J0=2+(diff+delta-1)//delta
    if J0>min(n,s):return ()
    ans=set()
    for m in range(s//2+1):
        Emax=min(s*(s-1)//2,m*(2*m-1)+2*m*(s-2*m))
        if n*s-2*Emax>Omax:continue
        for alpha in range(max(1,s-2*m,2 if s>n else 1),s-m+1):
            E0=(s*s-alpha*s+2*alpha-1)//(2*alpha)
            if E0>Emax:continue
            excess=4*E0-n*s
            if excess>0 and delta==0:continue
            J=max(J0,(excess+delta-1)//delta if delta and excess>0 else 1)
            if J>min(n,s):continue
            c=min(s-m,B(s,alpha))
            if J>=2:c=min(c,1+B(s-J,alpha))
            ans.add((m,alpha,c))
    return tuple(sorted(ans))

def O(n,s):
    return max((n*s+1)//2,n*s-s*(s-1))

def profiles(n,k,K):
    N=2**(n-1);D3=(3*n-2)*k-6*N;out=[]
    for i in range(k+1):
        for t in range((k-i)//3+1):
            l=k-i-3*t
            if 2*D3<8*l+(3*n-10)*i:continue
            for ip in range(i+1):
                iq=i-ip
                for a in range((k+1)//2,k-iq+1):
                    b=k-a
                    if a<ip:continue
                    ap=a-ip;bp=b-iq
                    if ap<t or bp<t:continue
                    if a+iq-(ip>0)<K or b+ip-(iq>0)<K:continue
                    P=(n-2)*bp+2*t+ip+n*iq-N
                    Q=(n-2)*ap+2*t+iq+n*ip-N
                    op,oq=O(n,iq),O(n,ip)
                    if P<op or Q<oq or 3*(op+oq)+4*l-5*i>D3:continue
                    combos=[]
                    for mp,rp,cp in repairs(n,ip,Q):
                        for mq,rq,cq in repairs(n,iq,P):
                            if a+cq-rp>=K and b+cp-rq>=K:
                                combos.append((mp,mq,rp,rq,cp,cq))
                    if combos:out.append((i,t,l,ip,iq,a,b,P,Q,op,oq,combos))
    return out

if __name__=='__main__':
    for k in range(116,120):
        rows=profiles(10,k,62)
        print('Q10',k,'profiles',len(rows),'repair tuples',sum(len(r[-1]) for r in rows))
        if k<=118:assert not rows
        else:
            for row in rows:print(row)
