"""Finite type certificate for six-loop disjoint linear blocks (Python 3)."""
from itertools import combinations, permutations
from collections import Counter

E = list(combinations(range(6), 2))
I = {e:i for i,e in enumerate(E)}
def mask(indices): return sum(1 << i for i in indices)
def bits(m): return [i for i in range(15) if (m >> i) & 1]
def subset(a,b): return a & b == a

def matchings(v):
    if not v:
        yield 0
        return
    a,*w=v
    for b in w:
        for m in matchings([t for t in w if t != b]):
            yield m | (1 << I[a,b])
PM=list(matchings(list(range(6))))
B2=[mask(c) for c in combinations(range(15),2)]
B3=[mask(c) for c in combinations(range(15),3)]

def orbits():
    maps=[[I[tuple(sorted((p[a],p[b])))] for a,b in E]
          for p in permutations(range(6))]
    seen=set()
    for g in range(1<<15):
        if g in seen: continue
        es=bits(g)
        orbit={mask(p[i] for i in es) for p in maps}
        assert min(orbit)==g and not (orbit & seen)
        seen.update(orbit)
        yield g,len(orbit)
    assert len(seen)==1<<15

def allowed(g,e):
    other=[m^(1<<e) for m in PM if m&(1<<e) and subset(m^(1<<e),g)]
    if not other: return None
    ms=[m for m in PM if subset(m,g) and not m&(1<<e)]
    return [b for b in B2+B3 if subset(b,g) and not b&(1<<e)
            and all(any(subset(m,b|f) for m in ms) for f in other)]

def types(bs):
    # group 15 means outside the fifteen linear blocks
    for b in bs:
        js=tuple(bits(b))
        yield js
        if len(js)==2:
            j,k=js
            yield (j,j,k)
            yield (j,k,k)
            yield (j,k,15)

def components(ts):
    counts=[Counter(t) for t in ts]
    rem=set(range(len(ts)))
    while rem:
        i=rem.pop();q=[i];out=[]
        while q:
            i=q.pop();out.append(ts[i]);a=counts[i]
            nxt=[j for j in rem if sum((a|counts[j]).values())<=4]
            rem.difference_update(nxt);q.extend(nxt)
        yield out

def exact_transversal(ts):
    # Any group repeated in any row cannot be selected.
    bad={j for t in ts for j,c in Counter(t).items() if c>1}
    rows=set(frozenset(t)-bad for t in ts)
    def solve(rs):
        if not rs: return 0
        for x in min(rs,key=len):
            hit=[r for r in rs if x in r]
            banned=set().union(*hit)
            v=solve({r-banned for r in rs if x not in r})
            if v is not None: return v|(1<<x)
        return None
    ans=solve(rows)
    if ans is not None:
        assert all(sum((ans>>j)&1 for j in t)==1 for t in ts)
    return ans

def boundary(m):
    r=0
    for i in bits(m):
        a,b=E[i];r^=(1<<a)|(1<<b)
    return r

def safe_four_filter(g,e,bs):
    """For a six-loop graph (or disjoint GLOBAL blocks), test four-odd joins
    when no matching of those four endpoints contains just one linear edge.
    In the two surviving graphs, every tested cross-edge residual is cubic
    using three blocks of this six-set, so no outside block can contribute.
    """
    tests=[]
    for f in bits(g):
        if set(E[e]) & set(E[f]):continue
        u=boundary((1<<e)|(1<<f))
        pairs=[m for m in B2 if boundary(m)==u]
        if any((m&g).bit_count()==1 for m in pairs):continue
        joins=[m for m in B2+B3 if subset(m,g) and boundary(m)==u]
        tests.append((f,joins))
    return [b for b in bs if all(any(subset(m,b|(1<<f)) for m in js)
                                  for f,js in tests)]

def main():
    c=Counter();left=[]
    for g,multiplicity in orbits():
        if not any(subset(m,g) for m in PM):continue
        c['graphs']+=1;c['labelled']+=multiplicity
        why=None
        for e in range(15):
            bs=allowed(g,e)
            if bs is None:continue
            if not bs:why='empty';break
            if all(exact_transversal(t) is not None for t in components(list(types(bs)))):
                why='transversal';break
        if why is None:
            why='survive';left.append(g)
        c[why]+=1;c[why+'_labelled']+=multiplicity
    print(dict(c))
    assert c==Counter(graphs=101,labelled=24823,empty=52,empty_labelled=14565,
                      transversal=47,transversal_labelled=10188,survive=2,survive_labelled=70)
    assert left==[4060,4061]
    for g in left:
        e=I[2,3]
        bs=allowed(g,e)
        assert bs and all(b.bit_count()==3 for b in bs)
        rest=safe_four_filter(g,e,bs)
        print('survivor',g,'cross edge',E[e],'six-supports',len(bs),'after four',len(rest))
        assert not rest
    print('PASS: no six-loop linear graph with globally disjoint linear blocks')
if __name__=='__main__':main()
