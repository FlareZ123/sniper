"""Exact polynomial identities, exotic quotient multiplicities, and projective shape reduction."""
import itertools as I, math, sys
from collections import defaultdict
from fractions import Fraction as F


def matchings(S):
    if not S:
        yield ()
        return
    for j in S[1:]:
        for m in matchings(tuple(i for i in S[1:] if i != j)):
            yield ((S[0],j),)+m
ms=list(matchings(tuple(range(6))))
ps=[P for P in I.combinations(range(15),5) if len(set(e for i in P for e in ms[i]))==15]
signs=[(-1)**sum(a>b for i,a in enumerate(sum(m,())) for b in sum(m,())[i+1:]) for m in ms]
assert len(ms)==15 and len(ps)==6
pp=[tuple(i for i,p in enumerate(ps) if j in p) for j in range(15)]
assert set(pp)==set(I.combinations(range(6),2))

def index(m): return ms.index(tuple(sorted(tuple(sorted(e)) for e in m)))

def add(*polys):
    z=defaultdict(int)
    for p in polys:
        for a,b in p.items(): z[a]+=b
    return {a:b for a,b in z.items() if b}

def scale(p,c): return {a:b*c for a,b in p.items() if b*c}

def mul(p,q):
    z=defaultdict(int)
    for a,b in p.items():
        for c,d in q.items(): z[tuple(x+y for x,y in zip(a,c))]+=b*d
    return {a:b for a,b in z.items() if b}

# Universal identities over Z[x_0,...,x_5], by exact coefficient comparison.
xs=[{tuple(int(i==j) for j in range(6)):1} for i in range(6)]
fs=[]
for m,sg in zip(ms,signs):
    f={(0,)*6:sg}
    for i,j in m: f=mul(f,add(xs[i],scale(xs[j],-1)))
    fs.append(f)
ys=[add(*(fs[j] for j in p)) for p in ps]
assert not add(*ys)
assert not add(*(mul(mul(y,y),y) for y in ys))
for j,(a,b) in enumerate(pp):
    assert add(ys[a],ys[b])==scale(fs[j],4)
    assert (-signs[j]>0)==((a==1 and b>=2) or (a==2 and b>=3))

# Check coinvariant characters from the product formula, and quotient grade multiplicities.
def cyc(g):
    seen=set();c=[]
    for i in range(6):
        if i not in seen:
            j=i;n=0
            while j not in seen:
                seen.add(j);n+=1;j=g[j]
            c.append(n)
    return tuple(sorted(c))

def char(c):
    q=[1]+[0]*7
    for i in range(1,7):
        for j in range(7,i-1,-1): q[j]-=q[j-i]
    for i in c:
        for j in range(i,8): q[j]+=q[j-i]
    return q

muls=[[0]*8 for _ in range(2)];tally=defaultdict(int)
for g in I.permutations(range(6)):
    if sum(g[i]>g[j] for i in range(6) for j in range(i+1,6))%2:continue
    c=cyc(g);q=char(c);tally[c]+=1
    pmap=[index(tuple((g[i],g[j]) for i,j in m)) for m in ms]
    fixed_pentads=sum(tuple(sorted(pmap[i] for i in p))==p for p in ps)
    fixed_letters=sum(i==j for i,j in enumerate(g))
    for h,f in enumerate((fixed_letters,fixed_pentads)):
        for j in range(8):muls[h][j]+=f*q[j]
assert muls==[[360*x for x in (1,1,1,1,1,1,0,0)],[360*x for x in (1,0,0,1,0,1,2,1)]]
print('universal cubic identities and quotient multiplicities PASS')
for c in sorted(tally):print('cycle type',c,'size',tally[c],'grades',char(c))


def proj(y):
    f=[y[a]+y[b] for a,b in pp]
    ts=[None,F(0),F(1)]
    for j in (3,4,5):
        rest=tuple(k for k in range(3,6) if k!=j)
        a=index(((0,2),(1,j),rest));b=index(((0,j),(1,2),rest))
        ts.append(F(f[a]*signs[b],f[b]*signs[a]))
    if not 1<ts[3]<ts[4]<ts[5]:return None
    fs=[signs[i]*math.prod(1 if j==0 else ts[j]-ts[k] for j,k in m) for i,m in enumerate(ms)]
    if not all(fs[i]*f[0]==fs[0]*f[i] for i in range(15)):return None
    return ts

A=[list(map(int,l.split())) for l in open(sys.argv[1])]
Y=[list(map(int,l.split())) for l in open(sys.argv[2])]
out=[]
for m,delta,*y in Y:
    C=[a for a in A if delta*abs(math.prod(a[3]-a[j] for j in (5,6,7)))%m==0]
    M=max(6*abs(math.prod(a[1]-a[j] for j in range(2,6))) for a in C)
    B=math.isqrt(2*M);T=set()
    for bc in set(I.permutations(y[1:3])):
        for de in set(I.permutations(y[3:])):
            t=proj([y[0],*bc,*de])
            if t:T.add(tuple(t[3:]))
    for t in sorted(T):out.append((m,delta,B,t,tuple(y)))
print('vectors with ordered shape',len({a[4] for a in out}),'projective shapes',len(out))
S=0
with open(sys.argv[3],'w') as w:
    for m,delta,B,t,y in out:
        U=B
        for r in t[:2]:
            bound=F(B*r.numerator*(r.numerator-r.denominator),1)/(1-r/t[-1])
            U=min(U,math.isqrt(bound.numerator//bound.denominator))
        S+=U*U//2
        w.write(' '.join(map(str,[m,delta,B,U,*sum(((a.numerator,a.denominator) for a in t),()),*y]))+'\n')
print('sum U^2/2',S)
