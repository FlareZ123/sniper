#!/usr/bin/env python3
"""Exact finite regressions for the universal residual bound and two-tier formula."""
from fractions import Fraction
from itertools import product
from math import prod
from random import Random
from mixed_short_check_agent44 import profiles, snake
from binary_short_check_agent44 import capacitated, slice_weight
from check_hamming_agent44 import neighbors
from lex_criterion_agent44 import greedy, digits


def test_costs():
    n=0;lemma=0;lex=0
    for S in [(3,3),(3,3,2),(4,4),(4,3),(4,2,2),(5,3),(5,2,2),(6,3),(7,2),(8,2),(2,2,2,2)]:
        P=profiles(S);N=prod(S);delta=sum(d-1 for d in S)
        Es=[0]
        for m in range(1,N+1):Es.append(Es[-1]+digits(m-1,S))
        for H,T in P:
            m=sum(H);e=sum(i*c for i,c in enumerate(H))//2
            assert e<=Es[m];lex+=1
            for a in range(2,delta+1):
                if sum(H[a:]) and m<greedy(S,a):assert sum(H[:a])>=2
                lemma+=1
        for h in range(max(S)+1,17):
            for r in range(1,h-1):
                a=h-r
                if a>delta:continue
                mu=greedy((r,*S),h-1)
                for sat in [(),(h+1,)]:
                    w=[slice_weight(sat,h,i) for i in range(delta+1)]
                    for H,T in P:
                        if sum(H)<2:continue
                        W=max(sum(c*x for c,x in zip(H,w)),max(t*(h-t+1) for t in T if t>=2))
                        low=sum(c*x for c,x in zip(H[:a],w[:a]))
                        assert W>=mu or low>=h+r,(S,h,r,sat,mu,W,low,H,T)
                        n+=1
        print(S,'cost checks done',flush=True)
    print('Universal cost inequalities',n,'lex edge inequalities',lex,'one-low cases',lemma)


def test_lex_bound():
    rng=Random(44);n=0
    for _ in range(1500):
        h=rng.randrange(3,19);r=rng.randrange(1,h-1);a=h-r
        S=tuple(sorted((rng.randrange(2,h) for _ in range(rng.randrange(1,9))),reverse=True))
        delta=sum(d-1 for d in S);N=prod(S)
        if a>delta:continue
        F=greedy(S,a);mu=greedy((r,*S),h-1)
        sat=tuple(sorted((rng.randrange(h+1,2*h+3) for _ in range(rng.randrange(4))),reverse=True))
        def E(m):
            ans=0;stride=1
            for d in S:
                q,z=divmod(m,stride*d);k,s=divmod(z,stride)
                ans+=q*stride*d*(d-1)//2+stride*k*(k-1)//2+k*s
                stride*=d
            return ans
        for m in [F,N,*[rng.randrange(F,N+1) for _ in range(30)]]:
            x=Fraction(2*E(m),m);k=int(x);q=x-k
            f=(1-q)*slice_weight(sat,h,k)+q*slice_weight(sat,h,k+1)
            assert m*f>=mu,(S,h,r,sat,m,x,m*f,mu)
            n+=1
    print('Random exact large-support Jensen inequalities',n)


def connected(mask,adj):
    seen=mask&-mask;todo=seen
    while todo:
        bit=todo&-todo;todo^=bit
        extra=adj[bit.bit_length()-1]&mask&~seen
        seen|=extra;todo|=extra
    return seen==mask


def test_binary_split():
    n=0;types=set()
    for S in [(3,2,2),(4,2,2),(5,2,2),(3,3,2),(2,2,2,2)]:
        V=list(product(*(range(d) for d in S)));adj=neighbors(S);N=len(V)
        P=set()
        for mask in range(1,1<<N):
            if mask.bit_count()<2 or not connected(mask,adj):continue
            Y=[V[i] for i in range(N) if mask>>i&1]
            H=[0]*(sum(d-1 for d in S)+1)
            for i in range(N):
                if mask>>i&1:H[(adj[i]&mask).bit_count()]+=1
            for j,d in enumerate(S):
                if d!=2:continue
                slices=[[v for v in Y if v[j]==b] for b in range(2)]
                if min(map(len,slices))==0:continue
                if min(map(len,slices))>=2:typ=1
                else:
                    big=max(slices,key=len)
                    typ=2 if any(len({v[i] for v in big})>=3 for i in range(len(S))) else 3
                    if typ==3:assert all(len({v[i] for v in Y})<=2 for i in range(len(S)))
                P.add((tuple(H),typ))
        for h in range(max(S)+2,15):
            ell=h-2
            for r in range(1,h-1):
                a=h-r
                for sat in [(),(h+1,)]:
                    for H,typ in P:
                        w=[slice_weight(sat,h,i) for i in range(len(H))]
                        W=sum(c*x for c,x in zip(H,w));low=sum(c*x for c,x in zip(H[:a],w[:a]))
                        if typ!=3:W=max(W,4*ell)
                        assert W>=4*ell or low>=h+r,(S,h,r,sat,H,typ,W,low)
                        n+=1;types.add(typ)
    print('Binary-cross dichotomy cases',n,'all split types',sorted(types))


