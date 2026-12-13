#!/usr/bin/env python3
"""Exact weighted common-cut marginal with whole-component lifting.

All coordinates use 0-based anchors, distinct heights, inclusive right ends.
No external libraries. Run --test for deterministic brute-force comparisons.
The NFA is evaluated on demand with memoized run/height states; local extension
weights use the common-palette independent-set grammar, not brute force except
for the prescribed deep vertices. Fixed-word marginal tests can ignore A properness.
"""
from functools import lru_cache
from itertools import product
from bisect import bisect_right
from collections import defaultdict
import random
import sys

COL = range(3)
NONE = -1

def third(a,b):
    assert a != b
    return 3-a-b

class Diagram:
    def __init__(self, h, e, w=None):
        n=len(h)
        assert len(set(h))==n and len(e)==n and all(i<=e[i]<n for i in range(n))
        self.h=tuple(h); self.e=tuple(e); self.n=n
        self.w=tuple(tuple(row) for row in (w if w is not None else [(1,1,1)]*n))
        assert len(self.w)==n and all(len(row)==3 and min(row)>=0 for row in self.w)
        self.adj=[set() for _ in range(n)]
        for i in range(n):
            for j in range(i+1,e[i]+1):
                if h[i]<h[j]:
                    self.adj[i].add(j); self.adj[j].add(i)
    def comps(self,vs):
        rem=set(vs); out=[]
        while rem:
            v=min(rem); rem.remove(v); todo=[v]; c=[v]
            while todo:
                x=todo.pop()
                for y in sorted(self.adj[x]&rem):
                    rem.remove(y); todo.append(y); c.append(y)
            out.append(tuple(sorted(c)))
        return out
    def bip(self,vs):
        vs=set(vs); b={}
        for v in sorted(vs):
            if v in b: continue
            b[v]=0; todo=[v]
            while todo:
                x=todo.pop()
                for y in self.adj[x]&vs:
                    if y in b:
                        if b[y]==b[x]: return None
                    else:
                        b[y]=1-b[x]; todo.append(y)
        return b
    def brute(self,vs=None, fixed=None, charge_fixed=True):
        vs=tuple(range(self.n) if vs is None else vs); fixed=dict(fixed or {})
        if any(c==fixed[u] for v,c in fixed.items() for u in self.adj[v]&fixed.keys() if u<v): return 0
        ans=1
        if charge_fixed:
            for v,c in fixed.items(): ans*=self.w[v][c]
        if not ans:return 0
        free=[v for v in vs if v not in fixed]
        free.sort(key=lambda v:-len(self.adj[v]))
        def go(t):
            if t==len(free):return 1
            v=free[t]; total=0
            for c in COL:
                if self.w[v][c] and not any(fixed.get(u)==c for u in self.adj[v]):
                    fixed[v]=c; total+=self.w[v][c]*go(t+1); del fixed[v]
            return total
        return ans*go(0)


def common_palette(D,vs,weights,a):
    """All positive alternatives to a are at most one per vertex.
    Score counts edges whose two alternatives coincide and which have an a-end.
    A selected set (a-colored vertices) is independent, so each such edge pays
    at most one. Highest-selected vertex splits the anchor interval exactly.
    """
    vs=tuple(sorted(vs)); m=len(vs)
    if not m:return 1
    alt=[]
    for v in vs:
        opts=[c for c in COL if c!=a and weights[v][c]>0]
        assert len(opts)<=1
        alt.append(opts[0] if opts else next(c for c in COL if c!=a))
    fdeg=[0]*m; F=0
    for i in range(m):
        for j in range(i+1,m):
            if alt[i]==alt[j] and vs[j] in D.adj[vs[i]]:
                fdeg[i]+=1; fdeg[j]+=1; F+=1
    order=sorted(range(m),key=lambda i:D.h[vs[i]])
    rank={v:i for i,v in enumerate(order)}
    end=[bisect_right(vs,D.e[v])-1 for v in vs]
    no=[[1]*(m+1) for _ in range(m+1)]
    for i in range(m):
        for j in range(i,m):no[i][j+1]=no[i][j]*weights[vs[j]][alt[j]]
    # Return (best score, sum of weights at best score); count 0 denotes impossible.
    @lru_cache(None)
    def dp(l,r,H):
        best=0; cnt=no[l][r]
        for i in range(l,r):
            w=weights[vs[i]][a]
            if not w or rank[i]>H or end[i]>=r:continue
            L=dp(l,i,rank[i]-1); R=dp(i+1,r,rank[i]-1)
            z=w*L[1]*R[1]
            if not z:continue
            s=fdeg[i]+L[0]+R[0]
            if not cnt or s>best:best,cnt=s,z
            elif s==best:cnt+=z
        return best,cnt
    s,c=dp(0,m,m-1)
    return c if s==F else 0


