#!/usr/bin/env python3
"""Exact diagnostics for exceptional-axis mirror-packet construction.

No numerical optimization: integer inventory, paired rank streams, and short-axis
profiles are checked directly. See exceptional-axis-mirror-packets-agent10.md.
"""
from random import Random


def pairs_extreme(xs, A):
    xs = sorted(xs)
    out = []
    for i in range(len(xs)//2):
        x,y = xs[i],xs[-1-i]
        assert x+y >= A
        out.append((x,y))
    return out


def packets(L,H,A,K):
    S=L+H; U=S-A; J=H-A+1
    assert 1 <= L <= U and 2*S < 3*A and A<=H
    assert 0<=K<=J
    selected=list(range(U-K+1,U+1))
    P={A-r for r in selected}
    C=set(range(U+1,A))
    assert P<=C
    triples=[((S-r,), (r,A-r)) for r in selected]
    C-=P
    X=sorted(x for x in C if 2*x<S and S-x in P)
    C-=set(X)
    rescue=[]
    if X:
        if 4*A<=3*S:
            rescue=pairs_extreme(X,A)
        else:
            xmax=X[-1]
            cut=[x for x in X if x+xmax<A]
            for x in cut:
                y=A-x
                assert y in C and 2*y<S
                C.remove(y); rescue.append((x,y))
            rescue+=pairs_extreme([x for x in X if x+xmax>=A],A)
    highs=list(range(A+K,H+1))
    assert len(highs)>=len(rescue)
    rescue_stream=[((h,),tuple(sorted(g))) for h,g in zip(highs,rescue)]
    highs=highs[len(rescue):]
    lows=sorted(x for x in C if 2*x<S)
    runs=[]
    for x in lows:
        if not runs or runs[-1][-1]+1!=x: runs.append([])
        runs[-1].append(x)
    mirror_streams=[]
    for run in runs:
        stream=[]
        for x in run:
            assert S-x in C
            C.remove(x); C.remove(S-x)
        for i in range(0,len(run)-1,2):
            x,y=run[i:i+2]
            stream.append(((x,S-x),(y,S-y)))
        if stream: mirror_streams.append(stream)
    assert all(2*x>=S for x in C)
    hs=sorted(C)
    high_groups=[(x,) for x in highs]+[tuple(hs[i:i+2]) for i in range(0,len(hs)-1,2)]
    assert all(sum(g)>=A for g in high_groups)
    high_stream=[tuple(high_groups[i:i+2]) for i in range(0,len(high_groups)-1,2)]
    streams=[('triple',triples),('rescue',rescue_stream)]+[('mirror',s) for s in mirror_streams]+[('high',high_stream)]
    streams=[(kind,s) for kind,s in streams if s]
    radii=[r for _,stream in streams for block in stream for g in block for r in g]
    assert len(radii)==len(set(radii)) and all(L<=r<=H for r in radii)
    assert all(sum(g)>=A for _,s in streams for block in s for g in block)
    groups=2*sum(len(s) for _,s in streams)
    ideal=J+(2*A-S-1+K)/2
    assert 0<=ideal-groups<=12,(L,H,A,K,ideal,groups)
    return streams,groups


def profile(kind,g,parity,z,m):
    if kind!='mirror': return min(g)
    r,R=g
    if parity==0: return R if z<2*R+1 else r
    return R if z>=m-(2*R+1) else r


def check_streams(L,H,A,K,stream_checks=True):
    S=L+H
    streams,g=packets(L,H,A,K)
    nchecks=0
    if stream_checks:
        for kind,s in streams:
            for i,bi in enumerate(s):
                for j in range(max(0,i-2),min(len(s),i+3)):
                    bj=s[j]
                    R=bi[0][-1]; Q=bj[1][-1]; m=2*A
                    zs={0,m-1,2*R,2*R+1,m-2*Q-2,m-2*Q-1}
                    for z in zs:
                        if 0<=z<m:
                            r=profile(kind,bi[0],0,z,m)
                            q=profile(kind,bj[1],1,z,m)
                            assert r+q>=S-2*abs(i-j)-1,(kind,L,H,A,K,i,j,z,r,q)
                            nchecks+=1
    return g,nchecks


def admissible_K(L,H,A):
    S=L+H; J=H-A+1
    if 4*A<=3*S:
        cap=min(J,(2*J+3*S-4*A)//3)
    else:
        cap=min(2*J//3,(2*J+max(0,4*S-5*A))//4,(5*S-6*A)//2)
    return max(0,cap-3)


def main():
    cases=checks=groups=0
    for H in range(2,91):
        for L in range(1,H+1):
            S=L+H
            for A in range((2*S)//3+1,min(H,(5*S-1)//6)+1):
                K=admissible_K(L,H,A)
                g,c=check_streams(L,H,A,K)
                cases+=1; groups+=g; checks+=c
    rng=Random(20261201)
    for _ in range(2000):
        H=rng.randrange(100,3000); L=rng.randrange(1,H//2+1); S=L+H
        lo=2*S//3+1; hi=min(H,(5*S-1)//6)
        if lo>hi: continue
        A=rng.randint(lo,hi); K=admissible_K(L,H,A)
        g,c=check_streams(L,H,A,K,False)
        cases+=1; groups+=g; checks+=c
    print(f'{cases} inventories; {groups} disjoint groups; {checks} exact near-rank profile checks')


if __name__=='__main__': main()
