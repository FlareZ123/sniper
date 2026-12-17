#!/usr/bin/env python3
"""Exact cells and couplings for the Bence-Muk two-star quotient (Agent55).
Standard library only. Run python3 quotient_cells55.py.
"""
from dataclasses import dataclass
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import prod, comb, lcm
from functools import lru_cache

@dataclass(frozen=True)
class Cell:
    base: tuple
    runs: tuple
    @property
    def weight(self): return prod(l+1 for _,l in self.runs)
    @property
    def mask(self): return sum(1<<(x-1) for x in self.base)
    @property
    def dyn(self): return sum(1<<(self.base[j]-1) for i,l in self.runs for j in range(i,i+l))
    def member(self,holes):
        x=list(self.base)
        for (i,l),h in zip(self.runs,holes):
            for j in range(i+h,i+l): x[j]+=1
        return tuple(x)
    def members(self):
        return (self.member(h) for h in product(*(range(l+1) for _,l in self.runs)))

def parity_runs(g,m):
    i=0
    while i<len(g):
        j=i+1
        while j<len(g) and g[j]==g[j-1]+1: j+=1
        yield i,j-i,(j-i if g[j-1]==m else 0),j-i
        i=j

def cell(g, restrictions):
    x=list(g); runs=[]
    for i,l,a,b in restrictions:
        assert 0<=a<=b<=l
        for j in range(i+b,i+l): x[j]+=1
        if b>a: runs.append((i+a,b-a))
    return Cell(tuple(x),tuple(runs))

