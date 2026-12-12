#!/usr/bin/env python3
"""Specialized exact necessary CNFs for strict-seed complements (A71).
Cases: n=21, degree-eight root C8 or 2C4; n=22, degree-nine regular,
with an edge of codegree 4 or 5 (or general root, optional).
Only UNSAT with independently replayed proof excludes a case.
"""
from itertools import combinations
from collections import defaultdict
from math import comb
import argparse,json,os

class CNF:
    def __init__(self):
        self.nv=1; self.clauses=[[1]]; self.gates={}; self.cards={}; self.lower_cache={}
    def var(self):self.nv+=1;return self.nv
    def add(self,*lits):
        s=set(lits)
        if 1 in s or any(-a in s for a in s):return
        s.discard(-1);self.clauses.append(sorted(s,key=lambda x:(abs(x),x<0)))
    def And(self,*lits):
        s=set(lits)
        if -1 in s or any(-a in s for a in s):return -1
        s.discard(1)
        if not s:return 1
        if len(s)==1:return next(iter(s))
        k=tuple(sorted(s));z=self.gates.get(k)
        if z is not None:return z
        z=self.var();self.gates[k]=z
        for x in k:self.add(-z,x)
        self.add(z,*(-x for x in k));return z
    def Or(self,*lits):return -self.And(*(-x for x in lits))
    def Xor(self,a,b):return self.Or(self.And(a,-b),self.And(-a,b))
    def Eq(self,a,b):return -self.Xor(a,b)
    def counts(self,lits,k):
        """Return exact threshold literals ge[0..k], including constants."""
        true=sum(x==1 for x in lits);a=tuple(sorted(x for x in lits if abs(x)!=1))
        need=min(max(0,k-true),len(a));key=(a,need)
        if key in self.cards:p=self.cards[key]
        else:
            p=[1]+[-1]*need
            for i,x in enumerate(a):
                p=[1]+[self.Or(p[j],self.And(x,p[j-1])) if j<=i+1 else -1 for j in range(1,need+1)]
            self.cards[key]=p
        return [1 if j<=true else -1 if j-true>len(a) else p[j-true] for j in range(k+1)]
    def exact(self,lits,k,condition=1):
        if k<0 or k>len(lits):self.add(-condition);return
        c=self.counts(lits,k+1);self.add(-condition,c[k]);self.add(-condition,-c[k+1])
    def lower_counts(self,lits,k):
        """One-direction totalizer: every true threshold is forced; exact
        thresholds are a legal extension. Sufficient for upper bounds and
        implications from a lower count."""
        true=sum(x==1 for x in lits);a=tuple(sorted(x for x in lits if abs(x)!=1))
        cap=min(max(0,k-true),len(a));key=(a,cap)
        if cap==0:p=[]
        elif key in self.lower_cache:p=self.lower_cache[key]
        else:
            def rec(xs):
                if len(xs)==1:return [xs[0]]
                mid=len(xs)//2;L=rec(xs[:mid]);R=rec(xs[mid:]);O=[self.var() for _ in range(min(cap,len(xs))) ]
                for i,x in enumerate(L,1):self.add(-x,O[i-1])
                for j,y in enumerate(R,1):self.add(-y,O[j-1])
                for i,x in enumerate(L,1):
                    for j,y in enumerate(R,1):
                        if i+j>cap:break
                        self.add(-x,-y,O[i+j-1])
                return O
            p=rec(a);self.lower_cache[key]=p
        return [1 if j<=true else -1 if j-true>len(a) else p[j-true-1] for j in range(k+1)]
    def atmost(self,lits,k,condition=1):
        if k<0:self.add(-condition);return
        if k>=len(lits):return
        self.add(-condition,-self.lower_counts(lits,k+1)[k+1])
    def atleast(self,lits,k,condition=1):
        if k<=0:return
        if k>len(lits):self.add(-condition);return
        self.add(-condition,self.counts(lits,k)[k])
    def am1(self,lits):
        # Pairwise exclusion is efficient for short rows.
        for a,b in combinations(lits,2):self.add(-a,-b)
    def lex_le(self,A,B,condition=1):
        eq=condition
        for a,b in zip(A,B):self.add(-eq,-a,b);eq=self.And(eq,self.Eq(a,b))
    def lt(self,A,B):
        x=-1
        for a,b in reversed(list(zip(A,B))):x=self.Or(self.And(-a,b),self.And(self.Eq(a,b),x))
        return x
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.nv} {len(self.clauses)}\n')
            for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')

