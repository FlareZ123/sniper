#!/usr/bin/env python3
"""Exact principal E_J=0, 7<=sum q_M<=9 search (Agent 49).
Graph-to-enumeration proof is in principal-zero-connector-agent49.md.
Python standard library only. Integer/bitset simple paths, no planarity or SAT oracle.
"""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
import argparse, json, time


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length()-1
        x ^= y


def addv(g):
    g.append(0)
    return len(g)-1


def edge(g,a,b):
    assert a != b
    g[a] |= 1<<b
    g[b] |= 1<<a


def chain(g,a,b,L):
    """L-edge path with L-1 new vertices; a,b distinct."""
    assert a != b and L >= 2
    new=[]
    for _ in range(L-1):
        u=addv(g);edge(g,a,u);new.append(u);a=u
    edge(g,a,b)
    return new


def pathmask(g,a,L):
    out=0
    def rec(v,left,seen):
        nonlocal out
        if not left:
            out |= 1<<v
            return
        for w in bits(g[v] & ~seen):
            rec(w,left-1,seen | 1<<w)
    rec(a,L,1<<a)
    return out


def c6free(g):
    return all(not(pathmask(g,a,5)&g[a]) for a in range(len(g)))


def connected(g, allowed):
    if not allowed:return False
    seen=allowed & -allowed;front=seen
    while front:
        nxt=0
        for u in bits(front):nxt |= g[u]
        front=nxt & allowed & ~seen
        seen |= front
    return seen==allowed


def defect(g):
    return 3*sum(x.bit_count() for x in g)//2-4*len(g)+3


def es(g):
    return [(u,v) for u in range(len(g)) for v in bits(g[u]) if u<v]


def groups():
    """All connected monochromatic ordinary marked groups of cost 1..4,
    up to permutations preserving leaf-support status. At least one free mark.
    P5-free by the common hub and C6-freeness.
    """
    ans=defaultdict(set)
    for v in range(2,6):
        pairs=list(combinations(range(v),2))
        for mask in range(1,1<<len(pairs)):
            m=mask.bit_count()
            if m<v-1 or 2*m-(v-1)>4:continue
            g=[0]*v
            for i,(a,b) in enumerate(pairs):
                if mask>>i&1:edge(g,a,b)
            if not connected(g,(1<<v)-1):continue
            if v>=5 and any(pathmask(g,a,4) for a in range(v)):continue
            for p in range(v):
                q=2*m-p
                if not 1<=q<=4:continue
                for P in combinations(range(v),p):
                    F=tuple(a for a in range(v) if a not in P)
                    # exact canon: positions 0..p-1 are the leaf supports.
                    c=min(sum(1<<i for i,(a,b) in enumerate(pairs) if g[pp[a]]>>pp[b]&1)
                          for lp in permutations(P) for fp in permutations(F) for pp in [lp+fp])
                    ans[q].add((v,p,c))
    return [(q,g,h) for q in sorted(ans) for g in sorted(ans[q]) for h in range(2)]


def group_sets(types,q,start=0):
    if q==0:
        yield ();return
    for i in range(start,len(types)):
        x=types[i]
        if x[0]>q:break
        for tail in group_sets(types,q-x[0],i):yield (x,)+tail


def mark_cases(q,types):
    """Anchor is a mixed star, plus a multiset of ordinary groups.
    Symmetric support/connector/free choices on each anchor hue are canonical.
    """
    for s in range(2,6):
        for l in range(1,9):
            for px in range(2):
                for py in range((l if l>=2 else 0)+1):
                    qa=2*(s+l)-px-py
                    if qa>q:continue
                    for sx in range(min(s-px,0 if px else 2)+1):
                        for sy in range(l-py+1):
                            for ordinary in group_sets(types,q-qa):
                                g=[0,0,0];edge(g,0,1);edge(g,1,2)
                                hues={2:1};leaf=[];cx=[];cy=[];free=[2]
                                for h,n,p,c in [(0,s,px,sx),(1,l,py,sy)]:
                                    for i in range(n):
                                        a=addv(g);edge(g,a,h);edge(g,a,2);hues[a]=h
                                        if i<p:leaf.append(a)
                                        elif i<p+c:
                                            leaf.append(a);(cx if h==0 else cy).append(a)
                                        else:free.append(a)
                                for _,(v,p,mask),h in ordinary:
                                    V=[addv(g) for _ in range(v)]
                                    for a in V:edge(g,a,h);hues[a]=h
                                    for i,(a,b) in enumerate(combinations(V,2)):
                                        if mask>>i&1:edge(g,a,b)
                                    leaf.extend(V[:p]);free.extend(V[p:])
                                yield (s,l,px,py,sx,sy,ordinary),g,hues,tuple(leaf),tuple(cx),tuple(cy),tuple(free)


