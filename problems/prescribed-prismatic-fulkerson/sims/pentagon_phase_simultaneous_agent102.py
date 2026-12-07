"""Executable degree-six quotient surgery for simultaneous irreducibility.

The proof uses conservative fixed-g size bounds. This practical implementation
uses the actual shortest cycle length for the distant-partner searches, so
smaller inputs can also be constructed (a failed search is reported, not ignored).
"""
from collections import deque
from itertools import product
import random,sys,time
from pentagon_phase_logic_agent102 import Compiler,OR,AND,XOR,value,response,phase_components
from pentagon_phase_expand_agent102 import scaffold,expand
from pentagon_phase_surgery_agent102 import clean


def cyclic_edges(word):
    return list(zip(word,word[1:]+word[:1]))


class Graph:
    def __init__(self,n,edges):
        self.edges=edges
        self.adj=[[] for _ in range(n)]
        for i,(u,v) in enumerate(edges):
            assert u!=v
            self.adj[u].append((v,i));self.adj[v].append((u,i))
    def ball(self,starts,radius):
        D={v:0 for v in starts};Q=deque(starts)
        while Q:
            u=Q.popleft()
            if D[u]==radius:continue
            for v,_ in self.adj[u]:
                if v not in D:D[v]=D[u]+1;Q.append(v)
        return D
    def path(self,u,v,radius,excluded):
        D={u:0};P={};Q=deque([u])
        while Q:
            w=Q.popleft()
            if w==v:
                edges=[]
                while w!=u:w,e=P[w];edges.append(e)
                return edges
            if D[w]==radius:continue
            for z,e in self.adj[w]:
                if e!=excluded and z not in D:
                    D[z]=D[w]+1;P[z]=(w,e);Q.append(z)
        return None
    def shortest(self,variable,g):
        best=None;ell=g
        for e in variable:
            u,v=self.edges[e]
            P=self.path(u,v,ell-2,e)
            if P is not None:
                best=P+[e];ell=len(best)
                if ell==2:break
        return best
    def verify(self,cap,g):
        # Every noncap cycle contains at least one edge not wholly in the cap.
        for e,(u,v) in enumerate(self.edges):
            if u in cap and v in cap:continue
            assert self.path(u,v,g-2,e) is None,(e,u,v)


def insert_slots(word,slots):
    out=[]
    for i,v in enumerate(word):
        out.append(v)
        if i%2==0 and i//2<len(slots):out.extend(slots[i//2])
    return out


def make_skeleton(m,p,g,seed=102):
    assert m%2==0 and sorted(p)==list(range(m+1))
    q=m//2;x,a,b=m,m+1,m+2;off=m+3;n=off+3*q
    cap={x,a,b};types=[list(range(off+t*q,off+(t+1)*q)) for t in range(3)]
    red_slots=[list(row) for row in zip(*types)]
    R=insert_slots(list(range(m)),red_slots)+[b,x,a]
    fixed=cyclic_edges(R)
    rng=random.Random(seed)
    order=[T.copy() for T in types]
    for T in order:rng.shuffle(T)
    S=[list(row) for row in zip(*order)]
    def build_blue():return insert_slots(p,S)+[a,b]
    steps1=steps2=0
    while True:
        B=build_blue();E=fixed+cyclic_edges(B)
        G=Graph(n,E)
        assert max(map(len,G.adj))<=4
        V={i for i in range(len(fixed),len(E)) if max(E[i])>=off}
        C=G.shortest(sorted(V),g)
        if C is None:break
        ell=len(C);counts={}
        for e in C:
            if e not in V:continue
            for u in E[e]:counts[u]=counts.get(u,0)+1
        A=next(u for u,c in counts.items() if u>=off and c==1)
        t=(A-off)//q
        D=G.ball([A],ell+2)
        # This gives inter-cluster distance > ell (weaker than the theorem's
        # uniform g+3 radius, but sufficient for cycles of length <= ell).
        partner=next((v for v in types[t] if v not in D),None)
        if partner is None:raise ValueError(('no distant blue slot',q,ell))
        i=next(i for i,row in enumerate(S) if row[t]==A)
        j=next(i for i,row in enumerate(S) if row[t]==partner)
        S[i][t],S[j][t]=S[j][t],S[i][t];steps1+=1
    G.verify(cap,g)
    fixed=E
    cycles=[T.copy() for T in types]
    for T in cycles:rng.shuffle(T)
    while True:
        E=fixed+[e for C in cycles for e in cyclic_edges(C)]
        G=Graph(n,E);assert max(map(len,G.adj))<=6
        V=range(len(fixed),len(E));C=G.shortest(V,g)
        if C is None:break
        ell=len(C);e=next(e for e in C if e>=len(fixed));t,i=divmod(e-len(fixed),q)
        a0,b0=E[e];T=cycles[t];D=G.ball([a0,b0],ell-1)
        j=next((j for j,(u,v) in enumerate(cyclic_edges(T)) if u not in D and v not in D),None)
        if j is None:raise ValueError(('no distant successor edge',q,ell))
        i,j=sorted([i,j]);T[i+1:j+1]=T[i+1:j+1][::-1];steps2+=1
    G.verify(cap,g)
    return red_slots,S,cycles,steps1,steps2,G


