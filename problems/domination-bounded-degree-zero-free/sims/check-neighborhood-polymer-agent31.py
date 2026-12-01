"""Finite exact checks for centered-neighborhood polymers (Agent 31).
Tests identities and BFS counting bound, not a proof of the zero-free theorem.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random

def neighborhoods(n, mask):
    N=[1<<i for i in range(n)]
    for i,(u,v) in enumerate(combinations(range(n),2)):
        if (mask>>i)&1:
            N[u]|=1<<v; N[v]|=1<<u
    return N

def bits(mask):
    while mask:
        a=mask&-mask; yield a.bit_length()-1; mask-=a

def unions(N):
    U=[0]*(1<<len(N))
    for s in range(1,len(U)):
        b=s&-s; U[s]=U[s-b]|N[b.bit_length()-1]
    return U

def connected(s, N2):
    reached=s&-s; pending=reached
    while pending:
        b=pending&-pending; pending-=b
        new=N2[b.bit_length()-1]&s&~reached
        reached|=new; pending|=new
    return reached==s

def explore(s,v,N):
    seen=1<<v; queue=[v]
    for u in queue:
        new=N[u]&~seen
        if not (s>>u)&1: new&=s
        seen|=new; queue.extend(bits(new))
    return seen

def verify(N):
    n=len(N); full=(1<<n)-1; U=unions(N)
    N2=[U[b] for b in N]; d=max(x.bit_count()-1 for x in N)
    q=Q(1,10*(d+1)); C=q; B=q*(1+q)**d
    assert C+B<1
    w=[q**k for k in range(n+1)]; z=[Q(0)]*(1<<n); local=[Q(0)]*n
    cnt=0; weights={}
    for s in range(1,1<<n):
        if not connected(s,N2): continue
        support=U[s]; cnt+=1; wgt=w[support.bit_count()]
        for v in bits(support):
            assert explore(s,v,N)==support
            local[v]+=wgt
        weights[support]=weights.get(support,Q(0))+(-1)**s.bit_count()*wgt
    assert all(x<=C+B for x in local)
    z[0]=Q(1)
    for W in range(1,1<<n):
        b=W&-W; t=z[W-b]
        for A,val in weights.items():
            if A&b and A&W==A: t+=val*z[W^A]
        z[W]=t
    ie=sum((-1)**s.bit_count()*w[U[s].bit_count()] for s in range(1<<n))
    direct=sum(q**(n-s.bit_count())*(1-q)**s.bit_count() for s in range(1<<n) if U[s]==full)
    assert z[full]==ie==direct
    return cnt, sum(x.bit_count() for s,x in enumerate(U) if s and connected(s,N2))

def main():
    r=Random(3112026); total=polymers=checks=0
    for n in range(1,10):
        m=n*(n-1)//2
        masks=range(1<<m) if n<=5 else [r.getrandbits(m) for _ in range(100)]
        for mask in masks:
            a,b=verify(neighborhoods(n,mask)); total+=1; polymers+=a; checks+=b
    print(f'{total} graphs; {polymers} connected center sets; {checks} rooted exploration checks')
if __name__=='__main__': main()
