"""Exact rationality certificate for relative length-four separable classes.
For all 256 subsets of the eight length-four patterns containing 231,
compute the short-profile equations over Q(t), x=t(1-t), and disprove
rationality either by nonsquare discriminant or by Galois conjugation.
Tested with SymPy 1.14.0.
"""
from itertools import combinations
from functools import lru_cache
from math import isqrt
from sympy import QQ
from sympy.polys.fields import field
from collections import Counter


def std(p):
    z={a:i+1 for i,a in enumerate(sorted(p))}
    return tuple(z[a] for a in p)


def contains(p,q):
    return any(std(s)==q for s in combinations(p,len(q)))


def split(p,s):
    n=len(p)
    for i in range(1,n):
        if (max(p[:i])==i if s==0 else min(p[:i])==n-i+1):
            yield std(p[:i]),std(p[i:])


@lru_cache(None)
def sep(n):
    if n==1:return [(1,)]
    v=set()
    for i in range(1,n):
        for a in sep(i):
            for b in sep(n-i):
                v.add(a+tuple(x+i for x in b))
                v.add(tuple(x+n-i for x in a)+b)
    return sorted(v)

P=[p for n in range(1,4) for p in sep(n)]
B=[p for p in sep(4) if contains(p,(2,3,1))]
bit={p:1<<i for i,p in enumerate(P)}
rules=[[(bit[a],bit[b],bit[p]) for p in P for a,b in split(p,s)] for s in range(2)]
forbid=[[(bit[a],bit[b],1<<i) for i,p in enumerate(B) for a,b in split(p,s)] for s in range(2)]


def cross(a,b,s,rules):
    out=0
    for u,v,w in rules[s]:
        if a&u and b&v:out|=w
    return out


def profiles():
    v=[bit[(1,)]]; seen=set(v)
    i=0
    while i<len(v):
        p=v[i]; i+=1
        for q in v[:i]:
            for s in range(2):
                for r in [p|q|cross(p,q,s,rules),p|q|cross(q,p,s,rules)]:
                    if r not in seen:
                        seen.add(r); v.append(r)
    return sorted(v,key=lambda p:(p.bit_count(),p))

V=profiles();K=len(V);ix={p:i for i,p in enumerate(V)}
assert V[0]==bit[(1,)] and V[-1]==(1<<len(P))-1
# Each transition: parent short profile and bitset of crossing forbidden patterns.
trans=[[(i,j,ix[p|q|cross(p,q,s,rules)],cross(p,q,s,forbid))
        for i,p in enumerate(V) for j,q in enumerate(V)] for s in range(2)]
bypar=[[[] for p in V] for s in range(2)]
for s in range(2):
    for i,j,p,f in trans[s]:bypar[s][p].append((i,j,f))

F,t=field('t',QQ);x=t*(1-t);zero=F.zero;one=F.one


def at(f,a):
    # FracElement evaluation via its numerator and denominator polynomials.
    return f.numer.evaluate(t.numer,a)/f.denom.evaluate(t.numer,a)


def sqrtQ(a):
    a=QQ.convert(a)
    n,d=int(a.numerator),int(a.denominator)
    if n<0:return None
    u,v=isqrt(n),isqrt(d)
    if u*u==n and v*v==d:return QQ(u,v)
    return None


