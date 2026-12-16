#!/usr/bin/env python3
"""Exact planar recurrence: oriented additive block signatures + Burnside."""
from functools import lru_cache
from math import log,exp,prod
from heapq import heappush,heapreplace
from planar_entropy_agent81 import L,C,node,trees,size,parse,choose2

# A template is (flag, ordered child roles). Flag 1 permits an external
# attachment. For reflection matching, flag 2 means two exchanged children,
# represented by one identity subtree template.
def sig(slot,*children):return (slot,tuple(children))
def arm(l,tail):
    assert l>=1
    for _ in range(l-1):tail=sig(1,tail)
    return tail
def endpoint(l):return arm(l,sig(1))
def junction(l,m):return sig(0,*(endpoint(x) for x in (l,m) if x))

@lru_cache(None)
def templates(budget):
    out=[]
    for S in range(1,(budget-4)//3+1):
        for a in range(S):
            for x in range(1,S-a+1):
                for t in range(S-a-x+1):
                    rem=S-a-x-t
                    for c in range(rem//2+1):
                        d=rem-c
                        ac=arm(a+c+1,junction(t,d))
                        ad=arm(a+d+1,junction(t,c))
                        bc=endpoint(x+c);bd=endpoint(x+d)
                        near=arm(x,sig(0,ac,ad))
                        far=arm(a+t+1,sig(0,bc,bd))
                        I=sig(0,near,far)
                        F=None
                        if c==d:
                            assert ac==ad and bc==bd
                            F=sig(0,arm(x,sig(2,ac)),arm(a+t+1,sig(2,bc)))
                        out.append((I,F,(a,x,t,c,d)))
    return tuple(out)

@lru_cache(maxsize=400000)
def match(P,T):
    flag,children=P;k=len(children)
    if flag==2:
        return match(children[0],T[0]) if len(T)==2 and T[0]==T[1] else 0
    diff=len(T)-k
    if diff<0 or diff>flag:return 0
    if k==0:
        return profile(T[0])[0] if diff else 1
    if k==1:
        if diff==0:return match(children[0],T[0])
        u,v=T
        ans=match(children[0],u)*profile(v)[0]
        if u!=v:ans+=match(children[0],v)*profile(u)[0]
        return ans
    assert k==2 and diff==0
    u,v=T;U,V=children
    ans=match(U,u)*match(V,v)
    if u!=v:ans+=match(U,v)*match(V,u)
    return ans

@lru_cache(None)
def profile(t):
    if not t:return 1,(1,)
    if len(t)==1:
        a,b=profile(t[0]);return a,(a,)+b
    u,v=t;a,b=profile(u);c,e=profile(v);same=u==v
    A=choose2(a)+sum(map(choose2,b)) if same else a*c+sum(x*y for x,y in zip(b,e))
    B=(0,)+tuple(c*(b[d] if d<len(b) else 0)+(0 if same else a*(e[d] if d<len(e) else 0)) for d in range(max(len(b),len(e))))
    for I,F,params in templates(size(t)):
        x=match(I,t)
        if F is None:A+=x
        else:
            y=match(F,t);assert (x+y)%2==0;A+=(x+y)//2
    return A,B

def main():
    import sys,time,json
    N=int(sys.argv[1]) if len(sys.argv)>1 else 18
    start=time.monotonic();best={};globalbest=None
    for n in range(1,N+1):
        ma=0;mt=None
        for t in trees(n):
            a,b=profile(t)
            if a>ma:ma,mt=a,t
            for d,x in enumerate(b):
                val=a+x;entry=(log(val)/(n+1),val,n,t,a,x)
                heap=best.setdefault(d,[])
                if len(heap)<12:heappush(heap,entry)
                elif entry>heap[0]:heapreplace(heap,entry)
        if globalbest is None or log(ma)/(n+1)>globalbest[0]:globalbest=(log(ma)/(n+1),n,ma,mt)
        print(n,len(trees(n)),'max',ma,'exp',round(exp(log(ma)/(n+1)),10),'global',globalbest[:3], 'blocks',len(templates(n)), 'elapsed',round(time.monotonic()-start,3),'cache',match.cache_info(),flush=True)
        with open(sys.argv[2] if len(sys.argv)>2 else 'planar-profile-results.json','w') as f:json.dump({'n':n,'best':best,'global':globalbest},f)
    for d,bs in best.items():
        if len(bs)<3:continue
        bs=sorted(bs,reverse=True)[:3]
        P=prod(x[1] for x in bs);M=sum(x[2]+1 for x in bs)
        print('d',d,'P',P,'M',M,'base',exp(log(P)/M),'seeds',[(x[2],x[4],x[5],x[3]) for x in bs])
if __name__=='__main__':main()
