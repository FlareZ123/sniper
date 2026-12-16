"""Independent graph construction for the uniform-bandwidth companion.
Pure-Python exact structural and witness checks; optional scipy MILP regression.
"""
from collections import defaultdict, deque
from itertools import product
import random, sys

def arithmetic(items,T):
    M=[]; gates=[]; values=[]
    def var(bound, value):
        M.append(bound);values.append(value);return len(M)-1
    def eq(X,Y):
        assert len(set(X+Y))==len(X+Y)
        gates.append(([(z,1) for z in X]+[(z,-1) for z in Y],sum(M[z] for z in Y)))
        gates.append(([(z,-1) for z in X]+[(z,1) for z in Y],sum(M[z] for z in X)))
    s=var(0,0)
    for i,a in enumerate(items):
        x=var(1,('x',i));p=var(0,0);bound=0
        for digit in bin(a)[2:]:
            c=var(bound,('copy',p));eq([c],[p])
            q=var(2*bound,('add',p,c));eq([q],[p,c]);bound*=2;p=q
            if digit=='1':
                t=var(bound+1,('add',p,x));eq([t],[p,x]);bound+=1;p=t
        ss=var(M[s]+a,('add',s,p));eq([ss],[s,p]);s=ss
    gates.extend([([(s,1)],T), ([(s,-1)],M[s]-T)])
    return M,gates,values

class Graph:
    def __init__(self):
        self.edges=[];self.cap=[];self.layer=[];self.color=[];self.role=[];self.pairs=[];self.wires=[];self.gates=[]
    def v(self,cap,layer,color,role=None):
        k=len(self.cap);self.cap.append(cap);self.layer.append(layer);self.color.append(color);self.role.append(role);return k
    def edge(self,a,b):
        assert a!=b and self.color[a]!=self.color[b]
        self.edges.append((a,b))
    def pair(self,z,b,t,pcolor):
        p=self.v(b,t,pcolor,(z,1));q=self.v(b,t,1-pcolor,(z,-1));self.edge(p,q);self.pairs.append((p,q,z));return p,q
    def wire(self,p,q,b,t):
        assert self.color[p]==self.color[q]
        c=self.v(b,t,1-self.color[p]);h=self.v(0,t,self.color[p]);self.edge(c,p);self.edge(c,q);self.edge(c,h);self.wires.append((c,h))
    def gate(self,ports,b,t):
        assert all(self.color[v]==0 for v in ports)
        c=self.v(b,t,1);self.gates.append((c,tuple(ports)))
        for v in ports:self.edge(c,v)
        if len(ports)<3:self.edge(c,self.v(0,t,0))
    def check(self,g):
        n=len(self.cap);adj=[set() for _ in range(n)]
        for u,v in self.edges:
            assert v not in adj[u];adj[u].add(v);adj[v].add(u)
            assert abs(self.layer[u]-self.layer[v])<=1
        assert max(map(len,adj))<=3
        seen={0};todo=[0]
        while todo:
            for v in adj[todo.pop()]:
                if v not in seen:seen.add(v);todo.append(v)
        assert len(seen)==n
        ordered=sorted(range(n),key=lambda v:self.layer[v]);pos={v:i for i,v in enumerate(ordered)}
        bandwidth=max(abs(pos[u]-pos[v]) for u,v in self.edges)
        assert bandwidth<=103
        for root in range(n):
            d={root:0};parent={root:-1};todo=deque([root])
            while todo:
                u=todo.popleft()
                if 2*d[u]+1>=g:continue
                for v in adj[u]:
                    if v not in d:d[v]=d[u]+1;parent[v]=u;todo.append(v)
                    elif parent[u]!=v and parent[v]!=u:assert d[v]+d[u]+1>=g
        return adj,bandwidth