def parent_cell(g,m): return cell(g,list(parity_runs(g,m)))
def types(m,k):
    for a in combinations_with_replacement(range((m-k)//2+1),k):
        yield tuple(i+1+2*x for i,x in enumerate(a))
def allowed(e): return any(3*(i+1)>x+2 for i,x in enumerate(e))
def image(e,m): return e[0]>=2 and e[-1]<=m-1 and all(b-a>=2 for a,b in zip(e,e[1:]))
def good_interval(g,m,run,first=True):
    i,l,a,b=run
    if l>=3: return None
    if l==2: a=max(a,1); b=min(b,1)
    if first and i==0 and g[0]==1: b=min(b,0)
    if i+l==len(g):
        if g[-1]==m: return None
        if g[-1]==m-1: a=max(a,l)
    return (i,l,a,b) if a<=b else None

def interval_partition(g,m,first=True):
    rs=list(parity_runs(g,m)); prefix=[]; out=[]
    for k,run in enumerate(rs):
        i,l,a,b=run; good=good_interval(g,m,run,first)
        if good is None:
            out.append(prefix+rs[k:]); return out,None
        _,_,lo,hi=good
        for x,y in ((a,lo-1),(hi+1,b)):
            if x<=y: out.append(prefix+[(i,l,x,y)]+rs[k+1:])
        prefix.append(good)
    return out,prefix

def quotient_partition(g,m):
    p,z=interval_partition(g,m)
    return [cell(g,v) for v in p],None if z is None else cell(g,z)

def all_image_partition(g,m):
    nonf,f=interval_partition(g,m,False); pos=[];neg=[];gs=0
    for v in nonf:
        if all(b==l for i,l,a,b in v):
            q=[]
            for k,(i,l,a,b) in enumerate(v):
                if a<l:pos.append(cell(g,q+[(i,l,a,l-1)]+v[k+1:]))
                q.append((i,l,l,l))
            pos.append(cell(g,q));gs+=1
        else:pos.append(cell(g,v))
    assert gs==1
    if f:
        for e in cell(g,f).members():
            if image(e,m):neg.append(e)
            else:pos.append(Cell(e,()))
    return pos,neg

def census(r,full=False,refined=False):
    m=3*r-1; counts=Counter(); literal=set()
    for g in types(m,r):
        if not allowed(g):continue
        if refined:
            p,z=all_image_partition(g,m); z=[Cell(e,()) for e in z]
            assert Cell(g,()) in p
        else:
            p,i=quotient_partition(g,m);z=[i] if i else []
            counts["image_cells"]+=len(z)
        assert sum(c.weight for c in p+z)==parent_cell(g,m).weight
        counts.update(types=1,cells=len(p),positive=sum(c.weight for c in p),images=sum(c.weight for c in z),literal_positive=sum(c.weight==1 for c in p))
        if full:
            for c in p+z:
                for e in c.members():
                    assert e not in literal and allowed(e) and image(e,m)==(c in z)
                    if refined and (e==g or (e[-1]<m and all(b-a>=2 for a,b in zip(e,e[1:])))):assert c.weight==1
                    literal.add(e)
    if full:assert literal=={e for e in combinations(range(1,m+1),r) if allowed(e)}
    assert counts["images"]==(comb(2*r-2,r-3) if r>=3 else 0)
    assert counts["positive"]+counts["images"]==comb(m,r)-comb(3*r+1,r)//(r+1)
    print("refined" if refined else "quotient",r,dict(counts),flush=True)
    return counts

def prefix(x,t): return sum(v<=t for v in x)
def has(mask,t): return t>0 and bool(mask & (1<<(t-1)))
def compatible(cells,m,weights=None,slack=0):
    if weights is None:weights=(1,)*len(cells)
    masks=[c.mask for c in cells];dyn=[c.dyn for c in cells];p=[0]*len(cells)
    for t in range(1,m+1):
        for i,s in enumerate(masks):p[i]+=has(s,t)
        e=sum(w*q for w,q in zip(weights,p))-t-slack
        if e<=0:continue
        if e!=1 or any(has(s,t+1) for s in masks) or sum(has(s,t) for s in dyn)<2:return False
    return True

def literal_compatible(es,m,weights=None,slack=0):
    if weights is None:weights=(1,)*len(es)
    return all(sum(w*prefix(e,t) for w,e in zip(weights,es))<=t+slack for t in range(1,m+1))

def coupled(cells,m,weights=None,slack=0):
    """Exact joint law, represented as equal-mass outcomes (small tests only)."""
    if weights is None:weights=(1,)*len(cells)
    assert compatible(cells,m,weights,slack)
    used=set();factors=[]
    for t in range(1,m+1):
        e=sum(w*prefix(c.base,t) for w,c in zip(weights,cells))-t-slack
        if e<=0:continue
        z=[]
        for i,c in enumerate(cells):
            for j,(a,l) in enumerate(c.runs):
                if c.base[a+l-1]==t:z.append((i,j,l+1))
        (i,j,a),(k,h,b)=z[:2]
        assert (i,j) not in used and (k,h) not in used
        used.update(((i,j),(k,h)));L=lcm(a,b)
        factors.append([{(i,j):u*a//L,(k,h):(L-1-u)*b//L} for u in range(L)])
    for i,c in enumerate(cells):
        for j,(_,l) in enumerate(c.runs):
            if (i,j) not in used:factors.append([{(i,j):h} for h in range(l+1)])
    for parts in product(*factors):
        holes={k:v for part in parts for k,v in part.items()}
        yield tuple(c.member([holes[i,j] for j in range(len(c.runs))]) for i,c in enumerate(cells))

def earliest(fixed,m,k,weights=None,slack=0):
    """Independent dynamic program for earliest parity partner."""
    if weights is None:weights=(1,)*(len(fixed)+1)
    w=weights[-1];masks=[c.mask for c in fixed];ds=[c.dyn for c in fixed]
    q=[sum(a*prefix(c.base,t) for a,c in zip(weights,fixed))-t-slack for t in range(m+1)]
    f=[sum(has(s,t) for s in masks) for t in range(m+2)]
    d=[sum(has(s,t) for s in ds) for t in range(m+2)]
    @lru_cache(None)
    def go(t,j,prev):
        if t==m+1:return () if j==k else None
        for take in (1,0):
            a=j+take
            if a>k or a+m-t<k:continue
            if take and ((t-a)%2 or t-a>m-k):continue
            if prev and (take or f[t]):continue
            e=q[t]+w*a
            if e>0 and (e!=1 or d[t]+(take and t-a<m-k)<2):continue
            nxt=go(t+1,a,e>0)
            if nxt is not None:return ((t,)+nxt) if take else nxt
        return None
    return go(1,0,False)

def cap_earliest(fixed,m,k,weights=None,slack=0):
    if weights is None:weights=(1,)*(len(fixed)+1)
    w=weights[-1];caps=[m+1]*(m+1)
    for t in range(m+1):
        q=t+slack-sum(v*prefix(c.base,t) for v,c in zip(weights,fixed))
        d=sum(has(c.dyn,t) for c in fixed)
        nxt=any(has(c.mask,t+1) for c in fixed)
        bound=q//w
        if (q+1)%w==0 and d and not nxt:
            a=(q+1)//w
            if d>=2 or (a>0 and 0<=t-a<m-k and (t-a)%2==0):
                bound=a
                if d==1:caps[t-1]=min(caps[t-1],a-1)
        caps[t]=min(caps[t],bound)
    if min(caps)<0:return None
    last=[-1]*(k+1)
    for t,c in enumerate(caps):
        if c<k:last[c+1]=t
    out=[];prev=0
    for j in range(1,k+1):
        last[j]=max(last[j],last[j-1])
        v=max(prev+1,last[j]+1);v+=(v-j)%2
        if v>m:return None
        out.append(v);prev=v
    g=tuple(out)
    assert compatible((*fixed,parent_cell(g,m)),m,weights,slack)
    return g

def order_prob(c,i):
    for u,l in c.runs:
        if u<=i<u+l:return i-u+1,l+1
    return 0,1

def ordered(a,b):
    for i,(x,y) in enumerate(zip(a.base,b.base)):
        if x>y:return False
        if x==y:
            p,q=order_prob(a,i);s,t=order_prob(b,i)
            if p*t>s*q:return False
    return True

def order_coupled(a,b):
    assert ordered(a,b)
    cs=(a,b);pairs=set()
    for i,(x,y) in enumerate(zip(a.base,b.base)):
        if x!=y:continue
        idx=[next((j for j,(u,l) in enumerate(c.runs) if u<=i<u+l),None) for c in cs]
        if None not in idx:pairs.add(tuple(idx))
    assert len({x for x,y in pairs})==len(pairs)==len({y for x,y in pairs})
    factors=[];used=set()
    for i,j in pairs:
        p=a.runs[i][1]+1;q=b.runs[j][1]+1;L=lcm(p,q)
        used.update(((0,i),(1,j)))
        factors.append([{(0,i):v*p//L,(1,j):v*q//L} for v in range(L)])
    for k,c in enumerate(cs):
        for j,(_,l) in enumerate(c.runs):
            if (k,j) not in used:factors.append([{(k,j):h} for h in range(l+1)])
    for parts in product(*factors):
        hs={k:v for part in parts for k,v in part.items()}
        yield tuple(c.member([hs[i,j] for j in range(len(c.runs))]) for i,c in enumerate(cs))

def check_order(a,b):
    if ordered(a,b):
        cnt=[Counter(),Counter()];total=0
        for x,y in order_coupled(a,b):
            assert all(i<=j for i,j in zip(x,y))
            cnt[0][x]+=1;cnt[1][y]+=1;total+=1
        for d,c in zip(cnt,(a,b)):
            assert set(d)==set(c.members()) and all(v*c.weight==total for v in d.values())
    else:
        assert any(sum(x[i]>t for x in a.members())*b.weight>sum(x[i]>t for x in b.members())*a.weight
                   for i in range(len(a.base)) for t in set(a.base+b.base))

def test(r):
    m=3*r-1;k=r-1
    S=[parent_cell(g,m) for g in types(m,k)]
    P=[c for g in types(m,r) if allowed(g) for c in quotient_partition(g,m)[0]]
    tests=Counter()
    def check(cs,ws,slack):
        ok=compatible(cs,m,ws,slack);tests["tested"]+=1
        if ok:
            cnt=[Counter() for _ in cs];total=0
            for es in coupled(cs,m,ws,slack):
                assert literal_compatible(es,m,ws,slack)
                for c,e in zip(cnt,es):c[e]+=1
                total+=1
            for c,a in zip(cnt,cs):
                assert set(c)==set(a.members()) and all(v*a.weight==total for v in c.values())
            tests["accepted"]+=1
        else:
            supported=[set() for _ in cs]
            for es in product(*(list(c.members()) for c in cs)):
                if literal_compatible(es,m,ws,slack):
                    for s,e in zip(supported,es):s.add(e)
            assert any(len(s)<c.weight for s,c in zip(supported,cs)),(cs,ws,slack)
            tests["obstructed"]+=1
        return ok
    def verify(fixed,ws,slack,valid):
        got=earliest(fixed,m,k,ws,slack)
        assert got==cap_earliest(fixed,m,k,ws,slack)
        assert got==(min(valid) if valid else None)
        assert got is None or all(all(x<=y for x,y in zip(got,b)) for b in valid)
        tests["earliest"]+=1
    for e in P:
        for ws,slack in (((2,1),1),((1,2),0)):
            verify((e,),ws,slack,[a.base for a in S if check((e,a),ws,slack)])
        for a in S:
            verify((e,a),(1,1,1),0,[b.base for b in S if check((e,a,b),(1,1,1),0)])
    print("exact tests",r,dict(tests),flush=True)

def randomized():
    import random
    rng=random.Random(5505426)
    for r in range(4,10):
        m=3*r-1;k=r-1;tests=Counter()
        S=[parent_cell(g,m) for g in types(m,k)]
        P=[c for g in types(m,r) if allowed(g) for c in quotient_partition(g,m)[0]]
        for _ in range(1600):
            e=rng.choice(P);a=rng.choice(S)
            if rng.randrange(3)==0:e=Cell(rng.choice(list(e.members())),())
            if rng.randrange(3)==0:a=Cell(rng.choice(list(a.members())),())
            for fixed,ws,slack,wanted in (((e,), (2,1),1,k),((e,), (1,2),0,k),((e,a),(1,1,1),0,k),((a,), (1,2),1,r),((a,e),(1,1,1),0,k)):
                x=earliest(fixed,m,wanted,ws,slack);y=cap_earliest(fixed,m,wanted,ws,slack)
                assert x==y,(r,fixed,ws,slack,x,y)
                tests["cap_dp"]+=1
            b=rng.choice(P)
            if e.weight*b.weight<=200000:
                check_order(e,b);tests["order"]+=1
        print("random",r,dict(tests),flush=True)

if __name__=="__main__":
    for r in range(2,10):a=census(r,full=r<=6)
    assert (a["types"],a["cells"],a["positive"],a["images"],a["image_cells"])==(19448,40360,2425852,8008,1050)
    for r in range(2,10):a=census(r,full=r<=6,refined=True)
    assert (a["cells"],a["literal_positive"])==(141444,40955)
    for r in (2,3):test(r)
    randomized()
    print("PASS quotient partition, coupling, cap and stochastic-order regressions",flush=True)
