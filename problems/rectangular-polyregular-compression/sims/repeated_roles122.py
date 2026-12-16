#!/usr/bin/env python3
"""Exact combinatorial replay of the repeated-role forest compilers.
No external dependencies. Synthetic roles have overlapping physical labels.
"""
from dataclasses import dataclass
from itertools import product, permutations, combinations
from math import prod, factorial, comb
from random import Random
import json

@dataclass(frozen=True)
class Node:
    kids: tuple = ()
    label: str = ""
    pos: int = -1
    @property
    def value(self): return int(self.label != '#') if not self.kids else prod(c.value for c in self.kids)
    @property
    def leaves(self): return (self,) if not self.kids else tuple(x for c in self.kids for x in c.leaves)

# Patterns: E(product), L(role,label), S(product,child patterns),
# M(product,left slots,right slots,unordered interior windows).
def roles(p):
    if p[0]=='E': return ()
    if p[0]=='L': return (p[1],)
    if p[0]=='S': return tuple(r for q in p[2] for r in roles(q))
    return tuple(r for w in (p[2],p[3],*p[4]) for q in w for r in roles(q))

def exact(t, assignment, b):
    if not assignment: return ('E', t.value)
    if not t.kids:
        assert len(assignment)==1 and next(iter(assignment.values()))==t.pos
        return ('L', next(iter(assignment)), t.label)
    sub=[]
    for c in t.kids:
        ids={x.pos for x in c.leaves}
        sub.append(exact(c,{r:i for r,i in assignment.items() if i in ids},b))
    if len(sub)<=b: return ('S',t.value,tuple(sub))
    clusters=[]
    i=0
    while i<len(sub):
        if sub[i][0]=='E': i+=1; continue
        j=i+1
        while j<len(sub) and sub[j][0]!='E': j+=1
        clusters.append((i,j,tuple(sub[i:j]))); i=j
    left=clusters[0][2] if clusters and clusters[0][0]==0 else ()
    right=clusters[-1][2] if clusters and clusters[-1][1]==len(sub) else ()
    interior=tuple(sorted((w for i,j,w in clusters if i>0 and j<len(sub)),key=lambda w:sorted(r for q in w for r in roles(q))))
    return ('M',t.value,left,right,interior)

def fits(p,t,b):
    typ=p[0]
    if typ=='E': return p[1]==t.value
    if typ=='L': return not t.kids and p[2]==t.label
    if not t.kids or t.value!=p[1]: return False
    if typ=='S': return len(t.kids)==len(p[2]) and len(t.kids)<=b
    return len(t.kids)>b

# (slots, earliest start, latest start) for every factor of a long pattern.
def windows(p,n):
    left,right,interior=p[2:]
    z=[]
    if left: z.append((left,0,0))
    if right: z.append((right,n-len(right),n-len(right)))
    for w in interior: z.append((w,len(left)+1,n-len(right)-len(w)-1))
    return z

def combine(groups):
    for choices in product(*groups):
        d={}
        for c in choices: d.update(c)
        yield d

def embeddings(p,t,b):
    """Independent placement enumeration, deliberately allowing collisions."""
    if not fits(p,t,b): return []
    if p[0]=='E': return [{}]
    if p[0]=='L': return [{p[1]:t.pos}]
    if p[0]=='S': return list(combine([embeddings(q,c,b) for q,c in zip(p[2],t.kids)]))
    groups=[]
    for w,lo,hi in windows(p,len(t.kids)):
        es=[]
        for s in range(lo,hi+1):
            es.extend(combine([embeddings(q,t.kids[s+i],b) for i,q in enumerate(w)]))
        groups.append(es)
    return list(combine(groups))

def falling(n,k): return prod(max(n-j,0) for j in range(k))

def one_composite(p):
    if p[0] in ('E','L'): return True
    if p[0]=='S': return all(map(one_composite,p[2]))
    return (sum(sum(len(roles(q)) for q in w)>1 for w in p[4])<=1 and
            all(one_composite(q) for w in (p[2],p[3],*p[4]) for q in w))

