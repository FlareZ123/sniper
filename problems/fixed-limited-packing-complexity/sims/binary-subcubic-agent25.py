"""Independent exact regression for binary packing on subcubic graphs.
The reduction uses occurrence rings; the budget itself zeros ternary gates.
Only scipy's MILP feasibility checks are numerical; all yes witnesses and
path decompositions are checked by exact Python integer arithmetic.
"""
from collections import defaultdict
from itertools import product
import random
import networkx as nx
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix


def arithmetic_instance(weights, target):
    """Returns bounds, signed inequalities, and witness evaluator."""
    assert weights and min(weights)>0 and 0<=target<=sum(weights)
    M={}; gates=[]; ops=[]
    def var(name,bound,op):
        M[name]=bound; ops.append((name,op)); return name
    def eq(out,terms):
        # out = sum(terms), terms may have repeated occurrences
        gates.append(([(t,1) for t in terms]+[(out,-1)],M[out]))
        gates.append(([(t,-1) for t in terms]+[(out,1)],sum(M[t] for t in terms)))
    s=var('s0',0,('const',0))
    S=0
    for i,a in enumerate(weights):
        x=var(f'x{i}',1,('choice',i))
        p=var(f'p{i}_0',0,('const',0)); P=0
        for j,d in enumerate(map(int,bin(a)[2:])):
            q=var(f'q{i}_{j}',2*P,('sum',[p,p])); eq(q,[p,p]); P*=2
            if d:
                p=var(f'p{i}_{j+1}',P+1,('sum',[q,x]));eq(p,[q,x]);P+=1
            else:
                p=q
        assert P==a
        old=s; S+=a; s=var(f's{i+1}',S,('sum',[old,p]));eq(s,[old,p])
    gates.append(([(s,1)],target)); gates.append(([(s,-1)],M[s]-target))
    assert set(M)=={v for gate,_ in gates for v,_ in gate}
    return M,gates,ops


def reduce(weights,target,girth=8):
    M,gates,ops=arithmetic_instance(weights,target)
    L=sum(weights); G=nx.Graph(); cap={}; pairmap={}; port={}; rings=defaultdict(list)
    gateids=[]; bags=[]; active=set(); nextid=0; Q=0
    positions=defaultdict(list)
    for i,(gate,b) in enumerate(gates):
        for j,(v,sign) in enumerate(gate):positions[v].append((i,j,sign))
    def new(capacity,color):
        nonlocal nextid
        v=nextid;nextid+=1;G.add_node(v,color=color);cap[v]=capacity;return v
    def push(*vs):
        active.update(vs);bags.append(frozenset(active))
    def drop(*vs):
        for v in vs:active.remove(v)
        bags.append(frozenset(active))
    def edge(a,b):
        assert G.nodes[a]['color']!=G.nodes[b]['color']
        G.add_edge(a,b)
    def guard(c):
        d=new(0,1-G.nodes[c]['color']);edge(c,d);push(d);drop(d)
    def pair(v,orientation):
        nonlocal Q
        p=new(M[v],orientation);q=new(M[v],1-orientation);edge(p,q)
        pairmap[p]=(v,1);pairmap[q]=(v,-1);Q+=M[v];rings[v].append((p,q));return p,q
    def link(p,q,v):
        assert G.nodes[p]['color']==G.nodes[q]['color']
        c=new(M[v],1-G.nodes[p]['color']);edge(p,c);edge(q,c)
        push(q,c);drop(p);guard(c);drop(c)
    def extend(v,last_p,wanted,gate,sign,minimum_links):
        # link count chosen to match occurrence orientation; dummy pairs in between
        ori=G.nodes[last_p]['color'];r=minimum_links
        if (ori^(r%2))!=wanted:r+=1
        for k in range(r):
            o=1-G.nodes[last_p]['color'];p,q=pair(v,o)
            link(last_p,q,v)
            push(p)
            if k==r-1:
                if sign==1:edge(gate,p)
                else:edge(gate,q)
            drop(q);last_p=p
        return last_p
    def close(v,last_p,anchor):
        # anchor is q_first. Last link returns to anchor; make long segment.
        firstori=1-G.nodes[anchor]['color'];r=girth
        if (G.nodes[last_p]['color']^(r%2))!=firstori:r+=1
        for _ in range(r-1):
            p,q=pair(v,1-G.nodes[last_p]['color']);link(last_p,q,v);push(p);drop(q);last_p=p
        assert G.nodes[last_p]['color']==G.nodes[anchor]['color']
        c=new(M[v],1-G.nodes[last_p]['color']);edge(last_p,c);edge(anchor,c);push(c);drop(last_p,anchor);guard(c);drop(c)
    front={};anchors={};seen=defaultdict(int);max_live=0
    for i,(gate,b) in enumerate(gates):
        # Every gate uses distinct occurrence ports, even repeated logical variables.
        c=new(b,1);gateids.append(c);push(c)
        if len(gate)<3:guard(c)
        max_live=max(max_live,len(set(front)|{v for v,_ in gate}))
        for v,sign in gate:
            o=0 if sign==1 else 1
            if v not in front:
                p,q=pair(v,o);push(p,q);edge(c,p if sign==1 else q);anchors[v]=q;front[v]=p
            else:
                front[v]=extend(v,front[v],o,c,sign,girth)
            seen[v]+=1
            if seen[v]==len(positions[v]):
                close(v,front.pop(v),anchors.pop(v))
        drop(c)
    assert not front and not active and max_live<=4
    assert nx.is_connected(G) and nx.is_bipartite(G)
    assert max(dict(G.degree()).values())<=3
    assert nx.girth(G)>=girth
    assert max(map(len,bags))<=11,(max_live,max(map(len,bags)))
    verify_path(G,bags)
    def witness(bits):
        val={}
        for name,op in ops:
            val[name]=op[1] if op[0]=='const' else bits[op[1]] if op[0]=='choice' else sum(val[z] for z in op[1])
        f={v:0 for v in G}
        for p,(name,sign) in pairmap.items():f[p]=val[name] if sign==1 else M[name]-val[name]
        return f
    return G,cap,L,Q,bags,witness


