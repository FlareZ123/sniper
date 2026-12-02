#!/usr/bin/env python3
"""Exact dual checks and Gray-code covers for deficit two/three.
No optimization solver; every checked right-list load is rational.
The proofs in the companion manuscript hold for unbounded s.
"""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb
import sys


def line_count(r,d):
    q=r+1
    return q**(d-1)-r**d//q


def gray_edges(d):
    path=[i^(i>>1) for i in range(1,1<<d)]
    top=(1<<d)-1
    v=top if d%2==0 else top^1
    k=path.index(v)
    assert k%2==1 and 0<k<len(path)-1
    E=[(path[k-1],path[k]),(path[k],path[k+1])]
    E+=list(zip(path[:k-1:2],path[1:k-1:2]))
    E+=list(zip(path[k+2::2],path[k+3::2]))
    C=Counter(x for e in E for x in e)
    assert set(C)==set(path) and C[v]==2 and all(C[x]==1 for x in C if x!=v)
    return E


def gray_lines(r,d):
    lines=[]
    for X,Y in gray_edges(d):
        S=X&Y;T=X|Y;bit=X^Y
        assert bit.bit_count()==1 and S
        j=bit.bit_length()-1
        free=[i for i in range(d) if not T>>i&1]
        for vals in product(range(r),repeat=len(free)):
            u=[r if S>>i&1 else -1 for i in range(d)]
            for i,z in zip(free,vals):u[i]=z
            assert u.count(-1)==1 and u[j]==-1
            lines.append(tuple(u))
    assert len(set(lines))==len(lines)==line_count(r,d)
    return lines


def check_gray(r,d):
    C=Counter()
    for L in gray_lines(r,d):
        j=L.index(-1)
        for z in range(r+1):
            u=L[:j]+(z,)+L[j+1:]
            C[u]+=1
    assert len(C)==(r+1)**d-r**d
    assert all(r in u for u in C)
    extra=sum(v-1 for v in C.values())
    assert extra==(1 if d%2==0 else r)
    return len(C),line_count(r,d)


def validate(s, left, trans, chosen, expected):
    # all selected lists have size s, all weighted minimal transversals valid
    assert len(chosen)==expected
    assert sum(trans.values())==expected
    den=1
    from math import lcm
    for w in set(trans.values()):den=lcm(den,w.denominator)
    loads=defaultdict(int)
    covered=0
    for T,w in trans.items():
        T=set(T)
        assert all(T&L for L in left)
        assert all(any(T&L=={x} for L in left) for x in T)
        hit=False
        for R in combinations(sorted(T),s):
            loads[R]+=int(w*den)
            if R in chosen:hit=True
        assert hit
        covered+=1
    assert max(loads.values())==den
    assert all(loads[R]==den for R in chosen)
    return covered,len(loads)


def check_two(s,kind):
    q=s-1;r=s-2;B=[tuple(range(i*s,(i+1)*s)) for i in range(s)]
    aa=[row[0] for row in B];dd=[row[1] for row in B]
    astar=s*s;dstar=s*s+1
    A=set(aa);D=set(dd)
    if kind>=1:A.remove(aa[0]);A.add(astar)
    if kind==2:D.remove(dd[0]);D.add(dstar)
    O=[tuple(x for x in row if x not in A|D) for row in B]
    left=list(map(set,B))+[A,D]
    trans={};chosen=set()
    def add(T,w):
        T=tuple(sorted(T));assert T not in trans;trans[T]=w
    def choose(T):chosen.add(tuple(sorted(T)))
    for T in product(*B):
        S=set(T);hitsA=bool(S&A);hitsD=bool(S&D)
        if hitsA and hitsD:add(T,Q(1));choose(T)
        elif kind>=1 and not hitsA and hitsD:
            U=T+(astar,)
            if kind==1:
                if T[0]!=dd[0]:w=Q(1,q);choose(U[1:])
                elif not set(T[1:])&D:w=Q(1,r);choose(U[:1]+U[2:])
                else:w=Q(0)
            else:w=Q(1,s);choose(U[1:])
            add(U,w)
        elif kind==2 and hitsA and not hitsD:
            U=T+(dstar,);add(U,Q(1,s));choose(U[1:])
        elif kind==2 and not hitsA and not hitsD:
            U=T+(astar,dstar);add(U,Q(1,s*r));choose(U[2:])
    for i in range(s):
        if aa[i] not in A or dd[i] not in D:continue
        js=[j for j in range(s) if j!=i]
        M=max(len(O[j]) for j in js);k=max(range(len(js)),key=lambda h:len(O[js[h]]))
        for U in product(*(O[j] for j in js)):
            T=U+(aa[i],dd[i]);add(T,Q(1,M));choose(U[:k]+U[k+1:]+(aa[i],dd[i]))
    expected=s**s-2*q**s+r**s+s*r**(s-2)
    return validate(s,left,trans,chosen,expected)


def check_three(s):
    r=s-3;q=r+1;d=s-1
    B=[tuple(range(i*s,(i+1)*s)) for i in range(s)]
    extras=[{B[i][a] for i in range(s)} for a in range(3)]
    O=[row[3:] for row in B];left=list(map(set,B))+extras
    trans={};chosen=set()
    def add(T,w):
        T=tuple(sorted(T));assert T not in trans;trans[T]=w
    def choose(T):chosen.add(tuple(sorted(T)))
    for T in product(*B):
        S=set(T)
        if all(S&E for E in extras):add(T,Q(1));choose(T)
    L=gray_lines(r,d)
    hmax=d if d%2==0 else d-1
    def weight(h):return (Q(1)+Q((-1)**(h-1))*Q(r)**(h-hmax))/q
    assert all(weight(h)>=0 for h in range(1,d+1))
    assert all(r*weight(h)+weight(h+1)==1 for h in range(1,d))
    for i in range(s):
        js=[j for j in range(s) if j!=i]
        for a,b in combinations(range(3),2):
            c=3-a-b;pair=(B[i][a],B[i][b])
            def color(k,z):return B[js[k]][c] if z==r else O[js[k]][z]
            for u in product(range(q),repeat=d):
                h=u.count(r)
                if h:add(pair+tuple(color(k,z) for k,z in enumerate(u)),weight(h))
            for u in L:choose(pair+tuple(color(k,z) for k,z in enumerate(u) if z!=-1))
        triple=B[i][:3]
        for U in product(*(O[j] for j in js)):
            add(U+triple,Q(1,r*r));choose(U[2:]+triple)
    F=sum((-1)**j*comb(3,j)*(s-j)**s for j in range(4))
    expected=F+3*s*line_count(r,d)+s*r**(s-3)
    return validate(s,left,trans,chosen,expected),expected


if __name__=='__main__':
    for r in range(1,5):
        for d in range(2,7):print('gray',r,d,check_gray(r,d))
    N=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for s in range(4,N+1):
        for kind in range(3):print('two',s,kind,check_two(s,kind),flush=True)
    for s in range(5,N+1):print('three',s,check_three(s),flush=True)
