#!/usr/bin/env python3
"""Exact finite residue monoid certificates for the odd genuine-leaf theorem.
No external libraries. Every transition uses literal Minkowski addition in Z8^2.
The manuscript proves the unbounded reduction to these generators.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache


def mask(p):
    return sum(1 << (8*x+y) for x,y in set((x%8,y%8) for x,y in p))


def points(m):
    while m:
        bit=m & -m
        yield divmod(bit.bit_length()-1,8)
        m-=bit


@lru_cache(None)
def add(a,b):
    return mask((x+u,y+v) for x,y in points(a) for u,v in points(b))


def pair_add(a,b):
    return tuple(add(x,y) for x,y in zip(a,b))


def relation(a,b,k,d=0):
    return mask((2*i-a,2*j-b) for i in range(a-d+1)
                for j in range(b+1) if (i+j)%2==k)


def has(m,x,y):
    return bool(m & (1 << (8*(x%8)+y%8)))


def closure(initial,gens,step):
    seen=set(initial); q=deque(seen)
    while q:
        s=q.popleft()
        for g in gens:
            t=step(s,g)
            if t not in seen:
                seen.add(t);q.append(t)
    return seen

P=mask([(1,1),(-1,-1)])
N=mask([(1,-1),(-1,1)])
D=mask([(-1,-1)])
I=mask([(0,0)])
L=[I,mask([(2,0),(6,0)]),mask([(0,0),(4,0)])]
R=[I,mask([(0,2),(0,6)]),mask([(0,0),(0,4)])]


def leaf():
    direct={(P,P):'P',(N,N):'N',(D,P):'D0',(P,D):'D1'}
    groups=defaultdict(set)
    for b in (1,2):
        for a in range(1,14):
            if a+b<3:continue
            for k in (0,1):
                for d0 in range(a+1):
                    for d1 in range(a-d0+1):
                        g=(relation(a,b,k,d0),relation(a,b,k,d1))
                        groups[g].add((a,b,k,d0,d1))
    assert len(groups)==246 and not set(groups)&set(direct)
    gens=list(direct)+list(groups)
    base=(P,P)
    direct_states=closure([base],direct,pair_add)
    states=closure([pair_add(base,g) for g in groups],gens,pair_add)
    assert len(direct_states)==117 and len(states)==2673
    targets=[((1,1),(5,5)),((1,5),(5,1))]
    bad=[]
    for s in states:
        for l,loop in enumerate(L):
            A,B=(add(m,loop) for m in s)
            x,y=next(points(A))
            if not (x%2==y%2==1 and (x+y)%4==2):continue
            for same,(a,b) in enumerate(targets):
                if not (has(A,*a) or has(B,*b)):
                    bad.append((s,l,same))
    assert len(bad)==8
    counts=Counter()
    for target,l,same in bad:
        assert l==0
        # Commutativity: a generator appears in some word iff it can be
        # moved last, leaving a word with >=1 group or a direct-only word.
        gd={g for g in direct if any(pair_add(s,g)==target for s in states)}
        gg={g for g in groups if any(pair_add(s,g)==target for s in states)
                               or any(pair_add(s,g)==target for s in direct_states)}
        gp=set().union(*(groups[g] for g in gg))
        names={direct[g] for g in gd}
        allowed=gd|gg
        def tagged(s,g):
            m,c,n=s
            return pair_add(m,g),min(3,c+(g in groups)),min(4,n+(g in direct))
        reached=closure([(base,0,1)],allowed,tagged)
        tags={(c,n) for s,c,n in reached if s==target and c>0}
        assert tags
        if gp=={(2,1,0,1,1)}:
            assert names<={'P','D0','D1'} and all(c==3 for c,n in tags)
            counts['A']+=1
        elif gp in ({(3,1,0,1,2)},{(3,1,0,2,1)}):
            j=0 if (3,1,0,1,2) in gp else 1
            assert not same and names=={'D'+str(j)}
            assert all(c==2 and n>=3 for c,n in tags)
            counts['B']+=1
        else:
            assert len(names)==1 and names<={'D0','D1'} and tags=={(1,4)}
            assert all(b==1 and a>=3 and a%2==1 and (not same or a>=7)
                       for a,b,k,d0,d1 in gp)
            counts['C']+=1
    assert counts=={'A':2,'B':2,'C':4}
    print('LEAF',len(groups),len(states),len(bad),dict(counts))


def two_pin():
    direct={(P,1,1):'P',(N,1,1):'N'}
    groups=defaultdict(set)
    for a in range(11):
        for b in range(11):
            if a+b<3:continue
            for k in (0,1):
                groups[(relation(a,b,k),min(a,3),min(b,2))].add((a,b,k))
    assert len(groups)==38 and not set(groups)&set(direct)
    gens=list(direct)+list(groups)
    def step(s,g):
        m,a,b=s;n,c,d=g
        return add(m,n),min(3,a+c),min(2,b+d)
    zero=(I,0,0)
    states=closure([zero],gens,step)
    assert len(states)==94
    bad=[]
    for st in states:
        m,a,b=st
        if a<3 or b<2:continue
        for i,l in enumerate(L):
            for j,r in enumerate(R):
                A=add(add(m,l),r);x,y=next(points(A))
                if x%2!=1 or y%2!=0:continue
                for c in (0,2,4,6):
                    if (x+y)%4!=(1+c)%4:continue
                    for w in (1,5):
                        if not any(has(A,t+c,w-t) for t in (1,-1)):
                            bad.append((st,i,j,c,w))
    assert len(bad)==2
    for st,i,j,c,w in bad:
        assert i==j==0 and w==5 and c in (4,6)
        assert st[0]==add(P if c==4 else N,relation(2,1,1))
        possible={g for g in gens if any(step(s,g)==st for s in states)}
        assert {direct[g] for g in possible if g in direct}=={'P' if c==4 else 'N'}
        assert set().union(*(groups[g] for g in possible if g in groups))=={(2,1,1)}
        def tagged(s,g):
            st,x,y=s
            return step(st,g),min(2,x+(g in direct)),min(2,y+(g in groups))
        tagged_states=closure([(zero,0,0)],possible,tagged)
        assert {(x,y) for s,x,y in tagged_states if s==st}=={(1,1)}
    assert {x[3] for x in bad}=={4,6}
    E=add(N,relation(2,1,1))
    assert all(has(E,t+c,1-t) for t in (1,-1) for c in (2,6))
    # Three equally spaced odd residues meet either of the two consecutive
    # odd residues obtainable from the mandatory edge, with all extras safe.
    for u in (1,5):
        for m in (1,3,5,7):
            assert {(u-s)%8 for s in (-2,0,2)} & {(-m)%8,(2-m)%8}
    print('TWO-PIN',len(groups),len(states),len(bad),'all classified')
    return groups,states


if __name__=='__main__':
    leaf();two_pin()