def verify_path(G,bags):
    first={};last={};count=defaultdict(int)
    for i,bag in enumerate(bags):
        for v in bag:
            first.setdefault(v,i);last[v]=i;count[v]+=1
    assert set(first)==set(G)
    assert all(last[v]-first[v]+1==count[v] for v in G)
    assert all(max(first[u],first[v])<=min(last[u],last[v]) for u,v in G.edges())


def valid(G,cap,L,Q,f):
    return (set(f)==set(G) and all(0<=f[v]<=L for v in G) and sum(f.values())>=Q
            and all(f[v]+sum(f[w] for w in G[v])<=cap[v] for v in G))


def solve(G,cap,L,Q):
    vs=list(G);idx={v:i for i,v in enumerate(vs)};n=len(vs)
    A=lil_matrix((n+1,n),dtype=float)
    for v in vs:
        A[idx[v],idx[v]]=1
        for w in G[v]:A[idx[v],idx[w]]=1
    A[n,:]=1
    rhs=np.array([cap[v] for v in vs]+[np.inf],float);lb=np.array([-np.inf]*n+[Q],float)
    result=milp(np.zeros(n),integrality=np.ones(n),bounds=Bounds(np.zeros(n),np.full(n,L)),constraints=LinearConstraint(A.tocsr(),lb,rhs),options={'time_limit':30})
    if result.status==2:return False
    assert result.status==0,(result.status,result.message,n)
    f={v:int(round(result.x[idx[v]])) for v in vs}
    assert valid(G,cap,L,Q,f)
    return True


def cubic_completion(G,cap,L,Q,bags,gadget):
    """Mirror two copies and fill stubs with a fixed cubic bipartite block minus an edge."""
    H=nx.Graph();b={};colors=nx.bipartite.color(G);c2=nx.bipartite.color(gadget)
    for j in (0,1):
        for v in G:H.add_node((j,v),color=colors[v]^j);b[j,v]=cap[v]
        H.add_edges_from(((j,u),(j,v)) for u,v in G.edges())
    a,z=next(iter(gadget.edges()));blocks=defaultdict(list)
    for v in G:
        for k in range(3-G.degree(v)):
            def label(w):return ('block',v,k,w)
            flip=1^colors[v]^c2[a]
            for w in gadget:
                H.add_node(label(w),color=c2[w]^flip);b[label(w)]=L if w in (a,z) else 0
            H.add_edges_from((label(u),label(w)) for u,w in gadget.edges() if {u,w}!={a,z})
            H.add_edge((0,v),label(a));H.add_edge((1,v),label(z));blocks[v].append(set(map(label,gadget)))
    assert nx.is_connected(H) and nx.is_bipartite(H) and all(d==3 for _,d in H.degree())
    assert all(H.nodes[u]['color']!=H.nodes[v]['color'] for u,v in H.edges())
    assert nx.girth(H)>=min(nx.girth(G),nx.girth(gadget))
    newbags=[];seen=set()
    for bag in bags:
        doubled={(j,v) for v in bag for j in (0,1)};newbags.append(doubled)
        for v in bag-seen:
            for block in blocks[v]:newbags.append(doubled|block)
        seen.update(bag)
    verify_path(H,newbags)
    assert max(map(len,newbags))<=2*max(map(len,bags))+len(gadget)
    return H,b,2*Q,newbags


