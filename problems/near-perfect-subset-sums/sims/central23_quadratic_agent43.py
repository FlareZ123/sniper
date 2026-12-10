# Standalone exact binary-arithmetic obstruction for exceptional C45, r=23.
from math import comb
from itertools import combinations
from collections import Counter
r=23;d=45;n=[1]*d;n[0]=2
for x in [3,6,12,24]: n[x]=0;n[-x]=2
I=[x for x in range(d) if n[x]];l=len(I)
F=[[0]*d for _ in range(r+1)];F[0][0]=1
for x in I:
    for _ in range(n[x]):
        for k in range(r,0,-1):
            F[k]=[F[k][y]+F[k-1][(y-x)%d] for y in range(d)]
T=comb(46,23)//d;assert F[r]==[T]*d and T%16==0
E=[]
for x in I:
    e=[F[0]]
    for k in range(1,r):e.append([F[k][y]-e[-1][(y-x)%d] for y in range(d)])
    E.append(e)
D=[[E[i][-1][(y-x)%d] for i,x in enumerate(I)] for y in range(d)]
A=[[a%16 for a in row] for row in D];h=[8]*d
R=[[int(i==j) for j in range(d)] for i in range(d)]
C=[[int(i==j) for j in range(l)] for i in range(l)]
rank=0;pivs=[]
for k in range(min(d,l)):
    v,i,j=min(((A[i][j]&-A[i][j] or 16,i,j) for i in range(k,d) for j in range(k,l)),default=(16,0,0))
    if v==16:break
    A[i],A[k]=A[k],A[i];R[i],R[k]=R[k],R[i];h[i],h[k]=h[k],h[i]
    for row in A:row[j],row[k]=row[k],row[j]
    for row in C:row[j],row[k]=row[k],row[j]
    u=pow(A[k][k]//v,-1,16);A[k]=[a*u%16 for a in A[k]];R[k]=[a*u%16 for a in R[k]];h[k]=h[k]*u%16
    for i in range(k+1,d):
        u=A[i][k]//v;A[i]=[(a-u*b)%16 for a,b in zip(A[i],A[k])];R[i]=[(a-u*b)%16 for a,b in zip(R[i],R[k])];h[i]=(h[i]-u*h[k])%16
    for j in range(k+1,l):
        u=A[k][j]//v
        for row in A:row[j]=(row[j]-u*row[k])%16
        for row in C:row[j]=(row[j]-u*row[k])%16
    rank+=1;pivs.append(v)
assert rank==23 and pivs==[1]*12+[2]*9+[8]*2
assert all(A[i][j]==(pivs[i] if i==j and i<rank else 0) for i in range(d) for j in range(l))
assert all(h[i]%pivs[i]==0 for i in range(rank)) and all(a==0 for a in h[rank:])
bit=lambda v:sum((a%2)<<i for i,a in enumerate(v))
W=[];rhs=[]
for k,v in enumerate(pivs):
    row=[sum(R[k][y]*D[y][i] for y in range(d))%16 for i in range(l)]
    assert all(a%v==0 for a in row)
    W.append(bit(a//v for a in row));rhs.append(h[k]//v%2)
# Row-reduce actual parity consequences and retain their witness combinations.
WR=W.copy();HR=rhs.copy();combrow=[1<<i for i in range(rank)];j0=0;cols=[]
for j in range(l):
    i=next((i for i in range(j0,rank) if WR[i]>>j&1),None)
    if i is None:continue
    for a in (WR,HR,combrow):a[j0],a[i]=a[i],a[j0]
    for i in range(rank):
        if i!=j0 and WR[i]>>j&1:
            WR[i]^=WR[j0];HR[i]^=HR[j0];combrow[i]^=combrow[j0]
    cols.append(j);j0+=1
    if j0==rank:break
assert j0==rank
free=[i for i in range(l) if i not in cols]
base=sum(a<<j for a,j in zip(HR,cols));basis=[(1<<j)^sum((bool(w>>j&1)<<k) for w,k in zip(WR,cols)) for j in free]
assert len(basis)==18
for w,c in zip(W,rhs):
    assert (w&base).bit_count()%2==c and all((w&a).bit_count()%2==0 for a in basis)
Dlo=[bit(D[y][i] for y in range(d)) for i in range(l)]
Dhi=[bit(D[y][i]//2 for y in range(d)) for i in range(l)]
Q={}
for i,x in enumerate(I):
    for j in range(i,l):
        if i==j and n[x]<2:continue
        z=I[j];e=E[i][0]
        for k in range(1,r-1):e=[(E[i][k][y]-e[(y-z)%d])%2 for y in range(d)]
        Q[i,j]=bit(e[(y-x-z)%d] for y in range(d))
Z={(i,j):q^(Dlo[i]&Dlo[j]) for (i,j),q in Q.items() if i<j}
V={i:Q[i,i]^Dlo[i] for i,x in enumerate(I) if n[x]==2}
def quad(mask):
    v=0;ids=[i for i in range(l) if mask>>i&1]
    for i in ids:v^=Dhi[i]
    for i,j in combinations(ids,2):v^=Z[i,j]
    return v
baseval=quad(base)
linear=[quad(base^v)^baseval for v in basis]
inter={(i,j):quad(a^b)^quad(a)^quad(b) for (i,a),(j,b) in combinations(enumerate(basis),2)}
# Complete Gray-code evaluation of affine quadratic polynomial.
val=baseval;mask=base;prev=0;counts=[0,0,0];allweights=Counter();examples=[]
for k in range(1<<len(basis)):
    if k:
        g=k^(k>>1);j=(g^prev).bit_length()-1
        mask^=basis[j];val^=linear[j]
        for i in range(len(basis)):
            if i!=j and (prev>>i)&1:val^=inter[min(i,j),max(i,j)]
        prev=g
    b0=mask.bit_count();can=[i for i in V if not mask>>i&1];h=15-b0
    if h>=0 and h%2==0 and h//2<=len(can):
        counts[0]+=1
        for double in combinations(can,h//2):
            counts[1]+=1;v=val
            for i in double:v^=V[i]
            if v==0:counts[2]+=1
    for q in range(len(can)+1):
        for double in combinations(can,q):
            v=val
            for i in double:v^=V[i]
            if v==0:
                allweights[b0+2*q]+=1
                examples.append((mask,double))
assert counts==[23656,40524,0]
assert not allweights[15] and not allweights[31]
# Direct literal signed modular DP on all remaining weight solutions.
for mask,double in examples:
    a=[[0]*d for _ in range(r+1)];a[0][0]=1
    for i,x in enumerate(I):
        b=(mask>>i&1)+2*(i in double)
        for t in range(n[x]):
            sign=-1 if t<b else 1
            for k in range(r,0,-1):a[k]=[(a[k][y]+sign*a[k-1][(y-x)%d])%8 for y in range(d)]
    assert not any(a[r])
print('pivots',pivs,'counts',counts,'mod8 all weights',sorted((k,v) for k,v in allweights.items() if v),'total',len(examples))
if __name__=='__main__':
    import json,sys
    if len(sys.argv)>1:
        data=dict(I=I,n=[n[x] for x in I],pivs=pivs,R=R[:rank],W=W,rhs=rhs,WR=WR,HR=HR,combrow=combrow,cols=cols,free=free,base=base,basis=basis,baseval=baseval,linear=linear,inter=[[inter.get((min(i,j),max(i,j)),0) for j in range(18)] for i in range(18)],V=list(V.items()))
        open(sys.argv[1],'w').write(json.dumps(data,separators=(',',':')))
