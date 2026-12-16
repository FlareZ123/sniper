#!/usr/bin/env python3
"""Exact compressed shadow flow and rank-six mixed-pack curvature certificates."""
from collections import deque
from fractions import Fraction as F
from math import comb
from functools import lru_cache
import sys

D=48

def chains(caps):
    B=[1]+[0]*D
    for cap in caps:
        B=[sum(B[max(0,j-cap):j+1]) for j in range(D+1)]
    return B

class Dinic:
    def __init__(self,n): self.g=[[] for _ in range(n)]
    def edge(self,u,v,c):
        a=[v,c,len(self.g[v])]; b=[u,0,len(self.g[u])]
        self.g[u].append(a); self.g[v].append(b)
    def run(self,s,t):
        n=len(self.g); total=0
        while True:
            level=[-1]*n;level[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v,c,_ in self.g[u]:
                    if c and level[v]<0: level[v]=level[u]+1;q.append(v)
            if level[t]<0:return total,level
            pos=[0]*n
            def send(u,f):
                if u==t:return f
                while pos[u]<len(self.g[u]):
                    e=self.g[u][pos[u]];v,c,r=e
                    if c and level[v]==level[u]+1:
                        got=send(v,min(f,c))
                        if got:
                            e[1]-=got; self.g[v][r][1]+=got;return got
                    pos[u]+=1
                return 0
            while True:
                v=send(s,10**40)
                if not v:break
                total+=v

def flow_caps(A, caps, D=D):
    """A is a downset in N^a truncated at total degree D; chains supply other coords."""
    A=set(A); dim=len(next(iter(A))); B=chains(caps)
    assert dim+len(caps)==6 and (0,)*dim in A
    assert all(sum(u)<=D and all(x>=0 for x in u) for u in A)
    pred={u:[u[:i]+(u[i]-1,)+u[i+1:] for i in range(dim) if u[i]] for u in A}
    assert all(v in A for us in pred.values() for v in us)
    A=sorted(A);R=[F(6)];stats=[0,0,0,0]
    for j in range(1,D+1):
        L=[(u,B[j-sum(u)]) for u in A if 0<=j-sum(u)<=D and B[j-sum(u)]]
        M=[(u,B[j-1-sum(u)]) for u in A if 0<=j-1-sum(u)<=D and B[j-1-sum(u)]]
        if not L:
            R.extend([F(0)]*(D-j+1));break
        assert M
        n=len(L)+len(M)+2;t=n-1
        ii={u:i+1+len(L) for i,(u,c) in enumerate(M)}
        adj=[[(ii[v]) for v in [u]+pred[u] if v in ii] for u,c in L]
        ltot=sum(c for u,c in L);mtot=sum(c for u,c in M)
        q=F(ltot,mtot)
        while True:
            a,b=q.numerator,q.denominator;full=b*ltot
            net=Dinic(n)
            for i,(_,c) in enumerate(L,1):
                net.edge(0,i,b*c)
                for v in adj[i-1]:net.edge(i,v,full+1)
            for u,c in M:net.edge(ii[u],t,a*c)
            val,cut=net.run(0,t);stats[0]+=1
            if val==full:break
            sl=sum(c for i,(_,c) in enumerate(L,1) if cut[i]>=0)
            sm=sum(c for u,c in M if cut[ii[u]]>=0)
            assert sm>0 and b*sl>a*sm
            nq=F(sl,sm);assert nq>q;q=nq;stats[1]+=1
        assert q<=F(j+5,j)
        stats[2]=max(stats[2],len(L)+len(M));stats[3]=max(stats[3],full)
        R.append(min(q,R[-1]))
    assert len(R)==D+1
    return R,stats

def mixed(a,b,extra=()):
    return [(x,y) for x in range(a+1) for y in range(D-x+1)
            if not (x>=1 and y>=b) and not any(x>=u and y>=v for u,v in extra)]

def check(R,d,p,depth_limit=55):
    """Four-corner exact outward rational proof; returns nodes/cache/depth or raises."""
    if p>6*R[2]: return (0,0,0)
    n=d-1
    while n>2 and not R[n]:n-=1
    Q=min(F(p,6),R[3]) if n>=3 else F(0)
    ends=sorted({F(0),Q}|{r for r in R[3:n+1] if 0<r<Q})
    if len(ends)==1:ends*=2
    W=1<<65;T=1<<24
    @lru_cache(None)
    def moments(z,q):
        zl,zh=z.numerator,z.denominator
        a=b=W;dl=dh=W;ml=mh=kh=0
        for j in range(1,n+1):
            r=F(6) if j==1 else F(p,6) if j==2 else min(q,R[j])
            u,v=r.numerator*zl,r.denominator*zh
            a=a*u//v;b=(b*u+v-1)//v
            dl+=a;dh+=b;ml+=j*a;mh+=j*b;kh+=j*(j+1)*b
        return T*ml//dh,(T*mh+dl-1)//dl,(T*kh+dl-1)//dl
    nodes=md=0
    def prove(a,b,u,v,dep):
        nonlocal nodes,md
        nodes+=1;md=max(md,dep)
        corn=[moments(z,q) for z in (a,b) for q in (u,v)]
        lo=min(x[0] for x in corn);hi=max(x[1] for x in corn);t=(lo+hi)//2
        upper=max(T*x[2]-2*t*x[0]+t*t for x in corn)
        r=a.denominator-a.numerator
        if (upper-d*T*T)*r*r<T*T*a.denominator**2:return
        if dep>=depth_limit:raise RuntimeError(('uncertified',d,p,a,b,u,v,dep))
        # Endpoint means only choose a split; exact inequality decides acceptance.
        zspread=max(corn[2+i][1]-corn[i][0] for i in (0,1))
        qspread=max(corn[2*i+1][1]-corn[2*i][0] for i in (0,1))
        if (zspread>=qspread and a<b) or u==v:
            m=(a+b)/2;prove(a,m,u,v,dep+1);prove(m,b,u,v,dep+1)
        else:
            m=(u+v)/2;prove(a,b,u,m,dep+1);prove(a,b,m,v,dep+1)
    for u,v in zip(ends,ends[1:]):prove(F(0),F(23,24),u,v,0)
    return nodes,moments.cache_info().currsize,md

def family(a,b,caps,ps,dlo=4,dhi=49):
    R,s=flow_caps(mixed(a,b),caps)
    print('flow',a,b,caps,s,flush=True)
    print('ratios',','.join(str(r) for r in R),flush=True)
    nodes=cache=md=passed=0
    for d in range(dlo,dhi+1):
        for p in ps:
            n,c,h=check(R,d,p)
            nodes+=n;cache+=c;md=max(md,h);passed+=1
        print('d',d,'cumulative',passed,nodes,cache,md,flush=True)
    print('PASS',a,b,caps,list(ps),dlo,dhi,passed,nodes,cache,md,flush=True)

if __name__=='__main__':
    a,b,*caps=map(int,sys.argv[1:7]);pmin,pmax=map(int,sys.argv[7:9]);dlo,dhi=map(int,sys.argv[9:11]) if len(sys.argv)>9 else (4,49)
    family(a,b,caps,range(pmin,pmax+1),dlo,dhi)
