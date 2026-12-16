"""Exact certificates for the last D=20 cone profile (40,19,24,18,22).
Python 3 standard library only.  See q1-cone-final-agent63.md for derivations.
All interval pruning is rational and rounded outwards; no floating point tests.
"""
from fractions import Fraction as Q
from itertools import product, combinations, combinations_with_replacement
from collections import Counter, defaultdict
from functools import lru_cache

P=37
N=(18,22); n=((8,11),(9,15)); f=((9,11),(9,6))
t=Q(1,40); q=(Q(1,20),Q(1,25)); h=Q(1,475)
c=[[1/(1-a-b) for b in q] for a in q]
cs=[1/(1-t-a) for a in q]
b=[cs[i]+sum(n[i][j]*c[i][j] for j in range(2)) for i in range(2)]
lam=[b[i]+c[i][i] for i in range(2)]
D=[(1-t-a)*(a+t-h) for a in q]
U=[[(1-2*t)*(t-h/2)+(a-t)*(a2-t) for a2 in q] for a in q]
delta=[D[i]-U[i][i] for i in range(2)]
M=[[cs[0]+11*c[0][1],-11*c[0][1]],[-9*c[0][1],cs[1]+9*c[0][1]]]
det=M[0][0]*M[1][1]-M[0][1]*M[1][0]
Qinv=[[M[1][1]/det,-M[0][1]/det],[-M[1][0]/det,M[0][0]/det]]
Z=[[N[j]*U[i][j]+(delta[i] if i==j else 0)-Qinv[i][j] for j in range(2)] for i in range(2)]
C0=[[b[i]*U[i][j]-sum(n[i][r]*c[i][r]*U[r][j] for r in range(2)) for j in range(2)] for i in range(2)]
C1=[[C0[i][j]+sum(c[i][r]*Z[j][r] for r in range(2)) for j in range(2)] for i in range(2)]
assert all(x>0 for row in C0 for x in row)
# General interval and common-neighbor count refinement.
L=[[Q(0) for _ in range(2)] for _ in range(2)]
V=[[min(U[i][j],C1[i][j]/lam[i],C1[j][i]/lam[j]) for j in range(2)] for i in range(2)]
counts={}
for i,j,e in product(range(2),range(2),range(2)):
    bounds=[]
    for r in range(2):
        nr=N[r]-(i==r)-(j==r)
        a=f[i][r]-e*(r==j); a2=f[j][r]-e*(r==i)
        bounds.append(range(max(0,a+a2-nr),min(a,a2)+1))
    counts[i,j,e]=list(product(*bounds))
