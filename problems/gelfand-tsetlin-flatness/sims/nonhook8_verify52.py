#!/usr/bin/env python3
"""Exact replay of eight-mark affine certificates. Requires Python 3 + NumPy.
NumPy operations aggregate bounded integers only; Fraction and Python ints
reconstruct and check all actual relations. No modular/floating rank claim.
"""
import base64,gzip,json,itertools as it,math,functools as ft,collections as co,sys
from fractions import Fraction as Q
import numpy as np
from nonhook8_data import DATA
K=8;N=math.factorial(K)
P=np.array(list(it.permutations(range(K))),dtype=np.int16);INV=np.argsort(P,axis=1).astype(np.int16)
WEIGHTS=[math.factorial(K-i-1) for i in range(K)]

def cycles(p):
    seen=0;out=[]
    for i in range(K):
        if seen>>i&1:continue
        c=0;j=i
        while not(c>>j&1):c|=1<<j;j=int(p[j])
        seen|=c;out.append(c)
    return tuple(out)
C=[cycles(p) for p in P];CTS=[tuple(sorted(m.bit_count() for m in c)) for c in C]
SP=sorted(set(C));SID={c:i for i,c in enumerate(SP)};IDX=np.array([SID[c] for c in C],np.int64)
assert len(SP)==4140

def sign(p):return (-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
@ft.lru_cache(None)
def powercoeff(ct,t):
    if min(t,default=0)<0:return 0
    if not ct:return int(not any(t))
    z=ct[-1]
    return sum(powercoeff(ct[:-1],t[:i]+(v-z,)+t[i+1:]) for i,v in enumerate(t) if v>=z)
@ft.lru_cache(None)
def chi(mu,ct):
    # Frobenius coefficient of Vandermonde times product of power sums.
    return sum(sign(p)*powercoeff(ct,tuple(mu[i]+p[i]-i for i in range(len(mu)))) for p in it.permutations(range(len(mu))))
def hookdim(mu):
    return N//math.prod(a-j+sum(b>j for b in mu[i+1:]) for i,a in enumerate(mu) for j in range(a))
@ft.lru_cache(None)
def compose(t):
    a=P[t][INV];z=np.zeros(N,np.int64)
    for i in range(K-1):z+=np.sum(a[:,i:i+1]>a[:,i+1:],axis=1,dtype=np.int64)*WEIGHTS[i]
    assert np.min(z)==0 and np.max(z)==N-1
    return z

def character_rows(mu,taus):
    ch=np.array([chi(mu,ct) for ct in CTS],np.int64)
    assert ch[0]==hookdim(mu) and int(ch@ch)==N and np.max(np.abs(ch))<=N
    rows={}
    for t in taus:
        a=np.zeros(len(SP),np.int64);np.add.at(a,IDX,ch[compose(t)]);rows[t]=a
    return rows

def target(b,l,m):
    d=l-len(b);z=(0,)*d
    return tuple((v,)+z for v in b)+tuple((m,)+tuple(int(j<=i) for j in range(d)) for i in range(d))

def earlier(v,t):
    if len(v)!=len(t):return len(v)<len(t)
    # Match distinct output parts to an initial segment of target parts,
    # coefficientwise <=, with at least one strictly smaller constant.
    states={0}
    for u in t:
        nxt=set()
        for mask in states:
            for i,a in enumerate(v):
                if mask>>i&1 or any(x>y for x,y in zip(a,u)):continue
                if a[0]<u[0]:return True
                nxt.add(mask|1<<i)
        states=nxt
        if not states:return False
    return False

def full_groups(arcs):
    q=len(arcs[0]);s=[(0,)*q]*256
    for a in range(1,256):
        bit=a&-a;s[a]=tuple(x+y for x,y in zip(s[a^bit],arcs[bit.bit_length()-1]))
    keys=[];ids={};g=[]
    for cs in SP:
        v=tuple(sorted(s[a] for a in cs));j=ids.setdefault(v,len(keys))
        if j==len(keys):keys.append(v)
        g.append(j)
    return keys,np.array(g,np.int64)

def add(a,b,c=1):
    for u,v in b.items():
        x=a.get(u,0)+c*v
        if x:a[u]=x
        else:a.pop(u,None)

def witness(rr):
    # Exact fraction elimination, target column 0 last. The selected rows
    # suffice to span e_0; reconstruct the unique integerized witness.
    basis={}
    for i,r in enumerate(rr):
        a={u:Q(int(v)) for u,v in enumerate(r) if v};w={i:Q(1)}
        while a:
            u=max(a);v=a[u]
            if u not in basis:
                a={j:x/v for j,x in a.items()};w={j:x/v for j,x in w.items()};basis[u]=(a,w)
                if u==0:
                    assert a=={0:Q(1)}
                    den=math.lcm(*(x.denominator for x in w.values()))
                    return den,{j:int(x*den) for j,x in w.items()}
                break
            x,y=basis[u];add(a,x,-v);add(w,y,-v)
    raise AssertionError('no exact pure target witness')

def localpart(c):
    c=abs(c)
    for p in (2,3,5,7):
        while c and c%p==0:c//=p
    return c

def verify_one(t,arcs,taus,rows):
    arcs=tuple(map(tuple,arcs));q=len(t[0]);assert len(arcs)==K
    assert all(len(a)==q and a[0]>0 and min(a)>=0 for a in arcs)
    assert tuple(map(sum,zip(*arcs)))==tuple(map(sum,zip(*t)))
    keys,ids=full_groups(arcs);tv=tuple(sorted(t));assert tv in keys
    ix=keys.index(tv);keep=[ix]+[j for j,v in enumerate(keys) if j!=ix and not earlier(v,t)]
    full=[]
    for tau in taus:
        r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[tau]);full.append(r)
    # All raw values <= N^2, far below int64 capacity.
    den,w=witness([r[keep] for r in full]);out=co.Counter()
    for i,c in w.items():
        for j,v in enumerate(full[i]):
            if v:out[j]+=c*int(v)
    assert out[ix]==den and all(j==ix or not c or earlier(keys[j],t) for j,c in out.items())
    return den,len(w)