def active_bases(g,hues,leaf,cx,cy,free,l):
    """Exhaust the charged zero connectors after the structural theorem.
    B3 repeat-port path, one Y expanded path, one exceptional Y internal path,
    or the X cyclic square. All other zero connectors are charge-free links.
    Return core, leaf supports, all possible far-leaf support vertices, tags.
    """
    def reps(g,charges,fs,tags):
        if not charges:
            yield g,tuple(fs),tuple(tags);return
        a,*rest=charges
        for m in free:
            if hues[m]!=hues[a]:continue
            h=g.copy();v,u,w=[addv(h) for _ in range(3)]
            for j,k in [(m,v),(v,u),(u,w),(w,m),(u,a)]:edge(h,j,k)
            if c6free(h):
                yield from reps(h,rest,fs+[v,w],tags+[('repeat',a,m)])
    for cycle in (False,True):
        if cycle and len(cx)!=2:continue
        h=g.copy();xrest=list(cx);tags=[]
        if cycle:
            a,b=cx;u,v,z,t=[addv(h) for _ in range(4)]
            for j,k in [(a,u),(u,v),(v,b),(v,t),(t,z),(z,u)]:edge(h,j,k)
            xrest=[];tags=[('cycle',a,b)]
            if not c6free(h):continue
        # mode = ordinary repeated-port paths only, expanded Y, or internal Y.
        for mode in ('none','expanded','internal'):
            if mode=='none':
                yield from ((gg,leaf,fs,tt) for gg,fs,tt in reps(h,xrest+list(cy),[],tags))
                continue
            if mode=='internal':
                if l!=1 or len(cy)!=1:continue
                a=cy[0]
                for m in free:
                    for c in (1,2):
                        hh=h.copy();v,u,w=[addv(hh) for _ in range(3)]
                        for j,k in [(2,v),(v,u),(u,a),(w,m)]:edge(hh,j,k)
                        chain(hh,u,w,c+1)
                        if not c6free(hh):continue
                        yield from ((gg,leaf,fs,tt) for gg,fs,tt in reps(hh,xrest,[v],tags+[('internal',a,m,c)]))
                continue
            if l not in (1,2) or len(cy)!=l:continue
            # l=1: one special and one new ordinary bare Y mark; l=2: both special.
            for m in free:
                for c in (0,1,2):
                    hh=h.copy();ll=list(leaf)
                    if l==1:
                        other=addv(hh);edge(hh,1,other);ll.append(other)
                    else:other=cy[1]
                    u,v=addv(hh),addv(hh)
                    edge(hh,u,cy[0]);edge(hh,u,other);edge(hh,v,m)
                    if c:chain(hh,u,v,c+1)
                    else:edge(hh,u,v)
                    if not c6free(hh):continue
                    yield from ((gg,tuple(ll),fs,tt) for gg,fs,tt in reps(hh,xrest,[v] if c==0 else [],tags+[('expanded',tuple(cy),m,c)]))


def clique_max(vs,pm3):
    """Exact maximum pairwise-simple-three-path clique, small support set."""
    best=0
    for k in range(len(vs),0,-1):
        if any(all(pm3[a]>>b&1 for a,b in combinations(S,2)) for S in combinations(vs,k)):
            return k
    return best


def check_base(g,leaf,far,free,stat,context):
    """Necessary tests before adding any charge-free zero connector.

    All removed pieces are pure links of length >=3 between free marks.
    No such link can enter a 3-path between two marked leaf supports or
    a 4-path from a leaf support to a nonfree vertex. At most one pure
    five-link can reduce the defect, by the structural bound in the paper.
    """
    stat['bases']+=1
    n=len(g); allmask=(1<<n)-1; Fmask=sum(1<<a for a in free)
    pm3={a:pathmask(g,a,3) for a in set(leaf)|set(far)}
    if any(not(pm3[a]>>b&1) for a,b in combinations(leaf,2)):
        stat['base_mark_pair_fail']+=1;return
    deg=[x.bit_count() for x in g]
    def support_possible(a):
        if any(deg[b]<3 and not(Fmask>>b&1) for b in bits(g[a])):return False
        return not((allmask&~(Fmask|1<<a)) & ~pathmask(g,a,4))
    if any(not support_possible(a) for a in leaf):
        stat['base_mark_four_fail']+=1;return
    far=tuple(a for a in far if support_possible(a) and all(pm3[a]>>b&1 for b in leaf))
    maxfar=clique_max(far,pm3)
    if defect(g)-len(leaf)-maxfar-1>=2:
        stat['base_defect_fail']+=1;return
    raise AssertionError(('unexcluded base',context,es(g),leaf,far,free,maxfar))


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--q',type=int,choices=(7,8,9));ap.add_argument('--case-start',type=int,default=0);ap.add_argument('--case-end',type=int,default=10**9);ap.add_argument('--verbose',action='store_true');args=ap.parse_args()
    T=groups();print('ordinary_group_types',dict(Counter(q for q,g,h in T)),flush=True)
    for q in ([args.q] if args.q else [7,8,9]):
        start=time.time();stat=Counter();N=0
        for ci,(ctx,g,hues,leaf,cx,cy,free) in enumerate(mark_cases(q,T)):
            N+=1
            if not args.case_start<=ci<args.case_end:continue
            stat['mark_cases']+=1
            if not c6free(g):stat['anchor_C6']+=1;continue
            # Two retained pure hub ears, no optional leaf on their interiors.
            chain(g,0,1,4);chain(g,0,1,4)
            if not c6free(g):stat['ears_C6']+=1;continue
            for gg,ll,far,tags in active_bases(g,hues,leaf,cx,cy,free,ctx[1]):
                check_base(gg,ll,far,free,stat,{'mark_case':ctx,'charged_pieces':tags})
            if args.verbose and (ci%10==0):print('q',q,'case',ci,'counts',dict(stat),'elapsed',round(time.time()-start,2),flush=True)
        print(json.dumps({'q':q,'total_mark_cases':N,'counts':dict(stat),'elapsed_s':round(time.time()-start,3)},sort_keys=True),flush=True)
        assert stat['bases']==sum(stat[k] for k in ('base_mark_pair_fail','base_mark_four_fail','base_defect_fail'))

if __name__=='__main__':main()
