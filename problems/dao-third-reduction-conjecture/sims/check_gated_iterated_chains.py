"""Finite diagnostics for gated multicycle presentation and exact interpolation."""
from collections import defaultdict, deque
from itertools import product
import random
from math import prod

def weights(a):
    return [prod(a[i:]) for i in range(len(a)+1)]

def end(P,Q,a,b):
    A=weights(a)
    return A[0]*P+Q-2-sum((A[i]-1)*(a[i-1]+b[i-1]) for i in range(1,len(a)))

def params(N,k):
    m=1
    lo,hi=1,N+1
    while hi-lo>1:
        m=(lo+hi)//2
        if m**(k+1)<=N: lo=m
        else: hi=m
    m=lo
    if m<max(10,4*k): return None
    D=m**k; C=sum((m**j-1)*m for j in range(1,k))
    P=(N+C+D-1)//D; X=P*D-C-N
    Y=X+P+(k-1)*(m-1)
    Z=((Y+m-1)//m)*m
    b=[0]*k
    if Z<=D-m:
        q=Z//m
        for i in range(k-2,-1,-1):
            b[i]=q%m; q//=m
        assert q==0
        Q=Z-sum(b)-X
    else:
        P-=1
        Q=D-X
        b[k-2]=max(0,(P-Q+m-2)//(m-1))
        Q+=b[k-2]*(m-1)
    a=[m]*k
    assert 5<=P<=Q<=P+(k+2)*m,(N,k,m,P,Q,b)
    assert all(0<=j<m for j in b) and b[-1]==0
    assert end(P,Q,a,b)+2==N,(N,k,m,P,Q,b,end(P,Q,a,b)+2)
    return P,Q,a,b

def literal(p,a,b,P,Q):
    k=len(a); unseen=set(product(*(range(t+1) for t in p))); classes={}
    while unseen:
        v=unseen.pop(); comp=[v]; killed=False
        for u in comp:
            if u[0]>=P or p[0]-u[0]>=Q: killed=True
            for i in range(1,k+1):
                if p[i]<a[i-1]+b[i-1]: continue
                for sign in (-1,1):
                    w=list(u); w[i-1]+=sign; w[i]-=sign*a[i-1]; w=tuple(w)
                    if w in unseen: unseen.remove(w); comp.append(w)
        label=None if killed else min(comp)
        for u in comp: classes[u]=label
    return classes

def predicted(p,a,b,P,Q):
    k=len(a); starts=[0]+[i for i in range(1,k+1) if p[i]<a[i-1]+b[i-1]]+[k+1]
    groups=defaultdict(list)
    for v in product(*(range(t+1) for t in p)):
        key=[]
        for l,r in zip(starts,starts[1:]):
            key.append(sum(prod(a[i:r-1])*v[i] for i in range(l,r)))
        groups[tuple(key)].append(v)
    out={}
    for vs in groups.values():
        label=None if any(v[0]>=P or p[0]-v[0]>=Q for v in vs) else min(vs)
        out.update((v,label) for v in vs)
    return out

def add_tree(c,i,z,adj,root=0):
    """state potential (r,s) relative to root; tree for [0,c] of r."""
    def edge(s,t,u,v): adj.append((s,t,u,v))
    def descend(node,l,h):
        if l==h:
            leaves[l]=node; return
        mid=(l+h)//2
        for L,H in [(l,mid),(mid+1,h)]:
            u=node
            for var,times in [(2*i,L-l),(2*i+1,h-H)]:
                for _ in range(times):
                    v=len(pot); pot.append((pot[u][0]+int(var==2*i),pot[u][1]+int(var==2*i+1)))
                    edge(u,v,var,z);u=v
            descend(u,L,H)
    pot=[(0,0)];leaves={}
    descend(0,0,c)
    assert all(pot[v]==(r,c-r) for r,v in leaves.items())
    return pot,leaves

def check_gate(a,b):
    # four active variables X,Y,x,y and reference z, fixed one arm.
    c=a+b; edges=[];pot,leaves=add_tree(c,1,4,edges)
    for r in range(b+1): edges.append((leaves[r],leaves[r+a],0,1))
    E=defaultdict(list)
    for s,t,u,v in edges: E[s].append((t,u,v));E[t].append((s,v,u))
    def neighbors(s,e):
        for t,u,v in E[s]:
            if e[u]:
                f=list(e);f[u]-=1;f[v]+=1;yield t,tuple(f)
    count=0
    for p0 in range(4):
        for p in range(c+3):
            for i in range(p0+1):
                for j in range(p+1):
                    for z in range(2):
                        e=(i,p0-i,j,p-j,z);start=(0,e);todo=[start];seen={start}
                        for s,u in todo:
                            r,t=pot[s]
                            assert u[4]>=r+t
                            for w in neighbors(s,u):
                                if w not in seen:seen.add(w);todo.append(w)
                        roots={u for s,u in seen if s==0}
                        exp={e};todo2=[e]
                        for u in todo2:
                            if p<c:continue
                            for sign in (1,-1):
                                v=(u[0]-sign,u[1]+sign,u[2]+sign*a,u[3]-sign*a,u[4])
                                if min(v)>=0 and v not in exp:exp.add(v);todo2.append(v)
                        assert roots==exp,(a,b,e,roots,exp)
                        count+=len(seen)
    return count,len(pot),len(edges)

if __name__=='__main__':
    rng=random.Random(7619); num=0
    for k in range(2,8):
        for m in [max(10,4*k),max(10,4*k)+1,37,100,1000]:
            lo=m**(k+1);hi=(m+1)**(k+1)-1
            for N in [lo,lo+1,hi-1,hi]+[rng.randint(lo,hi) for _ in range(1000)]:
                assert params(N,k);num+=1
    caps=vertices=0
    for k in range(2,5):
        for _ in range(60):
            a=[2]*k;b=[rng.randrange(2) for _ in range(k-1)]+[0];P=Q=5
            p=[rng.randrange(8) for _ in range(k+1)]
            actual=literal(p,a,b,P,Q);assert actual==predicted(p,a,b,P,Q)
            caps+=1;vertices+=len(actual)
    gates=state_vertices=0
    for a in range(2,7):
        for b in range(a):
            q,s,t=check_gate(a,b);gates+=1;state_vertices+=q
            assert s<=1+(a+b+1)*((a+b+1).bit_length()+1)
    print(f'PASS interpolation {num} exact N; {caps} capacity vectors / {vertices} digit vertices; {gates} gate trees / {state_vertices} literal state vertices')
