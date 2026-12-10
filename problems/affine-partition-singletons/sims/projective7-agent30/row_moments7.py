from itertools import product
from collections import Counter
from pathlib import Path
q=17
pdir=Path(__file__).parent

def solve(M,b,n):
    A=[[(x%q) for x in r]+[z%q] for r,z in zip(M,b)]
    piv=[];k=0
    for j in range(n):
        t=next((i for i in range(k,len(A)) if A[i][j]),None)
        if t is None:continue
        A[k],A[t]=A[t],A[k];v=pow(A[k][j],-1,q);A[k]=[x*v%q for x in A[k]]
        for i in range(len(A)):
            if i==k:continue
            v=A[i][j]
            if v:A[i]=[(a-v*z)%q for a,z in zip(A[i],A[k])]
        piv.append(j);k+=1
    if any(r[-1] for r in A[k:]):return None,[]
    v=[0]*n
    for i,j in enumerate(piv):v[j]=A[i][-1]
    K=[]
    for j in range(n):
        if j in piv:continue
        w=[0]*n;w[j]=1
        for i,k in enumerate(piv):w[k]=-A[i][j]%q
        K.append(w)
    return v,K

def root(a,b):
    da=(a[0]-b[0])%q; db=(a[1]-b[1])%q
    return -db*pow(da,-1,q)%q if da else 17

P={}
for l in open(pdir/'profiles.out'):
    id,A,m,roots,n,*gs=l.split();id,A,m,n=map(int,(id,A,m,n));E=[x for x in range(q) if not(A>>x&1) and x!=m]
    P[id,tuple(ord(x)-97 for x in roots)]=[{x:ord(y)-97 for x,y in zip(E,g)} for g in gs]

C=Counter()
for l in open(pdir/'mom1_noncon.out'):
    t=l.split();id,A,con,cross=map(int,t[:4]);assert not con and not cross
    pts=list(map(int,t[4:10]));I=list(map(int,t[10:16]));assert t[16]=='1';c=[ord(x)-97 for x in t[17]];assert all(c)
    pts=[divmod(t,q) for t in pts]
    S=[x for x in range(q) if not(A>>x&1)];W={x:1 for x in S}
    for x in S:
        for a in range(q):
            if A>>a&1:W[x]=W[x]*(x-a)%q
    Y=[{x:(a*x+b)%q for x in S} for a,b in pts]
    Z=[]
    for i,(p,k) in enumerate(zip(pts,I)):
        rs=tuple(sorted(root(p,r) for j,r in enumerate(pts) if i!=j))
        g=P[id,rs][k];Z.append({x:c[i]*g[x]%q for x in S})
    # Fix global shear z -> z+u*x+v*y+w: first two affine coefficients zero, choose differing component of second.
    skip={0,1,2 if pts[1][0]!=pts[0][0] else 3}
    # coefficients ordered slope,intercept
    free=[j for j in range(12) if j not in skip]
    M=[];B=[]
    for u in range(8):
        for k in range(8-u):
            row=[];b=0
            for i in range(6):
                b-=sum(W[x]*pow(x,u,q)*pow(Y[i][x],k,q)*pow(Z[i][x],2,q) for x in S)
                for j in (0,1):
                    if 2*i+j in skip:continue
                    row.append(sum(2*W[x]*pow(x,u+(j==0),q)*pow(Y[i][x],k,q)*Z[i][x] for x in S)%q)
            M.append(row);B.append(b%q)
    v,K=solve(M,B,len(free));C['tuples']+=1
    if v is None:C['second inconsistent']+=1;continue
    C['second dim '+str(len(K))]+=1
    for coeff in product(range(q),repeat=len(K)):
        w=[(a+sum(l*b[j] for l,b in zip(coeff,K)))%q for j,a in enumerate(v)]
        L=[0]*12
        for j,a in zip(free,w):L[j]=a
        C['tested higher']+=1
        H=[{x:(Z[i][x]+L[2*i]*x+L[2*i+1])%q for x in S} for i in range(6)]
        # verify ALL moments including j=0,1,2
        bad=None
        for j in range(10):
            for k in range(10-j):
                for u in range(10-j-k):
                    if sum(W[x]*pow(x,u,q)*pow(Y[i][x],k,q)*pow(H[i][x],j,q) for i in range(6) for x in S)%q:
                        bad=(j,k,u);break
                if bad:break
            if bad:break
        if bad:C['reject j='+str(bad[0])]+=1
        else:
            C['survive']+=1
            exterior=[(x,Y[i][x],H[i][x]) for i in range(6) for x in S]
            for a in range(q):
                if not A>>a&1: continue
                Wa=1
                for b in range(q):
                    if b!=a and A>>b&1:Wa=Wa*(a-b)%q
                weighted=[(y,z,-W[x]*pow(x-a,-1,q)*pow(Wa,-1,q)%q) for x,y,z in exterior]
                for b,d in [(1,d) for d in range(q)]+[(0,1)]:
                    M=[sum(w*pow((b*y+d*z)%q,k,q) for y,z,w in weighted)%q for k in range(11)]
                    print(C['survive'],a,b,d,*M)
import sys
print(C,file=sys.stderr)
assert C['survive']==4 and C['tuples']==8
