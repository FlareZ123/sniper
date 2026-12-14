#!/usr/bin/env python3
"""Literal independent checks of joint witness census and quotient nullity.

These are finite diagnostics, not the proof. Standard-library only.
"""
from collections import Counter, defaultdict
from itertools import product
import random
from joint_kernel6 import pair_cells, joint_fixed, elementary_graph_bound, one_sided_coarse, SG


def basis(rows):
    p={}
    for x in rows:
        for j in sorted(p):
            if (x>>j)&1:x^=p[j]
        if x:
            j=(x&-x).bit_length()-1
            for i in list(p):
                if (p[i]>>j)&1:p[i]^=x
            p[j]=x
    return tuple(p[j] for j in sorted(p))


def rank(rows): return len(basis(rows))


def dot(x,y): return (x&y).bit_count()&1


def span(B):
    s=[0]
    for b in B:s += [v^b for v in s]
    return s


def lin(x,B):
    v=0
    for i,b in enumerate(B):
        if (x>>i)&1:v^=b
    return v


def tr(H,n):return tuple(sum(((h>>i)&1)<<j for j,h in enumerate(H)) for i in range(n))


def null(H,n):
    B=basis(H)
    piv=[(b&-b).bit_length()-1 for b in B]
    free=[j for j in range(n) if j not in piv]
    return tuple((1<<j)^sum(((b>>j)&1)<<p for p,b in zip(piv,B)) for j in free)


def solve(H,Y,n):
    rows=[h|((y&1)<<n) for h,y in zip(H,Y)]
    B=basis(rows)
    if (1<<n) in B:return None
    return sum(((b>>n)&1)<<((b&-b).bit_length()-1) for b in B)


def inter(A,B):return basis(set(span(A)).intersection(span(B)))


def subspaces(B):
    vs=span(B); level={()}; ans=[()]
    for _ in range(len(B)):
        level={basis((*s,x)) for s in level for x in vs if x not in span(s)}
        ans.extend(level)
    return ans


def form(H,x,y):return dot(lin(x,H),y)


def matrix(H,A,B):return tuple(sum(form(H,x,y)<<i for i,y in enumerate(B)) for x in A)


def polar(H):return tuple(a^b for a,b in zip(H,tr(H,len(H))))


def orth(H,S):return null([lin(x,H) for x in S],len(H))


def profile(H):
    d=len(H);O=polar(H);E=basis(null(H,d));F=basis(null(tr(H,d),d));R=basis(null(O,d));C=inter(E,F)
    assert C==inter(E,R)==inter(F,R)
    a=len(E);s=len(C);z=a-s
    rho=rank(matrix(O,E,F));kappa=2*z-(rank((*E,*F,*R))-len(R))
    E0=inter(E,orth(O,F));F0=inter(F,orth(O,E))
    def sec(p,q):
        x=solve(H,[dot(row,p) for row in O],d)
        assert x is not None
        return form(O,q,x)
    sigma=rank([sum(sec(p,q)<<i for i,q in enumerate(F0)) for p in E0])
    return O,E,F,R,C,E0,F0,sec,(a,s,rho,kappa,sigma)


