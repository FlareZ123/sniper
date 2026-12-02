"""Exact root transversal, gluing and partial-corona tests for 2f+Z >= n."""
import sys,itertools
from functools import lru_cache
from collections import Counter
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'zero-forcing-irrelevant-star-centers'/'sims'))
from block_cycle_relevance_agent26 import adj,conn,forts,profiles,cyc
from multipartite_block_forts_agent26 import multi_core,partitions
from modular_decorated_forts_agent26 import coro_counts

def tau(F,n):
    if 0 in F:return 10**6
    F0=tuple(sorted(set(F),key=int.bit_count))
    @lru_cache(None)
    def rec(F):
        if not F:return 0
        x=F[0];ans=n
        while x:
            t=x&-x;x-=t
            ans=min(ans,1+rec(tuple(f for f in F if not f&t)))
        return ans
    return rec(F0)

def rooted_cost(A,x=0):
    B,T,E,D=profiles(A,x)
    b,e,c,d=len(B),len(E),len(T)-len(E),len(D)
    beta=tau(B,len(A));delta=tau(B+D,len(A))
    alpha=tau(B+[f^(1<<x) for f in T],len(A))
    eta=tau(B+D+[f^(1<<x) for f in E],len(A))
    kappa=min(eta,1+delta);z=min(alpha,1+beta)
    return (b,e,c,d,beta,delta,eta,kappa,z,min(1+beta,eta))

def glue_graph(A,B,bridge=False,x=0,y=0):
    n=len(A);m=len(B);idx=[None]*m
    if not bridge: idx[y]=x
    q=n
    for j in range(m):
        if idx[j] is None:idx[j]=q;q+=1
    ed=[(i,j) for i in range(n) for j in range(i+1,n) if A[i]>>j&1]
    ed.extend((idx[i],idx[j]) for i in range(m) for j in range(i+1,m) if B[i]>>j&1)
    if bridge:ed.append((x,idx[y]))
    return adj(q,ed)

def check_glue(A,B,x=0,y=0):
    b,e,c,d,p,q,h,k,z,L=rooted_cost(A,x)
    bb,ee,cc,dd,pp,qq,hh,kk,zz,LL=rooted_cost(B,y)
    assert z==tau(forts(A),len(A))
    assert q==tau(forts(A,((1<<len(A))-1)^(1<<x)),len(A))
    J=glue_graph(A,B,x=x,y=y); K=glue_graph(A,B,True,x,y)
    F=forts(J);FF=forts(K)
    assert len(F)==b+bb+e*ee+e*cc+c*ee+d*dd
    assert len(FF)==b+bb+(e+c)*dd+d*(ee+cc)+e*ee
    pred=min(q+zz,z+qq,h+pp,p+hh)
    pred2=min(z+zz,k+pp,p+kk)
    assert tau(F,len(J))==pred,(A,B,x,y,"J",pred,F)
    assert tau(FF,len(K))==pred2,(A,B,x,y,"B",pred2,FF)
    X=glue_graph(A,[0],True,x)
    assert tau(forts(X),len(X))==L
    return 3

def abstract_types(L=4):
    T=[]
    for e in range(L+1):
      for c in range(L+1):
       a=e+c
       for d in range(L+1):
        if e+d==0 or (d==0 and c) or (a==0 and d<2):continue
        for t in range(d+1):
         for h in range(t,t+e+1):
          for z in range(min(1,a,h)+1):
           v=min(1,h)
           if d==0 and z!=1:continue
           N=min(2*a+z,2*d+t+1,2*(d+e)+v-1)
           T.append((e,c,d,t,h,z,v,N))
    return T

def run():
    graphs=[]
    for n in range(1,5):
        es=list(itertools.combinations(range(n),2))
        for g in range(1<<len(es)):
            A=adj(n,[e for j,e in enumerate(es) if g>>j&1])
            if conn(A):graphs.extend((A,x) for x in range(n))
    checks=0
    for i,(A,x) in enumerate(graphs):
        for B,y in graphs[:i+1]:checks+=check_glue(A,B,x,y)
    assert len(graphs)==167 and checks==42084
    print('rooted',len(graphs),'comparisons',checks)
    T=abstract_types();assert len(T)==1998
    for e,c,d,t,h,z,v,N in T:
      for E,C,D,T0,H,Z,V,N0 in T:
        J=e*E+e*C+c*E+d*D
        assert N+N0-1<=2*J+min(t+Z,z+T0,h,H)
        B=(e+c)*D+d*(E+C)+e*E
        assert N+N0<=2*B+min(z+Z,min(h,1+t),min(H,1+T0))
    print('abstract ordered pairs',len(T)**2)
    counts=Counter()
    for n in range(3,10):
        for p in partitions(n):
            if len(p)<2 or max(p)>n-2:continue
            H=multi_core(p)
            for A in range(1<<n):
                g,s,f=coro_counts(H,A)
                z0=sum(x//2 for x in p if x>1)+sum(x==1 for x in p)//2
                z0=max(z0,(A.bit_count()+1)//2,2)
                assert 2*f+z0>n+A.bit_count(),(p,A,f,z0)
                counts['multipartite']+=1
    for n in range(3,11):
        H=cyc(n)
        for A in range(1<<n):
            g,s,f=coro_counts(H,A)
            z0=max(2,(A.bit_count()+1)//2)
            assert 2*f+z0>n+A.bit_count(),(n,A,f,z0)
            counts['cycle']+=1
    assert counts=={'multipartite':21912,'cycle':2040}
    print(counts,'PASS')

if __name__=='__main__':run()
