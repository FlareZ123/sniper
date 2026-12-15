from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from math import comb


def components(vertices, adj):
    todo=set(vertices); out=[]
    while todo:
        C={todo.pop()}; stack=list(C)
        while stack:
            v=stack.pop(); new=adj[v]&todo
            todo-=new; C|=new; stack.extend(new)
        out.append(C)
    return out


def induced_matchings(edges, adj):
    def rec(i,F,U):
        if i==len(edges):
            yield F,U; return
        yield from rec(i+1,F,U)
        a,b=edges[i]
        if a not in U and b not in U and not ((adj[a]|adj[b])&U):
            yield from rec(i+1,F+((a,b),),U|{a,b})
    yield from rec(0,(),set())


def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return tuple(out)


def mul(a,b,limit=None):
    n=len(a)+len(b)-1 if limit is None else min(limit+1,len(a)+len(b)-1)
    out=[0]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,n-i)]): out[i+j]+=x*y
    return tuple(out)


def trim(a):
    a=list(a)
    while len(a)>1 and not a[-1]: a.pop()
    return tuple(a)


def graph(n,edges):
    adj=[set() for _ in range(n)]
    for a,b in edges: adj[a].add(b); adj[b].add(a)
    return adj


def polymer_check(n,edges):
    adj=graph(n,edges); V=set(range(n)); full=(1<<n)-1
    # Direct physical polynomial: no residual component of order <= n/2.
    direct=[0]*(n//2+1)
    for F,U in induced_matchings(edges,adj):
        if all(2*len(C)>n for C in components(V-U,adj)):
            direct[len(F)]+=1
    # Independently enumerate local signed supports.
    polymers=[[] for _ in V]; total=0
    for mask in range(1,full+1):
        P={v for v in V if mask>>v&1}
        if len(components(P,adj))!=1: continue
        internal=[(a,b) for a,b in edges if a in P and b in P]
        w=[0]*(len(P)//2+1)
        for F,U in induced_matchings(internal,adj):
            if not F: continue
            W=P-U
            if any(adj[v]-P for v in W): continue
            cs=components(W,adj)
            if any(2*len(C)>n for C in cs): continue
            w[len(F)]+=(-1)**len(cs)
        w=trim(w)
        if not any(w): continue
        N=P|set().union(*(adj[v] for v in P))
        closed=sum(1<<v for v in N)
        for v in P: polymers[v].append((mask,closed,w))
        total+=1
    @lru_cache(None)
    def Z(mask):
        if not mask: return (1,)
        bit=mask&-mask; v=bit.bit_length()-1
        ans=Z(mask^bit)
        for P,N,w in polymers[v]:
            if P&mask==P: ans=add(ans,mul(w,Z(mask&~N)))
        return trim(ans)
    assert Z(full)==trim(direct),(Z(full),trim(direct))
    return trim(direct),total


def binary_tree_pair(depth):
    edges=[(0,1)]; boundary=[]; N=2
    def grow(v,h):
        nonlocal N
        if h==0: boundary.append(v); return
        for _ in range(2):
            u=N; N+=1; edges.append((v,u)); grow(u,h-1)
    grow(0,depth); grow(1,depth)
    return N,edges,set(boundary)


def branch_polynomials(depth):
    A,B,C,D=(1,),(0,),(0,),(1,)
    for _ in range(depth):
        S=add(B,C)
        A,B,C,D=add(mul(A,A),mul((2,),mul(A,S))),mul(S,S),mul((0,2),mul(D,A)),mul(A,A)
    return A,B,C,D


def tree_check(depth):
    N,es,boundary=binary_tree_pair(depth); adj=graph(N,es)
    tot=[0]*(N//2+1); root=[0]*(N//2+1)
    for F,U in induced_matchings(es,adj):
        if not all(C&boundary for C in components(set(range(N))-U,adj)): continue
        tot[len(F)]+=1
        if (0,1) in F: root[len(F)]+=1
    A,B,C,D=branch_polynomials(depth); S=add(B,C)
    root_formula=mul((0,1),mul(D,D))
    total_formula=add(add(mul(A,A),mul((2,),mul(A,S))),root_formula)
    assert trim(tot)==trim(total_formula),(depth,trim(tot),trim(total_formula))
    assert trim(root)==trim(root_formula),(depth,trim(root),trim(root_formula))
    return trim(tot),trim(root)


def rational_checks():
    for num in range(1,40):
        s=Q(num,17); z=s*(1+s)*(1+2*s)/2
        b=s*s/(1+2*s); d=1/(1+2*s); c=2*z*d/(1+2*s)
        assert b+c==s
        p=z*d*d/(1+2*s+z*d*d)
        assert p==s*(1+s)/((1+3*s)*(2+3*s))
        rho=Q(3,2)*p
        assert 1-6*rho>0 and z>0
        assert z*z==(2*rho/3)**2*(1-2*rho/3)/(1-6*rho)**3
    b=[(Q(9,4)*Q(2,3)**j-Q(1,4)*6**j)/(j*(j-1)) for j in range(2,8)]
    assert b==list(map(Q,[-4,'-80/9','-728/27','-2624/27','-472384/1215','-1214720/729']))
    print('39 exact density/fugacity identities; six entropy coefficients:',b)


if __name__=='__main__':
    graphs=[('K4',4,list(combinations(range(4),2))),('K33',6,[(i,j) for i in range(3) for j in range(3,6)]),('cube',8,[(i,i^(1<<k)) for i in range(8) for k in range(3) if i<(i^(1<<k))]),('Petersen',10,[(i,(i+1)%5) for i in range(5)]+[(i,i+5) for i in range(5)]+[(i+5,(i+2)%5+5) for i in range(5)])]
    for name,n,es in graphs:
        print(name,polymer_check(n,es))
    for depth in range(3): print('wired binary branches depth',depth,tree_check(depth))
    rational_checks()
    print('PASS')
