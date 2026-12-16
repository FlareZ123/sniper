from itertools import product
from bisect import bisect_left, bisect_right
from collections import defaultdict, Counter
from random import Random

def forest(rows,q):
    parent=[q]*q; old_rank=[0]*q; old_id=list(range(q)); fresh=q
    start=[0]*q; episodes=[]; ones=defaultdict(list); zeros=defaultdict(list); gaps=[]
    changes=0
    for t,S in enumerate(rows):
        S=sorted(S); T=set(S)
        assert all(parent[c]==q or parent[c] in T for c in S)
        prev=parent[:]
        for c,d in zip(S,S[1:]+[q]): parent[c]=d
        sizes=[1]*q
        for c,d in enumerate(parent):
            if d<q: assert c<d; sizes[d]+=sizes[c]
        rank=[s.bit_length()-1 for s in sizes]
        assert all(r>=s for r,s in zip(rank,old_rank))
        root=list(range(q))
        for c in range(q-1,-1,-1):
            d=parent[c]
            if d<q and rank[d]==rank[c]: root[c]=root[d]
        ids={}; used={}
        for c in range(q):
            if rank[c]==old_rank[c]:
                assert ids.setdefault(root[c],old_id[c])==old_id[c]
                assert used.setdefault(old_id[c],root[c])==root[c]
        for r in sorted(set(root)):
            if r not in ids: ids[r]=fresh; fresh+=1
        chain=[ids[r] for r in root]
        for c in range(q):
            if chain[c]!=old_id[c]:
                assert rank[c]>old_rank[c]
                if start[c]<t: episodes.append((c,old_id[c],start[c],t-1))
                start[c]=t
            if parent[c]!=prev[c]: changes+=1
        thresholds={}
        for c in S: thresholds.setdefault(chain[c],c)
        assert all((c in T)==(chain[c] in thresholds and c>=thresholds[chain[c]]) for c in range(q))
        for k,c in thresholds.items():
            ones[k].append((t,c,None)); zeros[k].append((t,None,c-1))
        lo=0
        for k in sorted(thresholds):
            if lo<k: gaps.append((t,lo,k-1))
            lo=k+1
        gaps.append((t,lo,None))
        old_rank=rank; old_id=chain
    for c in range(q):
        if start[c]<len(rows): episodes.append((c,old_id[c],start[c],len(rows)-1))
    H=q.bit_length()-1
    assert len(episodes)<=q*(H+1)
    assert sum(map(len,ones.values()))<=len(rows)*(H+1)
    assert changes<=len(rows)*H+2*q*H
    return episodes,ones,zeros,gaps

def blocks(l,r,n):
    l+=n; r+=n; out=[]
    while l<r:
        if l&1: out.append(l); l+=1
        if r&1: r-=1; out.append(r)
        l//=2; r//=2
    return out

def ancestors(i,n):
    i+=n
    while i: yield i; i//=2

def rectangles(E,T,coord):
    if not E or not T: return []
    et=sorted(range(len(E)),key=lambda i:(coord(E[i]),i)); tt=sorted(range(len(T)),key=lambda i:(T[i][0],i))
    xs=[coord(E[i]) for i in et]; ts=[T[i][0] for i in tt]
    ne=1<<(len(E)-1).bit_length(); nt=1<<(len(T)-1).bit_length()
    A=defaultdict(set); B=defaultdict(set)
    for i,e in enumerate(et):
        c,k,l,r=E[e]; lo=bisect_left(ts,l); hi=bisect_right(ts,r)
        for a,b in product(blocks(lo,hi,nt),ancestors(i,ne)): A[a,b].add(c)
    for i,j in enumerate(tt):
        t,l,r=T[j]; lo=0 if l is None else bisect_left(xs,l); hi=len(xs) if r is None else bisect_right(xs,r)
        for a,b in product(ancestors(i,nt),blocks(lo,hi,ne)): B[a,b].add(t)
    return [(A[k],B[k]) for k in A.keys()&B.keys()]

def check(rows,q):
    E,O,Z,G=forest(rows,q); group=defaultdict(list)
    for e in E: group[e[1]].append(e)
    R1=[]; R0=[]
    for k,T in O.items(): R1+=rectangles(group[k],T,lambda e:e[0])
    for k,T in Z.items(): R0+=rectangles(group[k],T,lambda e:e[0])
    R0+=rectangles(E,G,lambda e:e[1])
    for bit,R in [(1,R1),(0,R0)]:
        got=Counter((t,c) for C,T in R for c,t in product(C,T))
        target={(t,c) for t,S in enumerate(rows) for c in range(q) if (c in S)==bool(bit)}
        assert set(got)==target and all(x==1 for x in got.values()),(rows,bit,got,target)

def generate(p,q,prev=(),required=None):
    if p==0: yield prev; return
    if required is None: required=[0]*q
    for mask in range(1<<q):
        if any(mask>>c&1 and required[c]&~mask for c in range(q)): continue
        S=frozenset(c for c in range(q) if mask>>c&1)
        nxt=[required[c]|(mask&~((1<<(c+1))-1)) if c in S else required[c] for c in range(q)]
        yield from generate(p-1,q,prev+(S,),nxt)

def main():
    count=0
    for q,p in [(1,4),(2,4),(3,4),(4,4),(5,3)]:
        for rows in generate(p,q): check(rows,q); count+=1
    rng=Random(20261205)
    for _ in range(300):
        q=rng.randrange(2,81); p=rng.randrange(2,81); req=[set() for _ in range(q)]; rows=[]
        for t in range(p):
            density=rng.random()**3; S={c for c in range(q) if rng.random()<density}
            for c in sorted(range(q)):
                if c in S: S.update(req[c])
            for c in S: req[c].update(d for d in S if d>c)
            rows.append(S)
        check(rows,q); count+=1
    print('PASS',count,'Gamma-free matrices; exact partitions of both bits, episode bounds, parent change bound')
if __name__=='__main__': main()
