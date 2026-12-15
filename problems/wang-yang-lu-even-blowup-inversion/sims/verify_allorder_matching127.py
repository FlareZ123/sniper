#!/usr/bin/env python3
"""Independent checks of A127 mixed-support tables and lazy matching clauses.

Uses direct GF(2) ranks on every small diagonal perturbation, and checks
that each recorded permutation difference is metabolic before accepting
its quotient shift.  No SAT solver is trusted by this verifier.
"""
import argparse
from collections import Counter
from functools import lru_cache
from pathlib import Path


def basis(vecs):
    p = {}
    for x in vecs:
        while x:
            h=x.bit_length()-1
            if h in p: x ^= p[h]
            else: p[h]=x; break
    return p


def reduce(x,p):
    for h in sorted(p,reverse=True):
        if x>>h&1: x ^= p[h]
    return x


def span(vs):
    a=[0]
    for v in vs: a += [x^v for x in a]
    return a


def rank(mat): return len(basis(mat))


def subsets(S):
    w=S
    while True:
        yield w
        if not w: return
        w=(w-1)&S


class Shape:
    def __init__(self,row):
        self.row=tuple(int(x,16) for x in row); self.n=n=len(row); self.D=n-4
        self.Z=[sum((x>>k&1)<<j for j,x in enumerate(self.row)) for k in range(4)]
        self.L=span(self.Z); self.p=basis(self.Z); assert len(self.p)==4
        self.free=[i for i in range(n) if i not in self.p]
        self.q=[]
        for x in range(1<<n):
            v=reduce(x,self.p)
            self.q.append(sum((v>>j&1)<<i for i,j in enumerate(self.free)))
        self.dual=[None]*4
        for x in range(1<<n):
            a=sum(((x&z).bit_count()&1)<<k for k,z in enumerate(self.Z))
            if a and a.bit_count()==1 and self.dual[a.bit_length()-1] is None: self.dual[a.bit_length()-1]=x
            if all(a is not None for a in self.dual): break
        self.H=list(basis((1<<i)^span(self.dual)[z] for i,z in enumerate(self.row)).values())
        assert len(self.H)==n-4 and all(all((h&z).bit_count()%2==0 for z in self.Z) for h in self.H)
        self.pairs=[[] for _ in range(1<<self.D)]
        for i in range(n):
            for j in range(i+1,n):
                p=(1<<i)|(1<<j); self.pairs[self.q[p]].append(p)

    def mixed_table(self):
        a={(l,0):3 for l in range(1,16)}
        for S in range(1,1<<self.n):
            h=S.bit_count()
            if h>9: continue
            c=basis(l for l,w in enumerate(self.L) if w&~S==0)
            cs=list(c.values()); d=len(cs)
            if h>2*d+1: continue
            assert h>=2*d
            Ls=[self.L[k] for k in cs]
            reps={self.q[w]:w for w in subsets(S) if self.q[w]}
            lim=2*d+1-h
            for q,w in reps.items():
                W=Ls+[w]
                # Directly enumerate every diagonal modification on S.  Rows
                # are formed by scalar products, not reduced feature vectors.
                changes=set()
                for E in subsets(S):
                    changes.add(tuple(sum(((x&y&E).bit_count()&1)<<j for j,y in enumerate(W)) for x in W))
                for l in range(1,16):
                    old=a.get((l,q),0)
                    if old==3:continue
                    b=[(c&l).bit_count()&1 for c in cs]
                    bottom=sum(x<<j for j,x in enumerate(b))
                    for norm in range(2):
                        if old>>norm&1: continue
                        G=[x<<d for x in b]+[bottom|(norm<<d)]
                        if any(rank(x^y for x,y in zip(G,M))<=lim for M in changes):
                            old|=1<<norm
                    if old:a[l,q]=old
        return a

    @lru_cache(maxsize=None)
    def shift(self,diag,order):
        n=self.n;assert sorted(order)==list(range(n));assert 0<=diag<1<<n
        pos=[order.index(i) for i in range(n)]
        K=[sum(int((i<j)!=(pos[i]<pos[j]))<<j for j in range(n) if i!=j)|(diag&(1<<i)) for i in range(n)]
        def mv(x):return sum(((x&v).bit_count()&1)<<i for i,v in enumerate(K))
        assert all(self.q[mv(h)]==0 for h in self.H), 'nonmetabolic order difference'
        return span([self.q[mv(a)] for a in self.dual])

    def verify_trace(self,cnf,trace):
        Y={};k=0
        for l in [1,2,4,8]+[i for i in range(1,16) if i&(i-1)]:
            Y[l]=list(range(k+1,k+self.D+1));k+=self.D+1
        lines=Path(cnf).read_text().splitlines();header=lines[0].split()
        assert header[:2]==['p','cnf'] and int(header[2])==k and int(header[3])==len(lines)-1
        traces=Path(trace).read_text().splitlines();count=Counter()
        assert len(traces)<=len(lines)-1
        for line,cl in zip(traces,lines[len(lines)-len(traces):]):
            actual=list(map(int,cl.split()));assert actual[-1]==0
            if line=='constant':
                assert any(x&y for i,x in enumerate(self.pairs[0]) for y in self.pairs[0][i+1:]);assert actual==[0];count['constant']+=1;continue
            l,m,x,y,diag,*p=map(int,line.split());assert 0<=l<m<=15 and 0<=x<1<<self.D and 0<=y<1<<self.D
            sh=self.shift(diag,tuple(p));a=x^sh[l];b=y^sh[m]
            assert l or x==0
            if l==0:
                # Unary cut: overlapping edges within one target, or with
                # the constant L-pairs. Rank deficiency is also forbidden.
                ok=b==0 or any(v&w for i,v in enumerate(self.pairs[b]) for w in self.pairs[b][i+1:]) or any(v&w for v in self.pairs[0] for w in self.pairs[b]);count['unary']+=1
            else:
                # Distinct quotient labels with the same target imply rank
                # <8; otherwise two genuinely distinct pairs overlap.
                ok=a==b or a==0 or b==0 or any(v&w for v in self.pairs[a] for w in self.pairs[b]);count['binary']+=1
            assert ok,(l,m,a,b)
            expect=[]
            for t,v in [(l,x),(m,y)]:
                if t:expect.extend(-a if v>>j&1 else a for j,a in enumerate(Y[t]))
            assert actual==expect+[0], 'CNF clause does not match witness'
        print('lazy witness checks PASS:',dict(count),'distinct metabolic differences',self.shift.cache_info().currsize)


def main():
    p=argparse.ArgumentParser();p.add_argument('rows');p.add_argument('--table',type=Path);p.add_argument('--cnf');p.add_argument('--trace');a=p.parse_args();sh=Shape(a.rows)
    if a.table:
        actual={}
        for line in a.table.read_text().splitlines():
            l,q,flag=map(int,line.split());assert (l,q) not in actual;actual[l,q]=flag
        exp=sh.mixed_table();assert actual==exp,(len(actual),len(exp),set(actual.items())^set(exp.items()))
        print('direct mixed-diagonal table PASS:',Counter(exp.values()))
    if a.cnf or a.trace:
        assert a.cnf and a.trace;sh.verify_trace(a.cnf,a.trace)

if __name__=='__main__': main()
