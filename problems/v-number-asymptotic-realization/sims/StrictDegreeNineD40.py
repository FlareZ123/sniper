#!/usr/bin/env python3
"""Exact necessary-condition CNFs for strict-seed complements of max degree 9.
Uses only the Python standard library. Run: python StrictDegreeNineD40.py list
or: python StrictDegreeNineD40.py ROOT N output.cnf
A satisfying assignment is NOT a strict seed; UNSAT of every covered root proves exclusion.
"""
import itertools as it, math, sys, json, os

class CNF:
    def __init__(self):self.nv=1;self.clauses=[[1]];self.cache={}
    def var(self):self.nv+=1;return self.nv
    def add(self,*lits):
        s=set(lits)
        if 1 in s or any(-x in s for x in s):return
        s.discard(-1);self.clauses.append(sorted(s,key=lambda x:(abs(x),x<0)))
    def conj(self,*lits):
        s=set(lits)
        if -1 in s or any(-x in s for x in s):return -1
        s.discard(1)
        if not s:return 1
        if len(s)==1:return next(iter(s))
        k=tuple(sorted(s));z=self.cache.get(k)
        if z is not None:return z
        z=self.var();self.cache[k]=z
        for x in k:self.add(-z,x)
        self.add(z,*(-x for x in k));return z
    def disj(self,*lits):return -self.conj(*(-x for x in lits))
    def equal(self,a,b):return self.disj(self.conj(a,b),self.conj(-a,-b))
    def leq(self,a,b,condition=1):
        eq=condition
        for x,y in reversed(list(zip(a,b))):
            self.add(-eq,-x,y);eq=self.conj(eq,self.equal(x,y))
    def atmost(self,lits,k):
        # Forward unary totalizer. A true input assignment extends by assigning
        # each threshold exactly its subtree count; any count > k forces conflict.
        k-=sum(x==1 for x in lits);a=[x for x in lits if abs(x)!=1]
        if k<0:self.add();return
        if len(a)<=k:return
        if k==0:
            for x in a:self.add(-x)
            return
        cap=k+1
        def rec(xs):
            if len(xs)==1:return xs
            h=len(xs)//2;A=rec(xs[:h]);B=rec(xs[h:]);C=[self.var() for _ in range(min(cap,len(A)+len(B)))]
            for i,x in enumerate(A,1):self.add(-x,C[i-1])
            for j,y in enumerate(B,1):self.add(-y,C[j-1])
            for i,x in enumerate(A,1):
                for j,y in enumerate(B,1):
                    if i+j>cap:break
                    self.add(-x,-y,C[i+j-1])
            # Cases i+j>cap already force threshold cap by lowering one index
            # to cap-i or cap-j, since the true count forces every smaller threshold.
            return C
        self.add(-rec(a)[k])
    def threshold(self,lits,k):
        p=[1]+[-1]*k
        for x in lits:p=[1]+[self.disj(p[j],self.conj(x,p[j-1])) for j in range(1,k+1)]
        return p[k]
    def atleast2_if(self,condition,lits):
        # condition is disjunction of escape literals; otherwise require >=2
        if not lits:self.add(*condition);return
        for i in range(len(lits)):self.add(*condition,*lits[:i],*lits[i+1:])
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.nv} {len(self.clauses)}\n')
            for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')

def cyc(E,vs):
    for i,x in enumerate(vs):E.add(tuple(sorted((x,vs[(i+1)%len(vs)]))))
def theta(lens):
    E=set();n=2
    for k in lens:
        v=[0]+list(range(n,n+k-1))+[1];n+=k-1
        E.update(tuple(sorted(p)) for p in zip(v,v[1:]))
    return n,E

