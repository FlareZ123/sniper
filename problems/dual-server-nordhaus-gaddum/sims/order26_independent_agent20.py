#!/usr/bin/env python3
"""Independent A20 audit of the actual-order-26 three-anchor certificates.

The original Farkas multiplier indices determine the order of the constraints.
This implementation constructs them independently, with integer arithmetic.
It also recomputes the repair rectangles from their averaging inequalities,
without importing the author's recurrence. The strengthened cover rules are
separately proved in the A20 audit manuscript. No solver or floating point.
"""
from functools import cache
from itertools import product, permutations, combinations, combinations_with_replacement
from math import comb, prod
from fractions import Fraction as Q
from pathlib import Path
import base64, hashlib, json, zlib

@cache
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@cache
def unionprob(n,d,p,q):
    return Q(C(d,p),C(n,p))+Q(C(d,q),C(n,q))-Q(C(d,p+q),C(n,p+q))

@cache
def degree_floor(M,x,opposite,same,anc,d0,l):
    # Residual common-neighbour floors (d0,l,1), global floors (2,1).
    # D is a 3-set dominating the complement; a vertex sees at most 2 D in G.
    tests=[]
    for floors,discount,selected,global_case in (
        ((d0,l,1),0,same,False),((2,1),3-anc,same+anc,True)):
        for k,raw in enumerate(floors,1):
            z=raw-opposite-(min(2,discount) if global_case and k==1 else discount)
            if z<=0:continue
            if k<=x:tests.append((k,z,False))
            for a in range(1,min(selected,k-1)+1):
                if k-a<=x:tests.append((k-a,z,True))
    # Two opposite nonempty H-colour seed sets, drawn disjointly from X
    # and optionally using one fixed same-colour G seed in either/both sets.
    splits=[]
    for a in range(min(same+anc,2)+1):
        for k in range(2,min(x,7-(3-anc)-opposite-a-1)+1):
            z=7-(3-anc)-opposite-a-k
            for p in range(1,k//2+1):
                splits.append((p,k-p,a,z))
    for D in range(1,x+1):
        if any((M-x)*C(D,k)+(0 if outside else x*C(D-1,k))<z*C(x,k)
               for k,z,outside in tests):continue
        ok=True
        for p,q,a,z in splits:
            v=(M-x)*unionprob(x,D,p,q)
            if x>p+q and a<2:
                extra=Q(C(D-1,q),C(x-1,q)) if a else unionprob(x-1,D-1,p,q)
                v+=(x-p-q)*extra
            if v<z:
                ok=False;break
        if ok:return D
    return x+1

@cache
def next_deficit(M,c,opposite,same,anc,d,l):
    best=0
    for x in range(min(M,c),0,-1):
        if x-1<=best:break
        D=degree_floor(M,x,opposite,same,anc,d,l)
        if D<=x:best=max(best,x-D)
    return best

@cache
def repairs(d,l,r,s,x,y,p,q):
    M=23-r-s
    x=min(x,M);y=min(y,M)
    if (p,r,x)>(q,s,y):
        return repairs(d,l,s,r,y,x,q,p)
    if not (x or y):return 0
    if M<=1:return M
    z=min(M,x+y)
    if x:z=min(z,1+repairs(d,l,r+1,s,next_deficit(M,x,s,r,p,d,l),min(y,M-1),p,q))
    if y:z=min(z,1+repairs(d,l,r,s+1,min(x,M-1),next_deficit(M,y,r,s,q,d,l),p,q))
    return z

CAP=(20,9,7,4,2,1,1,1,0,0,0,0,0)
def check_rectangles():
    for y,xmax in enumerate(CAP):
        for x in range(xmax+1):
            assert repairs(8,3,2,1,x,y,0,3)<=4,(x,y)
    for r,s,xmax,ymax,K in ((3,1,2,4,3),(2,1,5,5,4),(3,0,0,11,4),
                            (3,1,0,7,3),(1,1,10,5,5),(1,1,5,6,5)):
        for x in range(xmax+1):
            for y in range(ymax+1):
                assert repairs(9,4,r,s,x,y,0,3)<=K,(r,s,x,y)
    print("PASS independent exact repair rectangles",flush=True)

# The A20 eight-target lemma: a no-cover system has q nontriple rows and
# 20-q pairwise-intersecting triple rows. The displayed extremal vectors
# majorize their degree vectors; the repeat-pair contradiction is exact.
def check_eight_lemma():
    for mins in ([7]*8,[6]+[7]*5+[8]*2):
        for q in range(61-sum(mins)):
            t=20-q
            v=sorted(mins)
            v[0]-=q;v[1]-=q
            v[-1]+=3*t-sum(v)
            assert sum(v)==3*t and min(v)>=0
            slack=sum(C(d,2) for d in v)-C(t,2)
            assert 2*(3*t-28)>3*slack
    print("PASS eight-target convex incidence inequalities",flush=True)

@cache
def comps(total,k):
    if k==1:return ((total,),)
    return tuple((i,)+u for i in range(total+1) for u in comps(total-i,k-1))

PERM=tuple(tuple(sum(1<<p[j] for j in range(3) if m&(1<<j))-1
                 for m in range(1,8)) for p in permutations(range(3)))
@cache
def canon(n):
    return min(tuple(n[j] for j in p) for p in PERM)
@cache
def sub(n):
    return tuple(product(*(range(v+1) for v in n)))
def diff(n,b):
    return tuple(i-j for i,j in zip(n,b))
def intersection(m):
    z=7
    for i,c in enumerate(m,1):
        if c:z&=i
    return z
def need(n,strong):
    h=[]
    for i in range(3):
        m=tuple(c if not j&(1<<i) else 0 for j,c in enumerate(n,1));y=sum(m);cap=CAP[y]
        if y==2 or (y==3 and intersection(m)==0):cap=max(cap,8)
        if strong and (y==2 or y==3 and intersection(m)==0):cap=max(cap,9)
        h.append(max(0,cap+1-n[(1<<i)-1]))
    return tuple(h)

@cache
def pack(n,k,strong):
    return pack_c(canon(n),k,strong)
@cache
def pack_c(n,k,strong):
    z=sum(n);f=n[-1]
    if z<=k:return True
    if k==0:return False
    if z<=2*k and f<=k:return True
    if k>=3 and (z<=6 and f<=5 or z<=7 and f<=3):return True
    singles=n[0]+n[1]+n[3]
    if strong and k>=3 and ((z==8 and (f==0 or f==1 and singles>=2)) or
                             (z==9 and singles==9)):return True
    if z==k+1 and f>=4:return True
    for b in sub(n):
        m=sum(b)
        if (m==1 or m==2 and b[-1]<2 or m==3 and intersection(b)==0) and pack(diff(n,b),k-1,strong):return True
    maxbad=max((sum(b) for b in sub(n) if not pack(diff(n,b),k-1,strong)),default=0)
    return sum(c*(9-i.bit_count()) for i,c in enumerate(n,1))>20*maxbad

def columns(n):
    bad=[b for b in sub(n) if not pack(diff(n,b),3,False)]
    active=[i for i in range(7) if n[i]]
    return [(-1,b) for b in bad]+[(i,b) for i in active for b in bad if b[i]]
def row_constraints(n):
    # Multipliers refer to author order; construct each inequality via the
    # open/closed count meaning of a single candidate rather than transposing
    # the author's matrix generator.
    A=[i for i,v in enumerate(n) if v]
    pairs=[];triples=[]
    for i,j in combinations_with_replacement(A,2):
        size=prod(C(n[k],(i,j).count(k)) for k in set((i,j)))
        r=3-((i+1)&(j+1)).bit_count()
        if size and r:pairs.append((i,j,size,r))
    for I in combinations_with_replacement(A,3):
        if intersection(tuple(I.count(k) for k in range(7))):continue
        size=prod(C(n[k],I.count(k)) for k in set(I))
        if size:triples.append((I,size))
    eq=[8]+[n[i] for i in A]+[0 for i,j in combinations(A,2)]
    rhs=[-n[i]*(9-(i+1).bit_count()) for i in A]+[-10*size*r for i,j,size,r in pairs]+[-size for I,size in triples]+eq+[-v for v in eq]
    def vector(own,b):
        o=tuple(v-int(own==i) for i,v in enumerate(b))
        out=[-b[i] for i in A]
        for i,j,size,r in pairs:
            count=C(o[i],2) if i==j else o[i]*o[j]
            out.append(-(10 if own<0 else 9)*count)
        for I,size in triples:
            out.append(-prod(C(o[i],I.count(i)) for i in set(I)))
        e=[int(own<0)]+[int(own==i) for i in A]+[int(own==i)*o[j]-int(own==j)*o[i] for i,j in combinations(A,2)]
        return out+e+[-v for v in e]
    return rhs,vector

def check_profiles():
    root=Path(__file__).parent
    raw=zlib.decompress(base64.b64decode((root/"order26_final_farkas_agent75.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()=="06ca649a4e6762a642423b5afe09af757fd3df25c03dc6b46259c327dbec72c7"
    data=json.loads(raw);certs={tuple(n):w for n,w in data}
    assert len(data)==len(certs)==112
    profiles={canon(n) for n in comps(12,7)}
    old=[n for n in profiles if sum(need(n,False))<=8]
    new=[n for n in profiles if sum(need(n,True))<=8]
    ro={n for n in old if not pack(n,4,False)}
    rn={n for n in new if not pack(n,4,True)}
    endpoints={(0,1,0,5,0,0,6),(0,2,0,4,0,0,6)}
    assert len(profiles)==3393 and len(old)==2130 and len(ro)==114
    assert max(n[-1] for n in old)==6 and ro==set(certs)|endpoints and not set(certs)&endpoints
    assert len(new)==2036 and len(rn)==97 and rn<=ro
    assert rn-set(certs)=={(0,1,0,5,0,0,6)}
    checked=0
    for n,w in certs.items():
        rhs,vec=row_constraints(n)
        assert w and len({i for i,k in w})==len(w)
        assert all(type(i)==type(k)==int and 0<=i<len(rhs) and k>0 for i,k in w)
        assert sum(k*rhs[i] for i,k in w)<0
        for own,b in columns(n):
            col=vec(own,b)
            assert len(col)==len(rhs) and sum(k*col[i] for i,k in w)>=0,(n,own,b)
            checked+=1
    assert checked==25451
    print("PASS original 112 exact Farkas witnesses, 25451 columns",flush=True)
    print("PASS strengthened screen 2036 profiles, 1939 packing successes, 96 old witnesses plus one analytic endpoint",flush=True)

if __name__=="__main__":
    from nine_cover_agent20 import certify
    certify()
    check_eight_lemma()
    check_rectangles()
    check_profiles()
