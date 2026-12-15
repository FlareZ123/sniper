#!/usr/bin/env python3
"""Independent exact n26 archive gate + small literal signature oracle.
No author rankcode, row engine, or trace gate imported. Full billion-state
replay is a separate native certificate; this is not that replay.
"""
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import permutations
from math import comb, perm
from pathlib import Path
import argparse
import bisect
import random

Q, CAP, BS = 13107, 429473792, 10
GRID = [a << (BS+e) for e in range(5) for a in range(Q, 2*Q)]


def class_count(b, k, o):
    o = min(b, o)
    def ff(n, r):
        return perm(n, r) if 0 <= r <= n else 0
    return sum(comb(k,j)*ff(o,j)*ff(b-o,k-j)*ff(b-k,o-j)
               for j in range(k+1))


def census(t,L,K,O):
    full=total=0
    for b in range(min(t,L)+1):
        a=comb(L,b)*class_count(b,min(K,b),O)
        full += a*comb(t,b)
        total += a*sum(comb(p,b) for p in range(b,t+1))
    return full,total


def signature(q,L,K,O):
    # The exact data, not a representative permutation or a rank code.
    visible=tuple(x for x in q if x<L)
    spatial=tuple(sorted(visible))
    return (len(q),tuple(x<L for x in q),spatial,
            tuple(visible.index(x) for x in spatial[:K]),visible[:O])


def literal_successor(q,a,t):
    for x in range(a,-1,-1):
        if x not in q:
            return (q if len(q)<t else q[1:])+(x,)
    return None


def independent_oracle(n,t,L,K,O,sign):
    assert n-L>t
    groups=defaultdict(list)
    for p in range(t+1):
        for q in permutations(range(n),p):
            groups[signature(q,L,K,O)].append(q)
    full,total=census(t,L,K,O)
    assert len(groups)==total
    assert sum(key[0]==t for key in groups)==full
    rng=random.Random((n<<24)+(t<<20)+(L<<12)+(K<<8)+(O<<4)+sign)
    score={k:(sign*rng.randint(1,1000) if sign else rng.randint(-1000,1000))
           for k in groups}
    want={}
    checked=0
    for key,qs in groups.items():
        vals=[]
        for q in qs:
            v=0
            for a in range(n):
                nxt=literal_successor(q,a,t)
                if nxt is not None:
                    v+=score[signature(nxt,L,K,O)]
            vals.append(v)
            checked+=1
        want[key]=min(vals)
    got={}
    def put(key,val):
        got[key]=min(got.get(key,val),val)
    def new(q,x):
        return signature(q+(x,),L,K,O)
    def old(q,x):
        return signature((x,)+q,L,K,O)
    for key,qs in groups.items():
        p=key[0]
        if p==t: continue
        visible=set(key[2]); holes=[x for x in range(L) if x not in visible]
        h=p-len(visible); G=n-L
        # All anonymous completions have the same projected successor for each
        # visible hole, and the same hidden-append class for every hidden hole.
        newvis=[]
        for y in holes:
            targets={new(q,y) for q in qs}
            assert len(targets)==1
            newvis.append(next(iter(targets)))
        hidden_targets={new(q,x) for q in qs for x in range(L,n) if x not in q}
        assert len(hidden_targets)==1
        f=score[next(iter(hidden_targets))]
        w=[score[x] for x in newvis]
        g=[b-a for a,b in zip(holes,holes[1:]+[L])]
        z=G*f+sum(a*b for a,b in zip(g,w))
        slope=(w[-1] if w else 0)-f
        put(key,z+h*min(0,slope))
        if p==t-1:
            hidden_preds={old(q,x) for q in qs for x in range(L,n) if x not in q}
            assert len(hidden_preds)==1
            put(next(iter(hidden_preds)),z+(h+1)*min(0,slope))
            for j,y in enumerate(holes):
                preds={old(q,y) for q in qs}
                assert len(preds)==1
                d=(w[j-1] if j else 0)-w[j]
                put(next(iter(preds)),z+g[j]*d+h*min(0,slope+(d if j==len(holes)-1 else 0)))
    assert got==want,(n,t,L,K,O,sign)
    if sign:
        full_keys=[key for key in groups if key[0]==t]
        ext=min if sign>0 else max
        assert ext(Fraction(got[key],score[key]) for key in full_keys)==ext(Fraction(want[key],score[key]) for key in full_keys)
    return checked,total


