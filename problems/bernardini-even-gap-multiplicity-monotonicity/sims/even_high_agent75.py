"""Independent literal verification of two unbounded fixed-half injections."""
from collections import defaultdict
import argparse

def subsets(xs):
    xs=tuple(xs)
    for mask in range(1<<len(xs)):
        yield frozenset(x for i,x in enumerate(xs) if mask>>i&1)

def stable(G,J):
    return J <= G and all(x-y in G or y in J for x in J for y in range(x))

def admissible(G,J,t):
    if not stable(G,J) or t<0:return False
    for h in G:
        d=h-2*t-1
        if d>=0 and any(x not in J and d-x not in J for x in range(d//2+1)):
            return False
    return True

def permute_odd(m,H,J,t):
    omitted=J&H
    R=max((h-m for h in omitted),default=0)
    odds=[x for x in range(1,m,2) if x>R]
    occupied=set(odds)-J
    shifted={odds[(i-1)%len(odds)] for i,x in enumerate(odds) if x in occupied}
    return frozenset((J-set(odds))|(set(odds)-shifted)),t+1

def pair_data(m,d,one_forbidden):
    universe=set(range(2 if one_forbidden else 1,m))
    forced={d,d//2}&universe
    pairs=[(i,d-i) for i in sorted(universe) if i<d-i and d-i in universe]
    free=sorted(universe-forced-{x for p in pairs for x in p})
    return universe,forced,pairs,free

def relax_pairs(m,d,one_forbidden,A):
    U,F,P,V=pair_data(m,d,one_forbidden)
    U2,F2,P2,V2=pair_data(m,d-2,one_forbidden)
    assert U==U2 and len(F)>=len(F2) and len(P)>=len(P2)
    image={}
    image.update(zip(sorted(F)[:len(F2)],sorted(F2)))
    for p,q in zip(P,P2):image.update(zip(p,q))
    image.update(zip(sorted(U-set(image)),sorted(U2-set(image.values()))))
    return {image[x] for x in A}

def exceptional(m,J,t):
    F,G=m+1,2*m+1;A=set(range(1,m))-J
    e=(F in J,G in J)
    if t>=m+1:return J,t+1
    assert t<m
    if t==m-1:
        if e==(False,False):return frozenset(J-{1}),t+2
        if e==(True,False):return frozenset(J-{F}),t+2
        assert e==(True,True)
        return frozenset(J-{G}),t+2
    if m%2 and t==m//2:
        assert e[0]
        if e[1] or m==3:return J,t+1
        _,_,P,_=pair_data(m,m+1,True)
        _,_,P2,V2=pair_data(m,m-1,True)
        assert len(P)==len(P2)+1 and len(V2)==1
        a,b=P[-1];mp={x:y for p,q in zip(P,P2) for x,y in zip(p,q)}
        A2={mp[x] for x in A if x in mp}
        if a in A:A2.add(V2[0])
        J2=set(range(1,m))-A2
        if b not in A:J2.add(F)
        return frozenset(J2),t+1
    if e[1]:return J,t+1
    d=2*(m-t)
    if e[0] and d==4:return J,t+1
    A2=relax_pairs(m,d,e[0],A)
    J2=set(range(1,m))-A2
    if e[0]:J2.add(F)
    return frozenset(J2),t+1

def check(G,fn):
    by_q=defaultdict(set);count=0
    for J in subsets(G):
        if not stable(G,J):continue
        for t in range(max(G)//2+3):
            if not admissible(G,J,t):continue
            J2,t2=fn(J,t)
            q=t+len(J)
            assert t2+len(J2)==q+1,(G,J,t,J2,t2)
            assert admissible(G,J2,t2),(G,J,t,J2,t2)
            assert (J2,t2) not in by_q[q],(G,J,t,J2,t2)
            by_q[q].add((J2,t2));count+=1
    return count

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=10);a=p.parse_args()
    ne=ce=nx=cx=0
    for m in range(2,a.max_m+1):
        for H in subsets(range(m+2-(m%2),2*m,2)):
            G=frozenset(range(1,m))|H
            ce+=check(G,lambda J,t:permute_odd(m,H,J,t));ne+=1
        G=frozenset(range(1,m))|{m+1,2*m+1}
        cx+=check(G,lambda J,t:exceptional(m,J,t));nx+=1
    print('PASS even-high semigroups',ne,'literal admissible states',ce,
          'exceptional semigroups',nx,'literal admissible states',cx,flush=True)

if __name__=='__main__':main()