def check(H):
    O,E,F,R,C,E0,F0,sec,meta=profile(H);a,s,rho,kappa,sigma=meta;d=len(H)
    counts=Counter(); tests=0
    egroup=defaultdict(list);fgroup=defaultdict(list)
    for P in subspaces(E):egroup[inter(P,C)].append(P)
    for Q in subspaces(F):fgroup[inter(Q,C)].append(Q)
    for J,Ps in egroup.items():
        for P in Ps:
            for Q in fgroup[J]:
                if rank(matrix(O,P,Q)):continue
                j0=len(J);x=len(P)-j0;y=len(Q)-j0
                S=basis((*P,*Q));ell=len(S);j=len(inter(S,R));alpha=rank(matrix(O,P,F));beta=rank(matrix(O,E,Q))
                P0=inter(P,E0);Q0=inter(Q,F0)
                chi=rank([sum(sec(p,q)<<i for i,q in enumerate(Q0)) for p in P0])
                W0=orth(O,S); B=list(S); Z=[]
                for v in W0:
                    if rank((*B,v))>len(B):B.append(v);Z.append(v)
                assert len(B)==len(W0)
                hnew=matrix(H,Z,Z);anew=len(Z)-rank(hnew);rnew=len(Z)-rank(polar(hnew))
                assert len(Z)==d-2*ell+j,(H,P,Q)
                assert rnew==len(R)-j,(H,P,Q)
                assert anew==a-j-alpha-beta-chi,(H,P,Q,meta,(j,alpha,beta,chi),anew)
                counts[(j0,x,y,j,alpha,beta,chi)]+=1;tests+=1
    expected=Counter()
    for j0 in range(s+1):
        for x in range(a-s+1):
            for y in range(a-s+1):
                for j,alpha,beta,chi,c in pair_cells(*meta,j0,x,y):expected[(j0,x,y,j,alpha,beta,chi)]+=c
    assert counts==expected,(H,meta,counts-expected,expected-counts)
    return tests


def symgraphs(n):
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    for v in range(1<<len(pairs)):
        A=[0]*n
        for k,(i,j) in enumerate(pairs):
            if (v>>k)&1:A[i]|=1<<j; A[j]|=1<<i
        yield tuple((1<<i)|(A[i]<<n) for i in range(n))


def rand_form(O,rng):
    d=len(O);H=[0]*d
    for i in range(d):
        if rng.randrange(2):H[i]|=1<<i
        for j in range(i+1,d):
            a=rng.randrange(2);b=a^((O[i]>>j)&1)
            if a:H[i]|=1<<j
            if b:H[j]|=1<<i
    return tuple(H)


def graph_checks(rng):
    tests=0;good=0
    for n in range(1,5):
        O=tuple(1<<(i+n if i<n else i-n) for i in range(2*n))
        Ks=list(symgraphs(n))
        for _ in range(140 if n<4 else 65):
            d=rng.randrange(1,2*n+1);W=()
            while len(W)<d:W=basis((*W,rng.randrange(1,1<<(2*n))))
            Op=matrix(O,W,W);H=rand_form(Op,rng);r=d-rank(Op)
            _,E,F,*_,meta=profile(H)
            # Map W vectors back to coordinates once.
            coords={lin(x,W):x for x in range(1<<d)}
            for g in (1,2):
                actual=0
                for K in Ks:
                    U=tuple(coords[x] for x in inter(K,W));t=len(U);c=rank(matrix(H,U,U))
                    a,s,*_=meta
                    u=len(inter(U,F));v=len(inter(U,E))
                    assert u+v>=a+2*t-d-c
                    if c<=2*t-d+g-1:actual+=1
                upper=joint_fixed(n,d,r,g,*meta)
                assert actual<=upper,(n,d,r,g,meta,actual,upper)
                tests+=1;good+=int(upper<elementary_graph_bound(n,d,r,g,meta[0]))
    return tests,good


if __name__=='__main__':
    rng=random.Random(661217)
    forms=pairs=0
    for d in range(1,4):
        for H in product(range(1<<d),repeat=d):
            pairs+=check(H);forms+=1
    for d in range(4,8):
        for _ in range(160):
            H=tuple(rng.randrange(1<<d) for _ in range(d))
            pairs+=check(H);forms+=1
    # Structured forms with large kernels, intersecting projections, and
    # nilpotent secondary pairings: permute direct sums of zero/blocks.
    for d in range(4,7):
        for _ in range(45):
            H=[0]*d
            q=rng.randrange(1,d)
            for i in range(q):
                H[i]=rng.randrange(1<<q)
            # Avoid the huge all-zero pair enumerations at d=6.
            if rank(H)==0:continue
            pairs+=check(tuple(H));forms+=1
    print('pair and quotient checks:',forms,'forms,',pairs,'witness pairs',flush=True)
    print('graph checks (strata, strict improvement over elementary base):',graph_checks(rng),flush=True)