def grid_test():
    assert len(GRID)==65535 and GRID[-1]==CAP and len(set(GRID))==len(GRID)
    count=0
    for mag in GRID:
        for m in (mag-1,mag,mag+1):
            if not GRID[0]<=m<=CAP: continue
            for sign in (-1,1):
                e=0
                while e<4 and m>=Q<<(BS+e+1): e+=1
                step=1<<(BS+e)
                a=(m+(step-1 if sign<0 else 0))//step
                code=e*Q+a-Q
                stored=code-32768 if sign>0 else 32766-code
                assert -32768<=stored<=32766
                c=stored+32768 if sign>0 else 32766-stored
                got=sign*((Q+c%Q)<<(BS+c//Q))
                want=GRID[bisect.bisect_right(GRID,m)-1] if sign>0 else -GRID[bisect.bisect_left(GRID,m)]
                assert got==want<=sign*m
                count+=1
    for d in range(1,27):
        # For all 0<=z<=2CAP*d, reciprocal error <1/d.
        assert 2*CAP*d*d < 1<<64
        magic=((1<<64)+d-1)//d
        for k in (0,1,CAP-1,CAP,2*CAP-1):
            for rem in range(d):
                z=k*d+rem
                if z<=2*CAP*d:
                    got=z if d==1 else z*magic>>64
                    assert got==z//d
    return count


TRACE_INFO=[(10,12,1,617239381,837716891,'4f492f3f07c769efef6cd74ab97ef089b1902c9e2a6993b747b4ca120765e1a6'),
            (11,11,-1,730699042,1072422908,'81fa87272961db74bf8ba8c5451bc323abb43071054922ccb38cf7ebaf78550e')]


def parse_trace(path,params):
    t,L,sign,full,total,pin=params
    raw=Path(path).read_bytes()
    assert sha256(raw).hexdigest()==pin
    lines=raw.decode().splitlines()
    meta={k:int(v) for k,v in (x.split('=') for x in lines[0].split())}
    assert all(meta[k]==v for k,v in dict(n=26,t=t,L=L,K=4,old=2,count=1,sign=sign,cap=CAP,full=full,total=total).items())
    assert meta.get('B',0)==meta.get('QLOW',0)==0
    assert census(t,L,4,2)==(full,total)
    rows=[tuple(map(int,l.split())) for l in lines[1:] if l and not l.startswith('#')]
    assert len(rows)==57
    scale=1; scores=[]; rates=[]; last=None
    for j,(h,d,mn,mx,e,a,b) in enumerate(rows):
        assert h==j and -CAP<=mn<=e<=mx<=CAP and sign*mn>0 and sign*mx>0 and a>=0 and b>0
        assert all(abs(v) in grid_set for v in (mn,mx,e))
        if j==0:
            assert (d,mn,mx,e,a,b)==(0,sign*CAP,sign*CAP,sign*CAP,0,1)
        else:
            assert d==max(1,-(-26*max(map(abs,last))//CAP))
            assert (a>0)==(j>=16 and (j-1)%5==0)
            scale*=d
        scores.append(scale*sign*e)
        rates.append(Fraction(a,b))
        last=(mn,mx)
    return scores,rates


grid_set=set(GRID)

def archive_gate(folder):
    lo,r=parse_trace(folder/'n26-shifted-agent124-t10.tsv',TRACE_INFO[0])
    hi,s=parse_trace(folder/'n26-shifted-agent124-t11.tsv',TRACE_INFO[1])
    r,s=r[46],s[46]
    assert (r,s)==(Fraction(231331,9135),Fraction(230697,9112)) and r>s>0
    finite=min((Fraction(lo[m],hi[m]),m) for m in range(24,56))
    anchor=lo[55]*r/hi[56]
    assert finite==(Fraction(25455,24577),24) and anchor==Fraction(1270469852,1205946875)>1
    print('PASS archive hashes, exact census, 32 finite comparisons, permanent anchor:',finite,anchor,r,s)


def main():
    p=argparse.ArgumentParser();p.add_argument('--archives',type=Path);args=p.parse_args()
    configs=[(5,1,2,0,0),(6,2,3,1,0),(7,2,4,0,2),(8,3,4,1,1),(8,3,4,2,2),(9,4,4,1,2),(9,4,4,3,0),(10,4,5,2,4),(11,4,6,4,2)]
    queues=classes=0
    for config in configs:
        for sign in (-1,0,1):
            q,c=independent_oracle(*config,sign);queues+=q;classes+=c
    print(f'PASS independent exact signatures: {len(configs)*3} instances, {queues} literal queues, {classes} class rows')
    print(f'PASS grid adjacent magnitudes: {grid_test()} signed values and reciprocal boundary checks')
    if args.archives is not None: archive_gate(args.archives)

if __name__=='__main__': main()