def overlap(f,g):
    b,l,m=f;c,k,n=g
    if l!=k:return False
    if len(b)>len(c):b,c,m,n=c,b,n,m
    return c[:len(b)]==b and all(x>=m for x in c[len(b):])

def pmul(a,b):
    c=co.Counter()
    for i,x in a.items():
        for j,y in b.items():c[i+j]+=x*y
    return {i:x for i,x in c.items() if x}
@ft.lru_cache(None)
def cleared(b,r,s=0):
    p={b:1}
    for i in range(1,8):
        for _ in range(2-int(i<=r)-int(i<=s)):p=pmul(p,{0:1,i:-1})
    return p

def noncontain(mu):
    p={}
    for i,c in enumerate(mu):
        for r in range(i+1):
            for vv in it.combinations_with_replacement(range(c,mu[0]),i-r):
                v=vv[::-1]
                if all(v[j]>=mu[r+j] for j in range(len(v))):add(p,cleared(r*mu[0]+sum(v),r,c-1))
    return p
# Each tuple (coefficient, shift, Q-index) specifies c*t^b*Q_d.
DEF={
 '62':[], '53':[(1,17,4)], '44':[(1,20,5)],
 '521':[(1,11,2),(-1,14,2)],
 '431':[(1,11,4),(-1,13,4),(-1,14,4),(-1,15,4),(2,16,4),(1,17,4),(1,18,4),(-1,20,4)],
 '422':[(1,12,4),(-1,15,4),(1,19,4)],
 '4211':[(1,11,4),(2,12,4),(-3,14,4),(-3,15,4),(2,17,4),(3,18,4),(2,19,4),(-1,20,4),(-2,21,4)],
 '332':[(1,16,4),(1,17,4)]}

def verify(key,recs):
    mu=tuple(map(int,key));taus={t for b,l,m,zz in recs for a,ts in zz for t in ts};rows=character_rows(mu,taus)
    fam=[];nf=ni=nr=0
    for b,l,m,zz in recs:
        b=tuple(b);assert 0<=len(b)<=l<8 and tuple(sorted(b))==b and (not b or b[-1]<=m) and m>=1
        assert sum(b)+(l-len(b))*m>=8
        assert all(not overlap((b,l,m),f) for f in fam)
        fam.append((b,l,m));t=target(b,l,m);den=[]
        for arcs,ts in zz:
            c,w=verify_one(t,arcs,ts,rows);den.append(c);ni+=1;nr+=w
        assert localpart(math.gcd(*den))==1;nf+=1
    r={}
    for l in range(8):add(r,cleared(l,l))
    for b,l,m in fam:add(r,cleared(sum(b)+(l-len(b))*m,l-len(b)),-1)
    add(r,noncontain(mu),-1);rhs={}
    for c,b,d in DEF[key]:add(rhs,cleared(b,d),c)
    assert r==rhs
    print('PASS',key,'families',nf,'identities',ni,'weighted rows',nr,'exact cleared Hilbert numerator',flush=True)

if __name__=='__main__':
    D=json.loads(gzip.decompress(base64.b64decode(DATA)))
    for key in (sys.argv[1:] or list(D)):verify(key,D[key])
