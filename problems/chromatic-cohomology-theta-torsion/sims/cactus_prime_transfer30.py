#!/usr/bin/env python3
"""All-grade prime-rank transfer for capped cactus graph rings.

The local cycle Hilbert polynomial uses integral path splitting and positive-
monomial-support descent, with first-cut / first-omitted path DPs instead of
exponential enumeration. The field-specific correction is the heterogeneous
cycle theorem. No local or global matrix is used by the transfer algorithm.

Run python3 cactus_prime_transfer30.py --check with SymPy and the independent
check_mixed_cycle_caps30.py in the same directory to compare literal integer
presentations. The transfer itself uses only the Python standard library.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
import argparse
import math
import random


def clean(a):
    a = list(a)
    while a and a[-1] == 0:
        a.pop()
    return tuple(a)


def add(a,b):
    return clean((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))


def neg(a):
    return tuple(-x for x in a)


def sub(a,b):
    return add(a,neg(b))


def shift(a,s):
    assert s>=0
    return (0,)*s+a if a else ()


def mul(a,b):
    if not a or not b:return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                c[i+j]+=x*y
    return clean(c)


def mon(s,c=1):
    return shift((c,),s) if c else ()


def at(a,g):
    return a[g] if 0<=g<len(a) else 0


def addto(d,k,p):
    if p:d[k]=add(d.get(k,()),p)


def tensor(a,b):
    """Interval profiles length -> polynomial of starting degrees."""
    out={}
    for l,P in a.items():
        for k,Q in b.items():
            addto(out,min(l,k),mul(P,Q))
    return out


def cap_profile(c):
    return {c:(1,)} if c else {}


def cap_at(a,c):
    return tensor(a,cap_profile(c))


def profile_add(a,b):
    out=dict(a)
    for l,P in b.items():addto(out,l,P)
    return out


def profile_weight(a,P):
    return {l:mul(Q,P) for l,Q in a.items() if P and Q}


def hilbert(a):
    out=()
    for l,P in a.items():out=add(out,mul(P,(1,)*l))
    return out


def edge_transfer(m,a):
    """B tensor K_l, with root at the other end; integral free interval rule."""
    out={}
    if m==1:return out # h_1=1
    for l,P in a.items():
        if l==m:
            addto(out,m,mul(P,(1,)*(m-1)))
        else:
            assert 0<l<m
            addto(out,m,mul(P,(1,)*(l-1)))
            addto(out,m-l,shift(P,l-1))
    return out


@lru_cache(maxsize=None)
def path_free(m,L):
    T=(1,)*(m-1); F=(1,)*(m-2); z=m-2
    P=()
    for j in range(1,L):
        P=mul(T,P)
        if j%2:P=add(P,shift(F,(j//2)*z))
    return P


def path_transfer(m,L,child,allow_free=True):
    """Either full path module, or its one residual term, between caps."""
    out=edge_transfer(m,child) if L%2 else child
    out=profile_weight(out,mon((L//2)*(m-2)))
    if allow_free:
        E=mul(path_free(m,L),hilbert(child))
        if E:out=profile_add(out,{m:E})
    return out


def ordinary_cycle_free(m,n):
    if m==1:return ()
    P=path_free(m,n-1); z=m-2
    WT=mul((1,)*m,(1,)*(m-1))
    if n%2==0:return mul(WT,add(P,mon(((n-1)//2)*z)))
    return add(mul(WT,P),shift((1,)*(m-1),((n-1)//2)*z))


def contracted_caps(caps,lengths):
    """Contract all even gaps; read min caps in cyclic order of odd edges."""
    r=len(caps); q=sum(L%2 for L in lengths)
    if not q:return (min(caps),)
    first=next(i for i,L in enumerate(lengths) if L%2)
    current=[]; out=[]
    for j in range(1,r+1):
        i=(first+j)%r
        current.append(caps[i])
        if lengths[i]%2:
            out.append(min(current));current=[]
    assert not current and len(out)==q
    return tuple(out)


def proper_support_free(m,caps):
    """Sum t^|U| free rank of reduced induced paths over all proper U.

    m is the reduced index, caps the reduced caps. Each support has a unique
    first omitted vertex in the fixed indexing. After cutting there, the
    other vertices are scanned along a path. Earlier ones must be included;
    later ones are optional. 'closed' records the product of completed
    component Hilbert polynomials; 'active' the rooted interval profile of
    the one unfinished component, already weighted by completed components.
    """
    n=len(caps); total=()
    for omit in range(n):
        closed=(1,);active={}
        for i in list(range(omit+1,n))+list(range(omit)):
            oldclosed,oldactive=closed,active
            # Absence closes the current component (if any).
            closed=add(oldclosed,hilbert(oldactive)) if i>omit else ()
            # Presence starts or extends exactly one component.
            if caps[i]:
                new=cap_at(edge_transfer(m,oldactive),caps[i])
                new=profile_add(new,{caps[i]:oldclosed} if oldclosed else {})
                active=profile_weight(new,(0,1))
            else:active={}
        total=add(total,add(closed,hilbert(active)))
    return total


@lru_cache(maxsize=None)
def cycle_free(m,caps):
    """Exact rational Hilbert polynomial of any heterogeneously capped cycle."""
    n=len(caps)
    assert n>=3 and m>=1 and all(0<=c<=m for c in caps)
    if m==1 or 0 in caps:return ()
    if all(c==m for c in caps):return ordinary_cycle_free(m,n)
    marks=[i for i,c in enumerate(caps) if c<m]
    if len(marks)==1:
        marks=sorted(marks+[next(i for i in range(n) if i not in marks)])
    c=tuple(caps[i] for i in marks);r=len(c)
    gaps=tuple((marks[(i+1)%r]-marks[i])%n for i in range(r))
    assert all(gaps) and sum(gaps)==n
    ans=()
    # Partition all nonresidual path choices by their first E term.
    for cut in range(r):
        P=path_free(m,gaps[cut])
        if not P:continue
        cur=cap_profile(c[(cut+1)%r])
        for step in range(1,r):
            j=(cut+step)%r
            cur=cap_at(path_transfer(m,gaps[j],cur,j>cut),c[(j+1)%r])
        ans=add(ans,mul(P,hilbert(cur)))
    # Unique all-residual branch.
    q=sum(L%2 for L in gaps); residual=contracted_caps(c,gaps)
    s=sum(L//2 for L in gaps)*(m-2)
    if q<=1:
        H=(1,)*min(residual)
    elif q==2:
        H=hilbert(cap_at(edge_transfer(m,cap_profile(residual[0])),residual[1]))
    elif m==2:
        assert all(a==1 for a in residual)
        H=(1,)
    else:
        assert all(a<m for a in residual)
        reduced=tuple(a-1 for a in residual)
        H=add(proper_support_free(m-2,reduced),shift(cycle_free(m-2,reduced),q))
    return add(ans,shift(H,s))


def cycle_torsion(m,caps):
    """Return (degree, order) of the sole torsion, or None."""
    n=len(caps);a=min(caps);b=2*a-m
    if n%2==0 or b<2:return None
    loc=[i for i,c in enumerate(caps) if c==a]
    q=sum((j-i)%2 for i,j in zip(loc,loc[1:]+[loc[0]+n]))
    if q<3:return None
    return (m-1)+((n-1)//2)*(m-2)-(m-a),b


def cap_hilbert(m,caps,p=0):
    H=cycle_free(m,caps)
    T=cycle_torsion(m,caps)
    if p and T and T[1]%p==0:H=add(H,mon(T[0]))
    return H


@lru_cache(maxsize=None)
def cycle_intervals(m,children,p=0):
    """Root at vertex 0, cap lengths at children; field interval profile."""
    H=[()]+[cap_hilbert(m,(k,)+children,p) for k in range(1,m+1)]
    H.append(H[-1])
    D=[()]+[sub(H[k],H[k-1]) for k in range(1,m+2)]
    out={}
    for k in range(1,m+1):
        P=tuple(at(D[k],s+k-1)-at(D[k+1],s+k) for s in range(max(len(D[k]),len(D[k+1]))))
        assert all(c>=0 for c in P),(m,children,p,k,P)
        P=clean(P)
        if P:out[k]=P
    assert hilbert(out)==H[m]
    return out


def local_correction(m,children,p):
    """Closed bad-characteristic correction to rational rooted intervals."""
    out={}; n=len(children)+1
    a=min(children);b=2*a-m
    if n%2==0 or b<2 or not p or b%p:return out
    g=(m-1)+((n-1)//2)*(m-2)-(m-a)
    if a==m:
        addto(out,m,mon(g-m+1));addto(out,m-1,mon(g-m+1,-1))
        return out
    loc=[i+1 for i,c in enumerate(children) if c==a]
    gaps=[j-i for i,j in zip(loc,loc[1:]+[loc[0]+n])]
    q=sum(d%2 for d in gaps)
    loc2=[0]+loc
    q2=sum((j-i)%2 for i,j in zip(loc2,loc2[1:]+[n]))
    if q>=3:
        s=g-a+1
        addto(out,a,mon(s));addto(out,a-1,mon(s,-1))
    elif q2>=3:
        s=g-a
        addto(out,a,add(mon(s),mon(s+1)))
        addto(out,a+1,mon(s,-1));addto(out,a-1,mon(s+1,-1))
    return out


def block_transfer(m,profiles,p):
    if len(profiles)==1:return edge_transfer(m,profiles[0])
    out={}
    for lengths in product(*(tuple(P) for P in profiles)):
        W=(1,)
        for P,l in zip(profiles,lengths):W=mul(W,P[l])
        local=cycle_intervals(m,lengths,p)
        for k,Q in local.items():addto(out,k,mul(W,Q))
    return out


def cactus_profile(m,blocks,decorations,p=0):
    """Rooted connected cactus, blocks given by cyclic vertex lists or edges.

    decorations[v] is a tuple/list of (coefficient, cap) relations. A relation
    is active iff its coefficient is nonzero in the chosen field (p=0: Q).
    """
    N=len(decorations);inc=[[] for _ in range(N)]
    for j,B in enumerate(blocks):
        assert len(B)>=2 and len(set(B))==len(B)
        for v in B:inc[v].append(j)
    visited=set()
    def walk(v,parent=-1):
        assert v not in visited;visited.add(v)
        a=min([m]+[a for r,a in decorations[v] if r and (not p or r%p)])
        out=cap_profile(a)
        for j in inc[v]:
            if j==parent:continue
            B=blocks[j];i=B.index(v);child=B[i+1:]+B[:i]
            profiles=[walk(w,j) for w in child]
            out=tensor(out,block_transfer(m,profiles,p))
        return out
    ans=walk(0)
    assert len(visited)==N
    return ans


def cactus_edges(blocks):
    ans=[]
    for B in blocks:
        if len(B)==2:ans.append(tuple(B))
        else:ans.extend(zip(B,B[1:]+B[:1]))
    return ans


def literal_scalar_profile(m,blocks,decorations):
    from check_mixed_cycle_caps30 import diagonal_columns,unit_smith
    N=len(decorations);edges=cactus_edges(blocks)
    matrices=diagonal_columns(m,(m,)*N,edges=edges)
    by_grade=defaultdict(list)
    for a in product(range(m),repeat=N):by_grade[sum(a)].append(a)
    ans={}
    for g,(n,cols) in matrices.items():
        for i,a in enumerate(by_grade[g]):
            for v,rs in enumerate(decorations):
                for r,c in rs:
                    if r and a[v]>=c:cols.append({i:r})
        ans[g]=unit_smith(n,cols)
    return ans


def check(part="all", graph_index=None):
    from check_mixed_cycle_caps30 import profile,predicted_unscaled
    rng=random.Random(301219)
    local=0;graded=0;corrections=0
    for n,m,rep in ([] if part=="graphs" else [(3,2,12),(3,3,20),(3,4,36),(3,5,50),(3,6,60),(4,4,36),(5,4,40),(5,5,30),(6,3,20),(7,3,16)]):
        for _ in range(rep):
            caps=tuple(rng.randint(1,m) for _ in range(n))
            direct=profile(m,caps)
            expected=clean(direct.get(g,(0,()))[0] for g in range(max(direct)+1))
            assert cycle_free(m,caps)==expected,(m,caps,cycle_free(m,caps),expected)
            assert cycle_torsion(m,caps)==predicted_unscaled(m,caps)
            local+=1;graded+=len(direct)
            child=caps[1:]
            for p in (2,3,5,7):
                Q=cycle_intervals(m,child,0);F=cycle_intervals(m,child,p)
                pred=profile_add(Q,local_correction(m,child,p))
                pred={l:P for l,P in pred.items() if P}
                assert F==pred,(m,child,p,F,pred)
                corrections+=1
        print("PASS local range",m,n,local,graded,corrections,flush=True)
    # Structured and randomized small cacti, arbitrary scalar coefficients.
    graphs=[[(0,1)],[(0,1,2)],[(0,1,2,3)],[(0,1,2),(0,3,4)],
            [(0,1,2),(2,3,4)],[(0,1,2,3),(2,4,5)],
            [(0,1,2,3,4)],[(0,1,2),(2,3),(3,4,5)],[(0,1,2),(1,3,4),(2,5,6)]]
    count=0;field_count=0;totalgrades=0
    for gi,blocks in enumerate(graphs):
        if part=="local" or (graph_index is not None and gi!=graph_index):continue
        N=1+max(v for B in blocks for v in B)
        for m in range(2,7):
            if m**N>600:continue
            cases=[[[] for _ in range(N)], [[(m,m-1)] for _ in range(N)]]
            for _ in range(4):
                cases.append([[(rng.choice([0,1,m,2*m,7]),rng.randrange(m+1))]
                              if rng.randrange(3) else [] for _ in range(N)])
            for dec in cases:
                direct=literal_scalar_profile(m,blocks,dec)
                f=clean(direct.get(g,(0,()))[0] for g in range(max(direct)+1))
                got=hilbert(cactus_profile(m,blocks,dec,0));assert got==f,(m,blocks,dec,got,f)
                totalgrades+=len(direct);count+=1
                for p in (2,3,5,7,11):
                    F=hilbert(cactus_profile(m,blocks,dec,p))
                    expect=clean(direct.get(g,(0,()))[0]+sum(o%p==0 for o in direct.get(g,(0,()))[1]) for g in range(max(direct)+1))
                    assert F==expect,(m,blocks,dec,p,F,expect)
                    field_count+=1
        print("PASS graph",gi,count,totalgrades,field_count,flush=True)
    print('PASS local cycles',local,'grades',graded,'closed interval corrections',corrections,
          'cactus presentations',count,'grades',totalgrades,'field comparisons',field_count,flush=True)


def demo():
    # A long heterogeneous cycle demonstrates the non-enumerative local DP.
    m=8;n=61
    caps=tuple(m-1-(i%3==0) for i in range(n))
    F=cycle_free(m,caps)
    print('long mixed cycle',m,n,'degree',len(F)-1,'free rank',sum(F),'torsion',cycle_torsion(m,caps),flush=True)
    # Chain of triangles with every second articulation given a nonstandard cap.
    m=6;b=40
    blocks=[(2*i,2*i+1,2*i+2) for i in range(b)]
    dec=[[(m,m-1)] if i%4==0 else [] for i in range(2*b+1)]
    Q=hilbert(cactus_profile(m,blocks,dec,0))
    print('triangle-chain vertices',2*b+1,'free rank',sum(Q),flush=True)
    for p in (2,3,5,7):
        F=hilbert(cactus_profile(m,blocks,dec,p));T=sub(F,Q)
        assert all(c>=0 for c in T)
        print('p',p,'primary count',sum(T),'nonzero grades',sum(c>0 for c in T),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--check',action='store_true');ap.add_argument('--demo',action='store_true');ap.add_argument('--part',choices=['all','local','graphs'],default='all');ap.add_argument('--graph-index',type=int);args=ap.parse_args()
    if args.check:check(args.part,args.graph_index)
    if args.demo:demo()
