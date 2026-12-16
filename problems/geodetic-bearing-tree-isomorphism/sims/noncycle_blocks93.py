#!/usr/bin/env python3
"""Canonical tree-of-blocks descriptor enumeration for noncycle subcubic
geodetic graphs, order <=17. Allowed blocks certified by weighted_kernel17.
"""
from cactus_small_nonblock93 import *
from itertools import combinations

@dataclass(frozen=True)
class Piece:
    kind:tuple
    edges:tuple
    n:int
    aut:tuple
    def degrees(self):
        d=[0]*self.n
        for u,v in self.edges:d[u]+=1;d[v]+=1
        return d
    def ports(self):
        return tuple(v for v,d in enumerate(self.degrees()) if d<3 and all(v<=p[v] for p in self.aut))

V=Piece(('V',),(),1,((0,),))
def cycle(n):
    return Piece(('C',n),tuple(edge(i,(i+1)%n) for i in range(n)),n,tuple(sorted({tuple((i+s*j)%n for j in range(n)) for i in range(n) for s in (-1,1)})))
def tetra(s):
    # Vertex records: (-1,i,0) for cubic i, (i,j,x) along weighted ij segment.
    D={(i,j):1+s[i]+s[j] for i,j in combinations(range(4),2)}
    X=[(-1,i,0) for i in range(4)]+[(i,j,x) for (i,j),l in D.items() for x in range(1,l)]
    E=[]
    for (i,j),l in D.items():
        a=i
        for x in range(1,l):b=X.index((i,j,x));E.append(edge(a,b));a=b
        E.append(edge(a,j))
    def f(p,z):
        i,j,x=z
        if i==-1:return (-1,p[j],0)
        a,b=p[i],p[j]
        return (a,b,x) if a<b else (b,a,D[i,j]-x)
    aut=tuple(tuple(X.index(f(p,z)) for z in X) for p in permutations(range(4)) if all(s[i]==s[p[i]] for i in range(4)))
    return Piece(('K',s),tuple(sorted(E)),len(X),aut)

def petersen(subdivide):
    X=list(combinations(range(5),2));E=[(i,j) for i,j in combinations(range(10),2) if not set(X[i])&set(X[j])]
    def match(S):
        if not S:yield ();return
        u=min(S)
        for v in S-{u}:
            if edge(u,v) in E:
                for M in match(S-{u,v}):yield tuple(sorted((edge(u,v),)+M))
    Ms=tuple(sorted(set(match(set(range(10))))));assert len(Ms)==6
    M=Ms[0];A=[]
    for p in permutations(range(5)):
        q=tuple(X.index(tuple(sorted(p[i] for i in x))) for x in X)
        A.append(q)
    # All six perfect matchings are in one automorphism orbit. Every automorphism
    # of Petersen is induced by S5: the five maximum independent sets of size 4
    # are precisely the stars of the 2-subsets; pairwise intersections give each vertex.
    indep=[S for S in combinations(range(10),4) if not any(edge(i,j) in E for i,j in combinations(S,2))]
    assert len(indep)==5 and all(len(set(S)&set(T))==1 for S,T in combinations(indep,2))
    assert {tuple(sorted(edge(q[u],q[v]) for u,v in M)) for q in A}==set(Ms)
    if not subdivide:return Piece(('P',0),tuple(E),10,tuple(A))
    F=[e for e in E if e not in M]
    for i,(u,v) in enumerate(M):F.extend((edge(u,10+i),edge(v,10+i)))
    aut=[]
    for q in A:
        R=tuple(edge(q[u],q[v]) for u,v in M)
        if set(R)==set(M):aut.append(q+tuple(10+M.index(e) for e in R))
    return Piece(('P',1),tuple(sorted(F)),15,tuple(aut))

