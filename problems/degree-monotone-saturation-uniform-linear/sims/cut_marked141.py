#!/usr/bin/env python3
"""General finite marked-boundary model for matching cuts, no graph order cap.
K=(KA,KB) is the EXACT graph among ports and marked vertices on each shore.
At least one unmarked interior vertex on each shore is assumed.
"""
from functools import lru_cache
from itertools import permutations, product, combinations
import time
import cut_signature141 as c
from boundary_engine141 import Engine
M=c.M; P=c.PORTS; E=Engine(M)

class Model:
    def __init__(self,markers,K,opaque=False):
        self.markers=markers;self.K=tuple(tuple(sorted(set(tuple(sorted(e)) for e in side))) for side in K)
        self.allp=tuple(tuple(range(M+n)) for n in markers)
        self.U=M+max(markers)
        self.verts=[(s,i) for s in (0,1) for i in P]+[(s,i) for s in (0,1) for i in self.allp[s] if i>=M]
        self.vid={v:i for i,v in enumerate(self.verts)}
        self.A=[set() for _ in self.verts]
        for side in (0,1):
            for a,b in self.K[side]:
                x,y=self.vid[side,a],self.vid[side,b];self.A[x].add(y);self.A[y].add(x)
        for i in P:self.A[i].add(i+M);self.A[i+M].add(i)
        self.opaque=opaque
    def valid(self):
        if max(map(len,self.A))>3:return False
        def dfs(s,v,seen):
            for u in self.A[v]:
                if u==s and 3<=len(seen)<=6:return True
                if u not in seen and len(seen)<6 and dfs(s,u,seen|{u}):return True
            return False
        return not any(dfs(i,i,{i}) for i in range(len(self.A)))
    @lru_cache(None)
    def graphsig(self,words,side):
        v=[];ed=[]
        for w in words:
            q=len(v);v.extend(w);ed.extend((q+i,q+i+1) for i in range(len(w)-1))
        loc={x:i for i,x in enumerate(v) if x<self.U}
        for a,b in self.K[side]:
            x=tuple(sorted((loc[a],loc[b])))
            if x not in ed:ed.append(x)
        return E.sig(tuple(min(x,M) for x in v),tuple(sorted(ed)))
    @lru_cache(None)
    def sidewords(self,side,root,omit,X):
        rs,ri=self.verts[root];os,oi=self.verts[omit];K=set(self.K[side]);allp=self.allp[side]
        def adjacent(a,b):return tuple(sorted((a,b))) in K
        ends=[]
        for j in range(len(X)+1):
            if rs^(j&1)==side:ends.append((ri if j==0 else X[j-1], X[j] if j<len(X) else -1))
        U=[i for i in allp if i not in X and not(side==os and i==oi) and not(side==rs and i==ri)]
        out=set()
        for p in permutations(U):
            for lengths in c.comps(len(U),len(ends)):
                choices=[];z=0
                for (a,b),l in zip(ends,lengths):
                    mid=p[z:z+l];z+=l
                    if a==b:
                        if mid:break
                        choices.append(((a,),));continue
                    row=(a,)+mid+(() if b<0 else (b,))
                    gaps=[((),(self.U,)) if adjacent(i,j) else ((self.U,),) for i,j in zip(row,row[1:])]
                    W=[]
                    for gg in product(*gaps):
                        w=(row[0],)
                        for block,i in zip(gg,row[1:]):w+=block+(i,)
                        if b<0:
                            if not ((side!=os and oi<M and w[-1]==oi) or (side==os and adjacent(w[-1],oi))):W.append(w)
                            W.append(w+(self.U,))
                        else:W.append(w)
                    choices.append(W)
                else:
                    for words in product(*choices):
                        if not any(self.U in w for w in words):continue
                        if side==os:words=words+((oi,),)
                        assert sorted(x for w in words for x in w if x<self.U)==list(allp)
                        w=c.canonical(words);s=self.graphsig(w,side)
                        if s>=0 and not(self.opaque and s&E.through):out.add(s)
        return tuple(sorted(out))
    @lru_cache(None)
    def patterns(self,root,omit):
        rs,ri=self.verts[root];os,oi=self.verts[omit]
        result=set();Z=[i for i in P if i!=oi]
        for k in range(1,len(Z)+1):
            for X in permutations(Z,k):
                if ri in X and X[0]!=ri:continue
                for a,b in product(self.sidewords(0,root,omit,X),self.sidewords(1,root,omit,X)):
                    if not(E.cm(a)&b):result.add((a,b))
        keys=sorted(result,key=lambda p:(p[0].bit_count()+p[1].bit_count(),p))
        keep=[]
        for a,b in keys:
            if any(x&a==x and y&b==y for x,y in keep):continue
            keep.append((a,b))
        return tuple(keep)
    def demands(self):
        for a,b in combinations(range(len(self.verts)),2):
            if b in self.A[a]:continue
            if self.A[a]&self.A[b]:yield(a,b,1);yield(b,a,1)
            else:yield(a,b,0)
    def make_cnf(self,verbose=False):
        clauses=[];N=len(E.sigs)
        for i,comp in enumerate(E.compat):
            while comp:
                low=comp&-comp;comp-=low;j=low.bit_length()-1
                clauses.append((-(i+1),-(N+j+1)))
        var=2*N;rows=[]
        for a,b,one in self.demands():
            t=time.monotonic();opts=self.patterns(a,b)
            if not one:opts=tuple(sorted(set(opts)|set(self.patterns(b,a))))
            row=[]
            for x,y in opts:
                var+=1;row.append(var)
                for k,mask in enumerate((x,y)):
                    while mask:
                        low=mask&-mask;mask-=low;j=low.bit_length()-1
                        clauses.append((-var,k*N+j+1))
            clauses.append(tuple(row));rows.append((a,b,one,len(row)))
            if verbose:print('DEMAND',rows[-1],'seconds',time.monotonic()-t,flush=True)
            if not row:break
        return (var,clauses),rows
    def clear(self):
        self.graphsig.cache_clear();self.sidewords.cache_clear();self.patterns.cache_clear();E.sig.cache_clear();E.wordsigs.cache_clear();E.cm.cache_clear()
