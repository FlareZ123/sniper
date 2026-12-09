#!/usr/bin/env python3
"""Independent exact check of ordered beta layer defect/compatibility identities."""
import itertools
import random


def same(x,y):return x[1]==y[1]

def base(x,y):
    if same(x,y):return int(x[1]==1)
    if x[0]==y[0]:return 0 # core, irrelevant to signed imbalance
    return int((x if x[1]==1 else y)[0]>(y if x[1]==1 else x)[0])


def graph_b(d,vs,m):
    return [sum(x[1]*d[i] for i,x in enumerate(vs) if x[0]==l) for l in range(m)]


def dir_T(out,inc,vs,m):
    plus=[0]*m;minus=[0]*m
    for i,(l,s,_) in enumerate(vs):
        if s==1:plus[l]+=out[i];minus[l]-=inc[i]
        else:plus[l]-=inc[i];minus[l]+=out[i]
    return plus,minus


def degrees(n,edges,arcs=False):
    out=[0]*n;inc=[0]*n
    for i,j in edges:
        out[i]+=1;inc[j]+=1
        if not arcs:out[j]+=1;inc[i]+=1
    return (out,inc) if arcs else out


def check(m,trials,rng):
    vs=[(l,s,k) for l in range(m) for s in (1,-1) for k in range(2)]
    n=len(vs); pairs=list(itertools.combinations(range(n),2)); arcs=[(i,j) for i in range(n) for j in range(n) if i!=j]
    def core(i,j):return vs[i][0]==vs[j][0] and not same(vs[i],vs[j])
    baseline={e for e in pairs if not core(*e) and base(vs[e[0]],vs[e[1]])}
    baseline_arc={e for e in arcs if not core(*e) and base(vs[e[0]],vs[e[1]])}
    b0=graph_b(degrees(n,baseline),vs,m)
    T0=dir_T(*degrees(n,baseline_arc,True),vs,m)
    # Direct per-defect check of all cumulative directions, including both
    # orientations and both present/missing baselines.
    checked=0
    for i,j in pairs:
        if core(i,j):continue
        e=(i,j); s1,s2=vs[i],vs[j]; l,k=sorted([s1[0],s2[0]])
        bb=graph_b(degrees(n,baseline^{e}),vs,m)
        for cut in range(m):
            c=-sum(bb[t]-b0[t] for t in range(cut,m))
            exp=(int(s1[0]>=cut)+int(s2[0]>=cut)) if same(s1,s2) else int(l<cut<=k)
            assert c==exp,(m,e,cut,c,exp)
        for a,b in [(i,j),(j,i)]:
            TT=dir_T(*degrees(n,baseline_arc^{(a,b)},True),vs,m)
            for cut in range(m):
                cp=-sum(TT[0][t]-T0[0][t] for t in range(cut,m));cm=sum(TT[1][t]-T0[1][t] for t in range(cut,m))
                if same(s1,s2):
                    # exactly one plus and one minus endpoint, each in its layer
                    assert cp in (0,1) and cm in (0,1)
                    assert cp+cm==int(s1[0]>=cut)+int(s2[0]>=cut)
                else:
                    assert cp in (0,1) and cm in (0,1) and cp+cm==int(l<cut<=k)
            checked+=1
    # For every cluster partition and first-cluster parity type, compare
    # direct lattice conditions on adjusted margins against cumulative cuts.
    cases=0
    for mask in range(1<<(m-1)):
        cuts=[j for j in range(1,m) if mask>>(j-1)&1]
        bounds=[0]+cuts+[m]; cluster={l:k for k,(a,b) in enumerate(zip(bounds,bounds[1:])) for l in range(a,b)}
        for first_nonbip in (False,True):
            def heavy(i,j):
                x,y=vs[i],vs[j]
                if core(i,j):return True
                if cluster[x[0]]!=cluster[y[0]]:return False
                if not same(x,y):return abs(x[0]-y[0])==1
                return first_nonbip and x[0]==y[0]==0
            bounded=[e for e in pairs if not heavy(*e)]; bounded_arc=[e for e in arcs if not heavy(*e)]
            base_bounded={e for e in bounded if e in baseline}
            base_bounded_arc={e for e in bounded_arc if e in baseline_arc}
            # Heavy baseline has zero signed sum on every bipartite cluster;
            # on a nonbipartite first cluster it vanishes in all later tails.
            for _ in range(trials):
                d=[rng.randrange(n) for _ in range(n)]
                if sum(d)%2:d[0]^=1
                btarget=graph_b(d,vs,m)
                B={e for e in bounded if rng.randrange(2)}
                bnow=graph_b(degrees(n,baseline ^ (B ^ base_bounded)),vs,m)
                # Target signed imbalances equal baseline plus bounded flips
                # on each constrained tail.
                pred=all(sum(btarget[l]-bnow[l] for l in range(c,m))==0 for c in cuts)
                if not first_nonbip:pred &= sum(btarget)==sum(bnow)
                rem=[x-y for x,y in zip(d,degrees(n,B))]
                direct=True
                for k,(a,b) in enumerate(zip(bounds,bounds[1:])):
                    ids=[i for i,x in enumerate(vs) if a<=x[0]<b]
                    if k==0 and first_nonbip:direct &= sum(rem[i] for i in ids)%2==0
                    else:direct &= sum(vs[i][1]*rem[i] for i in ids)==0
                assert pred==direct,(m,cuts,first_nonbip,'G',pred,direct)
                BA={e for e in bounded_arc if rng.randrange(2)}
                T=dir_T(*degrees(n,baseline_arc ^ (BA ^ base_bounded_arc),True),vs,m)
                targetT=(btarget,[-v for v in btarget])
                pred=all(sum(targetT[q][l]-T[q][l] for l in range(c,m))==0 for c in cuts for q in (0,1))
                if not first_nonbip:pred &= all(sum(targetT[q])==sum(T[q]) for q in (0,1))
                out,inc=degrees(n,BA,True); out=[x-y for x,y in zip(d,out)]; inc=[x-y for x,y in zip(d,inc)]
                TT=dir_T(out,inc,vs,m); direct=True
                for k,(a,b) in enumerate(zip(bounds,bounds[1:])):
                    ids=[i for i,x in enumerate(vs) if a<=x[0]<b]
                    if k==0 and first_nonbip:direct &= sum(out[i]-inc[i] for i in ids)==0
                    else:direct &= all(sum(TT[q][l] for l in range(a,b))==0 for q in (0,1))
                assert pred==direct,(m,cuts,first_nonbip,'D',pred,direct)
                cases+=2
    return checked,cases


if __name__=='__main__':
    rng=random.Random(490116); a=b=0
    for m in range(1,6):
        x,y=check(m,100,rng);a+=x;b+=y;print('layers',m,'oriented defect identities',x,'compatibility checks',y)
    print('total',a,b)
