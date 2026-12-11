# Exact finite certificate for the universal terminalized resistance bound.
from fractions import Fraction as F
from itertools import product,combinations_with_replacement
from collections import Counter
import networkx as nx
import sympy as S

TARGET=F(2,11)
def rho(d):return F(1,2)-F(1,d)
def emax(k):return max(0,3*k//2-2)
def surplus(k):return TARGET*(k+1)-F(1,4)-F(9,100)*k-F(emax(k),25)
def partitions(n,lo=1):
    if n==0:yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):yield (k,)+p

def opt(base,caps,steps,f):
    d=[base]*len(caps)
    for _ in range(steps):
        ids=[i for i in range(len(d)) if d[i]<caps[i]]
        if not ids:break
        i=min(ids,key=lambda i:d[i]);d[i]+=1
    return sum((f(a) for a in d),F(0))
def relax(parts,x):
    k=sum(parts);j=len(parts)-1;c=j+1;E=sum(emax(a) for a in parts)
    caps=[1+a+x for a in parts for _ in range(a)]
    ans=F(-1)
    for A in range((2 if k+2*c<=4 else 1)*x+1):
        for U in range(min(j*x,2*x-A)+1):
            X=min(k*x,6*x-2*(A+U))
            v=opt(3,[3+x]*2,A,lambda d:F(3,2)*rho(d))+opt(4,[4+x]*j,U,rho)+opt(2,caps,2*E+X,lambda d:rho(d)/2)
            ans=max(ans,v)
    return ans

def residuals():
    ans={}
    for x in range(6):
        bad=[]
        term=2*max(F(a,2*(3+a))-F(a,20) for a in range(x+1))
        margin=TARGET-F(1,4)+(TARGET-F(14,100))*x-term
        for k in range(1,12):
            for parts in partitions(k):
                if sum(map(surplus,parts))+margin>=0:continue
                if relax(parts,x)>TARGET*(k+len(parts)+1+x):bad.append(parts)
        if bad:ans[x]=bad
    return ans

def setup(parts,as_):
    c=len(parts);n=c+1+sum(parts);s,t=0,c
    P=[];Q=[];excl=[];idx=c+1;cross=[]
    for i,(k,a) in enumerate(zip(parts,as_)):
        A=list(range(idx,idx+a));B=list(range(idx+a,idx+k));idx+=k
        P.append([i]+A+[i+1]);Q.append([i]+B+[i+1]);excl.extend(A+B);cross.extend(product(A,B))
    edges={tuple(sorted(e)) for p in P+Q for e in zip(p,p[1:])}
    ways=[]
    for flip in product([0,1],repeat=c):
        p=[s];q=[s]
        for i,z in enumerate(flip):
            p+=(Q[i] if z else P[i])[1:];q+=(P[i] if z else Q[i])[1:]
        ways.append((p,q))
    allowed=[]
    for mask in range(1<<n):
        V=[i for i in range(n) if mask>>i&1]
        if all(all(not (I:=[j for j,v in enumerate(p) if v in V]) or I[-1]-I[0]<=2 for p in paths) for paths in ways):allowed.append(tuple(V))
    return n,s,t,edges,cross,allowed,excl

def upper_resistance(n,edges,d,s,t):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for u,v in edges if d[u]==d[v]==2)
    cc={u:i for i,V in enumerate(nx.connected_components(g)) for u in V};h=max(cc.values())+1
    if cc[s]==cc[t]:return F(0)
    aux=nx.Graph();aux.add_nodes_from(range(h));aux.add_edges_from((cc[u],cc[v]) for u,v in edges)
    keep=sorted(nx.node_connected_component(aux,cc[s]));ix={u:i for i,u in enumerate(keep)};h=len(keep)
    L=S.zeros(h);rho_=[rho(v) for v in d]
    for u,v in edges:
        a,b=cc[u],cc[v]
        if a==b or a not in ix:continue
        a,b=ix[a],ix[b];r=rho_[u]+rho_[v];w=S.Rational(r.denominator,r.numerator)
        L[a,a]+=w;L[b,b]+=w;L[a,b]-=w;L[b,a]-=w
    z=S.zeros(h,1);z[ix[cc[s]]]=1;z[ix[cc[t]]]=-1
    R=(z.T*(L+S.ones(h)/h).inv()*z)[0];return F(int(R.p),int(R.q))

def check(parts,x,stats):
    for as_ in product(*(range(k//2+1) for k in parts)):
        n0,s,t,base,cross,allowed,excl=setup(parts,as_);n=n0+x
        for E in product([0,1],repeat=len(cross)):
            core=base|{tuple(sorted(e)) for e,z in zip(cross,E) if z};d0=[0]*n
            d0[s]+=1;d0[t]+=1
            for u,v in core:d0[u]+=1;d0[v]+=1
            for patterns in combinations_with_replacement(allowed,x):
                d=d0.copy();ext=[]
                for j,V in enumerate(patterns):
                    for u in V:d[u]+=1;d[n0+j]+=1;ext.append((u,n0+j))
                if any(d[n0+j]+x-1<2 for j in range(x)):continue
                stats['patterns']+=1
                half=sum((rho(d[u])/2 for u in excl),F(0))+sum((rho(d[u]) for u in range(1,t)),F(0))+F(3,2)*(rho(d[s])+rho(d[t]))
                if half<=TARGET*n:continue
                stats['half survivors']+=1
                maxd=d[:n0]+[max(2,d[v]+x-1) for v in range(n0,n)]
                upper=upper_resistance(n,core|set(ext),maxd,s,t)+rho(d[s])+rho(d[t])
                assert upper<=TARGET*n,(parts,x,as_,patterns,upper,TARGET*n)
                if upper==TARGET*n:stats['tight upper']+=1

if __name__=='__main__':
    rs=residuals();print('Residual profiles:',rs)
    for x,profiles in rs.items():
        for p in profiles:
            assert len(set(p))==1 or len(p)==2
            stats=Counter();check(p,x,stats);print('PASS',x,p,dict(stats),flush=True)