def build(items,T,g):
    M,gates,values=arithmetic(items,T);first={};last={}
    for i,(ports,b) in enumerate(gates):
        for z,s in ports:first.setdefault(z,i);last[z]=i
    assert len(first)==len(M)
    G=Graph();prev={};W=2*g+4
    for i,(ports,b) in enumerate(gates):
        live=[z for z in range(len(M)) if first[z]<=i<=last[z]]
        assert len(live)<=5
        actual={};port_sign=dict(ports)
        for k in range(W):
            t=i*W+k
            for z in live:
                parity=(t-first[z]*W)%2
                F=G.pair(z,M[z],t,parity);R=G.pair(z,M[z],t,1-parity)
                if z not in prev:G.wire(R[0],F[1],M[z],t)
                else:
                    oldF,oldR=prev[z];G.wire(oldF[0],F[1],M[z],t);G.wire(R[0],oldR[1],M[z],t)
                prev[z]=F,R
                if k in (g,g+1) and z in port_sign:
                    v=F[0] if port_sign[z]==1 else F[1]
                    if G.color[v]==0:
                        assert z not in actual;actual[z]=v
                if k==W-1 and last[z]==i:G.wire(F[0],R[1],M[z],t);del prev[z]
        assert len(actual)==len(ports)
        G.gate([actual[z] for z,s in ports],b,i*W+g)
    assert not prev
    Q=sum(M[z] for p,q,z in G.pairs)
    return G,M,gates,values,Q

def witness(G,M,values,choices,adj,Q):
    val=[]
    for v in values:
        if isinstance(v,int):x=v
        elif v[0]=='x':x=choices[v[1]]
        elif v[0]=='copy':x=val[v[1]]
        else:x=val[v[1]]+val[v[2]]
        val.append(x)
    f=[0]*len(G.cap)
    for i,role in enumerate(G.role):
        if role:
            z,s=role;f[i]=val[z] if s==1 else M[z]-val[z]
    assert sum(f)==Q and all(0<=x<=max(M) for x in f)
    assert all(f[v]+sum(f[w] for w in adj[v])<=G.cap[v] for v in range(len(f)))

def milp(G,adj,L,Q):
    import numpy as np
    from scipy.optimize import milp as solve, Bounds, LinearConstraint
    from scipy.sparse import coo_matrix
    n=len(G.cap);rows=[];cols=[];coeff=[]
    for v in range(n):
        for w in adj[v]|{v}:rows.append(v);cols.append(w);coeff.append(1)
    rows+= [n]*n;cols+=list(range(n));coeff+=[-1]*n
    A=coo_matrix((coeff,(rows,cols)),shape=(n+1,n)).tocsc()
    r=solve(np.zeros(n),integrality=np.ones(n),bounds=Bounds(0,L),constraints=LinearConstraint(A,-np.inf,np.array(G.cap+[-Q])),options={'time_limit':15})
    if r.status==2:return False
    assert r.status==0,(r.status,r.message)
    f=[int(round(x)) for x in r.x]
    assert all(0<=x<=L for x in f) and sum(f)>=Q
    assert all(f[v]+sum(f[w] for w in adj[v])<=G.cap[v] for v in range(n))
    return True

def test():
    rng=random.Random(6111);maxbw=0;maxn=0;count=0
    cases=[([1],0,4),([1],1,4),([2],1,4),([2,3],4,4),([1,3],4,5),([2,3],3,6)]
    for g in [4,5,8,12,16]:
        for _ in range(4):
            items=[rng.randint(1,7) for _ in range(rng.randint(1,3))];T=rng.randint(0,sum(items));cases.append((items,T,g))
    for i,(items,T,g) in enumerate(cases):
        G,M,gates,values,Q=build(items,T,g);adj,bw=G.check(g);maxbw=max(maxbw,bw);maxn=max(maxn,len(G.cap))
        yes=[x for x in product((0,1),repeat=len(items)) if sum(a*b for a,b in zip(items,x))==T]
        for x in yes:witness(G,M,values,x,adj,Q)
        if '--milp' in sys.argv and i<6:
            assert milp(G,adj,sum(items),Q)==bool(yes);count+=1
            print('MILP',items,T,g,len(G.cap),bw,bool(yes),flush=True)
    print(len(cases),'exact structural cases, max bandwidth',maxbw,'max order',maxn,'MILP checks',count)

if __name__=='__main__':test()
