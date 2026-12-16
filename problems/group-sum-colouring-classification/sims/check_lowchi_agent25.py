"""Exact local kernels, literal small CNFs, and explicit full graph colourings."""
from functools import lru_cache
from itertools import product, permutations
from math import factorial, comb
import networkx as nx


def sign(x,m): return 1 if x<m else -1

def wire_kernel(m,x,y,eps):
    # Sum literally over the internal clique; eliminate each degree-two marked
    # neighbour by direct summation over its allowed colours (not a delta formula).
    h=2*m; total=0
    for z in permutations([i for i in range(h) if i not in (x,y)],m-1):
        path=(x,)+z+(y,); term=sign(z[0],m)**eps
        for u,v in zip(path,path[1:]):
            term*=sum(sign(t,m) for t in range(h) if t not in (u,v))
            if not term:break
        total+=term
    return total


def make_base(m,phi,psi,nxvar,nyvar):
    h=2*m; z=nxvar+nyvar+1
    clauses=[[-z]+C for C in phi]
    clauses += [[z]+[(1 if l>0 else -1)*(abs(l)+nxvar) for l in C] for C in psi]
    clauses += [[-z,-j] for j in range(nxvar+1,z)] + [[z,-j] for j in range(1,nxvar+1)]
    g=nx.Graph();g.add_nodes_from(range(h));a,d,c,b=0,1,m,m+1
    P=list(range(m));N=list(range(m,h));S=set()
    for C in (P,N):
        for i,u in enumerate(C):
            g.add_edges_from((u,v) for v in C[i+1:])
    g.add_edges_from((c,u) for u in P)
    col={i:i+1 for i in P};col[c]=m+1;col[b]=1
    for i in range(2,m):col[m+i]=i+1
    def new(edges,mark,co):
        u=len(g);g.add_node(u);g.add_edges_from((u,v) for v in edges)
        if mark:S.add(u)
        col[u]=co;return u
    for C in (P,N):
        for u,v in zip(C,C[1:]):new([u,v],True,next(t for t in range(1,m+2) if t not in (col[u],col[v])))
    lit={}
    for i in range(1,z+1):
        for j in (i,-i):lit[j]=new([u for u in range(h) if u not in (a,c)],False,m+1)
    pos=neg=0
    def tester(L,positive):
        nonlocal pos,neg
        if positive: pos+=1; allowed=(a,b);co=1
        else: neg+=1;allowed=(c,d);co=2
        return new([u for u in range(h) if u not in allowed]+[lit[t] for t in L],True,co)
    for i in range(1,z+1):tester([i,-i],True);tester([i,-i],False)
    for C in clauses:tester(C,True)
    S.add(lit[z]);
    if len(S)%2:S.add(a)
    assert all(col[u]!=col[v] for u,v in g.edges()) and nx.is_connected(g)
    multiplier=2*factorial(m)**2*(-4)**(m-1)*(-1)**pos
    return g,S,col,multiplier


def literal_marked(g,S,h):
    # Generic backtracking with signed contributions at the given marked set.
    neigh={v:set(g[v]) for v in g};m=h//2
    @lru_cache(None)
    def rec(state):
        if not state:return 1
        avail=dict(state);v=min(avail,key=lambda x:(avail[x].bit_count(),-len(neigh[x]&avail.keys()),x))
        mask=avail.pop(v);total=0
        while mask:
            bit=mask&-mask;mask^=bit;col=bit.bit_length()-1
            nxt=tuple((u,M&~bit if u in neigh[v] else M) for u,M in avail.items())
            if all(M for _,M in nxt):total+=(sign(col,m) if v in S else 1)*rec(nxt)
        return total
    return rec(tuple((v,(1<<h)-1) for v in sorted(g)))


