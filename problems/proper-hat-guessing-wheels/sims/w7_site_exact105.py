#!/usr/bin/env python3
"""Exact site-neighbourhood optimizer and seed obstruction for proper wheels.
The literal strategy/word definitions match w7_cut_agent105.py. Pure Python,
integer DP, no external solver. Counts all optimum site replacements.
"""
from itertools import product
from collections import defaultdict
from functools import lru_cache
from w7_cut_agent105 import seed, paths, pairs, M


def weights(table,q,i):
    """For a site i, count return paths through every other site.
    W[a,b][x][h,k] counts literal proper pair words with target triple (a,x,b)
    and no hits at the other m-1 sites. Depends only on the fixed complement.
    """
    W=defaultdict(lambda:defaultdict(dict))
    for p in pairs(q):
        h,k=p.h,p.k; states=p.states
        for x,b in states:
            cur={(x,b):1}
            for step in range(1,M):
                j=(i+step)%M; nxt=defaultdict(int)
                for (u,v),n in cur.items():
                    for w in p.d:
                        if w==v or table[j,h,u,w]==v or table[j,k,u,w]==v:continue
                        nxt[v,w]+=n
                cur=nxt
            for a in p.d:
                if a==x:continue
                n=cur.get((a,x),0)
                if n:W[a,b][x][h,k]=n
    return W


def view_opt(q,a,b,W,forced=None):
    """Exact minimum, number of minimizers, and one assignment at a view.
    forced=(hub,guess) optionally forces one legal hit.
    """
    H=tuple(x for x in range(q) if x not in (a,b));mask=sum(1<<x for x in H)
    if forced is not None:
        h,x=forced
        assert h in H and x in H and h!=x
    # S_x is the set of hubs guessing x. Cost is the uncovered edge weight.
    costs={}
    for x in H:
        allowed=mask^(1<<x)
        zz=allowed
        while True:
            if forced is None or bool(zz>>forced[0]&1)==(x==forced[1]):
                costs[x,zz]=sum(n for (h,k),n in W.get(x,{}).items() if not (zz>>h&1 or zz>>k&1))
            if not zz:break
            zz=(zz-1)&allowed
    @lru_cache(None)
    def dp(j,left):
        if j==len(H):return (0,1,()) if not left else (10**30,0,())
        x=H[j];allowed=left&~(1<<x);z=allowed
        best=10**30;num=0;wit=()
        while True:
            if (x,z) in costs:
                c,n,v=dp(j+1,left^z);c+=costs[x,z]
                if n and c<best:best,num,wit=c,n,(z,)+v
                elif n and c==best:num+=n
            if not z:break
            z=(z-1)&allowed
        return best,num,wit
    score,num,sets=dp(0,mask)
    assert num>0
    g={h:x for x,z in zip(H,sets) for h in H if z>>h&1}
    assert set(g)==set(H) and all(h!=x for h,x in g.items())
    if forced:assert g[forced[0]]==forced[1]
    return score,num,g


def bad_words(t,q):
    out=[]
    for p in pairs(q):
        h,k=p.h,p.k
        for w in paths(p.d,M):
            if w[0]==w[-1]:continue
            if all(t[i,h,w[i-1],w[(i+1)%M]]!=w[i] and t[i,k,w[i-1],w[(i+1)%M]]!=w[i] for i in range(M)):
                out.append((h,k,w))
    return out


def main():
    q=8; t=seed(q);bad=bad_words(t,q);assert len(bad)==16
    expected=[{17:16},{93:16},{80:16},{66:16},{16:8,161:8},{50:8,126:8},{16:8,32:8}]
    expected_counts=[1268985547654185100210693433113212451324462890625,472769874482845188096,656100000000,1679616,28242953648100000000,390625,1214395310965942517760000000000000000]
    for i in range(M):
        W=weights(t,q,i);O={};n=1;minimum=0
        for a,b in product(range(q),repeat=2):
            score,count,g=view_opt(q,a,b,W[a,b]);O[a,b]=(score,count,g);minimum+=score;n*=count
        # Independent check on return counts for the original seed.
        original=sum(v for (a,b),vals in W.items() for x,edges in vals.items() for (h,k),v in edges.items() if t[i,h,a,b]!=x and t[i,k,a,b]!=x)
        assert original==16 and minimum<=original
        # For each original failure, find least total when it must be repaired at i.
        conditional=[]
        for h,k,w in bad:
            a,x,b=w[i-1],w[i],w[(i+1)%M];base=O[a,b][0]
            c=min(view_opt(q,a,b,W[a,b],(h,x))[0],view_opt(q,a,b,W[a,b],(k,x))[0])
            conditional.append(minimum-base+c)
        hist={v:conditional.count(v) for v in sorted(set(conditional))}
        print(f'site={i} minimum={minimum} optimum_tables={n} forced_repair_min_hist={hist}',flush=True)
        assert minimum==16 and hist==expected[i] and n==expected_counts[i]
    print('PASS exact site-neighbourhood certificate')


if __name__=='__main__':main()