def links():
    R=[]
    for d in (7,8,9):
        E=set();cyc(E,list(range(d)));R.append((f'c{d}',d,E))
        if d>=8:
            E=set();cyc(E,[0,1,2,3]);cyc(E,list(range(4,d)));R.append((f'c4c{d-4}',d,E))
        if d==7:continue # 2e(L)<=3d-6 forces e(L)=7
        # One degree-four vertex: two cycles sharing it.
        for p in range(4,(d+1)//2+1):
            E=set();cyc(E,list(range(p)));cyc(E,[0]+list(range(p,d)));R.append((f'fig{p}{d+1-p}',d,E))
        # Two degree-three vertices: theta or barbell.
        for a,b,c in it.combinations_with_replacement(range(1,d+2),3):
            if a+b+c!=d+1 or a+b<4:continue
            n,E=theta((a,b,c));assert n==d;R.append((f'theta{a}{b}{c}',d,E))
        for p in range(4,d+1):
            for q in range(p,d+1):
                k=d+1-p-q
                if k<1:continue
                E=set();cyc(E,list(range(p)));cyc(E,list(range(p,p+q)))
                v=[0]+list(range(p+q,d))+[p];assert len(v)==k+1
                E.update(tuple(sorted(x)) for x in zip(v,v[1:]));R.append((f'barbell{p}{q}{k}',d,E))
        if d==9:
            # Disjoint C4 and the minimum excess-one component K(2,3).
            E=set();cyc(E,[0,1,2,3]);E.update((a,b) for a in (4,5) for b in (6,7,8));R.append(('c4k23',9,E))
    return R

def isforest(E,S):
    parent={x:x for x in S}
    def find(x):
        while parent[x]!=x:x=parent[x]
        return x
    for a,b in E:
        if a not in S or b not in S:continue
        x,y=find(a),find(b)
        if x==y:return False
        parent[x]=y
    return True

def bounds(d,E):
    deg=[sum(i in e for e in E) for i in range(d)];B=sum((8-k)*(5-k)//2 for k in deg)
    rmax=max(r for r in range(40) if r*r-10*r<=B)
    rmin=max(11-d-1,max(6-k for k in deg))
    return d+1+rmin,min(22,d+1+rmax)

def make(root,n,fulli3=True):
    name,d,L=root;lo,hi=bounds(d,L);assert lo<=n<=hi
    C=CNF();V=list(range(n));X=list(range(d+1,n));LV=list(range(1,d+1));edges={}
    for a,b in it.combinations(V,2):
        if a==0:edges[a,b]=1 if b<=d else -1
        elif b<=d:edges[a,b]=1 if (a-1,b-1) in L else -1
        else:edges[a,b]=C.var()
    def e(a,b):
        if a==b:return -1
        return edges[min(a,b),max(a,b)]
    # degree intervals
    for a in V:
        E=[e(a,b) for b in V if b!=a];C.atmost(E,9);C.atmost([-x for x in E],n-1-7)
    # all K4s forbidden
    for Q in it.combinations(V,4):C.add(*(-e(a,b) for a,b in it.combinations(Q,2)))
    tri={}
    for T in it.combinations(V,3):tri[T]=C.conj(*(e(a,b) for a,b in it.combinations(T,2)))
    # every edge has two triangles
    for a,b in it.combinations(V,2):
        if e(a,b)==-1:continue
        T=[tri[tuple(sorted((a,b,x)))] for x in V if x not in (a,b)]
        C.atleast2_if([-e(a,b)],T);C.atmost(T,6)
    # Euler: t + number of missing edges <= C(n,2)-n+1, connectedness proved externally.
    C.atmost(list(tri.values())+[-z for z in edges.values()],n*(n-1)//2-n+1)
    # Every independent triple has >=2 witnesses. Links of degrees 7,8,9
    # have <=10,20,30 independent triples respectively (K(2,7) forbidden).
    # g_n(k) = bound(k)+(n-1)*k-k*(k-1); sum g_n >= 2*C(n,3)+2(n-1).
    g=[10+7*(n-1)-42,20+8*(n-1)-56,30+9*(n-1)-72]
    need=2*math.comb(n,3)+2*(n-1)-n*g[0]
    if need>0:
        Z=[]
        for a in V:
            A=[e(a,b) for b in V if b!=a]
            for k in (8,9):Z.extend([C.threshold(A,k)]*(g[k-7]-g[k-8]))
        C.atmost([-z for z in Z],len(Z)-need)
    # Cut-homology corollary: every nonadjacent pair has a nonadjacent
    # common-neighbor pair and also a common nonneighbor. The first property
    # also holds for adjacent pairs by edge codegree and K4-freeness.
    for a,b in it.combinations(V,2):
        W=[(x,C.conj(e(a,x),e(b,x))) for x in V if x not in (a,b)]
        W=[(x,z) for x,z in W if z!=-1]
        C.atleast2_if([], [z for x,z in W])
        q=C.threshold([z for x,z in W],3)
        for (x,z),(y,w) in it.combinations(W,2):C.add(q,-z,-w,-e(x,y))
        C.add(e(a,b),*(C.conj(-e(a,x),-e(b,x)) for x in V if x not in (a,b)))
    # Outside components have positive first Betti number.
    C.atmost([tri[T] for T in it.combinations(X,3)]+[-e(a,b) for a,b in it.combinations(X,2)],math.comb(len(X),2)-len(X))
    # No octahedral triangle 2-cycle.
    for Q in it.combinations(V,6):
        a=Q[0]
        for b in Q[1:]:
            P=[x for x in Q if x not in (a,b)];c=P[0]
            for f in P[1:]:
                g,h=[x for x in P if x not in (c,f)]
                parts=((a,b),(c,f),(g,h));Z=[-e(x,y) for A,B in it.combinations(parts,2) for x in A for y in B]
                C.add(*Z)
    # I3: at least two common neighbors; if exactly two they cannot be adjacent.
    # K4-free implies any three common neighbors include a nonadjacent pair.
    for T in it.combinations(V,3):
        E=[e(a,b) for a,b in it.combinations(T,2)]
        if 1 in E:continue
        W=[(x,C.conj(*(e(a,x) for a in T))) for x in V if x not in T];W=[(x,z) for x,z in W if z!=-1]
        C.atleast2_if(E,[z for x,z in W])
        if fulli3 or 0 in T:
            q=C.threshold([z for x,z in W],3)
            for (x,a),(y,b) in it.combinations(W,2):C.add(*E,q,-a,-b,-e(x,y))
    # Nonadjacent v,x: common-neighbor graph is a forest. Enumerate minimal
    # cyclic subsets of the fixed link, with no numerical rank assumptions.
    bad=[]
    for k in range(3,d+1):
        for S in it.combinations(range(d),k):
            S=set(S)
            if any(T<=S for T in bad):continue
            if not isforest(L,S):bad.append(S)
    for x in X:
        for S in bad:C.add(*(-e(x,a+1) for a in S))
    # Local rank cuts: for adjacent x,y, the multigraph on the components
    # of their two link masks, with an edge per shared color, must be a forest.
    # A cycle would yield a 2-cycle after adding the mask paths and root cone.
    # Encode only minimal shared-color cycles by path-pair implications.
    # If two distinct shared colors lie in the same component of each mask,
    # they already form a 2-cycle in the multigraph. This weaker cut suffices.
    ladj=[set() for _ in range(d)]
    for a,b in L:ladj[a].add(b);ladj[b].add(a)
    def paths(a,b):
        result=[]
        def rec(v,P):
            if v==b:result.append(frozenset(P));return
            for u in ladj[v]:
                if u not in P:rec(u,P+[u])
        rec(a,[a]);return [P for P in set(result) if not any(Q<P for Q in result)]
    for a,b in it.combinations(range(d),2):
        if (a,b) in L:continue # shared adjacent colors already excluded by K4
        P=paths(a,b)
        if not P:continue
        seen={x:C.disj(*(C.conj(*(e(x,q+1) for q in sorted(Q))) for Q in P)) for x in X}
        for x,y in it.combinations(X,2):C.add(-e(x,y),-seen[x],-seen[y])
    # Symmetry: sort outside masks. Choose a link automorphism minimizing the
    # smallest mask over the entire orbit. This does not exclude any graph.
    masks=[[e(x,a) for a in LV] for x in X]
    for a,b in zip(masks,masks[1:]):C.leq(a,b)
    for p in it.permutations(range(d)):
        if p==tuple(range(d)):continue
        if {tuple(sorted((p[a],p[b]))) for a,b in L}!=L:continue
        for a in masks:C.leq(masks[0],[a[p[i]] for i in range(d)])
    # Within equal consecutive masks, a lex-min adjacency encoding has
    # the corresponding outside rows in increasing lex order.
    for i,(x,y) in enumerate(zip(X,X[1:])):
        cond=C.conj(*(C.equal(e(x,a),e(y,a)) for a in LV))
        Z=[z for z in reversed(X) if z not in (x,y)]
        C.leq([e(x,z) for z in Z],[e(y,z) for z in Z],cond)
    return C,edges

if __name__=='__main__':
    R=links()
    if sys.argv[1]=='list':
        for i,(name,d,E) in enumerate(R):print(i,name,d,len(E),*bounds(d,E))
    else:
        i,n=int(sys.argv[1]),int(sys.argv[2]);C,E=make(R[i],n);C.write(sys.argv[3]);print(R[i][0],n,C.nv,len(C.clauses))
        if len(sys.argv)>4:json.dump([[a,b,v] for (a,b),v in E.items()],open(sys.argv[4],'w'))