def split_graph(g,S,col,m):
    out=nx.Graph();M=set();C={};copies={};ports={};wires=0
    def new(c,mark):
        u=len(out);out.add_node(u);C[u]=c
        if mark:M.add(u)
        return u
    spare=None
    for v in g:
        d=g.degree(v);k=max(1,d)
        copies[v]=[new(col[v],d>=2 or v in S) for _ in range(k)]
        for w,u in zip(g[v],copies[v]):ports[v,w]=u
        parity=(d+(d-1)*m+(v in S))%2 if d>=2 else 0
        for j,(x,y) in enumerate(zip(copies[v],copies[v][1:])):
            eps=parity if j==0 else 0;wires+=1
            Z=[new(t,i==0 and eps) for i,t in enumerate([i for i in range(1,m+2) if i!=col[v]][:m-1])]
            for i,u in enumerate(Z):
                out.add_edges_from((u,w) for w in Z[i+1:]);out.add_edges_from([(u,x),(u,y)])
            path=[x]+Z+[y]
            for u,w in zip(path,path[1:]):
                t=new(next(i for i in range(1,m+2) if i not in (C[u],C[w])),True)
                out.add_edges_from([(u,t),(w,t)]);spare=t
    for u,v in g.edges():out.add_edge(ports[u,v],ports[v,u])
    assert len(M)%2==len(S)%2==0
    unmarked=set(out)-M
    for u in unmarked:
        v=new(1 if C[u]!=1 else 2,True);out.add_edge(u,v);M.add(u)
    assert spare is not None
    K=[new(i,True) for i in range(1,m+2)]
    for i,u in enumerate(K):out.add_edges_from((u,v) for v in K[i+1:])
    root=next(u for u in K if C[u]!=C[spare]);out.add_edge(root,spare)
    if (m+1)%2:
        leaf=new(1 if C[root]!=1 else 2,True);out.add_edge(root,leaf)
    assert len(out)%2==0 and len(M)==len(out) and nx.is_connected(out)
    assert max(dict(out.degree()).values())<=2*m+1
    assert all(C[u]!=C[v] for u,v in out.edges())
    assert len(set(C.values()))==m+1 and all(out.has_edge(u,v) for i,u in enumerate(K) for v in K[i+1:])
    return out


def sat_count(cnf,n):
    return sum(all(any(vals[abs(l)-1]==(l>0) for l in C) for C in cnf) for vals in product([False,True],repeat=n))


def attachment_kernel(m,external):
    h=2*m;k=m+1;total=0
    # r is the first clique vertex; all clique vertices marked, and an
    # extra marked leaf if k odd. Sum directly over all allowed assignments.
    for c in permutations(range(h),k):
        if c[0]==external:continue
        weight=1
        for a in c:weight*=sign(a,m)
        if k%2:weight*=sum(sign(a,m) for a in range(h) if a!=c[0])
        total+=weight
    return total


def main():
    kernels=0
    for m in range(2,7):
        for x,y,eps in product(range(2*m),range(2*m),range(2)):
            actual=wire_kernel(m,x,y,eps)
            expected=factorial(m-1)*(-2)**m*sign(x,m)**(m+eps)*(x==y)
            assert actual==expected,(m,x,y,eps,actual,expected)
            kernels+=1
    forms=[([],0),([[]],0),([],1),([[1]],1),([[-1]],1),([[1],[-1]],1),([[1,-1]],1),([[1,2],[-1,-2]],2)]
    literal=full=0
    for (phi,n),(psi,p) in product(forms,repeat=2):
        if n+p>2:continue
        for m in (2,3,4,5,6):
            g,S,C,fac=make_base(m,phi,psi,n,p)
            if m==2 or (m==3 and n+p==0):
                assert literal_marked(g,S,2*m)==fac*(sat_count(phi,n)-sat_count(psi,p))
                literal+=1
            split_graph(g,S,C,m);full+=1
    attach=0
    for m in range(2,6):
        k=m+1;h=2*m
        clique=factorial(k)*(-1)**(k//2)*comb(m,k//2) if k%2==0 else -factorial(m)*(-1)**(m//2)*comb(m,m//2)*(h-m)
        for x in range(h):
            assert h*attachment_kernel(m,x)==(h-1)*clique!=0;attach+=1
    print('PASS',dict(wire_states=kernels,literal_base_CNF=literal,full_degree_colour_checks=full,attachment_states=attach))

if __name__=='__main__':main()