scale=10**14
def down(x): return Q(x.numerator*scale//x.denominator,scale)
def up(x): return -down(-x)
def sum_bounds(j,r,k):
    return max(k*L[r][j],Z[j][r]-(f[j][r]-k)*V[r][j]), min(k*V[r][j],Z[j][r]-(f[j][r]-k)*L[r][j])
def interval(i,j,e,ns):
    a=a2=Q(0)
    for r,k in enumerate(ns):
        x,y=sum_bounds(j,r,k);a+=c[i][r]*x;a2+=c[i][r]*y
    if e:return (C1[i][j]-a2)/lam[i],(C1[i][j]-a)/lam[i]
    target=C1[i][j]-c[i][j]*delta[j]
    return (Q(0),Q(0)) if a<=target<=a2 else (Q(1),Q(0))
for _ in range(100):
    old=(tuple(map(tuple,L)),tuple(map(tuple,V)));nc={};new={}
    for i,j,e in product(range(2),range(2),range(2)):
        if i>j:continue
        vals=[]
        for ns in counts[i,j,e]:
            a,a2=interval(i,j,e,ns);x,y=interval(j,i,e,ns)
            lo=max(a,x,L[i][j] if e else 0);hi=min(a2,y,V[i][j] if e else 0)
            if lo<=hi:vals.append((ns,lo,hi))
        assert vals
        nc[i,j,e]=nc[j,i,e]=[v[0] for v in vals]
        if e:new[i,j]=(min(v[1] for v in vals),max(v[2] for v in vals))
    counts.update(nc)
    for (i,j),(lo,hi) in new.items():
        L[i][j]=L[j][i]=max(L[i][j],down(lo));V[i][j]=V[j][i]=min(V[i][j],up(hi))
    for i,j in product(range(2),repeat=2):
        L[i][j]=L[j][i]=max(L[i][j],down(Z[j][i]-(f[j][i]-1)*V[i][j]))
        V[i][j]=V[j][i]=min(V[i][j],up(Z[j][i]-(f[j][i]-1)*L[i][j]))
        assert L[i][j]<=V[i][j]
    if old==(tuple(map(tuple,L)),tuple(map(tuple,V))):break
assert L==[[Q(32065916639,25000000000000),Q(60779150833,50000000000000)],[Q(60779150833,50000000000000),Q(21171412841,25000000000000)]]
assert V==[[Q(171074389,52024869000),Q(239946734219,100000000000000)],[Q(239946734219,100000000000000),Q(507286231,274078610000)]]
allowed=defaultdict(set)
for i,j in counts[1,1,0]:allowed[j].add(i)
assert [sorted(allowed[j]) for j in range(7)]==[[6,7],[5,6],[4,5,6],[3,4,5],[3,4],[2,3],[2]]
print('exact intervals and high base-edge common-neighbor counts certified',flush=True)

# Schur cut inequality, energy bounds, and first-order pole constants.
Emax=[0]
for r in range(1,12):
    nn=Q(r*(22-r),22)
    ok=[]
    for e in range(r*(r-1)//2+1):
        aa=2*e-Q(6*r*r,22)
        zz=max(0,r*Z[1][1]-(6*r-2*e)*V[1][1])-Q(r*r,22)*Z[1][1]
        if (delta[1]*nn-zz)*(lam[1]*nn+c[1][1]*aa)>=nn*nn:ok.append(e)
    Emax.append(max(ok))
assert Emax==[0,0,1,3,6,9,11,13,16,18,21,24]
def maxe(r):return Emax[r] if r<=11 else Emax[22-r]+6*(r-11)
energy=lam[1]**2/c[0][1]**2*(delta[1]-1/lam[1])
assert energy==Q(14224014081,38203632500)
assert 9*(delta[0]+Z[0][0])<2*energy
rmin=energy/(delta[0]+Q(40,9)*V[0][0]);assert rmin>Q(19,3)>6

def mod(a):return a.numerator*pow(a.denominator,-1,P)%P
mu=mod(lam[1]/P);kappa=mod(c[0][1]**2/(P*b[0]));assert (mu,kappa)==(3,33)
ratio=mu*pow(kappa,-1,P)%P;assert ratio==27
print('cut, separation and lifted pole constants certified',flush=True)

# Exhaust zero-sum mask families of separating residues. A mask records a
# subset of the support. Coordinate signatures must be distinct.
def mask_sums(x):
    s=[0]*(1<<len(x))
    for a in range(1,len(s)):
        j=(a&-a).bit_length()-1;s[a]=s[a^(1<<j)]+x[j]
    return s

def zeros(x,p=None):
    return tuple(i for i,v in enumerate(mask_sums(x)) if i and (v%p==0 if p else v==0))

TEMPLATES={
 '4':(1,1,-1,-1),'5':(1,1,1,-2,-1),
 'A':(1,1,1,1,-3,-1),'B':(1,1,1,1,-2,-2),
 'C':(1,1,1,2,-3,-2),'D':(1,1,1,-1,-1,-1),
 'E':(1,1,2,-2,-1,-1),'F':(1,1,3,-2,-2,-1),
 'G':(1,1,2,2,-3,-3),'H':(1,1,2,3,-4,-3),'I':(1,2,3,-3,-2,-1)}
BASIS={'G':((-1,-1,1,1,0,0),(-1,-1,0,0,1,1)),
       'H':((-1,-1,1,0,1,0),(1,1,-2,-1,0,1)),
       'I':((0,-1,-1,1,1,0),(-1,0,-1,1,0,1))}
for k,x in TEMPLATES.items():
    if k not in BASIS:BASIS[k]=(x,)

def rank(A,p):
    M=[list(a) for a in A];r=0
    for j in range(len(M[0])):
        idx=next((i for i in range(r,len(M)) if M[i][j]%p),None)
        if idx is None:continue
        M[r],M[idx]=M[idx],M[r];a=pow(M[r][j]%p,-1,p);M[r]=[a*x%p for x in M[r]]
        for i in range(r+1,len(M)):
            a=M[i][j]%p;M[i]=[(x-a*y)%p for x,y in zip(M[i],M[r])]
        r+=1
    return r
families={(len(x),zeros(x)):k for k,x in TEMPLATES.items()}
assert len(families)==len(TEMPLATES)
for k,x in TEMPLATES.items():
    A=[[(a>>j)&1 for j in range(len(x))] for a in zeros(x)]
    B=BASIS[k]
    assert all(not sum(a*b for a,b in zip(row,v)) for row in A for v in B)
    assert rank(A,P)==len(x)-len(B) and rank(B,P)==len(B)
ct=Counter();sums_count=[]
for k in range(2,7):
    total=0
    for x in combinations_with_replacement(range(1,P),k):
        if sum(x)%P:continue
        total+=1;z=zeros(x,P)
        sig=[tuple(a for a in z if a>>j&1) for j in range(k)]
        if len(set(sig))<k:continue
        if x!=min(tuple(sorted(a*v%P for v in x)) for a in range(1,P)):continue
        assert (k,z) in families,(x,z)
        ct[families[k,z]]+=1
    sums_count.append(total)
assert sums_count==[18,228,2223,17784,121524]
assert ct=={'4':1,'5':1,'A':1,'B':1,'C':1,'D':1,'E':1,'F':1,'G':6,'H':15,'I':6},ct
print('separating projective mask families',dict(ct),flush=True)

# Each local support graph has zero-mask adjacency rows. Enumerate under
# the cut bound on the center plus support. Only t5 nonempty or t6 C4.
def graph_masks(x):
    n=len(x);E=list(combinations(range(n),2));z=[]
    for mask in range(1<<len(E)):
        if mask.bit_count()>maxe(n+1)-n:continue
        rows=[0]*n
        for k,(i,j) in enumerate(E):
            if mask>>k&1:rows[i]|=1<<j;rows[j]|=1<<i
        if any(sum(x[j] for j in range(n) if a>>j&1) for a in rows):continue
        z.append(rows)
    return z

def high_extensions(x,rows):
    n=len(x);z=sorted(zeros(x),key=lambda a:(-a.bit_count(),a));dem=[5-a.bit_count() for a in rows]
    ne=21-n;constraints=[]
    for a in range(1,1<<n):
        k=a.bit_count();e=sum((r&a).bit_count() for i,r in enumerate(rows) if a>>i&1)//2
        for cen in (0,1):
            cur=k+cen;base=e+cen*k
            constraints.append((a,[maxe(cur+j)-base for j in range(1,min(ne,22-cur)+1)]))
    ans=[]
    def rec(k,d,left,counts):
        if not any(d):
            zz=[z[i] for i,v in enumerate(counts) for _ in range(v)]
            for a,bounds in constraints:
                vals=sorted(((b&a).bit_count() for b in zz),reverse=True);t=0
                for i,v in enumerate(vals):
                    t+=v
                    if t>bounds[i]:return
            ans.append(tuple(zz));return
        if k==len(z) or not left or max(d)>left:return
        if any(d[j] and all(not(a>>j&1) for a in z[k:]) for j in range(n)):return
        js=[j for j in range(n) if z[k]>>j&1]
        for v in range(min([left]+[d[j] for j in js])+1):
            dd=d[:]
            for j in js:dd[j]-=v
            rec(k+1,dd,left-v,counts+[v])
    rec(0,dem,ne,[]);return ans
for k,x in TEMPLATES.items():
    if k=='4':continue
    gs=graph_masks(x)
    for g in gs:
        ds=[a.bit_count() for a in g]
        if not any(ds):continue
        if k=='5':assert not high_extensions(x,g)
        else:assert sorted(ds)==[0,0,2,2,2,2],(k,g)
    print('local graph mask',k,Counter(sum(a.bit_count() for a in g)//2 for g in gs),flush=True)
# Triangle-surface argument in manuscript removes the t6 C4 cases.

# For integer lift x, nine possible nonzero cross rows, sum zero; the
# modular norm and real energy gates apply.  t4 needs no independence.
def norm_patterns(x,independent=True):
    M=sum(a for a in x if a>0);norm=sum(a*a for a in x)
    return [y for y in combinations_with_replacement(range(-M,M+1),9)
            if sum(y)==0 and sum(a*a for a in y)%P==ratio*norm%P
            and (not independent or sum(a*a for a in y)>=rmin*norm)]
assert not norm_patterns(TEMPLATES['4'],False)
for k in ('A','D'):assert not norm_patterns(TEMPLATES[k])
for k in ('5','B','C','E','F'):
    ys=norm_patterns(TEMPLATES[k]);norm=sum(a*a for a in TEMPLATES[k]);assert ys
    assert all(2*sum(a*a for a in y)==17*norm for y in ys)
    print('lifted norm',k,norm*17//2,'patterns',len(ys),flush=True)
# Rank-two mask family: trace(G^{-1}Y^TY) >= 2*rmin > 12 but at
# most 9*(4/3)=12 by finite binary-row projection bound.
for k in ('G','H','I'):
    a,b0=BASIS[k];g=sum(x*x for x in a);j=sum(x*x for x in b0);h0=sum(x*y for x,y in zip(a,b0));det0=g*j-h0*h0
    mx=max(Q(j*u*u-2*h0*u*v+g*v*v,det0)
           for r in product((0,1),repeat=6)
           for u,v in [(sum(x*y for x,y in zip(a,r)),sum(x*y for x,y in zip(b0,r)))])
    assert mx<=Q(4,3) and 9*mx<2*rmin
print('all rank-two families excluded',flush=True)

# Five-coordinate support: exact high/cross pair-count compatibility.
x=TEMPLATES['5'];E=list(combinations(range(5),2));hs=high_extensions(x,[0]*5)
hcs={tuple(1+sum((a>>i)&(a>>j)&1 for a in rr) for i,j in E) for rr in hs}
assert len(hs)==len(hcs)==46
vals=mask_sums(x);z=[a for a in range(32) if vals[a]==0];M0=max(vals)
byval={v:[a for a in range(32) if vals[a]==v] for v in range(-M0,M0+1)}
vec={a:tuple((a>>j)&1 for j in range(5)) for a in range(32)}
pair={a:tuple((a>>j)&(a>>k)&1 for j,k in E) for a in range(32)}
@lru_cache(None)
def ras(target):
    ans=set()
    def dfs(i,num,t,pp):
        if any(v<0 or v>num for v in t):return
        if i==len(z):
            if num==0 and not any(t):ans.add(pp)
            return
        a=z[i];v=vec[a];p=pair[a];mx=min([num]+[t[j] for j in range(5) if v[j]])
        for c0 in range(mx+1):
            dfs(i+1,num-c0,tuple(t[j]-c0*v[j] for j in range(5)),tuple(pp[j]+c0*p[j] for j in range(10)))
    dfs(0,9,target,(0,)*10);return ans
out=set();rn_count=0
for y in norm_patterns(x):
    if y>tuple(-i for i in y[::-1]):continue # complement all 18 local rows; intersections unchanged
    counts_y=Counter(y)
    for masks in product(*(combinations_with_replacement(byval[v],num) for v,num in counts_y.items())):
        rows=sum(masks,());rn_count+=1
        deg=tuple(map(sum,zip(*(vec[a] for a in rows))));target=tuple(9-i for i in deg)
        pp=tuple(map(sum,zip(*(pair[a] for a in rows))))
        for pa in ras(target):out.add(tuple(a+b for a,b in zip(pp,pa)))
assert rn_count==28 and len(out)==800
assert not any(all(a in allowed[b0] for a,b0 in zip(cr,hr)) for cr in out for hr in hcs)
print('five-coordinate support excluded: 46 high, 800 cross arrays, zero compatible',flush=True)

# Six-coordinate cases.  Sum of six nonedge equations at center fixes the
# deficit-weighted sum of selected-row cardinalities.  Each row weight
# has a further interval from its own complement equation.
z=Z[1][0];target=6*z-(6*C1[1][1]-lam[1]*Z[1][1])/c[0][1]
assert target==Q(72253881,1062347000)
bounds=[]
for d in range(7):
    lo=max((6-d)*L[1][1],Z[1][1]-d*V[1][1]);hi=min((6-d)*V[1][1],Z[1][1]-d*L[1][1])
    low=max(L[0][1],(C1[0][1]-c[0][1]*hi-c[0][0]*z)/lam[0])
    high=min(V[0][1],(C1[0][1]-c[0][1]*lo)/lam[0]);assert low<=high
    bounds.append((low,high))
def maxweight(ds):
    ds=sorted(ds,reverse=True);w=z-sum(bounds[d][0] for d in ds);ans=sum(bounds[d][0]*d for d in ds)
    if w<0:return None
    for d in ds:
        a=min(w,bounds[d][1]-bounds[d][0]);ans+=d*a;w-=a
    return None if w else ans
for k in ('B','C','E','F'):
    x=TEMPLATES[k];S=defaultdict(set)
    for a,v in enumerate(mask_sums(x)):S[v].add(a.bit_count())
    feasible=[]
    for y in norm_patterns(x):
        for ds in product(*(S[v] for v in y)):
            w=maxweight(ds)
            if w is not None:feasible.append(w)
    assert feasible and max(feasible)<target,(k,max(feasible),target)
    print('six-coordinate',k,'feasible cardinality arrays',len(feasible),'max weighted mean',max(feasible)/z,'gap',target-max(feasible),flush=True)
print('PASS: last D=20 profile impossible',flush=True)
