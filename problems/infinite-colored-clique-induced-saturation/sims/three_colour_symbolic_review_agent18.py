#!/usr/bin/env python3
"""Independent bounded-mask verifier: fixed exceptional labels, bitset cuts,
forward-checking CSP. No imports from the original verifier."""
from itertools import combinations, product, permutations
from collections import Counter
from functools import lru_cache
C=(0,1,2)

def indices(mask):
    while mask:
        t=mask&-mask;yield t.bit_length()-1;mask-=t

def enumerate_skeletons(sizes,a):
    own=tuple(c for c,n in enumerate(sizes) for _ in range(n));w=len(own)
    pairs=list(combinations(range(w),2));groups=[tuple(i for i in range(w) if own[i]==c) for c in C]
    for internal in product(C,repeat=len(pairs)):
        base=dict(zip(pairs,internal))
        cap=[2-sum(base[min(i,j),max(i,j)]!=own[i] for j in range(w) if own[j]!=own[i]) for i in range(w)]
        if min(cap)<0:continue
        for e in range(sum(cap)+1):
            opts=[[row for row in product(C,repeat=e) if sum(c!=own[i] for c in row)<=cap[i]] for i in range(w)]
            for rows in product(*opts):
                first=[next((i for i in range(w) if rows[i][j]!=own[i]),w) for j in range(e)]
                if w in first or first!=sorted(first):continue
                cross={(i,w+j):rows[i][j] for i in range(w) for j in range(e)}
                for inner in product(C,repeat=e*(e-1)//2):
                    h=base|cross|dict(zip(combinations(range(w,w+e),2),inner));cuts=[[] for _ in C]
                    for d in C:
                        covered=set()
                        for k in (1,2):
                            for A in combinations(groups[d],k):
                                N=tuple(j for j in range(w+e) if j not in A and any(h[min(i,j),max(i,j)]!=d for i in A))
                                if len(N)>2 or (len(N)==2 and h[N]!=a):continue
                                cuts[d].append((A,N));covered.update(A)
                        if covered!=set(groups[d]):break
                    else:yield own,h,e,cuts

class Cert:
    def __init__(self,own,h,e,a,cuts,types,counts,large,palette=7,known=0):
        self.own,self.a,self.cut_templates=own,a,cuts;self.w,self.b=len(own),len(own)+e
        self.types,self.large,self.palette,self.known=types,frozenset(large),palette,known
        self.t=tuple(t for t,k in enumerate(counts) for _ in range(k));self.n=self.b+len(self.t)
        self.full=(1<<self.n)-1;self.bounded=(1<<self.b)-1;self.anchors=(1<<self.w)-1
        self.m=[[0]*self.n for _ in range(self.n)]
        for i,j in combinations(range(self.n),2):
            if j<self.b:m=1<<h[i,j]
            elif i<self.w:m=1<<own[i]
            elif i<self.b:m=types[self.t[j-self.b]][i-self.w]
            else:m=palette
            self.m[i][j]=self.m[j][i]=m
        self.kind=tuple(range(self.b))+tuple(self.n+t for t in self.t)
        self.noncolor=[[sum(1<<j for j in range(self.n) if i!=j and not self.m[i][j]&(1<<c)) for i in range(self.n)] for c in C]
        self.singleton=[[sum(1<<j for j in range(self.n) if i!=j and self.m[i][j]==(1<<c)) for i in range(self.n)] for c in C]
        self.bigmask=sum(1<<i for i in range(self.b,self.n) if self.t[i-self.b] in self.large)
    @lru_cache(None)
    def nt(self,D,original,d,i,j):
        if not self.m[i][j]&(1<<d):return True
        if original:
            ti=self.own[i] if i<self.w else -1;tj=self.own[j] if j<self.w else -1
            if ti!=tj:return True
        return any(not(self.m[i][k]&self.m[j][k]) for k in indices(D&~(1<<i|1<<j)))
    @lru_cache(None)
    def twin_options(self,D,original,i):
        return tuple(d for d in C if any(not self.nt(D,original,d,i,j) for j in indices(D&~(1<<i))))+(-1,)
    @lru_cache(None)
    def cuts(self,D,a,c,original):
        res=[]
        if original:
            for A0,S0 in self.cut_templates[c]:
                A=sum(1<<i for i in A0);S=sum(1<<i for i in S0);rem=D&~(A|S)
                for k in range(3-len(S0)):
                    for T in combinations(indices(rem),k):
                        s=S|sum(1<<i for i in T)
                        if s.bit_count()==2:
                            i,j=indices(s)
                            if not self.m[i][j]&(1<<a):continue
                        B=D&~(A|s)
                        if B:res.append((A,tuple(indices(s)),B))
            return tuple(res)
        for k in (0,1,2):
            for S in combinations(indices(D),k):
                if k==2 and not self.m[S[0]][S[1]]&(1<<a):continue
                V=D&~sum(1<<i for i in S);comps=[];rem=V
                while rem:
                    todo=rem&-rem;comp=todo;rem^=todo
                    while todo:
                        bit=todo&-todo;todo^=bit;u=bit.bit_length()-1
                        nxt=rem&self.noncolor[c][u];rem^=nxt;todo|=nxt;comp|=nxt
                    comps.append(comp)
                if len(comps)<2:continue
                Aset=[0]
                for part in comps[1:]:Aset += [s|part for s in Aset]
                res.extend((A,S,V^A) for A in Aset[1:])
        return tuple(res)
    @lru_cache(None)
    def labels(self,D,R):
        rmask=(1<<R[0])|(1<<R[1]);individual=list(indices(D&~(rmask|self.bigmask)))
        pools=sorted({self.kind[i] for i in indices(D&self.bigmask)})
        return tuple(individual+pools)
    def lmask(self,i,j,d):
        n=self.n
        if i<n and j<n:return 1<<d if i==j else self.m[i][j]
        if i>=n and j>=n:return self.palette | ((1<<d) if i==j else 0)
        p,k=(i,j) if i>=n else (j,i)
        if k<self.w:return 1<<self.own[k]
        if k<self.b:return self.types[p-n][k-self.w]
        return self.palette
    @lru_cache(None)
    def embedding(self,D,original,A,S,R,d):
        V=tuple(indices(A));L=self.labels(D,R);nl=len(L)
        if not L:return False
        LM=[[self.lmask(i,j,d) for j in L] for i in L]
        for RR in permutations(R,len(S)):
            domains={u:sum(1<<i for i,l in enumerate(L) if all(self.m[u][s]&self.lmask(l,r,d) for s,r in zip(S,RR))) for u in V}
            if any(not v for v in domains.values()):continue
            @lru_cache(None)
            def compatible(u,v,i):
                p=self.m[u][v];good=sum(1<<j for j in range(nl) if p&LM[i][j])
                if L[i]<self.n and self.nt(D,original,d,u,v):good&=~(1<<i)
                return good
            def rec(dom):
                if not dom:return True
                u=min(dom,key=lambda v:dom[v].bit_count())
                if not dom[u]:return False
                for i in indices(dom[u]):
                    nxt={v:msk&compatible(u,v,i) for v,msk in dom.items() if v!=u}
                    if all(nxt.values()) and rec(nxt):return True
                return False
            if rec(domains):return True
        return False
    @lru_cache(None)
    def safe(self,D,a,b,original=False):
        cuts=[self.cuts(D,a,c,original) for c in C]
        if any(not t for t in cuts):return True
        seen=set()
        for i,j in combinations(indices(D),2):
            if self.m[i][j]!=(1<<b):continue
            typ=(self.kind[i],self.kind[j]);R=(i,j)
            if typ in seen:continue
            seen.add(typ)
            possible=tuple(set((p,q)) for p in self.twin_options(D,original,i) for q in self.twin_options(D,original,j));good=set()
            for d in C:
                for cutlist in cuts:
                    if all(not self.embedding(D,original,A,S,R,d) and not self.embedding(D,original,B,S,R,d) for A,S,B in sorted(cutlist,key=lambda row:min(row[0].bit_count(),row[2].bit_count()))):
                        good.add(d);break
                if good and all(good-forbidden for forbidden in possible):return True
        return False
    def pure(self,D):
        for i,j in combinations(indices(D&self.anchors),2):
            if self.own[i]==self.own[j]:continue
            M=D&~(1<<i|1<<j)
            if M.bit_count()>=3 and (M&~self.singleton[self.own[i]][i])==0 and (M&~self.singleton[self.own[j]][j])==0:return True
        return False
    def surj(self,D):
        colors=self.known
        for c in C:
            if any(self.singleton[c][i]&D for i in indices(D)):colors|=1<<c
        return colors==7
    @lru_cache(None)
    def addable(self,D,X,z):
        for d in C:
            other=[c for c in C if c!=d];caps=[]
            for c in other:
                possible=X&~self.noncolor[c][z];caps.append(float('inf') if possible&self.bigmask else possible.bit_count())
            if all((D&self.singleton[other[0]][u]).bit_count()>caps[0] or (D&self.singleton[other[1]][u]).bit_count()>caps[1] or (D&self.noncolor[d][u]).bit_count()>sum(caps) for u in indices(D)):return True
        return False
    @lru_cache(None)
    def extend(self,D,X):
        if X==self.full:return True
        return any(self.addable(D,X,z) and self.extend(D,X|(1<<z)) for z in indices(self.bounded&~X))
    def verdict(self):
        for k in range(1,self.b):
            for omit in combinations(range(self.b),k):
                D=self.full^sum(1<<i for i in omit)
                if not D&self.anchors or not self.surj(D) or not self.extend(D,D):continue
                if self.pure(D) or all(self.safe(D,a,b) for a,b in permutations(C,2)):return 'extension'
        if all(self.safe(self.full,self.a,b,True) for b in C if b!=self.a):return 'direct'
        return 'residual'
    @classmethod
    def clear(cls):
        for name in ('nt','twin_options','cuts','labels','embedding','safe','addable','extend'):getattr(cls,name).cache_clear()

def sig(h):return ''.join(str(h[k]) for k in sorted(h))
def refine(own,h,a,cuts):
    stats=Counter()
    for counts in product(range(5),repeat=3):
        if sum(counts)<5 and 4 not in counts:continue
        for P in range(1,8):
            m=Cert(own,h,1,a,cuts,((1,),(2,),(4,)),counts,{i for i,k in enumerate(counts) if k==4},P,P)
            v=m.verdict();stats[v]+=1;m.clear()
            if v=='residual':raise AssertionError((own,sig(h),a,counts,P))
    return stats

def main():
    for sizes,a,nmin in [((1,1,1),0,9),((2,1,1),0,10),((2,1,1),1,10)]:
        counts=Counter();res=[]
        for own,h,e,cuts in enumerate_skeletons(sizes,a):
            g=nmin-len(own)-e;assert e<=3 and g>=3
            m=Cert(own,h,e,a,cuts,((7,)*e,),(g,),{0});v=m.verdict();counts[v]+=1;m.clear()
            if v=='residual':
                res.append((sig(h),e));print('residual',sizes,a,sig(h),e,flush=True)
                if e==1:print('refined',dict(refine(own,h,a,cuts)),flush=True)
                elif e==0:assert sizes==(1,1,1) and sig(h) in {'021','102'}
                else:assert sizes==(2,1,1) and a==1 and e==2 and sig(h)=='112001200101211'
        print('family',sizes,a,dict(counts),res,flush=True)
    print('PASS independent bounded-mask verification',flush=True)

if __name__=='__main__':main()