def degree_two_opt(G,b,u):
    """Integer prefix-difference feasibility, no unary expansion."""
    from networkx.algorithms.shortest_paths.weighted import negative_edge_cycle
    total=0
    for C in nx.connected_components(G):
        H=G.subgraph(C);n=len(C);cyc=n>=3 and all(H.degree(v)==2 for v in C)
        v=next(iter(C)) if cyc else next(v for v in C if H.degree(v)<=1)
        order=[v];prev=None
        while len(order)<n:
            w=next(w for w in H[order[-1]] if w!=prev and w not in order)
            prev=order[-1];order.append(w)
        upper=sum(min(b[v],u[v]) for v in order)
        def feasible(S):
            D=nx.DiGraph();D.add_nodes_from(range(n+1))
            def le(i,j,c): # p_j-p_i<=c
                if not D.has_edge(i,j) or c<D[i][j]['weight']:D.add_edge(i,j,weight=c)
            for i,v in enumerate(order,1):
                le(i-1,i,min(b[v],u[v]));le(i,i-1,0)
                if cyc and i==1:le(n-1,2,b[v]-S)
                elif cyc and i==n:le(n-2,1,b[v]-S)
                else:le(max(0,i-2),min(n,i+1),b[v])
            le(0,n,S);le(n,0,-S)
            return not negative_edge_cycle(D,weight='weight')
        l,r=0,upper+1
        while r-l>1:
            s=(l+r)//2
            if feasible(s):l=s
            else:r=s
        total+=l
    return total


def tests():
    rng=random.Random(60025);count=yc=nc=0;maxpw=0;maxn=0
    for _ in range(24):
        w=[rng.randint(1,9) for _ in range(rng.randint(1,3))];T=rng.randint(0,sum(w));g=rng.choice([4,6,8])
        sol=next((x for x in product((0,1),repeat=len(w)) if sum(a*b for a,b in zip(w,x))==T),None)
        G,b,L,Q,bags,wit=reduce(w,T,g);maxpw=max(maxpw,max(map(len,bags))-1);maxn=max(maxn,len(G))
        if sol is not None:assert valid(G,b,L,Q,wit(sol));yc+=1
        else:nc+=1
        assert solve(G,b,L,Q)==(sol is not None),(w,T,g)
        count+=1
        print('subcubic case',count,w,T,g,flush=True)
    print('subcubic exact-witness/MILP checks',count,'yes',yc,'no',nc,'max_pw',maxpw,'max_n',maxn,flush=True)
    count=0
    for w,T in [([2],1),([2],2),([2,4],3),([2,4],4)]:
        sol=any(sum(a*b for a,b in zip(w,x))==T for x in product((0,1),repeat=len(w)))
        G,b,L,Q,bags,wit=reduce(w,T,6)
        H,bb,QQ,bbags=cubic_completion(G,b,L,Q,bags,nx.heawood_graph())
        assert solve(H,bb,L,QQ)==sol
        count+=1
    print('cubic high-girth completion checks',count,flush=True)
    count=0
    for _ in range(240):
        n=rng.randrange(1,9);G=nx.path_graph(n) if n<3 or rng.randrange(2) else nx.cycle_graph(n)
        b={v:rng.randrange(8) for v in G};u={v:rng.randrange(5) for v in G}
        opt=max(sum(f) for f in product(*(range(min(u[v],b[v])+1) for v in G)) if all(f[v]+sum(f[w] for w in G[v])<=b[v] for v in G))
        assert degree_two_opt(G,b,u)==opt
        count+=1
    # Binary-large wraparound with uniform odd cycle: each vertex counts 3 times.
    G=nx.cycle_graph(9);B=10**100+2
    assert degree_two_opt(G,{v:B for v in G},{v:B for v in G})==3*B
    print('degree-2 exhaustive checks',count,'plus 101-digit cycle',flush=True)
    G,b,L,Q,bags,wi=reduce([3,5],5,16);assert valid(G,b,L,Q,wi((0,1)))
    print('girth-16 witness, pathwidth',max(map(len,bags))-1,'vertices',len(G),flush=True)

if __name__=='__main__':tests()
