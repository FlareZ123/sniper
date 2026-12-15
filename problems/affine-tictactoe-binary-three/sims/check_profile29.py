#!/usr/bin/env python3
"""Exact independent verifier for the W,n1,n2 greedy defense certificate.
Generator chooses representations, but this checker trusts only literal states,
flat incidence, every allowed move, and explicit affine bijections.
"""
import argparse
from itertools import combinations
from collections import Counter
from pathlib import Path
import hashlib

MASK = (1 << 32) - 1

def require(condition, message):
    if not condition:
        raise ValueError(message)

def flat_family():
    # Independent of the generator's codimension-two linear-form enumeration.
    directions = set()
    for a,b,c in combinations(range(1,32),3):
        if c != a^b:
            directions.add(tuple(sorted((0,a,b,c,a^b,a^c,b^c,a^b^c))))
    require(len(directions)==155, 'direction census')
    flats = set()
    for direction in directions:
        for origin in range(32):
            flats.add(sum(1 << (origin^x) for x in direction))
    require(len(flats)==620 and all(f.bit_count()==8 for f in flats), 'flat census')
    return sorted(flats)

FLATS=flat_family()

def points(mask):
    while mask:
        low=mask&-mask
        yield low.bit_length()-1
        mask-=low

def scores(a,b,viable=True):
    free=MASK^(a|b)
    prof=[[0,0,0] for _ in range(32)]
    phi=0
    for f in FLATS:
        if f&b: continue
        remaining=f&free
        n=remaining.bit_count()
        require(n>0, 'Maker has already won')
        if viable and n>16-a.bit_count(): continue
        w=1<<(8-n)
        phi+=w
        for x in points(remaining):
            prof[x][0]+=w
            prof[x][1]+=n==1
            prof[x][2]+=n==2
    return phi,[tuple(p) for p in prof]

def perm(code):
    require(0<=code<1<<30,'map out of range')
    p=[code&31]
    for j in range(5):
        d=code>>(5*(j+1))&31
        p.extend(x^d for x in p[:])
    require(len(set(p))==32,'singular map')
    return p

def inverse_image(mask,p):
    return sum(1<<j for j,x in enumerate(p) if mask>>x&1)

def verify(path):
    required={0};seen=set();count=Counter();edges=ties=0;deepest=0
    with open(path,encoding='ascii') as fh:
        require(fh.readline().strip()=='affine-truncated-profile-v1','header')
        for row,line in enumerate(fh,2):
            try:
                words=line.split();require(len(words)>=2 and len(words)%2==0,'row shape')
                k=int(words[0],16);tag=words[1];require(0<=k<1<<64,'bad key')
                require(k in required and k not in seen,'unreachable or duplicate state')
                seen.add(k);a=k&MASK;b=k>>32;free=MASK^(a|b)
                require(not a&b,'overlap')
                na,nb=a.bit_count(),b.bit_count();maker=na==nb
                require(na<=16 and nb<=16 and (maker or na==nb+1),'invalid turn')
                phi,prof=scores(a,b);count[tag]+=1;deepest=max(deepest,na+nb)
                actual={int(words[i],16):int(words[i+1],16) for i in range(2,len(words),2)}
                require(len(actual)==(len(words)-2)//2,'repeated move')
                if tag=='T':
                    require(phi==0 and not actual,'invalid no-viable terminal');continue
                if tag=='P':
                    require(not maker and phi<256 and not actual,'invalid potential terminal');continue
                require(tag in ('M','G') and (tag=='M')==maker and free,'bad nonterminal')
                choices=set(points(free))
                if not maker:
                    best=max(prof[x] for x in choices)
                    choices={x for x in choices if prof[x]==best}
                    ties+=len(choices)>1
                require(set(actual)==choices,'omitted, extra, or illegal move')
                for x,code in actual.items():
                    aa=a|(1<<x) if maker else a;bb=b if maker else b|(1<<x)
                    p=perm(code);ca=inverse_image(aa,p);cb=inverse_image(bb,p)
                    require(ca.bit_count()+cb.bit_count()==na+nb+1,'nonincreasing occupancy')
                    required.add(ca|(cb<<32));edges+=1
            except (ValueError,IndexError) as e:
                raise ValueError(f'line {row}: {e}') from e
    require(seen==required,'missing reachable child')
    print(f'PASS nodes={len(seen)} edges={edges} T={count["T"]} P={count["P"]} M={count["M"]} G={count["G"]} ties={ties} deepest={deepest}')
    return len(seen),edges,count,ties

# Explicit literal plays, coordinates in the original board, not canonical keys.
# Full and viable-W,n1 use the same legal play; viable-W has an earlier failure.
PLAY_A=[0,1,2,4,6,7,3,5,8,16,15,23,21,20,19,29,31,26,18,17,24,30,12,22,25,10,9]
PLAY_B=[0,1,2,4,6,7,3,5,8,16,23,28,15,27,26,30,25,13,12,19,17,18,14,21,31]

def check_loss(play,viable,prefix,winning):
    a=b=0
    for i,x in enumerate(play):
        require(0<=x<32 and not (a|b)>>x&1,'illegal transcript')
        require(not any(f&a==f for f in FLATS),'premature transcript win')
        if i%2:
            _,prof=scores(a,b,viable)
            best=max(prof[y][:prefix] for y in points(MASK^(a|b)))
            require(prof[x][:prefix]==best,'nonmaximizing transcript reply')
            b|=1<<x
        else:a|=1<<x
    require(winning in FLATS and winning&a==winning,'no final winning flat')
    print(f'COUNTEREXAMPLE PASS viable={viable} profile_length={prefix} maker_moves={(len(play)+1)//2} winning_flat={list(points(winning))}')

def negatives():
    fa=sum(1<<x for x in (2,3,8,9,18,19,24,25))
    fb=sum(1<<x for x in (0,6,8,14,17,23,25,31))
    check_loss(PLAY_A,False,1,fa)
    check_loss(PLAY_B,True,1,fb)
    check_loss(PLAY_A,True,2,fa)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path);args=ap.parse_args()
    verify(args.certificate);negatives()
    print('SHA256',hashlib.sha256(args.certificate.read_bytes()).hexdigest())