def physical(m,p,red_slots,blue_slots,cycles):
    q=m//2;off=m+3;x,a,b=m,m+1,m+2
    def red(v):return list(range(off+4*(v-off),off+4*(v-off)+4))
    succ={};twist=set()
    for T in cycles:
        succ.update(cyclic_edges(T));twist.add(T[0])
    def blue(v):
        _,b0,b1,_=red(v);r0,_,_,r1=red(succ[v])
        if v in twist:r0,r1=r1,r0
        return [b0,r0,r1,b1]
    R=insert_slots(list(range(m)),[[u for v in row for u in red(v)] for row in red_slots])
    B=insert_slots(p,[[u for v in row for u in blue(v)] for row in blue_slots])
    M=len(R);assert M==7*m and len(B)==M+1
    ren={u:i for i,u in enumerate(R)};ren.update({x:M,a:M+1,b:M+2})
    P=[ren[u] for u in B];assert sorted(P)==list(range(M+1))
    D=[{ren[u] for v in T for u in red(v)} for T in cycles]
    return M,P,ren,D


def verify_alternating(R,B,g):
    n=len(R);adj=[[[] for _ in R] for _ in range(2)]
    for c,X in enumerate((R,B)):
        for u,v in cyclic_edges(X):adj[c][u].append(v);adj[c][v].append(u)
    for u,v in cyclic_edges(B):
        def dfs(w,c,seen,remaining):
            if w==v:return remaining==0
            if remaining==0:return False
            return any(dfs(z,1-c,seen|{z},remaining-1) for z in adj[c][w] if z not in seen)
        for k in range(1,g-1,2):assert not dfs(u,0,{u},k),(u,v,k+1)


def verify_small_intervals(R,B,K=27):
    n=len(R);pos={a:i for i,a in enumerate(B)}
    for s in range(n):
        U=set();runs=0
        for k in range(1,min(K,n-2)+1):
            z=pos[R[(s+k-1)%n]]
            runs+=1-((z-1)%n in U)-((z+1)%n in U);U.add(z)
            if k>=2:assert runs!=1,(s,k)


def make_small_block(g,n):
    # Same two-stage odd-block construction as the analytic theorem; practical
    # smaller size, actual distant edge search. The final base graph is checked.
    assert n%2==1 and n>3*g
    p0,p1=g,2*g;R=list(range(n));star=[(n,u) for u in (0,p0,p1,n-1)]
    pairs=[(i,i+1) for i in range(1,n,2)]
    q=next(q for q in pairs if p0 in q);pairs.remove(q);pairs.append(q if q[-1]==p0 else q[::-1])
    chain=[0]+[v for q in pairs for v in q];fixed=list(zip(R,R[1:]))+star
    chain,s1=clean(chain,fixed,g)
    P=list(zip(chain[::2],chain[1::2]));q=next(q for q in P if p1 in q);P.remove(q);P.append(q if q[-1]==p1 else q[::-1])
    B=[p0]+[v for q in P for v in q];B,s2=clean(B,fixed+P,g)
    assert sorted(B)==R and B[0]==p0 and B[-1]==p1
    G=Graph(n+1,fixed+list(zip(B,B[1:])));G.verify(set(),g)
    return B


def test(g,L,seed):
    block=make_small_block(g,L)
    print('odd block',g,L,'PASS',flush=True)
    for f in ('a',OR('a','b'),AND('a','b'),XOR('a','a')):
        t=time.time();R,B,C=Compiler().compile(f);RR,BB,x,ren=scaffold(R,B);m,p,blocks=expand(RR,BB,x,block)
        r0=list(range(m))+[m+2,m,m+1];b0=p+[m+1,m+2]
        Graph(m+3,cyclic_edges(r0)+cyclic_edges(b0)).verify({m,m+1,m+2},g)
        a0={v:set().union(*(blocks[ren[u]] for u in c)) for v,c in C.items()}
        red_slots,blue_slots,cycles,s1,s2,G=make_skeleton(m,p,g,seed)
        M,P,mp,D=physical(m,p,red_slots,blue_slots,cycles)
        R=list(range(M))+[M+2,M,M+1];B=P+[M+1,M+2]
        verify_alternating(R,B,g);verify_small_intervals(R,B)
        paths,cc=phase_components(M,P,0);paths1,_=phase_components(M,P,1)
        assert set(paths)=={frozenset((0,1)),frozenset((2,4))}
        assert set(paths1)=={frozenset((0,3)),frozenset((1,4))}
        C2={v:{mp[u] for u in c} for v,c in a0.items()}
        assert {frozenset(c) for c in cc}=={frozenset(c) for c in list(C2.values())+D}
        for bits in product((False,True),repeat=len(C2)+3):
            asn=dict(zip(sorted(C2),bits));W=set().union(*(C2[v] for v in C2 if asn[v]),*(D[j] for j in range(3) if bits[len(C2)+j]))
            assert response(list(range(M)),P,W)==('Y' if value(f,asn) else 'I')
        print('formula',f,'n',M+3,'g',g,'swaps',s1,'2opt',s2,'assignments',2**(len(C2)+3),'PASS',round(time.time()-t,3),'s',flush=True)

if __name__=='__main__':
    g=int(sys.argv[1]) if len(sys.argv)>1 else 5
    L=int(sys.argv[2]) if len(sys.argv)>2 else 301
    seed=int(sys.argv[3]) if len(sys.argv)>3 else 102
    test(g,L,seed)
