"""Exact degree 2p graph classification for p=5,7,11. Standard library only.

Enumerates canonical balanced ternary half-rows, imposes the equal-projector
trace in Q[z]/Phi_p, and certifies modulo-three phase witnesses.
Use --lean-data to write the integer witness table for BeattyPrime54.lean.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import gcd, isqrt, lcm
import sys


def prime(q):
    return q > 1 and all(q % k for k in range(2, isqrt(q)+1))


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def add(a,b,sgn=1):
    out=[Q(0)]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=sgn*x
    return trim(out)


def mul(a,b):
    if not a or not b:return []
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return trim(out)


def divmodpoly(a,b):
    a=trim(a);b=trim(b)
    assert b
    q=[Q(0)]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        j=len(a)-len(b); c=Q(a[-1])/b[-1];q[j]=c
        for i,x in enumerate(b):a[i+j]-=c*x
        a=trim(a)
    return trim(q),a


def invpoly(a,p):
    """Inverse in Q[X]/Phi_p by exact extended Euclid."""
    phi=[Q(1)]*p
    r0,r1=phi,divmodpoly(a,phi)[1]
    t0,t1=[],[Q(1)]
    while r1:
        q,r=divmodpoly(r0,r1);r0,r1=r1,r
        t0,t1=t1,add(t0,mul(q,t1),-1)
    assert len(r0)==1 and r0[0]
    t=divmodpoly([v/r0[0] for v in t0],phi)[1]
    assert divmodpoly(mul(a,t),phi)[1]==[1]
    return t


def fieldmul(a,b,p):
    return divmodpoly(mul(a,b),[Q(1)]*p)[1]


def trace(a,p):
    return p*a[0]-sum(a) if a else Q(0)


def conv(c,x):
    p=len(c)
    return tuple(sum(c[(i-j)%p]*x[j] for j in range(p)) for i in range(p))


def ac(a):
    p=len(a)
    return tuple(sum(a[i]*a[(i+j)%p] for i in range(p)) for j in range(p))


def normalize(c):
    p=len(c)
    return min((tuple(s*c[(m*i+j)%p] for i in range(p)),m,j,s)
               for m in range(1,p) for j in range(p) for s in (-1,1))


def balanced_patterns(p):
    Z=range(p)
    todo={a for a in product((-1,0,1),repeat=p) if any(a) and not sum(a)}
    n=len(todo);out=[]
    while todo:
        a=min(todo);out.append(a)
        orbit={tuple(s*a[(i-j)%p] for i in Z) for j in Z for s in (-1,1)}
        assert len(orbit)==2*p
        todo.difference_update(orbit)
    return n,out


def filter_setup(p,AC):
    """Finite-field trace filter. If any denominator vanishes retain the pair.
    For a true zero rational trace, this necessary modular condition holds:
    the cyclotomic polynomial splits into p-1 distinct roots modulo q.
    Autocorrelations are reciprocal, so summing over half the roots suffices.
    """
    qs=[];q=100001
    while len(qs)<2:
        if (q-1)%p==0 and prime(q):qs.append(q)
        q+=2
    out=[]
    for q in qs:
        z=next(pow(a,(q-1)//p,q) for a in range(2,q) if pow(a,(q-1)//p,q)!=1)
        assert pow(z,p,q)==1 and z!=1
        powers=[tuple(pow(z,i*j,q) for j in range(p)) for i in range(1,(p+1)//2)]
        E=[tuple(sum(a*b for a,b in zip(A,powj))%q for powj in powers) for A in AC]
        inv=[0]+[pow(i,-1,q) for i in range(1,q)]
        out.append((q,E,inv))
    return out


def trace_pairs(p,groups):
    AC=sorted(groups);tests=filter_setup(p,AC)
    accepted=[];raw=0
    for i,A in enumerate(AC):
        for j in range(i,len(AC)):
            B=AC[j]
            if i!=j:
                reject=False
                for q,E,inv in tests:
                    pairs=[((a+b)%q,(a-b)%q) for a,b in zip(E[i],E[j])]
                    if all(d for d,_ in pairs) and sum(inv[d]*e for d,e in pairs)%q:
                        reject=True;break
                if reject:continue
                raw+=1
                P=fieldmul(add(A,B,-1),invpoly(add(A,B),p),p)
                if trace(P,p):continue
            accepted.append((A,B))
    return accepted,raw,[q for q,_,_ in tests]


def graph_cases(p,groups,pairs):
    invs={};cases={};nhits=0
    for A,B in pairs:
        for a in groups[A]:
            for b in groups[B]:
                if A==B and a>b:continue
                nhits+=1
                if a not in invs:invs[a]=invpoly(a,p)
                cc=fieldmul(invs[a],b,p);cc += [Q(0)]*(p-len(cc))
                avg=sum(cc)/p;c=tuple(v-avg for v in cc)
                assert sum(c)==0 and conv(c,a)==b
                canonical,m,j,s=normalize(c)
                cases.setdefault(canonical,(a,b,m,j,s))
    return cases,nhits


def nearfull(c,rep):
    """Return exact integer graph vector with at most two zero residues.
    First try the saturated graph lattice when the denominator is a unit
    modulo 3; otherwise directly use integer cyclic combinations of the row.
    """
    p=len(c);d=lcm(*(x.denominator for x in c));n=tuple(int(x*d) for x in c)
    if d%3:
        for xx in product((1,2),repeat=p):
            if sum(xx)%3:continue
            yy=conv(n,xx)
            if sum(t%3==0 for t in yy)>2:continue
            X=list(xx);X[-1]-=sum(X)
            x=tuple(d*t for t in X);y=conv(n,X)
            assert conv(n,x)==tuple(d*t for t in y)
            return d,n,x,y,"unit"
    a,b,m,j,s=rep
    for ww in product(range(3),repeat=p-1):
        w=ww+(0,)
        X,Y=conv(a,w),conv(b,w)
        if sum(t%3==0 for t in X+Y)>2:continue
        x=tuple(X[(m*i)%p] for i in range(p))
        y=tuple(s*Y[(m*i+j)%p] for i in range(p))
        assert conv(n,x)==tuple(d*t for t in y)
        return d,n,x,y,"row"
    return None


EXCEPTION=(Q(-25,33),Q(-1,11),Q(8,33),Q(-1,11),Q(-1,11),Q(-1,11),Q(8,33),Q(8,33),Q(8,33),Q(-1,11),Q(8,33))
EX_X=(0,0,1,1,1,2,1,1,2,8,-17)
EX_Y=(4,-4,1,1,4,-3,-3,-5,2,-10,13)
EX_H_PLUS=(1,1,-3,1,0,0,0,0,0,0,0)
EX_H_MINUS=(1,1,0,-3,0,0,1,0,0,0,0)


def exceptional(c):
    assert c==EXCEPTION and sum(EX_X)==sum(EX_Y)==0
    assert conv(c,EX_X)==EX_Y
    for sign,h in [(1,EX_H_PLUS),(-1,EX_H_MINUS)]:
        assert sum(h)==0
        z=tuple(sign*t for t in EX_Y);k=tuple(sign*t for t in conv(c,h))
        assert all(w>0 for v,w in zip(EX_X+z,h+k) if v%3==0)


def lean_list(x):
    if isinstance(x,(tuple,list)):return '['+', '.join(map(lean_list,x))+']'
    return str(x)


def run(p):
    N,patterns=balanced_patterns(p);groups=defaultdict(list)
    for a in patterns:groups[ac(a)].append(a)
    accepted,raw,qs=trace_pairs(p,groups)
    cases,nhits=graph_cases(p,groups,accepted)
    counts=Counter();out=[];exceptions=[]
    for c,rep in sorted(cases.items()):
        w=nearfull(c,rep)
        if w is None:
            exceptional(c);exceptions.append(c);continue
        d,n,x,y,method=w
        zeros=sum(t%3==0 for t in x+y)
        assert sum(x)==sum(y)==0 and zeros<=2
        assert conv(n,x)==tuple(d*t for t in y)
        counts[zeros]+=1;out.append((d,n,x,y))
    print(f'p={p}: rows={N}, canonical={len(patterns)}, ac={len(groups)}, primes={qs}, exact off-diagonal checks={raw}, trace pairs={len(accepted)}, pattern pairs={nhits}, graph cases={len(cases)}, zero histogram={dict(sorted(counts.items()))}, exceptions={len(exceptions)}',flush=True)
    assert (N,len(patterns),len(groups),len(accepted),nhits,len(cases),len(exceptions))=={
       5:(50,5,5,11,11,4,0),
       7:(392,28,22,22,34,3,0),
       11:(25652,1166,646,691,1836,58,1)
    }[p]
    return out


if __name__=='__main__':
    table=[]
    for p in (5,7,11):table+=run(p)
    if '--lean-data' in sys.argv:
        with open('BeattyPrime54.data','w') as f:
            f.write('[\n'+',\n'.join('  ('+', '.join(lean_list(v) for v in t)+')' for t in table)+'\n]\n')
    print('PASS: all cyclic graph cases have certified one-sided phase witnesses')
