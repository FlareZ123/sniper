#!/usr/bin/env python3
"""Finite normal-form presentation of every stock/content pairing graph.

Standard library only. Vertex identities come from bounded competing
removals; graph completion, counting and box extraction use exact integers.
"""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import comb
from cycle_saturation39 import Completion, key, plus, minus, shift, balanced, fixed_assignments, cycle, all_cycles, pairs_at, literal


def compositions(n,k):
    if k==1:
        yield (n,); return
    for a in range(n+1):
        for b in compositions(n-a,k-1):
            yield (a,)+b


def bounded_stocks(W,budget):
    if not W:
        yield (); return
    for n in range(budget//W[0]+1):
        for rest in bounded_stocks(W[1:],budget-n*W[0]):
            yield (n,)+rest


class Family:
    def __init__(self,k,patterns,fixed=()):
        assert k>=2 and patterns and all(C and balanced(C) for C in patterns)
        assert balanced(fixed)
        self.k=k; self.H=tuple(patterns); self.F=tuple(fixed)
        self.W=tuple(sum(a for a,b in C) for C in patterns)
        self.h=len(self.W); self.dim=self.h*k
        self.N0=sum(a for a,b in fixed)
        self.zero=(0,)*self.dim
        # All irreducible actual vertices under removing a balanced pattern
        # from a single label. Positive stock implies total <=k*(Wmax-1).
        n0=(0,)*self.h
        G=[(n0,x) for x in compositions(self.N0,k)]
        for n in bounded_stocks(self.W,max(0,k*(max(self.W)-1)-self.N0)):
            if not any(n): continue
            N=self.N0+sum(a*b for a,b in zip(n,self.W))
            m=min(w for w,a in zip(self.W,n) if a)
            G.extend((n,x) for x in compositions(N,k) if max(x)<m)
        self.G=tuple(G); self.index={g:i for i,g in enumerate(G)}
        self.C=Completion()
        self.actions=[]
        for j,C in enumerate(self.H):
            W=self.W[j]
            for x,y in fixed_assignments(C,k-1):
                x=x+(W-sum(x),); y=y+(W-sum(y),)
                table=[]
                for side in range(2):
                    for n,z in self.G:
                        nn=list(n); nn[j]+=1
                        table.append(self.encode(side,tuple(nn),plus(z,x if side==0 else y)))
                self.actions.append(tuple(table))

    def encode(self,side,n,x):
        assert len(n)==self.h and len(x)==self.k and min(n+x)>=0
        assert sum(x)==self.N0+sum(a*b for a,b in zip(n,self.W))
        n=list(n); x=list(x); p=[0]*self.dim
        for j,w in enumerate(self.W):
            for l in range(self.k):
                a=min(n[j],x[l]//w)
                n[j]-=a; x[l]-=a*w; p[j*self.k+l]+=a
        return side,self.index[(tuple(n),tuple(x))],tuple(p)

    def decode(self,t):
        side,g,p=t; n,x=self.G[g]; n=list(n); x=list(x)
        for j,w in enumerate(self.W):
            for l in range(self.k):
                a=p[j*self.k+l]; n[j]+=a; x[l]+=a*w
        return side,tuple(n),tuple(x)

    def degree(self,t):
        n=self.G[t[1]][0]; p=t[2]
        return tuple(n[j]+sum(p[j*self.k:(j+1)*self.k]) for j in range(self.h))

    def apply(self,t,A):
        side,g,p=t
        v=A[side*len(self.G)+g]
        return shift(v,p)

    def identity_relations(self):
        """Finite translated presentation of actual vertex equality.

        For each pair of distinct diagonal removals A,B take their
        coordinatewise maximum mu in stock+content. Enumerate minimal
        residuals v>=mu under further common diagonal removals. Two
        decompositions starting with A and B reduce to this finite family.
        """
        h,k=self.h,self.k
        M=max(self.W)
        for a,b in combinations(range(self.dim),2):
            j,l=divmod(a,k); i,m=divmod(b,k)
            mun=[0]*h; mux=[0]*k
            mun[j]=mun[i]=1; mux[l]=self.W[j]; mux[m]=max(mux[m],self.W[i])
            D=self.N0+sum(w*n for w,n in zip(self.W,mun))-sum(mux)
            e=[0]*self.dim; f=[0]*self.dim; e[a]=f[b]=1
            for n in bounded_stocks(self.W,max(0,k*(M-1)-D)):
                R=D+sum(w*c for w,c in zip(self.W,n))
                if R<0: continue
                if any(n):
                    bound=min(w for w,c in zip(self.W,n) if c)-1
                    if R>k*bound: continue
                else: bound=R
                nn=plus(tuple(mun),n)
                for x in compositions(R,k):
                    if max(x)>bound: continue
                    xx=plus(tuple(mux),x)
                    na=list(nn); nb=list(nn); na[j]-=1; nb[i]-=1
                    xa=list(xx); xb=list(xx); xa[l]-=self.W[j]; xb[m]-=self.W[i]
                    for side in range(2):
                        A=shift(self.encode(side,tuple(na),tuple(xa)),tuple(e))
                        B=shift(self.encode(side,tuple(nb),tuple(xb)),tuple(f))
                        if A!=B: yield A,B

    def build(self):
        for a,b in self.identity_relations():
            assert self.decode(a)==self.decode(b)
            self.C.add(a,b,0)
        self.identity_rules=len(self.C.rules)
        # Initial fixed-stock edges, exactly all assignments of the fixed list.
        n0=(0,)*self.h
        for x,y in fixed_assignments(self.F,self.k-1):
            x=x+(self.N0-sum(x),); y=y+(self.N0-sum(y),)
            self.C.add(self.encode(0,n0,x),self.encode(1,n0,y),0)
        i=0
        while self.C.pending or i<len(self.C.rules):
            self.C.finish()
            if i>=len(self.C.rules): break
            a,b,_=self.C.rules[i]; i+=1
            for A in self.actions:
                self.C.add(self.apply(a,A),self.apply(b,A),0)
        self.C.finish()
        assert all(self.degree(a)==self.degree(b) for a,b,c in self.C.rules)
        self.original_count=len(self.C.rules)
        self.old_leads=self.leads()
        return self

    def normal(self,side,n,x):
        return self.C.normal(self.encode(side,n,x))[0]

    def aligned(self,n):
        N=self.N0+sum(a*b for a,b in zip(n,self.W))
        return all(self.normal(0,n,x)==self.normal(1,n,x) for x in compositions(N,self.k))

    def leads(self):
        out=defaultdict(list)
        for a,b,c in self.C.rules:
            out[a[:2]].append(a[2])
        for s,ls in out.items():
            ms=[]
            for p in sorted(set(ls),key=lambda p:(sum(p),p)):
                if not any(all(a<=b for a,b in zip(q,p)) for q in ms): ms.append(p)
            out[s]=tuple(ms)
        return dict(out)

    def numerator(self,leads=None):
        """Integer numerator over product_j (1-t_j)^k."""
        if leads is None: leads=self.leads()
        out=Counter()
        for side in range(2):
            for g,(n,x) in enumerate(self.G):
                E=Counter({self.zero:1})
                for a in leads.get((side,g),()):
                    for p,c in list(E.items()):
                        E[tuple(max(b,d) for b,d in zip(p,a))]-=c
                    E=Counter({p:c for p,c in E.items() if c})
                for p,c in E.items(): out[self.degree((side,g,p))]+=c
        return {p:c for p,c in out.items() if c}

    def count(self,n,numerator=None):
        if numerator is None: numerator=self.numerator()
        result=0
        for a,c in numerator.items():
            if all(x>=y for x,y in zip(n,a)):
                for x,y in zip(n,a): c*=comb(x-y+self.k-1,self.k-1)
                result+=c
        return result

    def augment(self):
        # Do NOT reapply nondiagnonal assignment maps after augmenting.
        # Translation closure of residual diagonals gives exactly all diagonals.
        for g in range(len(self.G)):
            self.C.add((0,g,self.zero),(1,g,self.zero),0)
        self.C.finish()
        self.new_leads=self.leads()
        return self

    def failure_boxes(self):
        boxes=[]
        for (s,g),ls in self.new_leads.items():
            for a in ls:
                current=[(a,(None,)*self.dim)]
                for b in self.old_leads.get((s,g),()):
                    current=[box for lo,hi in current for box in subtract_orthant(lo,hi,b)]
                n=self.G[g][0]
                for lo,hi in current:
                    l=tuple(n[j]+sum(lo[j*self.k:(j+1)*self.k]) for j in range(self.h))
                    h=[]
                    for j in range(self.h):
                        H=hi[j*self.k:(j+1)*self.k]
                        h.append(None if None in H else n[j]+sum(H))
                    boxes.append((l,tuple(h)))
        # Remove duplicates and contained boxes; overlap is harmless.
        boxes=list(set(boxes)); out=[]
        for l,h in boxes:
            if any((l,h)!=(a,b) and contains_box(a,b,l,h) for a,b in boxes): continue
            out.append((l,h))
        return sorted(out,key=lambda p:(p[0],tuple(-1 if a is None else a for a in p[1])))


def contains_box(a,b,l,h):
    return all(x<=y for x,y in zip(a,l)) and all(x is None or (y is not None and y<=x) for x,y in zip(b,h))


def subtract_orthant(lo,hi,b):
    """Disjoint boxes covering [lo,hi] minus {p:p>=b}."""
    if any(h is not None and h<a for h,a in zip(hi,b)):
        yield lo,hi; return
    x=list(lo)
    for i,a in enumerate(b):
        if x[i]<a:
            h=list(hi); h[i]=a-1 if h[i] is None else min(h[i],a-1)
            if x[i]<=h[i]: yield tuple(x),tuple(h)
            x[i]=a


def in_boxes(n,boxes):
    return any(all(a<=x and (b is None or x<=b) for x,a,b in zip(n,l,h)) for l,h in boxes)


def truncation(boxes):
    return max([0]+[v for l,h in boxes for v in l+tuple(a+1 for a in h if a is not None)])


def literal_components(k,pairs):
    """Independent graph with all visible and invisible vertices, plus diagonals."""
    N=sum(a for a,b in pairs)
    X=list(compositions(N,k)); parent={(s,x):(s,x) for s in range(2) for x in X}
    def root(x):
        while parent[x]!=x:
            parent[x]=parent[parent[x]]; x=parent[x]
        return x
    def join(x,y): parent[root(x)]=root(y)
    for x,y in fixed_assignments(pairs,k-1):
        join((0,x+(N-sum(x),)),(1,y+(N-sum(y),)))
    C=len({root(x) for x in parent})
    ids={x:root(x) for x in parent}
    for x in X: join((0,x),(1,x))
    return C,len({root(x) for x in parent}),ids


def test():
    cases=[(2,all_cycles(1),()),(2,all_cycles(2),()),(3,[cycle((1,2))],()),
           (3,[cycle((2,))],((1,1),)),(2,[cycle((2,3)),cycle((1,))],()),
           (2,[cycle((1,2,3))],((1,1),)),(2,[cycle((2,3)),cycle((2,))],()),(2,[cycle((1,2,3)),cycle((2,3)),cycle((2,))],((1,1),))]
    total=vertices=0
    for k,H,F in cases:
        fam=Family(k,H,F).build(); num=fam.numerator(); old=fam.original_count
        assert len(fam.C.pending)==0
        # Check whole component partition, not just component count.
        stocks=list(product(range(5 if k==2 else 4),repeat=len(H)))
        records=[]
        for n in stocks:
            c,d,ids=literal_components(k,pairs_at(H,F,n))
            assert fam.count(n,num)==c,(k,H,F,n,c,fam.count(n,num))
            fwd={}; rev={}
            for (s,x),i in ids.items():
                nf=fam.normal(s,n,x)
                assert fwd.setdefault(i,nf)==nf
                assert rev.setdefault(nf,i)==i
            records.append((n,c,d)); total+=1; vertices+=len(ids)
        fam.augment(); num2=fam.numerator(); boxes=fam.failure_boxes(); T=truncation(boxes)
        for n,c,d in records:
            assert fam.count(n,num2)==d
            assert in_boxes(n,boxes)==(c!=d)
            assert in_boxes(tuple(min(a,T) for a in n),boxes)==(c!=d)
        print(f'k={k} W={fam.W} fixed={len(F)} G={len(fam.G)} rules={old}/{len(fam.C.rules)} '
              f'num={len(num)}/{len(num2)} boxes={len(boxes)} T={T} literal={len(records)}',flush=True)
    print(f'{total} complete literal component partitions; {vertices} vertices: PASS')

if __name__=='__main__': test()
