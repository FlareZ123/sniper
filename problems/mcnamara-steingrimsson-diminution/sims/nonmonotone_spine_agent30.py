# Exact family closure check for separable pattern intervals.
from functools import lru_cache
from itertools import permutations, product
from collections import Counter
from rooted_binary_rank5_agent30 import (
    sep, pat, co, safe, signblocks, segments, mandatory, lift,
    ordered_co, required,
)

@lru_cache(None)
def monotone(p):
    return all(a < b for a,b in zip(p,p[1:])) or all(a > b for a,b in zip(p,p[1:]))

@lru_cache(None)
def spine(p):
    if len(p)<2:
        return True
    b=signblocks(p)
    return sum(not monotone(z) for z in b)<=1 and all(spine(z) for z in b)

@lru_cache(None)
def expansions(cs):
    if not cs:
        return ((),)
    out=[]
    def visit(l,r,p):
        if l==0 and r==len(cs):
            out.append(p)
            return
        if l:
            visit(l-1,r,p+(cs[l-1],))
        if r<len(cs):
            visit(l,r+1,p+(cs[r],))
    for i,c in enumerate(cs):
        visit(i,i+1,(c,))
    return tuple(out)

def interleave(parts):
    if not any(parts):
        yield ()
        return
    for i,s in enumerate(parts):
        if s:
            for tail in interleave(parts[:i]+(s[1:],)+parts[i+1:]):
                yield (s[0],)+tail

@lru_cache(None)
def family(s,t):
    if s==t:
        return ((),)
    if len(t)<2:
        return (tuple(co(t)),)
    assert spine(t)
    q,blocks=segments(t)
    bs=tuple(b for _,b in blocks)
    ordinary=[]
    small=[]
    special=[]
    for i,(big,b) in enumerate(blocks):
        v=mandatory(s,bs,i,q)
        if big:
            opts=tuple(tuple(lift(bs,i,y,q) for y in o) for o in family(v,b))
            if monotone(b):
                ordinary.append(opts)
            else:
                special.append(opts)
        else:
            cs=tuple(y for y in ordered_co(b) if v in pat(y))
            small.append(tuple(tuple(lift(bs,i,y,q) for y in o) for o in expansions(cs)))
    assert len(special)<=1
    out=set()
    for p in permutations(ordinary):
        for large_orders in product(*(p+tuple(special))):
            prefix=sum(large_orders,())
            for small_orders in product(*small):
                for suffix in interleave(small_orders):
                    out.add(prefix+suffix)
    expected={c for c in co(t) if s in pat(c)}
    assert all(len(o)==len(set(o)) and set(o)==expected for o in out)
    return tuple(sorted(out))

@lru_cache(None)
def root_prefix_possible(s,t,req):
    return any(set(o[:len(req)])==set(req) for o in family(s,t))

BASIS={(2,3,1,5,6,4),(2,3,1,6,4,5),(3,1,2,5,6,4),(3,1,2,6,4,5)}
BASIS.update(tuple(7-x for x in p) for p in list(BASIS))

def check(n):
    cnt=Counter()
    for t in sorted(sep(n)):
        assert spine(t)==(not bool(pat(t)&BASIS)),t
        if not spine(t):
            continue
        cnt['tops']+=1
        assert all(spine(c) for c in co(t)),t
        for s in pat(t):
            if not safe(s,t):
                continue
            cnt['safe intervals']+=1
            for order in family(s,t):
                cnt['orders']+=1
                prev=[]
                for c in order:
                    r=required(s,c,prev)
                    assert not any(s in pat(x) and any(x in pat(d) for d in prev) and not any(x in pat(z) for z in r) for x in pat(c)),('R2',s,t,order,c,r)
                    if len(c)>len(s):
                        assert root_prefix_possible(s,c,r),('R1 family',s,t,order,c,r)
                        cnt['root checks']+=1
                    prev.append(c)
    print(n,dict(cnt),flush=True)
    return cnt

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--maxn',type=int,default=7)
    args=parser.parse_args()
    total=Counter()
    for n in range(1,args.maxn+1):
        total+=check(n)
    print('total',dict(total),flush=True)
