#!/usr/bin/env python3
"""Generate and independently validate a finite inductive cover certificate.
See companion manuscript. Only stdlib; no trusted solver.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product
import sys

# State=(initial red/blue masks, current red/blue masks, pending red/blue
# colours plus one, or 0 when absent). Letter numbers match Lean.
START = frozenset((3,b,3,b,0,0) for b in (3,5,12))
LETTERS = ((0,1),(0,2,3,4))
def next_width(w,j): return 1 if j == 1 else 0 if j == 4 else w
def age(t): return t+1 if t<5 else 11-t
def closed(x): return x[0]==x[2] and x[1]==x[3] and x[4]==x[5]==0
@lru_cache(None)
def step(x,j):
    a0,b0,a,b,r,s=x
    out=[]
    for cr,cb in product(range(5),repeat=2):
        if a>>cr&1 or b>>cb&1: continue
        if j==0 and cr!=cb: continue
        if j in (2,4) and cb+1!=r: continue
        if j in (3,4) and cr+1!=s: continue
        rr=0 if j==4 else cr+1 if j in (1,2) else r
        ss=0 if j==4 else cb+1 if j in (1,3) else s
        out.append((a0,b0,31^a^(1<<cr),31^b^(1<<cb),rr,ss))
    return tuple(out)
def advance(S,j): return frozenset(y for x in S for y in step(x,j))
def key(x): return sum(a<<s for a,s in zip(x,(0,5,10,15,20,23)))

def generate():
    # The antichain contains actual reachable sets, ordered by inclusion.
    # Discard supersets, which can never be worse for existential acceptance.
    rows=[(0,0,(),START)]
    active=defaultdict(list); active[0,0]=[0]
    seen={(0,0,START)}
    i=0
    while i<len(rows):
        w,t,word,S=rows[i]
        if i not in active[w,t]: i+=1; continue
        for j in LETTERS[w]:
            v,u=next_width(w,j),age(t); T=advance(S,j)
            if (v,u,T) in seen: continue
            if any(rows[k][3]<=T for k in active[v,u]): continue
            active[v,u]=[k for k in active[v,u] if not T<=rows[k][3]]
            active[v,u].append(len(rows)); rows.append((v,u,word+(j,),T))
            seen.add((v,u,T))
        i+=1
    final=[rows[k] for w in range(2) for t in range(7)
           for k in sorted(active[w,t],key=lambda k:(len(rows[k][3]),k))]
    return final,len(rows)

def verify(rows):
    assert rows[0][:3]==(0,0,()) and rows[0][3]==START
    # Recompute short words and every closure edge without trusting generator
    targets=[]; edges=0
    for w,t,word,S in rows:
        q,u,T=0,0,START
        for j in word:
            assert j in LETTERS[q]
            T=advance(T,j); q=next_width(q,j); u=age(u)
        assert (q,u,T)==(w,t,S)
        if w==0 and t==5: assert any(map(closed,S))
        dest=[0]*5
        for j in LETTERS[w]:
            v,u,T=next_width(w,j),age(t),advance(S,j)
            dest[j]=next(k for k,(a,b,_,U) in enumerate(rows)
                         if (a,b)==(v,u) and U<=T)
            edges+=1
        targets.append(dest)
    print(f'PASS {len(rows)} rows; {edges} closure edges; max {max(len(S) for _,_,_,S in rows)} states',file=sys.stderr)
    return targets

def main():
    rows,n=generate(); targets=verify(rows)
    print('queued',n,file=sys.stderr)
    print('def specs : Array Spec := #[')
    for i,((w,t,word,S),ds) in enumerate(zip(rows,targets)):
        enc=int(''.join(str(j+1) for j in word)) if word else 0
        print(f'  ⟨{w}, {t}, {enc}, #[{", ".join(map(str,ds))}]⟩'+(',' if i+1<len(rows) else ''))
    print(']')
if __name__=='__main__': main()
