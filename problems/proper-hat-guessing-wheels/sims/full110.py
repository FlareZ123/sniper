#!/usr/bin/env python3
"""Compact exact full shared-table model for isolated ten-colour P5 separation.

F(s,h,b,a), T(s,h,a,c,b), M(h,b,d,c) are literal guesses. L/R are
pair-specific losing-prefix projections. All auxiliary constraints are direct
consequences of saturation. Product constraints are expressed via explicit
blocked-row selections rather than disjunctions over all 35 triples.
"""
from endpoint110 import CNF,graph,CORES
from itertools import combinations
import argparse,json
from pathlib import Path

def neg(x):
    if isinstance(x,bool):return not x
    return -x
class Cnf(CNF):
    def add(self,*lits):
        if any(x is True for x in lits):return
        self.cl.append(tuple(dict.fromkeys(x for x in lits if x is not False)))
    def exact(self,lits,k,guard=True):
        xs=list(lits);k-=sum(x is True for x in xs);xs=[x for x in xs if not isinstance(x,bool)]
        n=len(xs)
        if k<0 or k>n:self.add(neg(guard));return
        for a in combinations(xs,k+1):self.add(neg(guard),*(neg(x) for x in a))
        for a in combinations(xs,n-k+1):self.add(neg(guard),*a)
    def and2(self,z,x,y):self.add(-z,x);self.add(-z,y);self.add(z,neg(x),neg(y))
    def OR(self,key,xs):
        if any(x is True for x in xs):return True
        xs=[x for x in xs if x is not False]
        if not xs:return False
        if len(xs)==1:return xs[0]
        z=self.var(*key);self.add(-z,*xs)
        for x in xs:self.add(z,neg(x))
        return z
    def AND(self,key,xs):return neg(self.OR(key,[neg(x) for x in xs]))
    def eq(self,a,b,guard=True):self.add(neg(guard),neg(a),b);self.add(neg(guard),a,neg(b))

