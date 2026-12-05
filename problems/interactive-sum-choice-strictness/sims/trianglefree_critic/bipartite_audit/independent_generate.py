"""Independent exact generation for the subcubic certificate audit.

No NetworkX; immutable adjacency-bit tuples, color refinement plus exhaustive
isomorphism backtracking. Only Python standard library is needed.
"""
from collections import defaultdict, Counter
from itertools import combinations
import json
from pathlib import Path

def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        assert u!=v
        a[u]|=1<<v
        a[v]|=1<<u
    return tuple(a)

def add_vertex(a, nei):
    n=len(a); b=list(a)+[0]
    for v in nei:
        b[v]|=1<<n; b[n]|=1<<v
    return tuple(b)

def vertices(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit

def refine(a):
    c=[x.bit_count() for x in a]
    for _ in range(len(a)):
        sig=[(c[v],tuple(sorted(c[w] for w in vertices(a[v])))) for v in range(len(a))]
        tab={s:i for i,s in enumerate(sorted(set(sig)))}
        d=[tab[s] for s in sig]
        if len(set(d))==len(set(c)):
            return tuple(d)
        c=d
    return tuple(c)

def invariant(a):
    c=refine(a)
    return (len(a),tuple(sorted(x.bit_count() for x in a)),
            tuple(sorted((c[v],tuple(sorted(c[w] for w in vertices(a[v])))) for v in range(len(a)))))

iso_checks=0
def isomorphic(a,b):
    global iso_checks
    iso_checks+=1
    if invariant(a)!=invariant(b): return False
    n=len(a); ca,cb=refine(a),refine(b)
    image=[-1]*n; inv=[-1]*n
    def go(left):
        if not left: return True
        best=None; best_options=None
        for u in vertices(left):
            options=[]
            for v in range(n):
                if inv[v]>=0 or ca[u]!=cb[v]: continue
                if any(image[w]>=0 and bool(a[u]>>w&1)!=bool(b[v]>>image[w]&1) for w in range(n)): continue
                # Color-class degree counts among unassigned vertices must match.
                ac=Counter(ca[w] for w in vertices(a[u]) if image[w]<0)
                bc=Counter(cb[w] for w in vertices(b[v]) if inv[w]<0)
                if ac!=bc: continue
                options.append(v)
            if not options: return False
            if best_options is None or len(options)<len(best_options):
                best,best_options=u,options
        for v in best_options:
            image[best]=v; inv[v]=best
            if go(left^(1<<best)): return True
            image[best]=-1; inv[v]=-1
        return False
    return go((1<<n)-1)

def unique_add(buckets,a):
    k=invariant(a)
    if any(isomorphic(a,b) for b in buckets[k]): return False
    buckets[k].append(a)
    return True

def flat(buckets):
    return [a for bucket in buckets.values() for a in bucket]

def theta(k):
    path=[0]+list(range(4,4+2*k-1))+[1]
    return graph(2*k+3,[(0,2),(2,1),(0,3),(3,1)]+list(zip(path,path[1:])))

def core_vertices(a):
    active=(1<<len(a))-1
    while True:
        remove=sum(1<<v for v in vertices(active) if (a[v]&active).bit_count()<2)
        if not remove: return active
        active^=remove

def bipartition(a):
    c=[None]*len(a); c[0]=0; todo=[0]
    for u in todo:
        for v in vertices(a[u]):
            if c[v] is None: c[v]=1-c[u]; todo.append(v)
            else: assert c[v]!=c[u]
    assert all(x is not None for x in c)
    return [[v for v in range(len(a)) if c[v]==color] for color in (0,1)]

def encode(a):
    return len(a),sum((1<<i) for i,(u,v) in enumerate(combinations(range(len(a)),2)) if a[u]>>v&1)

def main():
    by=defaultdict(lambda:defaultdict(list))
    for k in range(1,6): unique_add(by[2*k+3],theta(k))
    for n in range(5,10):
        for a in flat(by[n]):
            for v in range(n):
                if a[v].bit_count()<3: unique_add(by[n+1],add_vertex(a,[v]))
    components=[]
    for n in sorted(by):
        for a in flat(by[n]):
            pure=core_vertices(a)==(1<<n)-1
            if n not in (5,6,7,8,10) and not pure: continue
            upper=9 if n==5 else 3*n//2+(3 if pure else 2)
            if upper<=5*n//3: continue
            components.append(a)
    rows=[]; seen=defaultdict(lambda:defaultdict(list))
    for a in components:
        h=len(a); rows.append(('H',h,0,5*h//3+1,*encode(a)))
        for part in bipartition(a):
            elig=[v for v in part if a[v].bit_count()<=2]
            for k in (1,2,3):
                for nei in combinations(elig,k):
                    b=add_vertex(a,nei)
                    if unique_add(seen[h,k],b): rows.append(('J',h,k,5*h//3+1+k,*encode(b)))
    out=Path(__file__).parent
    (out/'independent_instances.txt').write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))
    summary={'rows':len(rows),'components':len(components),'extensions':len(rows)-len(components),
             'components_by_order':dict(sorted(Counter(len(a) for a in components).items())),
             'extensions_by_h_k':{str(k):sum(len(v) for v in buckets.values()) for k,buckets in sorted(seen.items())},
             'exact_isomorphism_comparisons':iso_checks}
    (out/'generation_summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    print(json.dumps(summary))

if __name__=='__main__': main()
