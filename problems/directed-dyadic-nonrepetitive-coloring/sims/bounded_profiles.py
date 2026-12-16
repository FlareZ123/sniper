from itertools import permutations

def base(a,b):
    w=(a,b)
    return (frozenset(((a,),w)),frozenset(((b,),w)),frozenset((w,)))

def permute(F,sigma):
    return tuple(frozenset(tuple(sigma[x] for x in w) for w in W) for W in F)

def compose(A,B,cap):
    P1,S1,T1=A; P2,S2,T2=B
    a=next(w[0] for w in P1); b=next(w[-1] for w in S2)
    if a==b: return None
    for x in S1:
        for y in P2:
            assert x[-1]==y[0]
            m=len(x)+len(y)-1
            if m%2 or m>2*cap: continue
            w=x+y[1:]; h=m//2
            if w[:h]==w[h:]: return None
    limit=2*cap-1
    P=set(P1); P.add((a,b)); S=set(S2); S.add((a,b)); T={(a,b)}
    for x in T1:
        for y in P2:
            if len(x)+len(y)-1<=limit: P.add(x+y[1:])
    for x in S1:
        for y in T2:
            if len(x)+len(y)-1<=limit: S.add(x+y[1:])
    for x in T1:
        for y in T2:
            if len(x)+len(y)-1<=limit: T.add(x+y[1:])
    return tuple(map(frozenset,(P,S,T)))

def check(L,R,p):
    F=base(0,1); d=0
    assert sorted(L)==sorted(R)==list(range(len(L)))
    assert L[:2]==(0,2) and R[:2]==(2,1)
    while True:
        d+=1
        G=compose(permute(F,L),permute(F,R),p)
        if G is None: return d,None
        if G==F: return d,F
        assert all(a<=b for a,b in zip(F,G))
        F=G

if __name__=="__main__":
    for q,p,L,R,depth,counts in [
        (5,2,(0,2,3,1,4),(2,1,4,3,0),6,(13,13,2)),
        (7,3,(0,2,3,4,1,5,6),(2,1,5,3,4,6,0),14,(393,393,9))
    ]:
        d,F=check(L,R,p)
        assert F is not None and d==depth and tuple(map(len,F))==counts
        print(q,p,d,counts,"PASS")