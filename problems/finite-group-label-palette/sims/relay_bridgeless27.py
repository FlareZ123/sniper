"""Constructive signed two-pole solver for cubic relay cores.

Python 3 + NetworkX (only for deterministic graph generators). The solver uses
finite local repairs, linear parity completion, and recursive two-cut
compression; no exponential search over all graph edge bits. The two-vertex
parallel torso is the only full-graph finite base case. For independent small
profile checks, brute() is available separately.
"""
from dataclasses import dataclass
from itertools import combinations, product
from collections import defaultdict, Counter
import random

@dataclass(frozen=True)
class Edge:
    u: int
    v: int
    tu: int
    tv: int
    sign: int = 0

    def other(self, w):
        assert w in (self.u, self.v)
        return self.v if w == self.u else self.u

    def typ(self, w):
        assert w in (self.u, self.v)
        return self.tu if w == self.u else self.tv

    def at(self, w, b):
        return b ^ (self.sign if w == self.v else 0)


def xor(xs):
    z=0
    for x in xs: z ^= x
    return z


def safe(t, r, b):
    return t == 0 or r not in ((t+2*b)%4,(t+1+2*b)%4)


class Model:
    def __init__(self,a,c,E):
        self.a=dict(a);self.c=dict(c);self.E=dict(E)
        self.V=set(a);assert self.V==set(c)
        self.inc={v:[] for v in self.V}
        for i,e in self.E.items():
            assert e.u!=e.v and e.u in self.V and e.v in self.V
            self.inc[e.u].append(i);self.inc[e.v].append(i)
        for v in self.V:self.inc[v].sort()

    def parts(self, V=None, omit=()):
        left=set(self.V if V is None else V);V=set(left);omit=set(omit);out=[]
        while left:
            u=min(left);seen={u};Q=[u];left.remove(u)
            for v in Q:
                for i in self.inc[v]:
                    if i in omit:continue
                    w=self.E[i].other(v)
                    if w in left:left.remove(w);seen.add(w);Q.append(w)
            out.append(seen)
        return out

    def sub(self,V):
        return Model({v:self.a[v] for v in V},{v:self.c[v] for v in V},
                     {i:e for i,e in self.E.items() if e.u in V and e.v in V})

    def extend(self,V,E):
        return Model({v:self.a[v] for v in V},{v:self.c[v] for v in V},E)

    def bit(self,v,i,B):return self.E[i].at(v,B[i])

    def residues(self,B):
        return {v:(self.a[v]+sum(self.bit(v,i,B) for i in self.inc[v]))%4 for v in self.V}

    def verify(self,B):
        assert set(B)==set(self.E)
        R=self.residues(B)
        return all(((R[e.u]^R[e.v]^self.c[e.u]^self.c[e.v])&1)==0 or
                   safe(e.tu,R[e.u],e.at(e.u,B[i])) or safe(e.tv,R[e.v],e.at(e.v,B[i]))
                   for i,e in self.E.items())

    def normal_demand(self):
        return xor(self.c[v]^(self.a[v]&1) for v in self.V)^xor(e.sign for e in self.E.values())

    def weight(self):return sum(a==1 for a in self.a.values())%2

    def cut(self,V):return [i for i,e in self.E.items() if (e.u in V)!=(e.v in V)]

    def port_bits(self,v,B):return tuple(self.bit(v,i,B) for i in self.inc[v])

    def complete(self,q,fixed=None):
        """Assign remaining edge bits with vertex bit-sum parity q."""
        B=dict(fixed or {});assert set(B)<=set(self.E)
        left=set(self.V)
        while left:
            root=min(left);left.remove(root);Q=[root];parent={root:None};tree=set()
            for v in Q:
                for i in self.inc[v]:
                    if i in B:continue
                    w=self.E[i].other(v)
                    if w in left:
                        left.remove(w);Q.append(w);parent[w]=i;tree.add(i)
            for v in Q:
                for i in self.inc[v]:
                    if i not in B and i not in tree:B[i]=0
            for v in reversed(Q[1:]):
                i=parent[v];want=q[v]^xor(self.bit(v,j,B) for j in self.inc[v] if j!=i)
                B[i]=self.E[i].at(v,want)
            if xor(self.bit(root,i,B) for i in self.inc[root])!=q[root]:return None
        assert all(xor(self.bit(v,i,B) for i in self.inc[v])==q[v] for v in self.V)
        return B

    def complete_defect(self,F,fix=None,g=0):
        q={v:self.c[v]^(self.a[v]&1)^(v in F)^g for v in self.V}
        B=self.complete(q,fix)
        if B is not None:
            assert all(((r&1)^self.c[v])==((v in F)^g) for v,r in self.residues(B).items())
        return B

    def add_local(self,B,v,bs):
        """Prescribe all incidence bits at v; return a consistent new dict."""
        N=dict(B)
        for i,b in zip(self.inc[v],bs):
            val=self.E[i].at(v,b)
            if i in N and N[i]!=val:return None
            N[i]=val
        return N

    def local_options(self,v,q,required_safe=(),fixed=None):
        for bs in product((0,1),repeat=len(self.inc[v])):
            if xor(bs)!=q:continue
            r=(self.a[v]+sum(bs))%4
            if not all(safe(self.E[i].typ(v),r,b) for i,b in zip(self.inc[v],bs) if i in required_safe):continue
            if fixed is not None and any(i in fixed and self.bit(v,i,fixed)!=b for i,b in zip(self.inc[v],bs)):continue
            yield bs

    def defect_cut(self,F):
        """Try every cut-edge safe-end assignment, fixing only those stars.
        Used on a single hub or a 3-cut, so at most 3 cut edges. This also
        finds the mixed two-neighbour and uniform good-centre repairs.
        """
        cut=self.cut(F)
        assert len(cut)<=3
        for g in (0,1):
            q={v:self.c[v]^(self.a[v]&1)^(v in F)^g for v in self.V}
            for sides in product((0,1),repeat=len(cut)):
                req=defaultdict(set)
                for i,s in zip(cut,sides):
                    e=self.E[i]
                    if e.tu==0 or e.tv==0:continue
                    req[e.u if s==0 else e.v].add(i)
                vertices=sorted(req)
                def search(k,B):
                    if k==len(vertices):return self.complete(q,B)
                    v=vertices[k]
                    for bs in self.local_options(v,q[v],req[v],B):
                        M=self.add_local(B,v,bs)
                        if M is not None:
                            out=search(k+1,M)
                            if out is not None:return out
                    return None
                out=search(0,{})
                if out is not None:
                    assert self.verify(out);return out
        return None

    def torso(self):
        """Find the bounded repairs proved complete in the stated cases.
        A failure on an arbitrary even-weight special-edge torso is not
        asserted to prove unsatisfiability; only the proof's necessary
        conditions for absence of these repairs are used in compression.
        """
        assert len(self.parts())==1
        if self.normal_demand()==0:
            return self.complete_defect(set())
        if len(self.V)==2:
            for bs in product((0,1),repeat=len(self.E)):
                B=dict(zip(self.E,bs))
                if self.verify(B):return B
            return None
        for v in sorted(self.V):
            B=self.defect_cut({v})
            if B is not None:return B
        # All triangles have cut 3 in a simple cubic torso.
        seen=set()
        for v in sorted(self.V):
            N={self.E[i].other(v) for i in self.inc[v]}
            for w,x in combinations(sorted(N),2):
                if not any(self.E[i].other(w)==x for i in self.inc[w]):continue
                F=frozenset((v,w,x))
                if F in seen:continue
                seen.add(F)
                B=self.defect_cut(F)
                if B is not None:return B
        # The uniform-offset proof only needs nontrivial components of
        # closed-star residuals, not arbitrary 3-cut enumeration.
        for v in sorted(self.V):
            N={self.E[i].other(v) for i in self.inc[v]}
            for F in self.parts(self.V-{v}-N):
                if len(F)>1 and len(F)%2==1 and len(self.cut(F))==3:
                    F=frozenset(F)
                    if F in seen:continue
                    seen.add(F)
                    B=self.defect_cut(F)
                    if B is not None:return B
        return None

    def min_two_cut(self):
        best=None
        for i,j in combinations(sorted(self.E),2):
            P=self.parts(omit=(i,j))
            if len(P)==1:continue
            assert len(P)==2
            C=min(P,key=lambda X:(len(X),min(X)))
            if best is None or len(C)<len(best[0]):best=(C,(i,j))
            if len(C)==2:return best
        return best

    def solve(self,stats=None):
        """Complete constructive theorem for odd offset weight."""
        if stats is None:stats=Counter()
        assert self.weight()==1
        assert all(len(self.inc[v])==3 for v in self.V)
        assert len(self.parts())==1
        assert all(len(self.parts(omit=(i,)))==1 for i in self.E)
        if self.normal_demand()==0:
            stats['normal']+=1;return self.complete_defect(set())
        # Even offsets need an all-safe star and connected vertex deletion.
        if any(a%2==0 for a in self.a.values()):
            for v in self.V:
                if self.a[v]%2==0:
                    B=self.defect_cut({v})
                    assert B is not None
                    stats['even offset']+=1;return B
        cut=self.min_two_cut()
        if cut is None:
            B=self.torso();assert B is not None
            stats['terminal torso']+=1;return B
        C,(i,j)=cut;D=self.V-C
        e0,e1=self.E[i],self.E[j]
        u=e0.u if e0.u in C else e0.v;v=e1.u if e1.u in C else e1.v
        x=e0.other(u);y=e1.other(v)
        assert u!=v and x!=y and len(C)%2==0 and len(D)%2==0
        R=self.sub(C);H=self.sub(D)
        S=R.normal_demand();W=H.normal_demand()
        assert S^W^e0.sign^e1.sign==1
        k=max(self.E)+1
        virtual=Edge(u,v,e0.typ(u),e1.typ(v),1^S)
        B=R.extend(C,{**R.E,k:virtual})
        assert B.min_two_cut() is None
        A=B.torso()
        if A is not None:
            # Abnormal response: uniform parity on the other side.
            stats['abnormal']+=1
            bu,bv=virtual.at(u,A[k]),virtual.at(v,A[k]);rr=B.residues(A)
            U=[(rr[u]&1)^self.c[u] for _ in [0] if not safe(e0.typ(u),rr[u],bu)]
            U += [(rr[v]&1)^self.c[v] for _ in [0] if not safe(e1.typ(v),rr[v],bv)]
            assert len(set(U))<=1;g=U[0] if U else 0
            full={h:b for h,b in A.items() if h!=k}
            full[i]=e0.at(u,bu);full[j]=e1.at(v,bv)
            q={w:self.c[w]^(self.a[w]&1)^g for w in D}
            q[x]^=self.bit(x,i,full);q[y]^=self.bit(y,j,full)
            ext=H.complete(q);assert ext is not None
            full.update(ext);assert self.verify(full);return full
        # The two structural lemmas concern absence of the bounded repairs,
        # so these assertions are exactly their consequences, not a heuristic
        # assertion of unsatisfiability.
        assert B.weight()==0,('odd torso',B.a,B.c,B.E)
        soft=(e0.typ(u)!=self.a[u] or e1.typ(v)!=self.a[v] or (S^self.c[u]^self.c[v])==0)
        if soft:
            typ=0;sig=S^e0.sign^e1.sign;stats['free compression']+=1
        else:
            assert self.a[u]==self.a[v] and S==0,('hard torso',B.a,B.c,B.E)
            assert e0.sign==0 and e1.sign==0
            typ=self.a[u];sig=0;stats['ordinary compression']+=1
        ve=Edge(x,y,typ,typ,sig)
        M=H.extend(D,{**H.E,k:ve})
        ext=M.solve(stats);rr=M.residues(ext)
        bx,by=ve.at(x,ext[k]),ve.at(y,ext[k]);bu=bx^e0.sign;bv=by^e1.sign
        assert bu^bv==S
        gx=(rr[x]&1)^self.c[x];gy=(rr[y]&1)^self.c[y]
        # Choose a normal orientation in C, safety at any mismatched port
        # that is not already safe from the exterior.
        for g in (gx,1^gx):
            req={}
            if g!=gx and not safe(e0.typ(x),rr[x],bx):req[u]=(e0.typ(u),bu)
            if g!=gy and not safe(e1.typ(y),rr[y],by):req[v]=(e1.typ(v),bv)
            if len(req)>1:continue
            q0={w:self.c[w]^(self.a[w]&1)^g for w in C}
            q=dict(q0);q[u]^=bu;q[v]^=bv
            if not req:
                inside=R.complete(q)
                if inside is None:continue
            else:
                w,(t,b)=next(iter(req.items()));inside=None
                for bs in product((0,1),repeat=2):
                    if xor(bs)!=q[w] or not safe(t,(self.a[w]+b+sum(bs))%4,b):continue
                    fixed=R.add_local({},w,bs);inside=R.complete(q,fixed)
                    if inside is not None:break
                if inside is None:continue
            full={h:b for h,b in ext.items() if h!=k};full.update(inside)
            full[i]=e0.at(u,bu);full[j]=e1.at(v,bv)
            assert self.verify(full);return full
        raise AssertionError('normal lift')


