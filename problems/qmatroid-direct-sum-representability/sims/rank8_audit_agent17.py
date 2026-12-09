"""Independent polynomial-basis GF(4^9) and exact rank audit of A53 candidate."""
from itertools import product, combinations
from collections import Counter
F=4**9
MASK=F-1
T=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
R=4; Z=2

def sc(c,a):
    z=0
    for i in range(9): z |= T[c][(a>>(2*i))&3]<<(2*i)
    return z

def shift(a):
    h=a>>16
    return ((a<<2)&MASK) ^ h ^ (h<<8)

def mul(a,b):
    z=0
    for i in range(8,-1,-1): z=shift(z)^sc((b>>(2*i))&3,a)
    return z

def powr(a,e):
    z=1
    while e:
        if e&1:z=mul(z,a)
        a=mul(a,a); e>>=1
    return z

def inv(a):
    assert a
    return powr(a,F-2)

def deg2(a): return a.bit_length()-1
def rem2(a,b):
    while a and deg2(a)>=deg2(b):a ^= b<<(deg2(a)-deg2(b))
    return a
def gcd2(a,b):
    while b:a,b=b,rem2(a,b)
    return a

# Rabin criterion over F2; degree 9 has sole prime factor 3.
P=(1<<9)|(1<<4)|1
x=2; p=x
for i in range(1,10):
    z=0
    for j in range(p.bit_length()):
        if p>>j&1:z ^= 1<<(2*j)
    p=rem2(z,P)
    if i==3:assert gcd2(p^x,P)==1
assert p==x
# degree 9 odd, extension GF(2^9) linearly disjoint from GF(4).
assert powr(R,F)==R
assert powr(Z,3)==1 and Z!=1

def rank(rows):
    piv={}
    for x in rows:
        for i in sorted(piv,reverse=True):
            c=(x>>(2*i))&3
            if c:x ^= scwide(c,piv[i])
        if x:
            i=(x.bit_length()-1)//2
            piv[i]=scwide((0,1,3,2)[(x>>(2*i))&3],x)
    return len(piv)

def scwide(c,a):
    return sc(c,a&MASK)|(sc(c,a>>18)<<18)
def pack(v): return v[0]|(v[1]<<18)
def addv(v,w):return (v[0]^w[0],v[1]^w[1])
def scalev(c,v):return (sc(c,v[0]),sc(c,v[1]))
def times(r,v):return (mul(r,v[0]),mul(r,v[1]))
def det(v,w):return mul(v[0],w[1])^mul(v[1],w[0])

def projective(n):
    for k in range(n):
        for tail in product(range(4),repeat=n-k-1):yield (0,)*k+(1,)+tail

def lin(co,S):
    a=b=0
    for c,v in zip(co,S):a^=sc(c,v[0]);b^=sc(c,v[1])
    return (a,b)
def tr(a):
    z=0
    for _ in range(9):z^=a;a=powr(a,4)
    assert z<4
    return z
def null(rows,n):
    rows=[list(r) for r in rows]; k=0; piv=[]
    for j in range(n):
        i=next((i for i in range(k,len(rows)) if rows[i][j]),None)
        if i is None:continue
        rows[k],rows[i]=rows[i],rows[k]
        rows[k]=[T[(0,1,3,2)[rows[k][j]]][a] for a in rows[k]]
        for i in range(len(rows)):
            if i!=k and rows[i][j]:rows[i]=[a^T[rows[i][j]][b] for a,b in zip(rows[i],rows[k])]
        piv.append(j);k+=1
    ans=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,p in enumerate(piv):v[p]=rows[i][j]
        ans.append(sum(a<<(2*i) for i,a in enumerate(v)))
    return ans

r=[powr(R,i) for i in range(13)]
A=1^r[6]^sc(Z,r[12]);B=sc(Z,r[2])^r[4]^sc(Z,r[10]);c=r[8];b=mul(mul(B,inv(A)),c);a=mul(r[6],b)^mul(r[4],c)
S=[(1,0),(r[2],a),(r[4],b),(r[6],c),(0,1)]
M=[det(v,w) for v,w in combinations(S,2)]
print('A,B,a,b,c packed',A,B,a,b,c)
print('minors',M)
print('relations',M[0]^M[7],M[1]^sc(Z,M[5])^M[7])
print('rank minors',rank(M),'dim S',rank(map(pack,S)))
SR=[times(t,v) for v in S for t in (1,R,r[2])]
print('rank S+rS+r^2S',rank(map(pack,SR)))
E=[(4**i,0) for i in range(9)]+[(0,4**i) for i in range(9)]
N=null([[tr(det(v,w)) for w in E] for v in SR],18)
D=[(x&MASK,x>>18) for x in N]
print('orthogonal basis',D,'dim',len(D))
print('orthogonality',all(tr(det(v,w))==0 for v in SR for w in D))
print('dual triple rank',rank(pack(times(t,v)) for t in (1,R,r[2]) for v in D))
if len(D)==3:
    U=[lin(co,D) for co in projective(3)]
    print('dual scattered', all(det(v,w) for v,w in combinations(U,2)),len(U))
C=Counter(); fails=[]
for co in projective(5):
    u=lin(co,S); t=[det(u,v) for v in S]; d=rank(t); e=rank(t+[mul(R,x) for x in t]); C[d,e]+=1
    if (d,e)!=(4,8):fails.append((co,d,e))
print('direction ranks',C,'first failures',fails[:8])
# c-independent internal wedge image for all 85 directions of the graph part.
W=S[:4]; h=Counter(); failw=[]
for co in projective(4):
    u=lin(co,W); d=[det(u,v) for v in W]; rr=rank(d+[mul(R,x) for x in d]); h[rank(d),rr]+=1
    if rr<6:failw.append((co,d,rr))
print('internal directions',h, 'fail examples',failw[:5])
D0=[det(v,w) for v,w in combinations(W,2)]
print('D0 ranks',rank(D0),rank(D0+[mul(R,x) for x in D0]))
co=(1,0,0,3,3);u=lin(co,S);dt=[det(u,v) for v in S]
vals={}
for cs in product(range(4),repeat=5):
    val=0
    for k,d in zip(cs,dt):val^=sc(k,d)
    vals.setdefault(val,cs)
for v,cs in vals.items():
    if v and mul(R,v) in vals:
        print('explicit obstruction u,v,w',co,vals[mul(R,v)],cs,'det v,w',mul(R,v),v)
        print('actual vectors',u,lin(vals[mul(R,v)],S),lin(cs,S));break
