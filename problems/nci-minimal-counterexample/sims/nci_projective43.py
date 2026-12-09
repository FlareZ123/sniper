#!/usr/bin/env python3
"""Integer-only replay for Agent43's two-child blocking and projective witnesses."""
from fractions import Fraction
from math import comb, isqrt
from itertools import combinations

# denominator, constant, x, y, x(x-1), y(y-1), xy, child costs
BASE = [(18,-22,16,22,-3,-4,2,18,24),
        (48,-43,43,43,-8,-8,5,48,48),
        (6,-8,8,8,-1,-3,-2,6,0),
        (12,-16,16,16,-2,-3,-4,12,6),
        (12,-16,16,10,-3,-3,2,18,6)]
POLYS = sorted(set(BASE + [(z,a,by,bx,cy,cx,d,m,l)
                           for z,a,bx,by,cx,cy,d,l,m in BASE]))
TRIPLES = [(0,1,2),(3,4,5),(6,7,8),(9,10,11),
           (0,3,6),(1,4,9),(2,7,10)]


def ceildiv(n,d):
    return -((-n)//d)


def incidence_bound(t,r,b,F,k):
    # j<=1 contributes no collision; (j-h)(j-h-1)>=0 otherwise.
    E = r*t-b
    return max(ceildiv(2*h*E-F,h*(h-1)) for h in range(2,k+1))


def nonvertical_bound(p,t):
    q,s=divmod(t,p)
    F=t*(t-1)-p*q*(q-1)-2*q*s
    return incidence_bound(t,p,p*p,F,p)


def author_replay():
    assert min(nonvertical_bound(79,t)-13*t for t in range(169,337))==211
    assert nonvertical_bound(61,176)-12*176==27
    # Independently check the two exact exponential majorants by rational
    # comparisons rather than a floating LP or log computation.
    def moment(v,k,r,b,w,triples,ts):
        den=comb(k,w); score=[0,0]
        for j in range(2,k+1):
            good=den-comb(k-j,w)
            n,d=den**256,good**256
            a=n.bit_length()-d.bit_length()
            if n < (d<<a): a-=1
            assert d<<a <= n < d<<(a+1)
            score.append(a)
        for A,B,C in triples:
            assert all(A+B*j+C*j*j<=4*score[j] for j in range(k+1))
        return sum(Fraction(2)**(comb(v,t).bit_length()-max(
            A*b+B*r*t+C*t*(t+r-1) for A,B,C in triples)//1024) for t in ts)
    assert moment(2809,53,54,2862,11,[(-1276,1536,-260),(-664,771,-107)],range(98,195))<Fraction(1,16)
    assert moment(2257,48,48,2257,11,[(-588,684,-96)],[126])<=Fraction(1,8)
    print('Agent16 independent integer replay PASS')


def projective_marks(p,c,a,expected):
    # g(u,w,z)=(cz,u,w+az), invertible since c != 0.
    assert all(p%d for d in range(2,isqrt(p)+1))
    v=p*p+p+1
    x=(1,0,0); orbit=[]; seen=set()
    for i in range(v):
        assert x not in seen; seen.add(x); orbit.append(x)
        u,w,z=x; y=(c*z%p,u,(w+a*z)%p)
        inv=pow(next(e for e in y if e),-1,p)
        x=tuple(e*inv%p for e in y)
    assert x==orbit[0] and len(seen)==v
    D=[i for i,x in enumerate(orbit) if x[2]==0]
    assert len(D)==p+1 and D[:12]==expected
    # Independent exact difference-set check: unique line through each pair.
    diff=[(i-j)%v for i in D for j in D if i!=j]
    assert sorted(diff)==list(range(1,v))
    return v


def gadget(q):
    # k=q+1, 12 marks; replace exactly 66-q edge triples with one 3-set each.
    r=66-q; triples=TRIPLES[:r]
    used=[tuple(sorted(e)) for T in triples for e in combinations(T,2)]
    assert len(set(used))==len(used)==3*r
    pairs=[e for e in combinations(range(12),2) if e not in used]
    H=pairs+triples
    assert sum(len(h)-1 for h in H)==q
    assert len(H)==q-r and all(len(set(a)&set(b))<=1 for a,b in combinations(H,2))
    v=q*q+q+1
    return (len(H)+2)*v+2


def one(p,t):
    v=p*p+p+1; r=p+1
    return incidence_bound(t,r,v,t*(t-1),r)-12*t


def two(p,s,t):
    v=p*p+p+1; r=p+1
    return max(ceildiv(A*v+B*r*s+C*r*t+E*s*(s-1)+F*t*(t-1)+D*s*t
                    -12*((z+l)*s+(z+m)*t),2*z+l+m)
               for z,A,B,C,E,F,D,l,m in POLYS)


def main():
    author_replay()
    assert projective_marks(59,1,1,[0,1,231,258,383,387,451,475,498,680,771,814])==3541
    assert projective_marks(61,2,3,[0,1,53,85,147,151,190,230,244,271,289,318])==3783
    assert gadget(59)==191216 and gadget(61)==219416
    for z,A,B,C,E,F,D,l,m in POLYS:
        assert z>0 and l>=0 and m>=0
        assert all(A+B*x+C*y+E*x*(x-1)+F*y*(y-1)+D*x*y<=
                   (z+l)*(x>=2)+(z+m)*(y>=2)+z*(x==y==1)
                   for x in range(63) for y in range(63-x))
    assert one(59,167)==6
    N=180
    # Any tree reaching N has an addition with both child sizes <N, parent >=N.
    # A bad line requires a zero leaf; each can cost at most 2z+l+m.
    cases=[(max(one(61,s),one(61,t),one(61,s+t),two(61,s,t)),s,t)
           for s in range(1,N) for t in range(s,N) if s+t>=N]
    print('PG(2,61)',len(cases),'two-child cases, minimum',min(cases))
    assert min(cases)[0]==6
    print('Explicit unrestricted order',gadget(61),'requires >=6 distinct zero labels')
    print('Explicit left-linear order',gadget(59),'requires >=6 distinct zero labels')

if __name__=='__main__':main()
