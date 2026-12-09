"""Exact small-pattern diagnostics for overlap recovery and chain rigidity.
Counts signed clusters by linear extensions of marked occurrence posets;
not needed for the proofs in the accompanying manuscript.
"""
from itertools import permutations
from collections import defaultdict
from functools import lru_cache


def shifts(p):
    k=len(p)
    return tuple(d for d in range(1,k) if all(
        (p[i]<p[j])==(p[i+d]<p[j+d])
        for i in range(k-d) for j in range(i+1,k-d)))


def predecessor_masks(p,starts):
    k=len(p); n=starts[-1]+k
    q=sorted(range(k),key=p.__getitem__)
    pred=[0]*n
    for a in starts:
        for u,v in zip(q,q[1:]): pred[a+v]|=1<<(a+u)
    return pred


def count_extensions(p,starts,cap=None):
    pred=predecessor_masks(p,starts); n=len(pred); full=(1<<n)-1
    @lru_cache(None)
    def dp(mask):
        if mask==full: return 1
        count=0; rem=full^mask
        while rem:
            bit=rem&-rem; rem-=bit
            v=bit.bit_length()-1
            if not (pred[v]&~mask):
                count+=dp(mask|bit)
                if cap is not None and count>=cap:return cap
        return count
    return dp(0)


@lru_cache(None)
def compositions(S,d):
    if d==0:return ((),)
    return tuple((a,)+b for a in S if a<=d for b in compositions(S,d-a))


def signed(p,S,d):
    c=0
    for gaps in compositions(S,d):
        starts=[0]
        for a in gaps: starts.append(starts[-1]+a)
        c+=(-1)**len(starts)*count_extensions(p,starts)
    return c


def recovered(p,S):
    found=[]
    for d in range(1,len(p)):
        if compositions(tuple(found),d):found.append(d)
        elif signed(p,S,d):found.append(d)
    return tuple(found)


def main():
    total=0; checks=0; strict=0
    for k in range(3,8):
        groups=defaultdict(list); chain={}
        for p in permutations(range(k)):
            S=shifts(p); bad=[d for d in S if count_extensions(p,[0,d],2)>1]
            assert recovered(p,S)==S
            groups[S].append((p,bad)); total+=1
            if not bad:chain[S]=p
        for S,p in chain.items():
            for q,bad in groups[S]:
                if bad:
                    d=bad[0]
                    while d<k:d+=S[0]
                    a=signed(p,S,d); b=signed(q,S,d)
                    assert b<a,(p,q,S,d,a,b)
                    strict+=1
                else:
                    for d in range(k,k+S[0]):assert signed(q,S,d)==signed(p,S,d)
                checks+=1
        print('k',k,'patterns',sum(map(len,groups.values())), 'chain overlap classes',len(chain), 'cumulative paired checks',checks,'strict separations',strict,flush=True)
    print('PASS',total,'overlap recoveries;',checks,'chain-reference comparisons;',strict,'strict disjoint-bridge inequalities')

if __name__=='__main__':main()