@dataclass(frozen=True)
class Desc:
    pieces:tuple
    links:tuple
    def n(self):return sum(P.n for P in self.pieces)
    def degrees(self):
        d=[P.degrees() for P in self.pieces]
        for i,u,j,v in self.links:d[i][u]+=1;d[j][v]+=1
        return d
    def slots(self):return tuple((i,u) for i,d in enumerate(self.degrees()) for u,x in enumerate(d) if x<3)
    def add(self,i,u,P,v):return Desc(self.pieces+(P,),self.links+((i,u,len(self.pieces),v),))
    def code(self):
        A=[[] for P in self.pieces]
        for i,u,j,v in self.links:A[i].append((u,j,v));A[j].append((v,i,u))
        def go(i,p,entry):
            P=self.pieces[i];W=[[] for j in range(P.n)]
            for u,j,v in A[i]:
                if j!=p:W[u].append(go(j,i,v))
            Z=tuple((int(u==entry),tuple(sorted(w))) for u,w in enumerate(W))
            return (P.kind,min(tuple(Z[q[u]] for u in range(P.n)) for q in P.aut))
        return min(go(i,-1,-1) for i,P in enumerate(self.pieces) if P.kind[0] in ('K','P'))
    def graph(self):
        N=self.n();G=[[] for _ in range(N)];O=[];s=0
        def e(u,v):G[u].append(v);G[v].append(u)
        for P in self.pieces:
            O.append(s)
            for u,v in P.edges:e(s+u,s+v)
            s+=P.n
        for i,u,j,v in self.links:e(O[i]+u,O[j]+v)
        return G

def generate(cap):
    B=[]
    for s in range((cap-4)//3+1):
        for z in comps(s,4):
            if tuple(sorted(z))==z:B.append(tetra(z))
    B+=[petersen(False),petersen(True)];B=[P for P in B if P.n<=cap]
    for P in B:
        assert all(tuple(sorted(edge(q[u],q[v]) for u,v in P.edges))==P.edges for q in P.aut)
        # Every block is checked directly by unique-predecessor BFS.
        G=[[] for _ in range(P.n)]
        for u,v in P.edges:G[u].append(v);G[v].append(u)
        for r in range(P.n):
            D={r:0};Q=[r];p={r:None}
            for u in Q:
                for v in G[u]:
                    if v not in D:D[v]=D[u]+1;Q.append(v);p[v]=u
                    elif D[v]==D[u]+1:assert p[v]==u
    options=[V]+[cycle(n) for n in range(3,cap+1,2)]+B
    out=[{} for _ in range(cap+1)]
    for P in B:
        G=Desc((P,),());out[P.n][G.code()]=G
    for n in range(1,cap+1):
        print('order',n,'noncycle descriptors',len(out[n]),flush=True)
        for G in tuple(out[n].values()):
            for i,u in G.slots():
                for P in options:
                    if n+P.n>cap:continue
                    for v in P.ports():
                        H=G.add(i,u,P,v);out[n+P.n].setdefault(H.code(),H)
    return out

def main():
    cap=int(sys.argv[1]) if len(sys.argv)>1 else 17;t=time.time();D=generate(cap);S=[defaultdict(list) for _ in D];K=[{} for _ in D]
    for n,B in enumerate(D):
        dup=coll=0
        for G in B.values():
            A=G.graph();key=code(A);F=None
            if S[n][key]:
                dup+=1;F=code(A,True)
                for H in S[n][key]:
                    if H not in K[n]:K[n][H]=code(H.graph(),True)
                    if K[n][H]==F:coll+=1;print('NONCYCLE COLLISION',n,G,H,flush=True)
            S[n][key].append(G)
            if F is not None:K[n][G]=F
        if B:print('noncycle',n,len(B),'repeated coarse',dup,'collisions',coll,flush=True)
    # Cross-type mates must have same degree histogram (special root degrees)
    # and thus rank >=3. Enumerate all nonblock odd-cactus descriptors in range.
    cross=0;hits=0;num=0
    for r in range(3,(cap-2)//3+1):
        for ell in range(min((cap-2*r+2)//2,cap-3*r-2)+1):
            T=topologies(r,ell)
            for n in range(max(2*ell+2*r-2,3*r+ell+2),cap+1):
                if not S[n]:continue
                for j,X in enumerate(T):
                    for w in descriptors(X,n):
                        num+=1;A=graph(X,w);key=code(A)
                        if key not in S[n]:continue
                        hits+=1;F=code(A,True)
                        for H in S[n][key]:
                            if H not in K[n]:K[n][H]=code(H.graph(),True)
                            if K[n][H]==F:cross+=1;print('CROSS COLLISION',r,ell,n,j,w,H,flush=True)
    print('cross',num,'coarse hits',hits,'collisions',cross,'seconds',round(time.time()-t,2),flush=True)
if __name__=='__main__':main()
