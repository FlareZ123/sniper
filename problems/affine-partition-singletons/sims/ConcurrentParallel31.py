#!/usr/bin/env python3
"""Dirty-crossing classification for r12 nine-parallel-class obstruction (F17)."""
from LargeParallel31 import P, evaluate, root_poly, local_profiles, high, crossing_options, canonical_special
from itertools import combinations, combinations_with_replacement, product
from collections import Counter


def signed_rows(B,d,neg_counts):
    profiles,N,p2=local_profiles(B,d)
    S=tuple(s for s in range(P) if s not in B)
    V=[tuple(pow(a,j,P) for j in range(1,d+2)) for a in range(P)]
    # Exact power-sum dictionary for every positive multiset, repetitions allowed.
    positive={}
    negative={}
    for m in set(neg_counts):
        def key(ab):return tuple(sum(V[a][j] for a in ab)%P for j in range(d+1))
        positive[m]={key(ab):ab for ab in combinations_with_replacement(range(P),m+1)}
        assert len(positive[m])==len(list(combinations_with_replacement(range(P),m+1)))
        negative[m]=[(hs,key(hs)) for hs in combinations_with_replacement(range(P),m)]
    weights=[]
    for t in B:
        Q=root_poly(tuple(s for s in B if s!=t)); inv=pow(evaluate(Q,t),-1,P)
        weights.append([(-inv*evaluate(Q,s))%P for s in S])
    result=[]; visits=passed=0
    for z in profiles:
        Z=[evaluate(z,s) for s in S]
        opts=[]
        for L,m in zip(weights,neg_counts):
            E=tuple(sum(v*V[a][j] for v,a in zip(L,Z))%P for j in range(d+1))
            poss=[]
            for hs,mom in negative[m]:
                k=tuple((a+b)%P for a,b in zip(mom,E))
                if k in positive[m]:poss.append((hs,positive[m][k]))
            opts.append(poss)
        for choice in product(*opts):
            visits+=1
            pts=[(s,a,1) for s,a in zip(S,Z)]
            for s,(hs,ab) in zip(B,choice):
                pts += [(s,a,1) for a in ab]+[(s,a,-1) for a in hs]
            if any(sum(c*pow(a,j,P)*pow(s,k,P) for s,a,c in pts)%P
                   for j in range(8) for k in range(8-j)):
                continue
            passed+=1
            if all(not(Counter(hs)-Counter(ab)) for hs,ab in choice):continue
            result.append((z,choice,pts))
    print('B,d',B,d,'tested',N,'profiles',len(profiles),'extensions',visits,
          'full moments',passed,'non-singleton',len(result),flush=True)
    return result


def main():
    assert not signed_rows((0,1),5,(2,1))
    rr=signed_rows((0,),6,(3,))
    assert len(rr)==17
    assert Counter(len(z)-1 for z,t,pts in rr)=={8:1,9:16}
    for z,choice,pts in rr:
        (hs,ab),=choice
        assert len(set(hs))==3 and all(h not in ab for h in hs)
        assert high(pts)==((0,)*7 if len(z)==9 else (1,0,1,0,1,0,1))
        assert tuple(z[:8])==(0,)*8
        assert z[-1]==1 and (len(z)==9 or z[8]!=0)
        print('triple profile',z,'negative',hs,'positive',ab,'high',high(pts),flush=True)
    # Canonical symmetric NNN row from LargeParallel31, now used in the
    # concurrent AP chart s=x*u, z=x*v. Signed degree-ten moment nonzero.
    z=(0,0,15,3,2,0,7,6,8,1)
    mu=canonical_special(z,crossing_options((0,1,2),4,z))
    assert sum(c*pow(u,9,P)*v for u,v,c in mu)%P==13
    classes=[tuple(x for x in range(1,P) if pow(x,8,P)==s) for s in (1,16)]
    counts=[];survivors=[]
    for n in range(5,10):
        hits=[A for A in combinations(range(1,P),n)
              if all(sum(pow(x,j,P) for x in A)%P==0 for j in range(10,16))]
        counts.append(len(hits));survivors+=hits
    assert counts==[0,0,0,2,0] and set(survivors)==set(classes)
    # After global homothety N is the square class. All nonzero heights
    # in the reconstructed f are nonsquares, so plane z=1 is empty.
    squares=set(classes[0]); nonzero={v for u,v,c in mu if c==1 and v}
    assert nonzero==set(classes[1])
    assert all((x*v)%P not in squares for x in squares for v in nonzero)
    assert all((y:=(-9*s-8*pow(s,9,P))%P)==0 or y not in squares for s in range(P))
    print('degree-ten sum 13; NNN size counts',counts,'plane z=1 empty; PASS')

if __name__=='__main__':main()