def extension_weight(D,C,S,labels,a,b):
    """Weight of the whole right component with its connected scoped graph
    assigned orientation b in the palette excluding a. Enumerate only deep vertices.
    """
    palette=tuple(c for c in COL if c!=a)
    col={v:palette[labels[v]^b] for v in S}
    w=1
    for v,c in col.items():w*=D.w[v][c]
    if not w:return 0
    U=set(C)-set(S)
    deep=sorted(v for v in U if not (D.adj[v]&col.keys()))
    shallow=sorted(U-set(deep)); total=0
    for word in product(COL,repeat=len(deep)):
        dc=dict(zip(deep,word)); ww=w
        for v,c in dc.items():
            ww*=D.w[v][c]
            if any(dc.get(u)==c for u in D.adj[v] if u<v):ww=0;break
        if not ww:continue
        cc=col|dc; sw={}
        for v in shallow:
            bans={cc[u] for u in D.adj[v]&cc.keys()}
            sw[v]=tuple(D.w[v][c] if c not in bans else 0 for c in COL)
        total+=ww*common_palette(D,shallow,sw,a)
    return total

class LiftedMarginal:
    """Marginal over A (all A anchors precede R) for whole lifted components.
    Scoped vertices of every nonempty-scope component must induce a connected
    bipartite graph. A word is counted only if each such scope lies in a single
    maximal same-color minimum-reaching-stem run. Same minimum stem throughout
    each scope is a simple sufficient condition for all words to be counted.
    Components with empty scope are independent and counted directly here.
    """
    def __init__(self,D,A,R):
        self.D=D;self.A=tuple(sorted(A,key=lambda v:-D.h[v]));self.R=tuple(sorted(R))
        assert not A or not R or max(A)<min(R)
        self.minidx={}
        for v in R:
            hits=[i for i,u in enumerate(self.A) if v in D.adj[u]]
            if hits:self.minidx[v]=max(hits)
        self.S=tuple(sorted(self.minidx));self.spos={v:i for i,v in enumerate(self.S)}
        self.C=[];self.scopes=[];self.labels=[];self.weight=[];self.independent=1
        self.impossible=False;self.deep=0
        for C in D.comps(R):
            S=tuple(v for v in C if v in self.minidx)
            if not S:
                self.independent*=D.brute(C);self.deep=max(self.deep,len(C));continue
            assert len(D.comps(S))==1, ('disconnected scope',C,S)
            labels=D.bip(S)
            if labels is None:self.impossible=True;return
            self.C.append(C);self.scopes.append(S);self.labels.append(labels)
            self.deep=max(self.deep,sum(not(D.adj[v]&set(S)) for v in C if v not in S))
            self.weight.append({(a,b):extension_weight(D,C,S,labels,a,b) for a in COL for b in (0,1)})
        self.span=[(self.spos[S[0]],self.spos[S[-1]]) for S in self.scopes]
        self.cutok=[not any(l<i<=r for l,r in self.span) for i in range(len(self.S)+1)]
        self.same_min=all(len({self.minidx[v] for v in S})==1 for S in self.scopes)
        self.ends=[tuple(sorted({-1}|{D.e[u] for u in self.A[t:]})) for t in range(len(self.A)+1)]

    def run_pure(self,word):
        # word is in decreasing A height order
        r=[]; j=-1; prev=-1
        for v in self.S:
            c=word[self.minidx[v]]
            if c!=prev:j+=1;prev=c
            r.append(j)
        return all(r[l]==r[t] for l,t in self.span)

    def count(self,word=None,proper_A=False,charge_A=False):
        D=self.D;A=self.A;S=self.S;M=len(A);n=D.n
        if self.impossible or not self.independent:return 0
        if word is not None:
            word=tuple(word);assert len(word)==M
            if not self.run_pure(word):return 0
        if proper_A:assert all(D.e[u]>=max(A,default=-1) for u in A)
        # Color-specific suffix maxima Y are guessed and checked backwards;
        # optionally enforce a fixed input word or common-cut properness/weights.
        if word is not None:
            YY=[None]*(M+1);YY[M]=(-1,-1,-1)
            for t in range(M-1,-1,-1):
                y=list(YY[t+1]);c=word[t];y[c]=max(y[c],D.e[A[t]]);YY[t]=tuple(y)
            initials=[YY[0]]
        else:
            initials=[y for y in product(self.ends[0],repeat=3) if max(y)==max(self.ends[0])]
        def stem_moves(t,Y,P,forced=None):
            u=A[t];ee=D.e[u]
            choices=COL if forced is None else (forced,)
            for c in choices:
                if word is not None and word[t]!=c:continue
                if proper_A and u<=P[c]:continue
                if ee>Y[c]:continue
                w=D.w[u][c] if charge_A else 1
                if not w:continue
                p=list(P)
                if proper_A:p[c]=u
                opts=self.ends[t+1] if ee==Y[c] else (Y[c],)
                for v in opts:
                    if max(ee,v)!=Y[c]:continue
                    y=list(Y);y[c]=v;y=tuple(y)
                    if any(vv not in self.ends[t+1] for vv in y):continue
                    if word is not None and y!=YY[t+1]:continue
                    yield c,y,tuple(p),w

        @lru_cache(None)
        def tail(t,Y,P):
            if t==M:return int(Y==(-1,-1,-1))
            return sum(w*tail(t+1,y,p) for c,y,p,w in stem_moves(t,Y,P))

        @lru_cache(None)
        def runs(end,upper,following,required,Y,P):
            if end<0:return tail(upper,Y,P)
            total=0
            for start in range(end,-1,-1):
                if not self.cutok[start]:continue
                low=self.minidx[S[start]]
                if low<upper:continue
                if any(not (upper<=self.minidx[v]<=low) for v in S[start:end+1]):continue
                # The previous run must use a different minimum-stem event.
                if start and self.minidx[S[start-1]]<=low:continue
                if end+1<len(S) and self.minidx[S[end+1]]>=upper:continue
                # Height interval H is open at both distinct A-stem boundaries.
                lh=D.h[A[low]];uh=D.h[A[upper-1]] if upper else float('inf')
                H={v for v in S if lh<D.h[v]<uh}
                if any(self.spos[v]>end for v in H):continue
                for c in COL:
                    if c==following or (required!=-1 and c!=required):continue
                    if word is not None and any(word[self.minidx[v]]!=c for v in S[start:end+1]):continue
                    for prev in ((-1,) if not start else tuple(q for q in COL if q!=c)):
                        if word is not None and start and word[self.minidx[S[start-1]]]!=prev:continue
                        fixed={};dyn=[];constant=1
                        # Higher-block vertices from an earlier run have forced third color.
                        if any(self.spos[v]<start for v in H):
                            if prev==-1:continue
                            fixed.update({v:third(prev,c) for v in H if self.spos[v]<start})
                        ok=True
                        for k,(l,r) in enumerate(self.span):
                            if not(start<=l and r<=end):continue
                            Q=self.scopes[k];label=self.labels[k];palette=tuple(q for q in COL if q!=c)
                            high=[v for v in Q if D.h[v]>uh]
                            if high:
                                assert following!=-1
                                pin=third(c,following)
                                bs=[b for b in (0,1) if all(palette[label[v]^b]==pin for v in high)]
                                if len(bs)!=1:ok=False;break
                                b=bs[0];constant*=self.weight[k][c,b]
                                fixed.update({v:palette[label[v]^b] for v in Q if v in H})
                            else:
                                assert all(v in H for v in Q)
                                dyn.append(k)
                        if not ok or not constant:continue
                        # Every H vertex either fixed or belongs to one whole dynamic scope.
                        assert set(fixed)|{v for k in dyn for v in self.scopes[k]}==H
                        must={self.minidx[v]:c for v in S[start:end+1]}
                        # Each dynamic scope is assigned at its first geometric stem event.
                        first={k:min(t for t in range(upper,low+1) if any(v in D.adj[A[t]] for v in self.scopes[k])) for k in dyn}
                        palette=tuple(q for q in COL if q!=c)
                        @lru_cache(None)
                        def classify(t,y):
                            theta=D.h[A[t]] if t<M else -float('inf')
                            mm=max(y[q] for q in palette)
                            out={};live=None
                            for k in dyn:
                                if first[k]>=t:continue
                                Q=self.scopes[k];lab=self.labels[k]
                                if Q[0]>mm:out[k]=('F',-1);continue
                                bs=[b for b in (0,1) if all(not(D.h[v]>theta and v<=y[palette[lab[v]^b]]) for v in Q)]
                                if not bs:return None,None
                                if len(bs)==1:out[k]=('P',bs[0])
                                else:
                                    assert live is None, ('two live',dyn,t,y,k,live)
                                    live=k;out[k]=('L',-1)
                            return out,live
                        @lru_cache(None)
                        def seg(t,y,p,bit):
                            old,oldlive=classify(t,y)
                            if old is None:return 0
                            if (oldlive is None)!=(bit==-1):return 0
                            if t==low+1:
                                assert oldlive is None
                                if any(v<=y[q] for v,q in fixed.items()):return 0
                                return runs(start-1,t,c,prev,y,p)
                            total2=0;u=A[t]
                            for q,yy,pp,ww in stem_moves(t,y,p,must.get(t)):
                                if any(q==cc and v in D.adj[u] for v,cc in fixed.items()):continue
                                new,newlive=classify(t+1,yy)
                                if new is None:continue
                                for nb in ((-1,) if newlive is None else (0,1)):
                                    fac=ww
                                    for k,(typ,bpin) in new.items():
                                        oldstate=old.get(k)
                                        if oldstate and oldstate[0]=='F':
                                            assert typ=='F';continue
                                        if oldstate:
                                            b=bit if oldstate[0]=='L' else oldstate[1];choices=(b,)
                                        else:choices=(0,1)
                                        s=0
                                        for b in choices:
                                            if typ=='P' and b!=bpin:continue
                                            if typ=='L' and b!=nb:continue
                                            if any(v in D.adj[u] and palette[self.labels[k][v]^b]==q for v in self.scopes[k]):continue
                                            s+=1 if oldstate else self.weight[k][c,b]
                                        fac*=s
                                        if not fac:break
                                    if fac:total2+=fac*seg(t+1,yy,pp,nb)
                            return total2
                        total+=constant*seg(upper,Y,P,-1)
            return total
        return self.independent*sum(runs(len(S)-1,0,-1,-1,y,(-1,-1,-1)) for y in initials)


