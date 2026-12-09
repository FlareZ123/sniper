from itertools import product, combinations
from functools import lru_cache

COV=3
FULL=(1<<64)-1
states=list(product(range(4),repeat=3))
dot=lambda x,y:(x&y).bit_count()%2
supports=list(range(1,8))
pairs=[(0,1),(0,2),(1,2)]

def maximal_masks_min(ms):
    out=[]
    for m in sorted(set(ms),key=lambda x:x.bit_count()):
        if not any((o&m)==o for o in out): out.append(m)
    return out

def masks_for_support(S,m):
    ss=[i for i in range(3) if S>>i&1]
    if m==0:return [FULL]
    ys=list(range(1<<len(ss)))
    one=[]
    for y in ys:
        M=0
        for i,state in enumerate(states):
            if any(sum(dot(state[j],z)<<k for k,j in enumerate(ss))==y for z in range(4)):
                M|=1<<i
        one.append(M)
    return maximal_masks_min([and_all(one[y] for y in comb) for comb in combinations(ys,m)])

def and_all(ms):
    ans=FULL
    for m in ms:ans&=m
    return ans

sm={(S,m):masks_for_support(S,m) for S in supports for m in range(1+S.bit_count())}
corem=[]
for E in range(8):
    ep=[p for j,p in enumerate(pairs) if E>>j&1]
    masks=[]
    for lab in product(range(2),repeat=len(ep)):
        masks.append(sum(1<<i for i,w in enumerate(states) if all(dot(w[a],w[b])==l for (a,b),l in zip(ep,lab))))
    corem.append(masks)

@lru_cache(None)
def good(E,cs):
    # Inductively enumerate minimal nonempty feasible masks.
    masks=corem[E]
    if 0 in masks:return False
    for S,m in sorted(zip(supports,cs),key=lambda z:len(sm[z]),reverse=True):
        if m==0:continue
        masks=[a&b for a in masks for b in sm[S,m]]
        if 0 in masks:return False
        masks=maximal_masks_min(masks)
    return True

def main():
    G=[]
    for E in range(8):
        for cs in product(*(range(1+S.bit_count()) for S in supports)):
            if good(E,cs): G.append((E,cs))
    print('good',len(G),'all',8*2**3*3**3*4)
    maximal=[]
    for E,cs in G:
        if any(not (E>>i&1) and good(E|1<<i,cs) for i in range(3)):continue
        if any(cs[i]<S.bit_count() and good(E,cs[:i]+(cs[i]+1,)+cs[i+1:]) for i,S in enumerate(supports)):continue
        maximal.append((E,cs))
    def canonical(E,cs):
        from itertools import permutations
        out=[]
        for p in permutations(range(3)):
            f=lambda S:sum(1<<p[i] for i in range(3) if S>>i&1)
            nE=sum(1<<pairs.index(tuple(sorted((p[a],p[b])))) for j,(a,b) in enumerate(pairs) if E>>j&1)
            ncs=[0]*7
            for i,S in enumerate(supports):ncs[f(S)-1]=cs[i]
            out.append((nE,tuple(ncs)))
        return min(out)
    maxcan=sorted(set(canonical(E,cs) for E,cs in maximal))
    print('maximal',len(maximal),'orbits',len(maxcan))
    for E,cs in maxcan:
        print('edges', [p for j,p in enumerate(pairs) if E>>j&1], 'neighborhoods',[(tuple(i for i in range(3) if S>>i&1),cs[S-1], '+' if cs[S-1]==S.bit_count() else '') for S in supports if cs[S-1]])

if __name__=='__main__':main()