def sqrt_poly(p):
    # Return square root in Q[t], or None, using square-free decomposition.
    if not p:return p
    c,factors=p.sqf_list()
    k=sqrtQ(c)
    if k is None or any(e%2 for q,e in factors):return None
    q=p.ring.ground_new(k)
    for a,e in factors:q*=a**(e//2)
    assert q*q==p
    return q


def sqrt_field(a):
    p,q=sqrt_poly(a.numer),sqrt_poly(a.denom)
    if p is None or q is None:return None
    b=F(p)/F(q)
    assert b*b==a
    return b


def polycoef(params):
    # For exact-profile total T=A+B.  A=a+u*T+(v+d*T)*B.
    # B=b+w*T+(z+e*T)*A.  At most one of d,e is 1.
    (a,u,v,d),(b,w,z,e)=params
    if e:
        a,u,v,d,b,w,z,e=b,w,z,e,a,u,v,d
    assert not e
    return (-(1+z)*a-(1+v)*b, (1+z)*(1-u)-(1+v)*(w+z)-d*b, -d*(w+z))


def root_in_field(q):
    c,b,a=q
    assert at(b,QQ(0))==1 and at(c,QQ(0))==0
    if not c:return zero
    if not a:return -c/b
    disc=b*b-4*a*c
    r=sqrt_field(disc)
    if r is None:return None
    if at(r,QQ(0))==-1:r=-r
    assert at(r,QQ(0))==1
    y=-2*c/(b+r)
    assert a*y*y+b*y+c==0
    return y


# For profile p, patterns with missing length-3 subpatterns cannot occur.
relevant=[sum(1<<j for j,b in enumerate(B) if all(p&bit[std(c)] for c in combinations(b,3))) for p in V]


def state(p,mask):
    return state_cached(p,mask&relevant[p])


@lru_cache(None)
def state_cached(p,mask):
    if p==0:return x,zero,zero
    params=make_params(p,mask)
    q=polycoef(params);y=root_in_field(q)
    assert y is not None, ('unexpected extension on proper short profile',mask,p,q)
    signs=[]
    for s in range(2):
        a,u,v,d=params[s]
        signs.append((a+(u+v)*y+d*y*y)/(1+v+d*y))
    assert signs[0]+signs[1]==y
    return y,*signs


def make_params(p,mask):
    params=[]
    for s in range(2):
        a=u=v=zero;d=0
        for i,j,f in bypar[s][p]:
            if mask&f:continue
            if i==p and j==p:d=1
            elif i==p:v+=state(j,mask)[0]
            elif j==p:
                si=state(i,mask);u+=si[0]-si[s+1]
            else:
                si=state(i,mask);a+=(si[0]-si[s+1])*state(j,mask)[0]
        params.append((a,u,v,d))
    return params


def states(mask):
    k=sum((state(p,mask)[0] for p in range(K-1)),zero)
    params=make_params(K-1,mask)
    if not mask:return k,None,params
    return k,polycoef(params),params


def shifted(q,k):
    # If T=F_C-k, polynomial q(T)=0 gives q(F_C-k)=0.
    c,b,a=q
    return (c-b*k+a*k*k,b-2*a*k,a)


def check(mask,verbose=False):
    k,q,params=states(mask)
    if q is None:return 'full-separable-known',None
    y=root_in_field(q)
    if y is not None:
        f=k+y
        # Galois conjugation t -> 1-t, fixing x=t(1-t).
        for s in [QQ(1,10),QQ(1,11),QQ(1,13),QQ(1,17),QQ(1,19),QQ(1,23),QQ(1,29)]:
            try:a,b=at(f,s),at(f,1-s)
            except ZeroDivisionError:continue
            if a!=b:return 'quadratic-field-noninvariant',(str(s),str(a),str(b))
        return 'UNKNOWN-rational-candidate',f
    # Irreducible quadratic over Q(t); exact square test was already done.
    # Independently certify with a nonsquare rational discriminant value.
    c,b,a=q;disc=b*b-4*a*c
    # Monic minimal polynomial of total F_C over Q(t).
    c0,c1,c2=shifted(q,k)
    monic=[c0/c2,c1/c2]
    witness=None
    for s in [QQ(1,i) for i in range(7,101)]:
        try:v=at(disc,s)
        except ZeroDivisionError:continue
        if sqrtQ(v) is None:
            witness=(str(s),str(v));break
    assert witness is not None, ('need explicit nonsquare evaluation',mask)
    for i,f in enumerate(monic):
        # Exact comparison as rational functions, not a heuristic sample.
        fbar=F(f.numer.compose(t.numer,1-t.numer))/F(f.denom.compose(t.numer,1-t.numer))
        if fbar!=f:
            for s in [QQ(1,j) for j in range(7,101)]:
                try:v,w=at(f,s),at(f,1-s)
                except ZeroDivisionError:continue
                if v!=w:return 'degree-4',(witness,i,str(s),str(v),str(w))
            raise AssertionError(('need noninvariance evaluation',mask))
    return 'degree-2-other-quadratic',witness

if __name__=='__main__':
    import sys,time
    start=time.time();counts=Counter();out=[]
    print('short profiles',K,'basis',[ ''.join(map(str,p)) for p in B],flush=True)
    masks=range(256) if len(sys.argv)==1 else map(int,sys.argv[1:])
    for m in masks:
        typ,w=check(m);counts[typ]+=1;out.append((m,typ,w))
        if typ.startswith('UNKNOWN') or len(out)%32==0:print(m,typ,str(w)[:300], 'elapsed',time.time()-start,flush=True)
    print('result',counts,'elapsed',time.time()-start,flush=True)
    if len(sys.argv)==1:
        assert counts=={'quadratic-field-noninvariant':222,'degree-2-other-quadratic':27,'degree-4':6,'full-separable-known':1}
        assert [m for m,typ,w in out if typ=='degree-4']==[1,2,8,16,64,96]
    with open('sep_length4_cert_agent1.tsv','w') as f:
        for m,typ,w in out:print(m,typ,w,sep='\t',file=f)
