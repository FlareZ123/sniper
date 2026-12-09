#!/usr/bin/env python3
"""Literal diagnostic for the one-P mobile-vacancy theorem. Python stdlib only.
P=-1. Non-P labels are actual labels, not distinct occurrence tokens.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random
P = -1

class Solver:
    def __init__(self, src, dst, lines):
        self.x = [set(r) for r in src]
        self.y = [set(r) for r in dst]
        self.lines = [set(l) for l in lines]
        self.k = len(src)
        self.f = next(i for i,r in enumerate(self.y) if P in r)
        self.trace = []
        self.stats = Counter()
        assert len(dst)==self.k and sum(P in r for r in self.x)==sum(P in r for r in self.y)==1
        assert all(self.ok(r) for r in self.x+self.y)
        assert Counter(e for r in self.x for e in r)==Counter(e for r in self.y for e in r)
        self.w0 = self.W()
        self.gF = len((self.x[self.f]&self.y[self.f])-{P})
        self.g0 = len((self.x[self.vacancy()]&self.y[self.vacancy()])-{P})
        self.initially_aligned = self.vacancy()==self.f

    def ok(self,r):
        return len(r)==3 and (P in r or not any(r <= l for l in self.lines))

    def d(self,i): return len((self.x[i]-self.y[i])-{P})
    def W(self): return sum(self.d(i) for i in range(self.k))
    def vacancy(self): return next(i for i,r in enumerate(self.x) if P in r)
    def swap(self,i,a,j,b):
        assert i!=j and a in self.x[i]-self.x[j] and b in self.x[j]-self.x[i], (i,a,j,b,self.x)
        ri=(self.x[i]-{a})|{b}; rj=(self.x[j]-{b})|{a}
        assert self.ok(ri) and self.ok(rj), (i,a,j,b,self.x,self.lines)
        self.x[i],self.x[j]=ri,rj
        self.trace.append((i,a,j,b))

    def edges(self, only=None):
        ed=defaultdict(list)
        for i,r in enumerate(self.x):
            for a in sorted((r-self.y[i])-{P}):
                for b in sorted((self.y[i]-r)-{P}):
                    if (only is None or a in only and b in only) and self.ok((r-{a})|{b}):
                        ed[a].append((i,a,b))
        return ed

    def cycle(self,pivot=None,only=None):
        """Shortest directed label-simple cycle containing a pivot slot."""
        ed=self.edges(only); best=None
        for a in sorted(ed):
            for e in ed[a]:
                if pivot is not None and e[0]!=pivot: continue
                b=e[2]; todo=deque([b]); prev={b:None}
                while todo and a not in prev:
                    v=todo.popleft()
                    for z in ed[v]:
                        if z[2] not in prev:
                            prev[z[2]]=z; todo.append(z[2])
                if a not in prev: continue
                path=[]; v=a
                while v!=b:
                    z=prev[v]; path.append(z); v=z[1]
                c=[e]+path[::-1]
                if best is None or len(c)<len(best): best=c
        return best

    def check_cycle(self,c):
        assert len(c)>=2 and len({a for _,a,_ in c})==len(c)
        by=defaultdict(list)
        for t,(i,a,b) in enumerate(c):
            assert b==c[(t+1)%len(c)][1]
            assert a in self.x[i]-self.y[i] and b in self.y[i]-self.x[i]
            by[i].append((a,b))
        target=[set(r) for r in self.x]
        for i,z in by.items():
            for mask in range(1<<len(z)):
                r=(self.x[i]-{a for j,(a,b) in enumerate(z) if mask>>j&1})|{b for j,(a,b) in enumerate(z) if mask>>j&1}
                assert self.ok(r), ('subset',c,i,mask,self.x,self.y,self.lines)
                if mask==(1<<len(z))-1: target[i]=r
        return target

    def pivot_path(self,c):
        """First slot is a free (or L-free-like) pivot, appearing once.
        Internal present/absent chord recursion; all other subsets are legal.
        """
        i,a,b=c[0]
        assert sum(j==i for j,_,_ in c)==1
        if len(c)==2:
            j,u,v=c[1]; assert u==b and v==a
            self.swap(i,a,j,b); return
        z=c[2][1]
        prefix=[(i,z,b)]+c[1:2]
        suffix=[(i,a,z)]+c[2:]
        if z in self.x[i]:
            self.stats['present_chord']+=1
            self.pivot_path(prefix); self.pivot_path(suffix)
        else:
            self.pivot_path(suffix); self.pivot_path(prefix)

    def cheap_cycle(self,c):
        goal=self.check_cycle(c); w=self.W(); before=len(self.trace)
        self.pivot_path(c)
        assert self.x==goal and self.W()==w-len(c) and len(self.trace)-before==len(c)-1

    def donor(self,i,c):
        return next(j for j,r in enumerate(self.x) if j!=i and c in r-self.y[j])

    def fill_vacancy(self):
        """Fully correct the P row's outside pair by cheap cycles. If the
        target P row is elsewhere, fill the unique remaining desired slot.
        """
        i=self.vacancy(); savings=0
        while self.d(i):
            c=self.cycle(i); assert c is not None
            self.cheap_cycle(c); savings+=1
            self.stats['pivot_cycles']+=1
        if i!=self.f:
            missing=(self.y[i]-self.x[i])-{P}
            assert len(missing)==1
            b=next(iter(missing)); j=self.donor(i,b); w=self.W()
            self.swap(i,P,j,b)
            assert self.x[i]==self.y[i] and self.W()==w-1
            self.stats['vacancy_steps']+=1
        return savings

    def settle(self):
        """P moves monotonically to its target; then correct its outside pair."""
        w=self.W(); n=len(self.trace); savings=0
        while self.vacancy()!=self.f: savings+=self.fill_vacancy()
        savings+=self.fill_vacancy()
        assert self.x[self.f]==self.y[self.f]
        assert len(self.trace)-n==w-self.W()-savings
        return savings

    def excursion(self,i,a,chain=None):
        """Open using a wrong label outside L. Optional mixed-cycle prefix
        reaches a high row before greedy free-pivot completion.
        """
        w=self.W(); n=len(self.trace); savings=0
        self.swap(self.f,P,i,a)
        assert self.W()==w
        if chain is not None:
            for t,(j,u,v) in enumerate(chain):
                assert self.vacancy()==j
                if self.d(j): break
                assert (self.y[j]-self.x[j])-{P}=={v}
                l,bb,_=chain[t+1]; assert bb==v
                self.swap(j,P,l,v)
                assert self.x[j]==self.y[j]
            else: raise AssertionError('mixed excursion missed high row')
            assert self.d(self.vacancy())>=1
        while self.vacancy()!=self.f: savings+=self.fill_vacancy()
        assert self.x[self.f]==self.y[self.f]
        assert len(self.trace)-n==w-self.W()+1-savings
        return savings

    def high_phase(self):
        q=self.x[self.f]-{P}; L=next((l for l in self.lines if q<=l),q)
        savings=0
        while True:
            high=sorted((i for i in range(self.k) if i!=self.f and self.d(i)>=2), key=lambda i:(-self.d(i),i))
            if not high: break
            w=self.W(); n=len(self.trace)
            eligible=[(i,a) for i in high for a in sorted((self.x[i]-self.y[i])-L)]
            if eligible:
                i,a=eligible[0]; assert a!=P
                self.stats['high_open']+=1
                s=self.excursion(i,a); assert s>=1; savings+=s-1
            else:
                assert all(self.d(i)==2 and len(self.x[i]-L)==1 for i in high)
                c=self.cycle(high[0]); assert c
                if all(a in L for _,a,_ in c):
                    self.stats['line_cycle']+=1
                    # Minimize within L through the chosen high pivot.
                    c=self.cycle(high[0],L); assert c
                    self.cheap_cycle(c); savings+=1
                else:
                    self.stats['mixed_open']+=1
                    t=next(t for t,(_,a,_) in enumerate(c) if a not in L)
                    c=c[t:]+c[:t]; i,a,_=c[0]
                    assert self.d(i)==1
                    s=self.excursion(i,a,c); assert s>=1; savings+=s-1
            assert self.W()<w and len(self.trace)-n<=w-self.W()
        return savings

    def small(self,c):
        """Exact bounded search for the known <=5 row-simple local lemma."""
        rows=[i for i,_,_ in c]; assert len(set(rows))==len(rows)
        goal=self.check_cycle(c); start=tuple(frozenset(self.x[i]) for i in rows)
        target=tuple(frozenset(goal[i]) for i in rows)
        def dist(s): return sum(len(r-t) for r,t in zip(s,target))
        seen=set()
        def dfs(s,left):
            d=dist(s)
            if not d:return []
            if d>2*left or not left or (s,left) in seen:return None
            seen.add((s,left)); opts=[]
            for i,j in combinations(range(len(rows)),2):
                for a in sorted(s[i]-s[j]):
                    for b in sorted(s[j]-s[i]):
                        ri=(s[i]-{a})|{b}; rj=(s[j]-{b})|{a}
                        if self.ok(ri) and self.ok(rj):
                            t=list(s);t[i]=ri;t[j]=rj;t=tuple(t)
                            dd=dist(t)
                            if dd<=2*(left-1):opts.append((dd,i,a,j,b,t))
            opts.sort(key=lambda z:z[:5])
            for _,i,a,j,b,t in opts:
                path=dfs(t,left-1)
                if path is not None:return [(rows[i],a,rows[j],b)]+path
            return None
        path=dfs(start,len(c));assert path is not None, ('small failure',c,self.x,self.y,self.lines)
        for i,a,j,b in path:self.swap(i,a,j,b)
        assert self.x==goal

    def residual(self):
        wres=self.W(); n=len(self.trace); long=0
        while self.W():
            c=self.cycle();assert c and all(self.d(i)==1 for i,_,_ in c)
            goal=self.check_cycle(c); s=len(c); before=len(self.trace)
            if s<=5:
                self.small(c); self.stats['short_residual']+=1
            else:
                long+=1; q=self.x[self.f]-{P}; A={a for _,a,_ in c}
                L=next((l for l in self.lines if q<=l),q)
                if A-L:
                    t=next(t for t,(_,a,_) in enumerate(c) if a not in L)
                    c=c[t:]+c[:t]; i,a,_=c[0]; self.swap(self.f,P,i,a)
                    for t,(j,u,v) in enumerate(c):
                        l=c[t+1][0] if t+1<s else self.f
                        self.swap(j,P,l,v)
                    self.stats['long_mobile']+=1
                elif A&q:
                    assert A-q
                    pending=c[:]
                    while pending:
                        j,a,b=next(z for z in pending if z[2] in self.x[self.f] and z[1] not in self.x[self.f])
                        self.swap(j,a,self.f,b);pending.remove((j,a,b))
                    self.stats['long_present']+=1
                else:
                    j,a,b=c[0]
                    z=next(z for z in q if self.ok((self.x[j]-{a})|{z}))
                    self.swap(j,a,self.f,z)
                    for l,u,v in c[:0:-1]:self.swap(l,u,self.f,v)
                    self.swap(j,z,self.f,b)
                    self.stats['long_line']+=1
            assert self.x==goal and len(self.trace)-before<=s+(s>=6)
        assert len(self.trace)-n<=wres+long and long<=wres//6
        return wres,long

    def solve(self):
        s0=self.settle(); assert s0>=2-self.g0
        if s0<2-self.gF:self.stats['arrival_saving_smaller']+=1
        s1=self.high_phase(); wres,long=self.residual()
        assert self.x==self.y
        assert len(self.trace)<=self.w0-s0-s1+long
        assert len(self.trace)<=3*(self.k-1)+(self.k-1)//6
        if self.k<=6 or (not self.initially_aligned and self.k<=7) or (self.initially_aligned and self.g0==2 and self.k<=13):assert len(self.trace)<=3*(self.k-1)
        return self.stats

def random_case(rng,k,n,repeat,force_line=False):
    E=list(range(n)); lines=[]
    if force_line: lines=[set(E[:max(3,n//2)])]
    for _ in range(4*n):
        l=set(rng.sample(E,rng.randint(3,min(7,n-1))))
        if all(len(l&m)<=1 for m in lines):lines.append(l)
    def ok(r):return len(r)==3 and (P in r or not any(r<=l for l in lines))
    if repeat:
        src=[set(rng.sample(E,2))|{P}]
        for _ in range(k-1):
            while True:
                r=set(rng.sample(E,3))
                if ok(r):src.append(r);break
    else:
        assert n==3*k-1
        while True:
            t=E[:];rng.shuffle(t);t.append(P);rng.shuffle(t)
            src=[set(t[3*i:3*i+3]) for i in range(k)]
            if all(ok(r) for r in src):break
    rng.shuffle(src); tokens=[e for r in src for e in r]
    for _ in range(80):
        rng.shuffle(tokens);dst=[set(tokens[3*i:3*i+3]) for i in range(k)]
        if all(ok(r) for r in dst):return src,dst,lines
    dst=[set(r) for r in src]
    for _ in range(20*k):
        i,j=rng.sample(range(k),2)
        if not (dst[i]-dst[j] and dst[j]-dst[i]):continue
        a=rng.choice(sorted(dst[i]-dst[j]));b=rng.choice(sorted(dst[j]-dst[i]))
        ri=(dst[i]-{a})|{b};rj=(dst[j]-{b})|{a}
        if ok(ri) and ok(rj):dst[i],dst[j]=ri,rj
    return src,dst,lines

def fixture_periodic(s):
    # F outside pair ordinary, one common fixed point O in every hole.
    O=0; a=list(range(1,s+1)); d=list(range(s+1,2*s+1)); q={2*s+1,2*s+2}
    lines=[{O}|{a[i] for i in range(s) if i%3==c}|{d[i] for i in range(s) if (i+1)%3==c} for c in range(3)]
    src=[q|{P}]+[{O,a[i],d[i]} for i in range(s)]
    dst=[q|{P}]+[{O,a[(i-1)%s],d[i]} for i in range(s)]
    return src,dst,lines

def fixture_line(s, present):
    a=list(range(s)); q={0,1} if present else {s,s+1}
    line=set(a)|q
    src=[q|{P}]+[{a[i],s+2+2*i,s+3+2*i} for i in range(s)]
    dst=[q|{P}]+[{a[(i-1)%s],s+2+2*i,s+3+2*i} for i in range(s)]
    return src,dst,[line]

if __name__=='__main__':
    rng=random.Random(381207); agg=Counter(); count=0
    for s in (6,9,12,15,18,24,30):
        v=Solver(*fixture_periodic(s));agg.update(v.solve());assert len(v.trace)<=s+1;count+=1
    for s in (6,7,12,24):
        for present in (False,True):
            v=Solver(*fixture_line(s,present));agg.update(v.solve());assert len(v.trace)<=s+1;count+=1
    for repeat in (False,True):
        for _ in range(1800):
            k=rng.randint(2,12);n=rng.randint(5,max(5,2*k)) if repeat else 3*k-1
            v=Solver(*random_case(rng,k,n,repeat,force_line=True));agg.update(v.solve());count+=1
    print('PASS',count,'literal instances;',dict(sorted(agg.items())))
