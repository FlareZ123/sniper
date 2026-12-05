#!/usr/bin/env python3
"""Exact support/row identities and finite minors for the length-64 theorem."""
from itertools import combinations
import sympy as sp

M = 32
u,v,w = sp.symbols('u v w', nonzero=True)

def support_patterns(a):
    out=[]
    for tail in combinations(range(a+1,16),7):
        left={a,*tail}; supp=left|{31-i for i in left}
        zz=sum(i not in supp and i-a not in supp for i in range(a,M))
        if zz<=2-a:
            out.append(''.join(str(int(i in supp)) for i in range(M)))
    return out

def residual(f):
    """Eliminate nonzero-row pivots; vectors are coefficients in free U_i at zeros."""
    z=[i for i,x in enumerate(f) if x==0]; c=[f[i]-(f[i-1] if i else 0) for i in range(len(f))]
    U=[]; R={}
    for i in range(len(f)):
        row=[sp.factor(sum(c[k]*U[i-k][l] for k in range(1,i+1) if c[k]!=0)) for l in range(len(z))]
        if f[i]!=0:
            U.append([sp.factor(x/f[i]) for x in row])
        else:
            R[i]=dict(zip(z,row));U.append([sp.Integer(i==k) for k in z])
    return R

def check(x,y):
    assert sp.cancel(x-y)==0,(x,y)

p1=support_patterns(1);p2=support_patterns(2)
assert len(p1)==8 and len(p2)==7
# a=1, no zero-zero pair. Only middle two entries may differ after isolated pivots.
f=[sp.Integer(int(c)) for c in p1[-1]]
assert f[15]==f[16]==1 and f[14]==f[17]==0
f[15]=f[16]=w; R=residual(f)
for i,j,val in [(19,4,w-1),(21,6,w-1),(19,6,0),(21,4,0)]: check(R[i][j],val)
# a=1, one central zero-zero pair. All isolated values have been forced.
checks={
  1:[(7,3,v*(v**3-2*v**2+2*v-2)/(v-1)),(9,0,(v**6-4*v**5+7*v**4-8*v**3+7*v**2-2*v+1)/(v-1))],
  3:[(5,2,(u-1)*(u*v+v-1)/(u*v)),(9,5,u+v-1)],
  5:[(7,2,u-1),(9,0,1-v),(13,7,u+v-1)],
  7:[(9,2,u-1),(11,0,1-v)],
  9:[(11,2,u-1),(13,0,1-v),(18,2,-1)],
 11:[(13,2,u-1),(15,0,1-v),(18,2,-1)],
 13:[(15,2,u-1),(21,2,u-v),(29,2,-v**2)],
}
for pat,j in zip(p1[:-1],range(1,14,2)):
    assert pat[j:j+2]=='11' and pat[15:17]=='00'
    f=[sp.Integer(0) if c=='0' else (1/(1-v) if j==1 else sp.Integer(1)) for c in pat]
    f[j]=f[31-j]=sp.Integer(1) if j==1 else u
    f[j+1]=f[30-j]=v
    R=residual(f);check(R[16][15],1)
    for i,k,val in checks[j]: check(R[i][k]-R[i][15]*R[16][k],val)
# a=2, all zero-row residuals must vanish. Odd-gap argument classifies six patterns.
first_odd=[5,5,9,9,13,13,None]
for j,pat in enumerate(p2):
    zz={i for i,c in enumerate(pat) if c=='0'}
    miss=[k for k in range(1,32,2) if not any(i+k in zz for i in zz)]
    lim=first_odd[j]
    assert next((i+1 for i in range(0,32,2) if pat[i]!=pat[i+1]),None)==lim
    if j==4: assert miss==[11]
    elif lim is not None: assert all(k not in miss for k in range(1,lim+1,2))
    else: assert not miss
# exceptional pattern: verify three local coefficient identities and final contradiction.
f=[sp.Integer(int(c)) for c in p2[4]]
f[10]=f[21]=u;f[12]=f[19]=w;R=residual(f)
check(R[14][8],(1/u-1)*(1/w-1))
check(R[13][0],-w+2*(1-u))
check(R[14][0].subs({u:sp.Rational(1,2),w:1}),sp.Rational(1,2))
print('PASS: 15 support patterns, selected exact residual identities and exceptional odd gap')

# Literal constraint matrix, independently of low/middle decomposition.
def matrix(g):
    n=len(g)
    return [[g[j]*(j<=k<j+n)+g[n-1-j]*(n-1-j<=k<2*n-1-j)
             -(g[k-j] if 0<=k-j<n else 0)-(g[k-(n-1-j)] if 0<=k-(n-1-j)<n else 0)
             for j in range(1,n//2)] for k in range(2*n-1)]

def minor(a,p=1009):
    b=[[x%p for x in row] for row in a];ids=list(range(len(b))); piv=[]; cols=[];det=1;r=0
    for j in range(len(b[0])):
        i=next((i for i in range(r,len(b)) if b[i][j]),None)
        if i is None:continue
        b[r],b[i]=b[i],b[r];ids[r],ids[i]=ids[i],ids[r]
        x=b[r][j];det=det*x%p;inv=pow(x,-1,p)
        for k in range(r+1,len(b)):
            c=b[k][j]*inv%p
            if c:b[k]=[(x-c*y)%p for x,y in zip(b[k],b[r])]
        piv.append(ids[r]);cols.append(j);r+=1
    # Verify determinant of extracted original square submatrix independently.
    c=sp.Matrix([[a[i][j] for j in cols] for i in piv]);assert int(c.det())%p==det!=0
    return r,det,piv,cols
for name,pat,expect in [('one central double',p1[-1]*2,20),('off-center j=7',p1[3]*2,19),('twofold dilation',p2[-1]*2,21),('A22 upper','0101010110101010'*4,19)]:
    a=matrix(list(map(int,pat)));r,det,rows,cols=minor(a);assert r==expect
    print(name,'rank lower',r,'minor mod1009',det,'rows',rows,'cols',cols)
    if name=='A22 upper':assert sp.Matrix(a).rank()==19
print('PASS: finite binary profile minors and exact upper rank')