def build(E,mode='full',lowrank=True,glue=True,overlap=False,paths=True):
    q=range(10);N={h:set() for h in q}
    for h,k in E:N[h].add(k);N[k].add(h)
    C=Cnf();F={};T={};M={};V={}
    for h in q:
        if not N[h]:continue
        for b in q:
            if b==h:continue
            for s in range(2):
                f=[]
                for a in q:
                    if a in N[h] or a in (h,b):continue
                    F[s,h,b,a]=C.var('F',s,h,b,a);f.append(F[s,h,b,a])
                C.exact(f,1)
            for d in q:
                if d==h:continue
                ms=[]
                for c in q:
                    if c in N[h] or c in (h,b,d):continue
                    M[h,b,d,c]=C.var('M',h,b,d,c);ms.append(M[h,b,d,c])
                C.exact(ms,1)
                if mode=='full':
                    for s in range(2):
                        ts=[]
                        for c in q:
                            if c in (h,b,d):continue
                            T[s,h,b,d,c]=C.var('T',s,h,b,d,c);ts.append(T[s,h,b,d,c])
                        C.exact(ts,1)
    idx={frozenset(e):i for i,e in enumerate(E)}
    def f(s,h,b,a):return F.get((s,h,b,a),False)
    def t(s,h,a,c,b):return T.get((s,h,a,c,b),False)
    def m(h,b,d,c):return M.get((h,b,d,c),False)
    def v(i,s,c,b):return V.get((i,s,c,b),False)
    for i,(h,k) in enumerate(E):
        D=[a for a in q if a not in (h,k)]
        for s in range(2):
            for c in D:
                vs=[]
                for b in D:
                    if b==c:continue
                    V[i,s,c,b]=C.var('V',i,s,c,b);vs.append(V[i,s,c,b])
                C.exact(vs,4)
            for b in D:C.exact([v(i,s,c,b) for c in D],4)
        for c in D:
            for b in D:
                if b==c:continue
                for d in D:
                    if d==c:continue
                    x,y=m(h,b,d,c),m(k,b,d,c);l,r=v(i,0,c,b),v(i,1,c,d)
                    C.add(neg(x),l);C.add(neg(x),r);C.add(neg(y),l);C.add(neg(y),r)
                    C.add(neg(x),neg(y));C.add(-l,-r,x,y)
        # Pairwise orthogonality also follows from actual centre tables.
        for b in D:
            for d in D:
                z=[C.AND(('LR',i,b,d,c),[v(i,0,c,b),v(i,1,c,d)]) for c in D]
                C.exact(z,2)
        if lowrank:
            # Balanced-sign rank <=3: complement matching and duplicate
            # in one of four orientations (existing analytic rank lemma).
            opts=[C.var('orientation',i,s,tr) for s in range(2) for tr in range(2)]
            C.exact(opts,1)
            for s in range(2):
                for tr in range(2):
                    sel=opts[2*s+tr];match={};dups=[]
                    def a(x,y):return v(i,s,y,x) if tr else v(i,s,x,y)
                    for b,d in combinations(D,2):
                        z=C.var('match',i,s,tr,b,d);match[b,d]=match[d,b]=z;C.add(-z,sel)
                        y=C.var('dup',i,s,tr,b,d);dups.append(y);C.add(-y,sel)
                        for c in D:C.eq(a(b,c),neg(a(d,c)),z);C.eq(a(b,c),a(d,c),y)
                    for b in D:C.exact([match[b,d] for d in D if d!=b],1,sel)
                    C.add(-sel,*dups)
        for s in range(2):
            U={}
            for b in D:
                for a in D:
                    if a==b:U[b,a]=True;continue
                    x,y=f(s,h,b,a),f(s,k,b,a)
                    C.add(neg(x),neg(y));U[b,a]=C.OR(('U',i,s,b,a),[x,y])
            for a in D:C.exact([f(s,z,b,a) for b in D for z in (h,k)],2)
            repeat={}
            for c in D:
                for a in D:
                    z=[C.AND(('BU',i,s,c,a,b),[neg(v(i,s,c,b)),U[b,a]]) if b!=c else False for b in D]
                    p=C.var('repeat',i,s,c,a);repeat[c,a]=p
                    # product 1+repeat: direct cardinality, avoid huge clauses.
                    C.exact(z,1,neg(p));C.exact(z,2,p)
                    if mode=='full':
                        req={b:C.AND(('req',i,s,a,c,b),[neg(v(i,s,c,b)),neg(U[b,a])]) if b!=c else False for b in D}
                        # exact |Q| follows from B degree 3 and BU=1+repeat.
                        C.exact(list(req.values()),2,neg(p));C.exact(list(req.values()),1,p)
                        for b in D:C.add(neg(req[b]),t(s,h,a,c,b),t(s,k,a,c,b))
                        for z0 in (h,k):
                            for b in q:C.add(p,neg(t(s,z0,a,c,b)),req.get(b,False))
                C.exact([repeat[c,a] for a in D],1)
            for a in D:C.exact([repeat[c,a] for c in D],1)
            if overlap:
                O={}
                for b,d in combinations(D,2):
                    zlist=[C.AND(('overlap',i,s,b,d,a),[U[b,a],U[d,a]]) for a in D]
                    zlist=[z for z in zlist if z is not False]
                    for a in combinations(zlist,3):C.add(*(neg(x) for x in a))
                    o=C.var('overlap2',i,s,b,d);O[b,d]=O[d,b]=o
                    for a in combinations(zlist,2):C.add(*(neg(x) for x in a),o)
                    for j in range(len(zlist)):C.add(-o,*(x for k,x in enumerate(zlist) if j!=k))
                for b in D:
                    os=[O[b,d] for d in D if d!=b]
                    for a in combinations(os,3):C.add(*(-x for x in a))
                    C.add(*os)
    if glue:
        for h in q:
            for c in q:
                if c==h or c in N[h]:continue
                common=N[h]&N[c]
                for k in sorted(common):
                    i=idx[frozenset((h,k))]
                    for l in sorted(N[h]-{k}):
                        j=idx[frozenset((h,l))]
                        for s in range(2):
                            for b in q:
                                if b not in (h,k,l,c):C.add(neg(v(i,s,c,b)),v(j,s,c,b))
                            if l in common:C.eq(f(s,h,k,c),f(s,h,l,c))
    if paths:
        # For an even path whose endpoints cannot output c, alternating
        # center-hit rectangle indicators telescope on every common view.
        # Encode short such paths by forbidden bit-patterns; no new variables
        # besides indicators of the already required rank-one rectangles.
        for c in q:
            bad=N[c]|{c}
            pathlist=[]
            def dfs(p):
                if len(p)>=3 and p[-1] in bad and p[0]<p[-1]:pathlist.append(tuple(p));return
                if len(p)>=5:return
                for y in sorted(N[p[-1]]):
                    if y not in p:dfs(p+[y])
            for a in sorted(bad):dfs([a])
            # Endpoint zeros imply alternating equality for ANY length;
            # if c appears in the path, edges incident to it have y=0.
            for p in pathlist:
                if any(c==x for x in p):continue
                eids=[idx[frozenset((a,b))] for a,b in zip(p,p[1:])]
                for b in q:
                    if b in p or b==c:continue
                    for d in q:
                        if d in p or d==c:continue
                        zz=[C.AND(('rect',i,c,b,d),[v(i,0,c,b),v(i,1,c,d)]) for i in eids]
                        for mask in range(1<<len(zz)):
                            if sum((1 if j%2==0 else -1)*((mask>>j)&1) for j in range(len(zz)))!=0:
                                C.add(*(neg(z) if mask>>j&1 else z for j,z in enumerate(zz)))
    return C

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('signature');p.add_argument('output');p.add_argument('--mode',choices=['full','coupled'],default='full');p.add_argument('--no-lowrank',action='store_true');p.add_argument('--no-glue',action='store_true');p.add_argument('--no-paths',action='store_true');p.add_argument('--overlap',action='store_true');a=p.parse_args()
    E=graph(a.signature) if ',' in a.signature else [tuple(map(int,e)) for e in a.signature.split()];C=build(E,a.mode,not a.no_lowrank,not a.no_glue,a.overlap,not a.no_paths);C.write(a.output);Path(a.output+'.keys').write_text(json.dumps([[list(k),v] for k,v in C.names.items()]));print(a.signature,len(E),len(C.names),len(C.cl),E)
