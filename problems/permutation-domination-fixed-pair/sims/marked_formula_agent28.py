"""Independent falling-factorial / ordered-cut formula for marked domination."""
from functools import lru_cache
from math import factorial as fac, comb
import subprocess, sys

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def plus(a,b):
    c=a+[0]*max(0,len(b)-len(a))
    for j,x in enumerate(b): c[j]+=x
    return c

def gap_poly(a):
    return [(-1)**r*fac(a)//fac(a-r) for r in range(a+1)]

@lru_cache(None)
def marked(n,S,orientation=0):
    """orientation=+1 increasing or -1 decreasing marked order, only k=2."""
    k=len(S); assert 0<k<=n and tuple(sorted(set(S)))==S
    a=[y-x-1 for x,y in zip((0,)+S,S+(n+1,))]
    p=list(map(gap_poly,a));
    if orientation:
        assert k==2 and orientation in (1,-1)
        q=mul(p[0],p[2]); q=mul(q,p[1]) if orientation==1 else q
    else:
        B=[[1]]
        for j in range(1,k+1):
            c=[0]
            for i,b in enumerate(B):c=plus(c,[fac(j-i)*x for x in b])
            if j<k:c=mul(c,[0]+p[j][1:])
            B.append(c)
        q=mul(mul(p[0],B[-1]),p[-1])
    return sum(c*(fac(n)//fac(k+r)) for r,c in enumerate(q))

@lru_cache(None)
def no_universal(n):
    return fac(n)-sum(no_universal(w-1)*fac(n-w) for w in range(1,n+1))

@lru_cache(None)
def marked_no_universal(n,S):
    u,v=S[0],S[-1]
    ans=no_universal(n)
    for l in range(u):
        al=1 if l==0 else -no_universal(l-1)
        for h in range(v+1,n+2):
            be=1 if h==n+1 else -no_universal(n-h)
            m=h-l-1; T=tuple(x-l for x in S)
            ans-=al*be*(fac(m)-marked(m,T))
    return ans

@lru_cache(None)
def pair_no_universal(n,u,v,orientation):
    ans=marked(n,(u,v),orientation)
    for w in range(1,u):
        ans-=no_universal(w-1)*marked(n-w,(u-w,v-w),orientation)
    if orientation==-1:
        ans-=sum(no_universal(w-1)*fac(n-w) for w in range(u,v+1))
    for w in range(v+1,n+1):
        ans-=pair_no_universal(w-1,u,v,orientation)*fac(n-w)
    return ans

def disconnected_pair(n,u,v):
    return fac(u-1)*fac(n-v)*sum(fac(h)*fac(v-u-1-h) for h in range(v-u))

@lru_cache(None)
def universal_poly(n):
    p=[fac(n)]
    for w in range(1,n+1):
        p=plus(p,mul([-1,1],[x*fac(n-w) for x in universal_poly(w-1)]))
    return p

@lru_cache(None)
def marked_universal_poly(n,S):
    u,v=S[0],S[-1]
    ans=universal_poly(n)[:]
    for l in range(u):
        al=[1] if l==0 else mul([-1,1],universal_poly(l-1))
        for h in range(v+1,n+2):
            be=[1] if h==n+1 else mul([-1,1],universal_poly(n-h))
            m=h-l-1; T=tuple(x-l for x in S)
            ans=plus(ans,[-x*(fac(m)-marked(m,T)) for x in mul(al,be)])
    return ans

@lru_cache(None)
def connected_marked(n,S):
    if n==0 or not S:return 0
    return marked(n,S)-sum(connected_marked(j,tuple(x for x in S if x<=j))*marked(n-j,tuple(x-j for x in S if x>j)) for j in range(S[0],S[-1]))

@lru_cache(None)
def component_poly(n,S):
    if n==0:return [1]
    if not S:return [0]
    ans=[0,connected_marked(n,S)]
    for j in range(S[0],S[-1]):
        c=connected_marked(j,tuple(x for x in S if x<=j))
        q=component_poly(n-j,tuple(x-j for x in S if x>j))
        ans=plus(ans,[0]+[c*x for x in q])
    return ans+[0]*max(0,n+1-len(ans))

if __name__=='__main__':
    program=sys.argv[1] if len(sys.argv)>1 else './marked_count'
    N=int(sys.argv[2]) if len(sys.argv)>2 else 9
    p=subprocess.Popen([program,str(N)],stdout=subprocess.PIPE,text=True)
    checks=0;pair_checks=0
    for line in p.stdout:
        n,s,d,a,c,inc,dec,*extra=map(int,line.split())
        w=extra[:n+1]; co=extra[n+1:]
        S=tuple(j+1 for j in range(n) if (s>>j)&1)
        assert d==marked(n,S),(n,S,d,marked(n,S))
        assert a==marked_no_universal(n,S),(n,S,a,marked_no_universal(n,S))
        assert w==marked_universal_poly(n,S),(n,S,w,marked_universal_poly(n,S))
        assert co==component_poly(n,S),(n,S,co,component_poly(n,S))
        assert c==connected_marked(n,S)-(d-a)
        checks+=5
        if len(S)==2:
            u,v=S
            assert inc==pair_no_universal(n,u,v,1)
            assert dec==pair_no_universal(n,u,v,-1)
            assert a==inc+dec and c==a-disconnected_pair(n,u,v)
            assert marked(n,S)==marked(n,S,1)+marked(n,S,-1)
            pair_checks+=5
    assert p.wait()==0
    print('PASS',checks,'all-marked-set counts,',pair_checks,'orientation/connectivity checks')