def make(case,forest='count',octa='root',moment=False,fulloutside=True):
    if case in ('21c8','21two'):
        n=21;V=list(range(n));L=list(range(1,9));X=list(range(9,21));Q=A=B=R=[]
        fixed={}
        E=set()
        for cyc in ([L] if case=='21c8' else [L[:4],L[4:]]):
            E.update(tuple(sorted((a,b))) for a,b in zip(cyc,cyc[1:]+cyc[:1]))
        for i in L+X:fixed[0,i]=1 if i in L else -1
        for a,b in combinations(L,2):fixed[a,b]=1 if (a,b) in E else -1
    elif case in ('22e4','22e5','22e3','22e2'):
        n=22;V=list(range(n));c=int(case[-1]);Q=list(range(2,2+c));A=list(range(2+c,10));B=list(range(10,18-c));R=list(range(18-c,22));L=X=[]
        assert len(A)==len(B)==8-c and len(R)==4+c
        fixed={(0,1):1}
        for x in V[2:]:fixed[0,x]=1 if x in Q+A else -1;fixed[1,x]=1 if x in Q+B else -1
        for a,b in combinations(Q,2):fixed[a,b]=-1
    else:raise ValueError(case)
    C=CNF();edge={}
    for a,b in combinations(V,2):edge[a,b]=fixed[a,b] if (a,b) in fixed else C.var()
    def e(a,b):return -1 if a==b else edge[min(a,b),max(a,b)]
    low={v:-1 for v in V}
    if n==21:
        low[0]=1
        for x in X:
            C.exact([e(x,a) for a in L],4)
            cs=C.counts([e(x,y) for y in X if y!=x],6)
            C.add(cs[4]);C.add(-cs[6]);low[x]=-cs[5]
        for a in L:C.exact([e(a,x) for x in X],6)
        for x,y in combinations(X,2):C.add(-low[x],-low[y],-e(x,y))
    else:
        for v in V:C.exact([e(v,x) for x in V if x!=v],9)
    # K4-free.
    for T in combinations(V,4):C.add(*(-e(a,b) for a,b in combinations(T,2)))
    # Exact common-neighbor threshold gates.
    cn={};cs={};surplus=defaultdict(list);esurplus=defaultdict(list);nsurplus=defaultdict(list)
    for a,b in combinations(V,2):
        M={x:C.And(e(a,x),e(b,x)) for x in V if x not in (a,b)}
        cn[a,b]=M;K=C.counts(list(M.values()),9);cs[a,b]=K
        E=e(a,b)
        C.add(-E,K[2]);C.add(E,K[4] if n==22 else K[2]);C.add(-E,-K[6] if n==22 else -K[7]);C.add(E,-K[9])
        # Nonadjacent pair has a nonadjacent common-neighbor pair.
        P=[(x,z) for x,z in M.items() if z!=-1]
        for (x,z),(y,w) in combinations(P,2):C.add(E,K[3],-z,-w,-e(x,y))
        if n==21:
            # Every degree-eight vertex has exact nonedge codegree four.
            for v in (a,b):
                C.add(E,-low[v],K[4]);C.add(E,-low[v],-K[5])
            # If both high and common-neighbor count <=3, a one-edge
            # plus isolate at c=3 is impossible; c=2 requires independent.
            # When c=3 and exactly one edge in the common graph, reject.
        else:
            # Each pair contributes its exact excess over baseline 2/4.
            for j in range(1,7):
                EE=C.And(E,K[2+j]) if 2+j<len(K) else -1
                NN=C.And(-E,K[4+j]) if 4+j<len(K) else -1
                S=C.Or(EE,NN)
                for v in (a,b):surplus[v].append(S);esurplus[v].append(EE);nsurplus[v].append(NN)
    if n==22:
        eps={}
        for v in V:
            C.exact(surplus[v],6)
            E=C.counts(esurplus[v],7);eps[v]=E
            C.add(-E[7]);C.add(-E[1],E[2]);C.add(-E[3],E[4]);C.add(-E[5],E[6])
        # Codegree-five edge endpoints have epsilon >=2, and equal.
        # A71's mixed-epsilon exclusion is optional; the remaining
        # constraints already imply its conclusion.
        if case=='22e5':
            C.add(eps[0][4]);C.add(eps[1][4]);C.add(C.Eq(eps[0][6],eps[1][6]))
            # If both eps=3, local A and B are paths and each Q sees
            # exactly one exclusive neighbor on each side.
            for U in (A,B):
                C.exact([e(a,b) for a,b in combinations(U,2)],2,eps[0][6]);
                for q in Q:C.exact([e(q,a) for a in U],1,eps[0][6])
    # Triangles and global Euler bound. Every actual seed is connected.
    tri={T:C.And(*(e(a,b) for a,b in combinations(T,2))) for T in combinations(V,3)}
    if n==22:C.atmost(list(tri.values()),78)
    else:
        # m = (9*n - number of degree-eight vertices)/2; Euler t<=m-n+1.
        C.atmost([z for z in tri.values() for _ in range(2)]+list(low.values()),9*n-2*n+2)
    # Every independent triple has >=2 common neighbors, with an
    # independent witness pair. K4-free means >=3 witnesses suffice.
    for T in combinations(V,3):
        a,b,c=T;esc=[e(a,b),e(a,c),e(b,c)]
        if 1 in esc:continue
        M={x:C.And(cn[a,b][x],e(c,x)) for x in V if x not in T}
        P=[(x,z) for x,z in M.items() if z!=-1];K=C.counts([z for x,z in P],7 if n==22 else 3)
        C.add(*esc,K[2])
        for (x,z),(y,w) in combinations(P,2):C.add(*esc,K[3],-z,-w,-e(x,y))
        if n==22:
            # r>=5 implies each member has epsilon<=7-r by two
            # nonedge pair surplus contributions in its row.
            for r in range(5,8):
                for v in T:C.add(*esc,-K[r],-eps[v][2*(8-r)-1])
    # Pair common-neighbor forests: edge-count bound and optionally
    # exact rank-orientation encoding. Orientation toward tree roots
    # certifies every forest; no graph satisfying the hypotheses is lost.
    for a,b in combinations(V,2):
        if e(a,b)==1:continue
        M=cn[a,b];P=[x for x,z in M.items() if z!=-1]
        F={}
        for x,y in combinations(P,2):
            z=C.And(M[x],M[y],e(x,y));
            if z!=-1:F[x,y]=z
        if not F:continue
        if forest in ('count','rank'):
            K=C.lower_counts(list(F.values()),8)
            for k in range(1,9):C.add(-K[k],cs[a,b][k+1])
        dorank=forest=='rank' or (forest=='rootrank' and (a in (0,1) or b in (0,1)))
        if dorank:
            ranks={x:[C.var() for _ in range(3)] for x in P};out=defaultdict(list)
            for (x,y),z in F.items():
                xy=C.lt(ranks[x],ranks[y]);yx=C.lt(ranks[y],ranks[x]);C.add(-z,xy,yx)
                out[x].append(C.And(z,yx));out[y].append(C.And(z,xy))
            for x in P:C.am1(out[x])
        if n==21:
            # For c=3 and one edge, joint antineighborhood has size >=4;
            # every witness pair would need the isolate of capacity <=3.
            K=C.counts(list(F.values()),2);C.add(e(a,b),-cs[a,b][3],cs[a,b][4],-K[1],K[2])
    # No octahedra. Restrict to those including a fixed root unless all.
    if octa!='none':
        for U in combinations(V,6):
            if octa=='root' and not (0 in U or 1 in U):continue
            a=U[0]
            for b in U[1:]:
                P=[x for x in U if x not in (a,b)];c=P[0]
                for d in P[1:]:
                    f,g=[x for x in P if x not in (c,d)];parts=((a,b),(c,d),(f,g))
                    C.add(*(-e(x,y) for X1,X2 in combinations(parts,2) for x in X1 for y in X2))
    # Positive H1 in each closed-neighborhood complement implies
    # t(X)<=e(X)-|X|. At n=22 regular, e(X)=27+epsilon_v.
    if fulloutside:
        for v in V:
            if n==21 and v!=0:continue
            U=[x for x in V if x!=v and e(v,x)!=1]
            TT=[C.And(tri[T],*(-e(v,x) for x in T)) for T in combinations(U,3)]
            if n==22:
                K=C.lower_counts(TT,19)
                for ep in range(4):
                    cond=C.And(eps[v][2*ep],-eps[v][2*ep+1]);C.add(-cond,-K[16+ep])
            else:
                # Root X degree sum = 60 - number of low X vertices.
                C.atmost([z for z in TT for _ in range(2)]+[low[x] for x in X],36)
    # Safe symmetry reduction: within each interchangeable cell sort
    # adjacency rows to a fixed disjoint reference cell. Multiple cells
    # are not independently sorted on each other (that can be unsound).
    if n==21:
        for x,y in zip(X,X[1:]):C.lex_le([e(x,a) for a in L],[e(y,a) for a in L])
        # The cycle automorphisms can minimize the first mask.
        perms=[]
        if case=='21c8':perms=[[(s+i*t)%8 for i in range(8)] for s in range(8) for t in (1,-1)]
        else:
            for swap in (0,1):
                for s in range(4):
                    for t in (1,-1):
                        for r in range(4):
                            for u in (1,-1):perms.append([4*swap+(s+i*t)%4 for i in range(4)]+[4*(1-swap)+(r+i*u)%4 for i in range(4)])
        for p in perms:
            for x in X:C.lex_le([e(X[0],a) for a in L],[e(x,L[i]) for i in p])
    else:
        # Permute Q (independent twins as far as roots are concerned)
        # to sort its rows on the fixed A,B vertices. Independently sort R
        # rows on fixed A,B,Q after Q labels are chosen.
        for x,y in zip(Q,Q[1:]):C.lex_le([e(x,a) for a in A+B],[e(y,a) for a in A+B])
        for x,y in zip(R,R[1:]):C.lex_le([e(x,a) for a in A+B+Q],[e(y,a) for a in A+B+Q])
    return C,edge,n

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('case');p.add_argument('out');p.add_argument('--forest',choices=['none','count','rank','rootrank'],default='count');p.add_argument('--octa',choices=['none','root','all'],default='root');p.add_argument('--no-outside',action='store_true');args=p.parse_args()
 C,E,n=make(args.case,args.forest,args.octa,fulloutside=not args.no_outside);C.write(args.out)
 with open(args.out+'.json','w') as f:json.dump({'n':n,'case':args.case,'edges':[[a,b,z] for (a,b),z in E.items()],'vars':C.nv,'clauses':len(C.clauses)},f)
 print(args.case,C.nv,len(C.clauses),flush=True)