def brute(M):
    for bs in product((0,1),repeat=len(M.E)):
        B=dict(zip(M.E,bs))
        if M.verify(B):return B
    return None


def model_of(G,a,c,rng,signed=False,major_bias=False):
    E={}
    for i,(u,v) in enumerate(G.edges):
        t=rng.choice((0,1,3))
        if major_bias and rng.random()<.85:t=a[rng.choice((u,v))] if a[u] in (1,3) and a[v] in (1,3) else t
        E[i]=Edge(u,v,t,t,rng.randrange(2) if signed and t==0 else 0)
    return Model(a,c,E)


def edge_sum(G,H,rng):
    """Ordinary graph two-edge sum, keeping simple graphs simple."""
    import networkx as nx
    G=nx.convert_node_labels_to_integers(G);H=nx.convert_node_labels_to_integers(H,first_label=len(G))
    u,v=rng.choice(list(G.edges));x,y=rng.choice(list(H.edges));G.remove_edge(u,v);H.remove_edge(x,y)
    J=nx.compose(G,H);J.add_edges_from(((u,x),(v,y)));return J


def replay():
    import networkx as nx
    rng=random.Random(2712081);stats=Counter();cases=0;checks=0
    # Random signed/free profiles on 3-edge-connected and two-cut cores.
    bases=[nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.circular_ladder_graph(3),nx.cubical_graph(),nx.petersen_graph()]
    for trial in range(1600):
        G=rng.choice(bases).copy()
        for _ in range(trial%5):G=edge_sum(G,rng.choice(bases),rng)
        V=sorted(G);a={v:rng.choice((1,3)) for v in V}
        if sum(x==1 for x in a.values())%2==0:a[V[0]]=4-a[V[0]]
        if trial%11==0:a[V[1]]=0 if a[V[1]]==3 else 2;a[V[0]]=1 if sum(x==1 for x in a.values())%2==0 and a[V[0]]!=1 else a[V[0]]
        if sum(x==1 for x in a.values())%2==0:a[V[0]]=3 if a[V[0]]==1 else 1
        c={v:rng.randrange(2) for v in V};M=model_of(G,a,c,rng,signed=True,major_bias=True)
        if M.normal_demand()==0:c[V[0]]^=1;M=Model(a,c,M.E)
        B=M.solve(stats);assert M.verify(B);cases+=1;checks+=len(M.E)
    # Exhaustive two-vertex arithmetic, including virtual split types.
    dipole_cases=0;bad=0;hard=0
    for p,a0,a1,t0,t0p,t1,t2,s1,s2 in product((0,1),(1,3),(1,3),(0,1,3),(0,1,3),(0,1,3),(0,1,3),(0,1),(0,1)):
        if (s1 and t1) or (s2 and t2):continue
        S=p^s1^s2;M=Model({0:a0,1:a1},{0:0,1:p},{0:Edge(0,1,t0,t0p,1^S),1:Edge(0,1,t1,t1,s1),2:Edge(0,1,t2,t2,s2)})
        B=brute(M);dipole_cases+=1
        if B is None:
            bad+=1;assert a0==a1
            if t0==a0 and t0p==a1 and S^p:
                hard+=1;assert S==0
    # Deliberately obstruct the first K4 minus edge: uniform, boundary
    # majority, normal S=0. A two-cut construction forces real compression.
    for trial in range(100):
        G=nx.complete_graph(4);G.remove_edge(0,1)
        H=nx.complete_graph(4);H=nx.relabel_nodes(H,lambda v:v+4);H.remove_edge(4,5)
        G=nx.compose(G,H);G.add_edges_from(((0,4),(1,5)))
        a={v:1 for v in G};a[7]=3
        c={0:1,1:1,2:0,3:0,4:0,5:0,6:0,7:1}
        E={i:Edge(u,v,1,1,0) for i,(u,v) in enumerate(G.edges)}
        M=Model(a,c,E);B=M.solve(stats);assert M.verify(B);cases+=1;checks+=len(E)
    print('PASS',cases,'full cores;',checks,'literal reduced edge checks;')
    print('dipoles',dipole_cases,'bad',bad,'hard',hard)
    print('construction branches',dict(stats))

if __name__=='__main__':replay()
