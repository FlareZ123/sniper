#!/usr/bin/env python3
"""Finite diagnostics for the analytic four-reveal block theorem."""
from itertools import product, combinations
from random import Random

def spread(b,l):
    return (b | b<<1 | b>>1) & ((1<<l)-1)

def bits(x):
    while x:
        y=x & -x; yield y.bit_length()-1; x-=y

def activation(l,r):
    """For a proper mask on a full-size block, preserve a fresh neighbor.
    Interior boundary preferred. Full length-5 masks use their center."""
    full=(1<<l)-1
    if r==full: return (l-1)//2
    choices=list(bits(r))
    boundary=[x for x in choices if (((1<<x)<<1 | (1<<x)>>1) & full & ~r)]
    assert boundary
    return min(boundary,key=lambda x:(max(x,l-1-x),x))

def terminal_local():
    # Independently enumerate every literal terminal geometry and every
    # possible menu of at least min(4,W) vertices. Only one class fails,
    # precisely the three length-5 endpoint blocks described in the proof.
    configs=[(0,0)]+[(l,x) for l in range(1,6) for x in range(l)]
    menus=bad=0
    for a,b,c in product(configs,repeat=3):
        g=[a,b,c]; w=[]; target=[]
        for i,((l,x),age) in enumerate(zip(g,(3,2,1))):
            w.extend((i,y) for y in range(l) if abs(y-x)>age)
            target.extend((i,y) for y in range(l) if abs(y-x)>age+1)
        for size in range(min(4,len(w)),len(w)+1):
            for s in combinations(w,size):
                menus+=1
                if len(target)<=1: continue
                if any(sum(i==j and abs(y-z)<=1 for j,z in target)>=len(target)-1 for i,y in s):continue
                bad+=1
                assert all(l==5 and x in (0,4) for l,x in g)
                assert set(s)==set(w)-{(2,y) for i,y in target if i==2}
                assert len(target)==3 and len(w)==6
    assert bad==8
    return menus,bad

def game(n,seed,policy):
    rng=Random(seed);lens=[5]*(n//5)+([n%5] if n%5 else [])
    m=len(lens);full=[(1<<l)-1 for l in lens]; B=[0]*m;R=[0]*m;act=set()
    initial=[]
    for t in range(1,m+3):
        B=[spread(b,l) for b,l in zip(B,lens)]
        if B==full: return t
        u=[(i,x) for i in range(m) for x in bits(full[i]&~(B[i]|R[i]))]
        if policy==0:rng.shuffle(u)
        elif policy==1:u.sort(key=lambda ix:(ix[0] not in act, rng.random()))
        elif policy==2:u.sort(key=lambda ix:(ix[0] in act, -(R[ix[0]].bit_count()), rng.random()))
        elif policy==3:u.sort(key=lambda ix:(min(ix[1],lens[ix[0]]-1-ix[1]),rng.random()))
        else:u.sort(key=lambda ix:(-min(ix[1],lens[ix[0]]-1-ix[1]),rng.random()))
        for i,x in u[:4]:R[i]|=1<<x
        menu=[(i,x) for i in range(m) for x in bits(R[i]&~B[i])]
        assert menu
        if len(act)<m:
            cand=[i for i in range(m) if i not in act and R[i]]
            assert cand, ('STALL',n,seed,t,B,R,initial)
            cheap=[i for i in cand if lens[i]<5 or R[i]!=full[i]]
            i=rng.choice(cheap or cand);x=activation(lens[i],R[i]);act.add(i)
            initial.append((i,x,R[i]))
        elif t==m+1:
            # Choose the legal source minimizing what survives next spread.
            def score(ix):
                i,x=ix;return (sum((full[j]&~spread(B[j]|((1<<x) if i==j else 0),lens[j])).bit_count() for j in range(m)),i,x)
            i,x=min(menu,key=score)
            assert score((i,x))[0]<=1, ('TERMINAL',n,seed,t,B,R,initial)
        else:
            i,x=menu[0]
        B[i]|=1<<x
        if B==full:return t
    raise AssertionError(('UNFINISHED',n,seed,B,R))

def main():
    checked=0
    for l in range(1,6):
        full=(1<<l)-1
        for r in range(1,full+1):
            x=activation(l,r);assert r>>x&1
            if r!=full: assert (((1<<x)<<1 | (1<<x)>>1)&full&~r)
            if l==5 and x in (0,4): assert not (r & 0b01110)
            checked+=1
    menus,bad=terminal_local()
    rng=Random(1701);games=10000
    for seed in range(games):
        n=1+rng.randrange(250);game(n,seed,seed%5)
    print(f'PASS {checked} block reveal masks, {menus} literal terminal menus, {bad} exact structural exceptions, {games} legal games')

if __name__=='__main__':main()