def positive(p,t,b,allowed=None):
    """Atom-mask positive compiler. All restrictions are per-role leaf sets."""
    allowed={} if allowed is None else allowed
    if not fits(p,t,b): return 0
    if p[0]=='E': return 1
    if p[0]=='L': return int(p[1] not in allowed or t.pos in allowed[p[1]])
    if p[0]=='S': return prod(positive(q,c,b,allowed) for q,c in zip(p[2],t.kids))
    n=len(t.kids); left,right,interior=p[2:]
    anch=prod(positive(q,t.kids[i],b,allowed) for i,q in enumerate(left))
    anch*=prod(positive(q,t.kids[n-len(right)+i],b,allowed) for i,q in enumerate(right))
    singles=[]; comp=[]
    for w in interior:
        if sum(len(roles(q)) for q in w)==1: singles.append(w)
        else: comp.append(w)
    assert len(comp)<=1
    sets=[]
    for w in singles:
        assert len(w)==1
        r=roles(w[0])[0]
        elig=set()
        for s in range(len(left)+1,n-len(right)-1):
            for emb in embeddings(w[0],t.kids[s],b):
                x=emb[r]
                if r not in allowed or x in allowed[r]: elig.add(x)
        sets.append(elig)
    atoms={}
    for leaf in t.leaves:
        mask=sum(1<<j for j,e in enumerate(sets) if leaf.pos in e)
        atoms.setdefault(mask,set()).add(leaf.pos)
    masks=tuple(atoms)
    possible=[[a for a in masks if a&(1<<j)] for j in range(len(singles))]
    def singles_count(used):
        ans=0
        for chosen in product(*possible):
            ans+=prod(falling(len(atoms[a])-used.count(a),chosen.count(a)) for a in set(chosen))
        return ans
    if not comp: return anch*singles_count(())
    w=comp[0]; rs=tuple(r for q in w for r in roles(q)); ans=0
    for used in product(masks,repeat=len(rs)):
        restrict=dict(allowed)
        for r,a in zip(rs,used):
            restrict[r]=atoms[a] if r not in allowed else atoms[a]&allowed[r]
        nc=sum(prod(positive(q,t.kids[s+i],b,restrict) for i,q in enumerate(w))
               for s in range(len(left)+1,n-len(right)-len(w)))
        ans+=nc*singles_count(used)
    return anch*ans

def conjunction(ps,t,b,classes):
    """Count all assignments of super-roles; distinct classes may coincide."""
    if any(not fits(p,t,b) for p in ps): return 0
    ps=[p for p in ps if p[0]!='E']
    if not ps: return 1
    if not t.kids: return 1  # fits checked all required labels
    if any(p[0]=='S' for p in ps):
        if not all(p[0]=='S' for p in ps): return 0
        where={}
        for p in ps:
            for i,q in enumerate(p[2]):
                for r in roles(q):
                    sr=classes[r]
                    if sr in where and where[sr]!=i: return 0
                    where[sr]=i
        return prod(conjunction([p[2][i] for p in ps],c,b,classes) for i,c in enumerate(t.kids))
    ws=[w for p in ps for w in windows(p,len(t.kids))]
    loc={}; graph=[[] for _ in ws]
    for j,(w,lo,hi) in enumerate(ws):
        if lo>hi: return 0
        for d,q in enumerate(w):
            for r in roles(q):
                sr=classes[r]
                if sr in loc:
                    i,e=loc[sr]
                    graph[i].append((j,e-d)); graph[j].append((i,d-e))
                else: loc[sr]=(j,d)
    seen={}; total=1
    for root in range(len(ws)):
        if root in seen: continue
        seen[root]=0; todo=[root]; component=[]
        while todo:
            j=todo.pop(); component.append(j)
            for i,delta in graph[j]:
                v=seen[j]+delta
                if i in seen:
                    if seen[i]!=v: return 0
                else: seen[i]=v; todo.append(i)
        lo=max(ws[j][1]-seen[j] for j in component)
        hi=min(ws[j][2]-seen[j] for j in component)
        count=0
        for s in range(lo,hi+1):
            slots={}
            for j in component:
                for d,q in enumerate(ws[j][0]): slots.setdefault(s+seen[j]+d,[]).append(q)
            count+=prod(conjunction(qs,t.kids[i],b,classes) for i,qs in slots.items())
        total*=count
    return total

