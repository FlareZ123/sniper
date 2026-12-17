#!/usr/bin/env python3
"""Independent exact local relaxation for A47's common-star full-row theorem.

No solver or floating point. Exhausts all maximal stars up to relabeling,
and every eligible full-return column of a 3-regular loopless R. Directional
site-1 guesses are eliminated by intersections of their permissible labels.
A found witness is only a local relaxation, not a separated wheel strategy.
"""
from itertools import combinations, product
from functools import lru_cache

D=tuple(range(6))
ALL=(1<<6)-1
C=0
COLS={a:tuple(sum(1<<y for y in t) for t in combinations([y for y in D if y!=a],3)) for a in D}
PC=[i.bit_count() for i in range(64)]

def maximal_stars():
    for v in product(*[tuple(x for x in D if x not in {C,y}) for y in D]):
        z=tuple((1<<v[y]) | ((1<<C) if y!=C else 0) for y in D)
        B=tuple(sum(1<<y for y in D if y!=x and not (z[y]>>x&1)) for x in D)
        assert not B[C] and sum(map(int.bit_count,B))==19
        yield v,B

@lru_cache(None)
def complete(F, cols):
    used=[sum(col>>x&1 for col in cols) for x in D]
    if max(used)>3: return None
    rest=[a for a in D if a not in F]
    def rec(i,left,sol):
        if i==len(rest):
            return sol if not any(left) else None
        a=rest[i]
        for col in COLS[a]:
            if all(left[x]>0 for x in D if col>>x&1):
                ans=rec(i+1,tuple(left[x]-(col>>x&1) for x in D),sol+((a,col),))
                if ans is not None: return ans
        return None
    return rec(0,tuple(3-n for n in used),())

def find_columns(F,B):
    candidates={}
    for a in F:
        cand=[]
        for col in COLS[a]:
            ints=tuple(col&B[x] for x in D)
            if any(PC[v]>2 for v in ints): continue
            # At any 2-intersection, g(x) must hit a member of that pair.
            req=tuple(v if PC[v]==2 else ALL^(1<<x) for x,v in enumerate(ints))
            cand.append((col,req))
        if not cand: return None
        candidates[a]=cand
    order=sorted(F,key=lambda a:len(candidates[a]))
    def dfs(i,opts,chosen,loads):
        if i==len(order):
            cols=tuple(chosen[a] for a in F)
            extra=complete(F,cols)
            if extra is None: return None
            g=tuple((v&-v).bit_length()-1 for v in opts)
            return tuple(zip(F,cols))+extra,g
        a=order[i]
        for col,req in candidates[a]:
            newopts=tuple(u&v for u,v in zip(opts,req))
            if not all(newopts): continue
            newloads=tuple(loads[x]+(col>>x&1) for x in D)
            if max(newloads)>3: continue
            chosen[a]=col
            out=dfs(i+1,newopts,chosen,newloads)
            if out is not None: return out
            del chosen[a]
        return None
    return dfs(0,tuple(ALL^(1<<x) for x in D),{},(0,)*6)

def verify_witness(F,v,B,ans):
    cols,g=ans
    R=dict(cols)
    assert set(R)==set(D)
    assert all(PC[R[a]]==3 and not(R[a]>>a&1) for a in D)
    assert all(sum(R[a]>>x&1 for a in D)==3 for x in D)
    assert all(g[x] in D and g[x]!=x for x in D)
    assert all(PC[(B[x]&~(1<<g[x]))&R[a]]<=1 for a in F for x in D)

def run(k,expect_none):
    for F in (tuple(range(k)),tuple(range(1,k+1))):
        count=0
        answer=None
        for v,B in maximal_stars():
            count+=1
            ans=find_columns(F,B)
            if ans is not None:
                verify_witness(F,v,B,ans)
                answer=(v,ans)
                break
        if expect_none:
            assert answer is None and count==5120,(F,count,answer)
            print("FULL-ROW EXCLUSION",k,F,"stars",count,flush=True)
        else:
            print("LOCAL RELAXATION",k,F,"stars",count,"witness",answer,flush=True)
        yield answer

if __name__=="__main__":
    assert all(a is None for a in run(4,True))
    # Explore sharpness; do not assume three full rows are possible.
    a=list(run(3,False))
    print("THREE-FULL LOCAL FEASIBILITY",list(map(lambda x:x is not None,a)))
    if not any(x is not None for x in a):
        list(run(2,False))
    print("PASS exact maximal-star relaxation")
