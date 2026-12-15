#!/usr/bin/env python3
"""Exact valley-motif score/fibre gates, Agent 51 (stdlib only).
Raw vector order: P,S,T,E,LA,LB,RA,RB (six lex triple orders each), EP(<,>).
Orders below are the ranks (0..3) of a,b,c,d, not their inverse permutation.
"""
from collections import Counter
from itertools import permutations, combinations_with_replacement
from math import comb, factorial
from fractions import Fraction
import argparse
import random

TRIPLES = tuple(permutations((1, 2, 3)))
TYPE = {p:i for i,p in enumerate(TRIPLES)}
P,S,T,E,LA,LB,RA,RB = range(0,48,6)
ORDERS = tuple(permutations(range(4)))


def std(w):
    rank={x:i+1 for i,x in enumerate(sorted(w))}
    assert len(rank)==len(w)
    return tuple(rank[x] for x in w)


def typ(w):
    return TYPE[std(w)]


def score(w,V):
    a,b,c,d=w[0],w[1],w[-2],w[-1]
    n=len(w)
    out=sum(1+sum(y<x for y in w[i+2:])+sum(y<z for y in w[:i])
            for i,(x,z) in enumerate(zip(w,w[1:])) if x>z)
    out+=V[P+typ(w[:3])]+V[S+typ(w[-3:])]+V[48+(a>d)]
    out+=sum(V[T+typ(w[i:i+3])] for i in range(1,n-3))
    out+=sum(V[E+typ((a,y,d))] for y in w[1:-1])
    out+=sum(V[LA+typ((a,b,y))] for y in w[2:])
    out+=sum(V[RA+typ((y,c,d))] for y in w[:-2])
    out+=sum(V[LB+typ((a,w[i],w[i+1]))] for i in range(1,n-1))
    out+=sum(V[RB+typ((w[i],w[i+1],d))] for i in range(n-2))
    return out


def reverse_complement(V):
    out=[0]*50
    for i,j in ((P,S),(S,P),(T,T),(E,E),(LA,RA),(RA,LA),(LB,RB),(RB,LB)):
        for k,p in enumerate(TRIPLES):
            out[i+k]=-V[j+TYPE[p[::-1]]]
    out[48],out[49]=-V[49],-V[48]
    return out


def word(order,gap,motifs,spans):
    """Lows supplied as distinct ordered pairs (2*gap,index<=0).
    All high ranks have positive index, in gap g. Markers have odd first coord.
    """
    assert len(spans)==len(motifs)+1 and min(spans)>=2
    a,b,c,d=((2*j+1,0) for j in order)
    highs=[(2*gap,j+1) for j in range(sum(spans))]
    out=[a,b]; k=0
    for i,s in enumerate(spans):
        out+=highs[k:k+s];k+=s
        if i<len(motifs):out+=motifs[i]
    out.extend((c,d))
    return std(out)


def delta(V,o,g,motif):
    return score(word(o,g,[motif],[3,3]),V)-score(word(o,g,[],[6]),V)


def interaction(A,B):
    # The entry from a high contributes once for each later low.
    out=len(B)+sum(x< B[0] for x in A)
    out+=sum(sum(z<x for z in B) for x,y in zip(A,A[1:]) if x>y)
    out+=sum(sum(z<y for z in A) for x,y in zip(B,B[1:]) if x>y)
    return out


def template_score(V,o,g,motifs,spans):
    C=score(word(o,g,[],[sum(spans)]),V)
    return (C+sum(delta(V,o,g,A) for A in motifs)
            +sum(interaction(A,B) for i,A in enumerate(motifs)
                 for B in motifs[i+1:]))


def data(V):
    for o in ORDERS:
        for g in range(5):
            C=score(word(o,g,[],[6]),V)
            slope=score(word(o,g,[],[7]),V)-C
            if slope==0:
                yield o,g,C,tuple(delta(V,o,g,[(2*x,0)]) for x in range(g+1))


def degree_gate(rows):
    violations=[]
    tight={}
    for o,g,C,ds in rows:
        d=min(ds);t=ds.count(d);s=max(0,1-d);required=s*(s+1)//2
        if C<required:
            violations.append(("degree",o,g,C,ds,required))
        if C==required:
            rs=(0,) if d>=2 else (s,s+1)
            for r in rs:
                count=comb(r+t-1,t-1)
                tight.setdefault(r,[]).append((o,g,C,ds,count))
    for k,items in sorted(tight.items()):
        if sum(x[-1] for x in items)>1:
            violations.append(("tight",k,items))
    return violations,tight


def multiply(A,B):
    C=Counter()
    for i,x in A.items():
        for j,y in B.items():C[i+j]+=x*y
    return C


