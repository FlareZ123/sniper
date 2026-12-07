"""Deterministic tests for generalized shift-bundle and twin rounding theorem.
Uses sibling check_forced_terminal_agent72.py (named check_forced.py locally).
"""
try:
    from check_forced_terminal_agent72 import Graph, connected_sum_mod, literal
except ImportError:
    from check_forced import Graph, connected_sum_mod, literal
from itertools import combinations
import random


def cofactor(p,s):
    q=1; t=s
    while t%p==0:t//=p;q*=p
    assert q>1 and t%(p-1)==1
    return t


def length(p,s,r,t):
    z=max(t,s-r-1)
    ell=2+(z-t+r-1)//r
    return p*((ell+p-1)//p)


def threshold(p,s,r,t):
    return ((p+2)*s-1)*(s*(length(p,s,r,t)+p-1)+1)


def pure(G,D):
    s=G.s;a=G.group(0,s);b=G.group(1,s)
    G.shifts(a,b,s);G.fixed_leaves(a,D-s)
    return a,b


def special(G,D,p,L,t):
    s=G.s;r=D-s;f=G.group(0,1)[0]
    AA=[G.group(0,s) for _ in range(L)]
    port=G.group(1,s);G.shifts(AA[0],port,s)
    kk=[min(t+i*r,max(t,s-r-1)) for i in range(L-1)]
    for i,k in enumerate(kk):
        y=G.group(1,s);G.shifts(AA[i],y,k);G.shifts(AA[i+1],y,s-k)
    y=G.group(1,s);G.shifts(AA[-1],y,s-1)
    for v in y:G.edge(f,v)
    for A in AA:
        d=len(G.adj[A[0]]);assert d<=D
        G.fixed_leaves(A,D-d)
    return f,(AA[0],port)


def ring(G,ports,t):
    s=G.s
    for a,b in ports:
        for i in range(s):
            for k in range(t):G.remove(a[i],b[(i+k)%s])
    for i,(a,b) in enumerate(ports):
        A=ports[(i+1)%len(ports)][0]
        for j in range(s):
            for k in range(t):G.edge(A[j],b[(j+k)%s])


def params(p,s,D,x,delta):
    t=cofactor(p,s);r=D-s;n=x%s;L=length(p,s,r,t)
    assert r>=t and 0<=delta<r and (r*x-delta)%s==0
    for k in range(2,p+2):
        N=n+k*s;P=(x-N)//s-N*L
        if (N+P)%p==0:break
    assert (N+P)%p==0
    return t,N,P,L


def make(p,s,D,x,delta):
    t,N,P,L=params(p,s,D,x,delta);r=D-s
    assert P>=N*(p-1)
    G=Graph(s);F=[];ports=[]
    for i in range(N):
        f,port=special(G,D,p,L,t);F.append(f);ports.append(port)
        num=p-1+(P-N*(p-1) if i==0 else 0)
        for _ in range(num):ports.append(pure(G,D))
    dd=[r]*N;dd[0]-=delta
    G.core(F,dd);ring(G,ports,t)
    return G,(D*x-delta)//s,(t,N,P,L)


def actual_quotient_check(G,ed,t):
    # Independently label each true p-group orbit by its residue mod t.
    label={};fibers=[];ctr=0
    for group in G.orbits:
        k=t if len(group)>1 else 1
        fibers.append(list(range(ctr,ctr+k)))
        for j,v in enumerate(group):label[v]=ctr+j%k
        ctr+=k
    actual={tuple(sorted((label[u],label[v]))) for u,N in enumerate(G.adj) for v in N if u<v}
    target={tuple(sorted((i,j))) for a,b in ed for i in fibers[a] for j in fibers[b]}
    assert actual==target


def reduced_sum(n,E,p):
    adj=[set() for _ in range(n)]
    for a,b in E:adj[a].add(b);adj[b].add(a)
    q=[i for i in range(n) if len(adj[i])==1];live=set(range(n));factor=1
    while q:
        v=q.pop()
        if v not in live or len(adj[v])!=1:continue
        u=next(iter(adj[v]));adj[u].remove(v);adj[v].clear();live.remove(v);factor=-factor
        if len(adj[u])==1:q.append(u)
    ren={v:i for i,v in enumerate(sorted(live))}
    return factor*connected_sum_mod(len(live),[(ren[a],ren[b]) for a in live for b in adj[a] if a<b],p)%p

def overlap(k,h):return min(k,max(0,2*k-h-2))


def twin_literal_tests():
    rng=random.Random(72);count=0
    for n in range(2,5):
        allE=list(combinations(range(n),2))
        for _ in range(15):
            E=[e for e in allE if rng.randrange(2)]
            c=literal(n,E)
            for p,t in [(3,5),(5,5),(7,7)]:
                # Blow up vertex 0 only, retaining the other vertices.
                F=[]
                for a,b in E:
                    if a==0:F.extend((i,b+t-1) for i in range(t))
                    else:F.append((a+t-1,b+t-1))
                if len(F)>17:continue
                assert literal(n+t-1,F)%p==c%p
                count+=1
    return count


def main():
    rng=random.Random(72);total=0;maxn=0;cuts=0;exacts=0;arith=0;composite=0
    for s in range(3,32,2):
      for r in range(1,s+1):
        D=s+r
        for k in range(1,s):
          for l in range(max(1,s-k),min(s-1,D-k)+1):
            c=D-k-l
            for h in range(s-1):
              assert overlap(k,h)+overlap(l,h)+c>=s-h
              arith+=1
        for t in range(1,min(s//3,r)+1):
          for h in range(s-1):
            assert overlap(s-t,h)+r>=s-h
            arith+=1
    print('PASS arithmetic',arith,'literal twin cases',twin_literal_tests(),flush=True)
    for p,s in [(3,3),(5,5),(3,9),(3,15)]:
        # Full residue grid in small prime-power cases; selected larger composites.
        t=cofactor(p,s)
        rs=range(t,s) if s<=5 else ([t,2,s-1] if s==9 else [t,s+2])
        for r in rs:
            for n in range(s) if s<=5 else ([0,1,s-1] if s<=9 else [0,3]):
                delta=r*n%s
                if delta>=r:continue
                x=threshold(p,s,r,t);x+=(n-x)%s
                # For large s use smallest actual valid assembly rather than
                # uniform worst-case bound. Same formulas, all constraints checked.
                if s>=3:
                    L=length(p,s,r,t);N=n+2*s
                    x=N*(s*(L+p-1)+1)
                    while True:
                        _,N,P,L=params(p,s,s+r,x,delta)
                        if P>=N*(p-1):break
                        x+=s
                    # Avoid enormous diagnostics; arithmetic still covers larger s.
                    if x>35000:continue
                G,y,data=make(p,s,s+r,x,delta);nv,E=G.check(x,y,s+r,delta)
                actual_quotient_check(G,E,t)
                assert reduced_sum(nv,E,p)!=0,(p,s,r,n,delta,data)
                maxn=max(maxn,len(G.side));total+=1;composite+=t>1
                for _ in range(5):
                    S=rng.sample(range(len(G.side)),s-1)
                    assert G.connected_after(S);cuts+=1
                if s==3 and exacts<1:
                    import networkx as nx
                    g=nx.Graph();g.add_nodes_from(range(len(G.side)));g.add_edges_from((u,v) for u,N in enumerate(G.adj) for v in N if u<v)
                    assert nx.node_connectivity(g)==s;exacts+=1
                if total%10==0:print('assemblies',total,'composite',composite,flush=True)
    print('PASS graphs',total,'composite',composite,'cuts',cuts,'exact',exacts,'maxn',maxn)
if __name__=='__main__':main()
