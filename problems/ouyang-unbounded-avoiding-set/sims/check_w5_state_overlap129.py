#!/usr/bin/env python3
"""Exact standard-library replay of W5 local primitive-event moment duals.

The numeric LP is not trusted. Each row is a nonnegative exact integer
combination of local-word nonnegativity (or an exact local-word maximum).
All joint events are identified only by translations, the eight coefficient
permutations, reflection with side swap, and idempotence. See proof note.
"""
import base64,collections,functools,gzip,itertools,json,sys
from fractions import Fraction
Z=(0,0,0,0)
T=((1,0,0,0),(0,1,0,0),(0,0,1,0),Z,(0,0,0,1),(2,2,1,-2))
REL=(2,2,1,-2,-2,-1)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def lin(x,cols):return tuple(sum(x[k]*cols[k][j] for k in range(4)) for j in range(4))
PERMS=[]
for p in itertools.permutations(range(6)):
    if tuple(REL[i] for i in p) not in (REL,tuple(-v for v in REL)):continue
    B=T[p[3]];cols=tuple(sub(T[p[i]],B) for i in (0,1,2,4))
    assert all(lin(T[i],cols)==sub(T[p[i]],B) for i in range(6))
    PERMS.append((p,B,cols))
assert len(PERMS)==8

def flags(i):
    assert 0<=i<8
    if i<6:
        t=T[i];d={(0,Z):1,(1,neg(t)):1}
        for s in T:
            if s!=t:d[1,neg(s)]=0;d[0,sub(s,t)]=0
    elif i==6:d={(0,Z):1};d.update({(1,neg(s)):0 for s in T})
    else:d={(1,Z):1};d.update({(0,s):0 for s in T})
    return d
EF=tuple(flags(i) for i in range(8))
@functools.lru_cache(None)
def compatible(i,j,w):
    return all(EF[i].get((s,add(x,w)),b)==b for (s,x),b in EF[j].items())

def event(v,s):
    side,x=v;assert 0<=s<7
    return (s,x) if side==0 else (s,add(x,T[s])) if s<6 else (7,x)

def norm(events):
    e=tuple(sorted(set(events)))
    return tuple((i,sub(x,e[0][1])) for i,x in e) if e else ()

@functools.lru_cache(None)
def images(v):
    i,x=v;out=[]
    for reflect in (False,True):
        if reflect:j=i if i<6 else 13-i;w=add(neg(x),T[i] if i<6 else Z)
        else:j,w=i,x
        for p,B,cols in PERMS:
            out.append((p[j] if j<6 else j,sub(lin(w,cols),B if j==7 else Z)))
    return tuple(out)

@functools.lru_cache(None)
def canonical_norm(e):
    return min(norm(p) for p in zip(*(images(v) for v in e))) if e else ()
def canonical(events):return canonical_norm(norm(events))

def decode(code,n):
    assert type(code)==int and 0<=code<8**n
    return tuple((code//8**i)%8 for i in range(n))

def good(e):
    return all(compatible(i,j,sub(y,x)) for (i,x),(j,y) in itertools.combinations(e,2))

def events(P,w):return tuple(event(v,s) for v,s in zip(P,w) if s<7)

# Minus the probability of one exact local word. Its unspecified/empty
# slots are complements of the seven mutually exclusive occupied states.
@functools.lru_cache(None)
def negative_word(P,w):
    base=events(P,w);assert good(base)
    empty=tuple(v for v,s in zip(P,w) if s==7)
    out=collections.Counter()
    for states in itertools.product(range(8),repeat=len(empty)):
        e=base+events(empty,states)
        if good(e):
            k=canonical(e);n=sum(s<7 for s in states)
            out[k]+=1 if n%2 else -1
    return {k:v for k,v in out.items() if v}

def check_shape(raw):
    P=tuple((s,tuple(x)) for s,x in raw)
    assert 1<=len(P)<=6 and len(set(P))==len(P)
    assert all(type(s)==int and s in (0,1) and len(x)==4 and all(type(y)==int for y in x) for s,x in P)
    return P

def verify(cert):
    D=cert['scale'];assert type(D)==int and D>0
    Ps=tuple(check_shape(p) for p in cert['shapes'])
    C=collections.Counter();rhs=0
    for p,code,w in cert['rows']:
        assert type(p)==int and 0<=p<len(Ps) and type(w)==int and w>0
        for k,v in negative_word(Ps[p],decode(code,len(Ps[p]))).items():C[k]+=w*v
    # The target is the common average occupation of one side.
    target=collections.Counter({canonical(((i,Z),)):m*D for i,m in [(0,4),(2,2),(6,1)]})
    residual=collections.Counter(target);residual.subtract(C)
    # Empty conjunction has probability exactly one. All other moments
    # lie in [0,1]. Positive residuals therefore cost at most themselves.
    upper=rhs+residual[()]+sum(max(0,v) for k,v in residual.items() if k)
    assert upper==cert['upper'],(upper,cert['upper'])
    assert 2*upper>D # this certificate is a finite density bound, not exclusion
    bound=Fraction(D,2*upper-D)
    assert bound>=87
    print('EXACT PASS',len(cert['rows']),'rows',len(Ps),'patches',
          'density <=',Fraction(upper,D),'N/delta >=',bound,'=',float(bound))
    return bound

if __name__=='__main__':
    with open(sys.argv[1],'rb') as f:raw=f.read()
    cert=json.loads(gzip.decompress(base64.b64decode(raw)))
    verify(cert)