def mahonian(n,k):
    A=[1]+[0]*k
    for j in range(1,n+1):
        B=[];s=0
        for i in range(k+1):
            s+=A[i]
            if i>=j:s-=A[i-j]
            B.append(s)
        A=B
    return A[k]


def qfactorial(r):
    A=Counter({0:1})
    for j in range(1,r+1):A=multiply(A,Counter({i:1 for i in range(j)}))
    return A


def weight_counts(rows,r):
    """Count all singleton types by score, no rank-permutation enumeration."""
    Q=qfactorial(r)
    result=Counter()
    for o,g,C,ds in rows:
        hs=[Counter() for _ in range(r+1)]
        hs[0][0]=1
        # Unbounded multiplicities, each gap multiset occurs exactly once.
        for d in ds:
            for j in range(1,r+1):
                for e,v in hs[j-1].items():hs[j][e+d]+=v
        for k,v in multiply(hs[r],Q).items():
            result[C+r*(r-1)//2+k]+=v
    return result


def family_count(n,r,L=None):
    if L is None:L=r
    if n<6+L+2*r:return 0
    return comb(n-6-L-r,r)


def fiber_count(rows,n,k):
    return sum(family_count(n,r)*weight_counts(rows,r)[k]
               for r in range(max(-1,(n-6)//3)+1))


def subleading(rows,tight,kmax):
    out=[]
    for k,items in tight.items():
        if 1<=k<=kmax and sum(x[-1] for x in items)==1:
            z=weight_counts(rows,k-1)[k]
            if z>3*k+4:out.append(("subleading",k,z,3*k+4))
    return out


def euler_coefficients(k):
    p=[1]+[0]*k
    for j in range(1,k+1):
        for d in range(k,j-1,-1):
            p[d]-=p[d-j]
    return p


def elementary_symmetric(values,degree):
    e=[0]*(degree+1);e[0]=1
    for value in values:
        for j in range(degree,0,-1):
            e[j]+=value*e[j-1]
    return e[degree]


def lexicographic_singleton_gate(rows,k):
    """All-order singleton gate plus the exact family-count budget at first slack."""
    counts=[weight_counts(rows,k-t)[k] for t in range(k+1)]
    if counts[0]>1:
        return {"status":"violation","order":0,"gap":Fraction(1-counts[0],factorial(k)),"saturated":[],"counts":counts,"tier_bounds":[]}
    if counts[0]==0:
        return {"status":"inactive","order":0,"gap":None,"saturated":[],"counts":counts,"tier_bounds":[]}
    p=euler_coefficients(k);saturated=[]
    tier_bounds=[{"tier":0,"singleton_count":counts[0],"additional_budget":0,"total_bound":1}]
    for s in range(1,k+1):
        rhs=Fraction(0);lhs=Fraction(0)
        for t in range(s+1):
            r=k-t
            rhs+=Fraction(p[t]*elementary_symmetric(range(r),s-t),factorial(r))
            m=6+2*r
            lhs+=Fraction(counts[t]*(-1)**(s-t)*elementary_symmetric(range(m,m+r),s-t),factorial(r))
        gap=rhs-lhs
        if gap<0:
            return {"status":"violation","order":s,"gap":gap,"saturated":saturated,"counts":counts,"tier_bounds":tier_bounds}
        r=k-s
        extra=(gap.numerator*factorial(r))//gap.denominator
        bound={"tier":s,"singleton_count":counts[s],"additional_budget":extra,"total_bound":counts[s]+extra}
        tier_bounds.append(bound)
        if gap==0:
            saturated.append(s)
        else:
            return {"status":"slack","order":s,"gap":gap,"additional_family_budget":extra,"total_family_bound":counts[s]+extra,"saturated":saturated,"counts":counts,"tier_bounds":tier_bounds}
    return {"status":"saturated","order":k,"gap":Fraction(0),"saturated":saturated,"counts":counts,"tier_bounds":tier_bounds}


def lexicographic_singleton_violations(rows,tight,kmax):
    out=[]
    for k,items in tight.items():
        if 1<=k<=kmax and sum(x[-1] for x in items)==1:
            gate=lexicographic_singleton_gate(rows,k)
            if gate["status"]=="violation":
                out.append(("lexicographic",k,gate["order"],str(gate["gap"])))
    return out


def separator_vector():
    V=[0]*50
    b=[4,2,2,4,2,0]
    t=[0,1,-1,-1,1,0]
    for j,p in enumerate(TRIPLES):
        V[T+j]=t[j];V[P+j]=t[j]+b[j]
        V[S+j]=t[j]-b[TYPE[p[::-1]]]
    return V


def separator_literal(w):
    b=[4,2,2,4,2,0];t=[0,1,-1,-1,1,0]
    return score(w,[0]*50)+sum(t[typ(w[i:i+3])] for i in range(len(w)-2))+b[typ(w[:3])]-b[typ(w[-3:][::-1])]


def selftest():
    rng=random.Random(514169); checks=0
    for o in ORDERS:
        for g in range(5):
            for _ in range(10):
                V=[rng.randrange(-5,6) for _ in range(50)]
                # Normalize the homogeneous slope (one T123 per extra high).
                V[T]-=score(word(o,g,[],[7]),V)-score(word(o,g,[],[6]),V)
                assert score(word(o,g,[],[7]),V)==score(word(o,g,[],[6]),V)
                r=rng.randint(1,4)
                lengths=[rng.randint(1,3) for _ in range(r)]
                lows=[(2*rng.randint(0,g),-i) for i in range(1,sum(lengths)+1)]
                rng.shuffle(lows);motifs=[];i=0
                for l in lengths:motifs.append(lows[i:i+l]);i+=l
                spans=[rng.randint(2,7) for _ in range(r+1)]
                w=word(o,g,motifs,spans)
                assert template_score(V,o,g,motifs,spans)==score(w,V),(o,g,motifs,spans)
                assert score(w,V)+score(w[::-1],reverse_complement(V))==comb(len(w),2)
                checks+=1
    print("Random exact motif identities and reversal:",checks)
    # Exhaustively construct all singleton templates at n=12, independently
    # compare the generating convolution and prove no overlapping templates.
    n=12;V=separator_vector();rows=list(data(V));seen={};hist=Counter()
    for o,g,C,ds in rows:
        for r in range((n-6)//3+1):
            for gs in combinations_with_replacement(range(g+1),r):
                lows=sorted((2*x,i-r) for i,x in enumerate(gs))
                for seq in permutations(lows):
                    motifs=[[x] for x in seq]
                    # all positive high spans >=2
                    H=n-4-r
                    for cuts in combinations_with_replacement(range(H-2*(r+1)+1),r):
                        rem=[0]+list(cuts)+[H-2*(r+1)]
                        spans=[2+rem[i+1]-rem[i] for i in range(r+1)]
                        w=word(o,g,motifs,spans)
                        assert w not in seen
                        seen[w]=1
                        k=score(w,V)
                        assert k==separator_literal(w)
                        assert k==C+sum(ds[x[0]//2] for x in seq)+r*(r-1)//2+sum(x<y for i,x in enumerate(seq) for y in seq[i+1:])
                        hist[k]+=1
    formula=Counter()
    for r in range((n-6)//3+1):
        for k,v in weight_counts(rows,r).items():formula[k]+=family_count(n,r)*v
    assert hist==formula
    print("Exhaustive disjoint singleton templates and convolution:",len(seen))
    # Specific score-one counterfamilies (rank order of a,b,c,d).
    witnesses=[((1,2,0,3),3,1,1,0),((2,1,0,3),3,1,0,1)]
    s=set()
    for o,g,x,C,d in witnesses:
        assert score(word(o,g,[],[6]),V)==score(word(o,g,[],[7]),V)==C
        assert delta(V,o,g,[(2*x,0)])==d
        for left in range(2,16-5-1):
            w=word(o,g,[[(2*x,0)]],[left,16-5-left])
            assert len(w)==16 and score(w,V)==separator_literal(w)==1
            assert w not in s;s.add(w)
    assert len(s)==16>mahonian(16,1)==15
    bad,_=degree_gate(rows)
    assert any(v[0]=="tight" and v[1]==1 for v in bad)
    print("A14 separator: at least",len(s),"score-one words at n=16; target",mahonian(16,1))
    rows=list(data([0]*50));bad,tight=degree_gate(rows)
    assert not bad and not subleading(rows,tight,6) and not lexicographic_singleton_violations(rows,tight,6),(bad,tight)
    for n in range(6,19):
        for k in range(7):
            assert fiber_count(rows,n,k)<=mahonian(n,k),(n,k)
    print("MAK degree, tight, all-order lexicographic singleton gates and finite fibre checks PASS")


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--vector",nargs=50,type=int)
    ap.add_argument("--n",type=int,default=16)
    ap.add_argument("--kmax",type=int,default=6)
    args=ap.parse_args()
    if args.vector is None:selftest()
    else:
        for name,V in (("lower",args.vector),("upper",reverse_complement(args.vector))):
            rows=list(data(V));bad,tight=degree_gate(rows)
            print(name,"zero-slope chambers",len(rows),"violations",bad+subleading(rows,tight,args.kmax)+lexicographic_singleton_violations(rows,tight,args.kmax))
            for k in range(args.kmax+1):
                val=fiber_count(rows,args.n,k);target=mahonian(args.n,k)
                if val>target:print("fibre violation",args.n,k,val,target)