def family(q,m):
    """2-connected family. X consists of q independent edges plus one stem s.
    Each right C_i has low scoped leaves, high scoped center, and unscoped K_m,m.
    U neighborhoods are m distinct nested prefixes of the leaves.
    """
    assert q>=1 and m>=2
    names=[];h={};end={}
    step=8*m+20
    def add(name,height,last=None):names.append(name);h[name]=height;end[name]=last or name
    add('s',q*step+1,('D',q-1))
    for i in reversed(range(q)):
        base=i*step
        add(('u',i),base+3*m+3,('c',i))
        add(('v',i),base+5*m+5,('D',i))
    p='p';add(p,q*step+2*q+10)
    A=tuple(range(len(names)))
    for i in range(q):
        base=i*step
        for j in range(m):add(('U',i,j),base+m-j,('l',i,j))
        for j in range(m):add(('V',i,j),base+2*m+1-j,('l',i,j))
        for j in range(m):add(('l',i,j),base+4*m+4-j,('c',i))
        add(('c',i),q*step+2+2*i)
        add(('D',i),q*step+3+2*i)
    ix={v:i for i,v in enumerate(names)}
    D=Diagram([h[v] for v in names],[ix[end[v]] for v in names])
    return D,A,tuple(range(len(A),D.n)),ix