def partitions(seq):
    if not seq: yield (); return
    r,*tail=seq
    for p in partitions(tail):
        yield ((r,),)+p
        for i in range(len(p)):
            yield p[:i]+((r,)+p[i],)+p[i+1:]

def signed_count(p,t,b,es):
    ans=0; checks=0
    for pi in partitions(list(roles(p))):
        classes={r:i for i,block in enumerate(pi) for r in block}
        mu=prod((-1)**(len(block)-1)*factorial(len(block)-1) for block in pi)
        actual=sum(all(len({e[r] for r in block})==1 for block in pi) for e in es)
        got=conjunction([p],t,b,classes)
        assert got==actual, (p,pi,got,actual)
        ans+=mu*got; checks+=1
    return ans,checks

def build(rng,k):
    b=2*k+2; pos=0
    def leaf(v):
        nonlocal pos
        t=Node(label=rng.choice('ab') if v else '#',pos=pos); pos+=1
        return t
    def small(v,depth):
        if depth==0 or rng.random()<.58: return leaf(v)
        if v: vs=(1,1)
        else: vs=rng.choice(((0,0),(0,1),(1,0)))
        return Node(tuple(small(x,depth-1) for x in vs))
    # Most cases include a long root; some have a nested long node.
    v=rng.choice((0,1,1)); n=b+1+rng.randrange(3)
    kids=[small(v,1) for _ in range(n)]
    if rng.random()<.28:
        j=rng.randrange(1,n-1)
        kids[j]=Node(tuple(leaf(v) for _ in range(b+1)))
    t=Node(tuple(kids))
    if rng.random()<.25: t=Node((small(rng.choice((0,1)),2),t))
    return t

def quartic_replay():
    tests=0
    for m in range(1,5):
        for ts in product(range(6),repeat=m):
            lab=[i for i,t in enumerate(ts) for _ in range(t)]
            actual=0
            for a,b,c,d in combinations(lab,4):
                actual+=int(a==b and c==d)+int(a==c and b==d)+int(a==d and b==c)
            p1,p2,p3=(sum(t**j for t in ts) for j in (1,2,3))
            scaled=(p2-p1)**2-4*p3+10*p2-6*p1
            assert scaled==8*actual
            tests+=1
    return tests

def main():
    rng=Random(1222414)
    totals=dict(patterns=0,positive=0,positive_higher=0,collision_patterns=0,equality_checks=0,placements=0)
    for k,N in [(1,50),(2,90),(3,160),(4,45),(5,12)]:
        for _ in range(N):
            t=build(rng,k); b=2*k+2; data=[x.pos for x in t.leaves if x.label!='#']
            if len(data)<k: continue
            # Avoid needlessly enormous enumerations in the higher-degree regression.
            if k>=4 and len(data)>20: continue
            selected=rng.sample(data,k); p=exact(t,dict(enumerate(selected)),b)
            es=embeddings(p,t,b); direct=sum(len(set(e.values()))==k for e in es)
            assert direct>=1
            signed,checks=signed_count(p,t,b,es)
            assert signed==direct
            totals['patterns']+=1; totals['equality_checks']+=checks; totals['placements']+=len(es)
            if len(es)>direct: totals['collision_patterns']+=1
            if one_composite(p):
                got=positive(p,t,b)
                assert got==direct,(p,got,direct)
                totals['positive']+=1
                if k>=4: totals['positive_higher']+=1
            else: assert k>=4
    totals['quartic_profiles']=quartic_replay()
    print(json.dumps(totals,sort_keys=True)); print('PASS')
if __name__=='__main__': main()