def make_small_boxes(R,D):
    """Packing in binary/ternary product by full greedy prefix and optional pairs."""
    order=sorted(range(len(R)),key=lambda i:-R[i]);S=tuple(R[i] for i in order)
    q=0
    while q<len(S) and D>=S[q]-1:D-=S[q]-1;q+=1
    if q==len(S) and D:return []
    pre=list(product(*(range(d) for d in S[:q])))
    tail=snake(S[q:]);groups=[[x] for x in tail] if D==0 else [tail[i:i+2] for i in range(0,len(tail)-1,2)]
    assert D in (0,1)
    def inv(x):
        z=[0]*len(R)
        for i,j in enumerate(order):z[j]=x[i]
        return tuple(z)
    return [{inv(x+y) for x in pre for y in group} for group in groups]


def pack_degree_two(R):
    """Exact threshold-two packing of long axes (>=3) and binary axes."""
    order=sorted(range(len(R)),key=lambda i:-R[i]);S=tuple(R[i] for i in order)
    q=sum(d>=3 for d in S);long=S[:q];tail=tuple(d for d in S[q:] if d==2)
    if long:
        local=[set(C) for C,_ in capacitated(long,3,1)];V=set(product(*(range(d) for d in long)))
        holes=sorted(V-set().union(*local))
    else:local=[];holes=[()]
    t=len(tail);cube=list(product(range(2),repeat=t));out=[{x+y for x in C} for y in cube for C in local]
    r=len(holes);a=3-r
    if r and a<=t:
        for y in product(range(2),repeat=t-a):out.append({x+y+z for x in holes for z in product(range(2),repeat=a)})
    def inv(x):
        z=[0]*len(R)
        for i,j in enumerate(order[:len(x)]):z[j]=x[i]
        return tuple(z)
    return [{inv(x) for x in C} for C in out]


def make_ell_boxes(R,h):
    ell=h-2;i=R.index(ell);tail=R[:i]+R[i+1:]
    return [{x[:i]+(u,)+x[i:] for x in C for u in range(ell)} for C in pack_degree_two(tail)]


def test_full_constructions():
    n=0;exact=0;gaps=0
    for h in range(3,13):
        for r in range(1,h):
            for S in [(2,2),(3,2,2),(3,3,2),(3,3,3),(3,3,2,2),(h-2,2,2),(h-2,h-2,2,2),(h-2,3,2),(h-2,4,2,2)]:
                if min(S)<2 or max(S)>=h:continue
                R=(r,*S);N=prod(S);a=h-r
                if a>sum(d-1 for d in S):continue
                mu=greedy(R,h-1)
                if max(R)<=3:
                    H=make_small_boxes(R,h-1);upper=r*N//mu
                elif max(R)==h-2:
                    H=make_ell_boxes(R,h)
                    t=S.count(2);M=r*prod(d for d in S if d!=2)//(h-2);p,s=divmod(M,3)
                    upper=p*2**t+(s*2**t)//4
                else:continue
                assert len(H)<=upper
                if len(H)==upper:exact+=1
                else:gaps+=1;assert r==2
                hlong=h+r;holes=list(range(h,hlong));used=set().union(*H) if H else set()
                C=[{(holes[x[0]],)+x[1:] for x in B} for B in H]
                for y in product(*(range(d) for d in S)):
                    C.append({(u,)+y for u in range(h)}|{(holes[i],)+y for i in range(r) if (i,)+y not in used})
                seen=set();shape=(hlong,*S)
                for B in C:
                    assert not seen&B;seen|=B
                    for x in B:
                        degree=sum(x[:j]+(v,)+x[j+1:] in B for j,d in enumerate(shape) for v in range(d) if v!=x[j])
                        assert degree>=h-1
                assert len(seen)==prod(shape);n+=1
    print('Direct full partitions',n,'exact matches',exact,'known residual-hole-2 gaps',gaps)

if __name__=='__main__':
    test_costs();test_lex_bound();test_binary_split();test_full_constructions()
