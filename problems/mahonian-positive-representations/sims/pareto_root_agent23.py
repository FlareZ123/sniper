"""Finite algebraic proof of Pareto rigidity for all fixed spans L>=3.

No numerical optimizer, linear algebra package, or conjectural extrapolation.
"""
from itertools import permutations
from collections import defaultdict
from root_order_agent23 import lr,total
from joint_root_agent23 import rank_types


def rank(xs):
    z={x:i for i,x in enumerate(sorted(set(xs)))}
    return tuple(z[x] for x in xs)


def p(s,t,x,u,v):
    return None if x==s else ('p',rank((s,t,x,u,v)))


def q(s,t,a,b,x):
    return None if x==t else ('q',rank((s,t,a,b,x)))


def wedge(a,b,u,v,s,t):
    d=defaultdict(int)
    for key,c in ((p(s,t,a,u,v),1),(p(s,t,b,u,v),-1),
                  (q(s,t,a,b,v),1),(q(s,t,a,b,u),-1)):
        if key is not None:d[key]+=c
    return {key:c for key,c in d.items() if c}


def prove(L):
    T=list(rank_types())
    keys={key for x in T for key in wedge(*x)}
    assert len(T)==984 and len(keys)==288
    # Mixed-gauge freedom: choose H(x,u)=-p(x;u,t) to remove these.
    known={p(s,t,b,u,t) for s,t,b,u in permutations(range(4))}
    assert len(known)==24 and None not in known and known<=keys
    Z={}; counts=[]
    for n in range(L+1,L+4):
        c=0
        for w in permutations(range(n)):
            if total(w,L,lr):continue
            c+=1
            for i in range(n-L):
                for j in range(i+L,n):
                    x=rank((w[i],w[i+1],w[j-1],w[j],w[0],w[-1]))
                    assert lr(*x)==0
                    Z.setdefault(x,(w,i,j))
        counts.append(c)
    assert set(Z)<=set(T)
    # Each homogeneous wedge equation has a single remaining unknown.
    steps=[]
    while True:
        old=len(known)
        for x,witness in Z.items():
            eq=wedge(*x)
            unknown=set(eq)-known
            if len(unknown)==1:
                z=next(iter(unknown)); assert eq[z]!=0
                steps.append((z,x,witness));known.add(z)
        if len(known)==old:break
    assert known==keys and len(steps)==264
    if L==5:
        for _,_,(w,i,j) in steps:
            n=len(w);d=n-L
            assert i+1<=d and j-1>=L-1 and d<L-1
            # Explicitly test insertion; general proof uses the inequalities.
            for extra in (1,2,7):
                w2=w[:d+1]+tuple(range(n,n+extra))+w[d+1:]
                assert total(w2,L+extra,lr)==0
                assert rank((w2[i],w2[i+1],w2[j+extra-1],w2[j+extra],w2[0],w2[-1]))==rank((w[i],w[i+1],w[j-1],w[j],w[0],w[-1]))
    print('span',L,'zero-word counts',counts,'zero equations',len(Z),'forced variables',len(steps),'after mixed gauge normalization')


if __name__=='__main__':
    for L in (3,4,5):prove(L)