def test():
    rng=random.Random(551213)
    paltests=0;wordtests=0;fulltests=0;restricted=0;lifted=0
    for n in range(1,10):
        for _ in range(70):
            h=rng.sample(range(3*n),n);e=[rng.randrange(i,n) for i in range(n)]
            w=[[rng.randrange(4) for _ in COL] for i in range(n)]
            a=rng.randrange(3)
            for row in w:row[rng.choice([c for c in COL if c!=a])]=0
            D=Diagram(h,e,w)
            assert common_palette(D,range(n),dict(enumerate(w)),a)==D.brute(),(n,h,e,w)
            paltests+=1
    for n in range(2,12):
        for _ in range(100):
            k=rng.randrange(1,min(5,n))
            h=rng.sample(range(3*n),n)
            e=[rng.randrange(max(i,k-1),n) for i in range(n)]
            w=[[rng.randrange(3) for _ in COL] for i in range(n)]
            D=Diagram(h,e,w);A=tuple(range(k));R=tuple(range(k,n))
            # Skip disconnected scopes (outside theorem).
            try:L=LiftedMarginal(D,A,R)
            except AssertionError:continue
            if L.impossible:continue
            if L.same_min and L.deep:lifted+=1
            for _ in range(3):
                word=tuple(rng.randrange(3) for _ in A)
                fixed=dict(zip(L.A,word))
                # Marginal ignores internal A edges; use literal R brute and A bans.
                bans=[[D.w[v][c] if all(fixed.get(u)!=c for u in D.adj[v]&fixed.keys()) else 0 for c in COL] for v in range(n)]
                E=Diagram(h,e,bans)
                expected=E.brute(R) if L.run_pure(word) else 0
                got=L.count(word)
                assert got==expected,(n,k,h,e,w,word,L.scopes,L.minidx,got,expected)
                wordtests+=1
                if not L.run_pure(word):restricted+=1
            # Full unknown A word with common-cut properness and weights.
            if k<=3:
                expected=0
                for word in product(COL,repeat=k):
                    if not L.run_pure(word):continue
                    fixed=dict(zip(L.A,word))
                    expected+=D.brute(fixed=fixed)
                got=L.count(proper_A=True,charge_A=True)
                assert got==expected,(n,k,h,e,w,L.scopes,L.minidx,got,expected)
                fulltests+=1
    for q,m in [(1,2),(2,2),(2,3),(3,2)]:
        D,A,R,ix=family(q,m); L=LiftedMarginal(D,A,R)
        assert L.same_min and L.deep==0
        assert all(len(D.comps(set(range(D.n))-{v}))==1 for v in range(D.n))
        # Fix arbitrary pivot/X word; exact expected marginal 2^q times D_q choices.
        for bits in product((0,1),repeat=q+1):
            fixed={ix['p']:2,ix['s']:bits[-1]}
            for i in range(q):fixed[ix['u',i]]=bits[i];fixed[ix['v',i]]=1-bits[i]
            expected=2**q*(2 if fixed[ix['v',q-1]]==fixed[ix['s']] else 1)
            got=L.count(tuple(fixed[v] for v in L.A))
            assert got==expected,(q,m,bits,got,expected)
        if q<=1:
            assert L.count(proper_A=True,charge_A=True)==9*4**q
    print('PASS common-palette brute comparisons:',paltests)
    print('PASS fixed-word marginals:',wordtests,'restricted nonpure words:',restricted)
    print('PASS full unknown-word NFA sums:',fulltests,'same-min deep instances:',lifted)
    print('PASS 2-connected family all X orientations q<=3,m<=3 and full q=1 count')

if __name__=='__main__':
    test()
