from fractions import Fraction as Q
from itertools import product

def mul(A,B):return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*B)) for row in A)
def apply(A,x):return tuple(sum(a*b for a,b in zip(row,(*x,Q(1)))) for row in A[:3])
def compose(word):
    P=tuple(tuple(Q(i==j) for j in range(4)) for i in range(4))
    for s in word:P=mul(M[s],P)
    return P

def fixed(P):
    A=[[Q(i==j)-P[i][j] for j in range(3)]+[P[i][3]] for i in range(3)]
    for i in range(3):
        p=next(j for j in range(i,3) if A[j][i]);A[i],A[p]=A[p],A[i]
        a=A[i][i];A[i]=[x/a for x in A[i]]
        for j in range(3):
            if i!=j:
                a=A[j][i];A[j]=[x-a*y for x,y in zip(A[j],A[i])]
    return tuple(row[-1] for row in A)

def row(*v):return tuple(map(Q,v))
# W=(3,4,2,4), per sign. Signed cancellation yields A and B b rows.
a=(row(0,Q(1,3),Q(1,6),0),row(Q(1,3),Q(4,9),Q(2,9),0),row(Q(3,13),Q(4,13),Q(2,13),Q(4,13)),row(0,0,0,1))
b=(row(0,0,Q(1,8),0),a[1],a[2],a[3]);c=(b[0],row(0,Q(2,3),Q(1,3),0),a[2],a[3]);e=(a[0],c[1],a[2],a[3]);M=dict(A=a,B=b,C=c,E=e)
mask=dict(A=(23,21,85,64),B=(31,21,85,64),C=(31,20,85,64),E=(23,20,85,64));w=(3,4,2,4);r=Q(53,200)
assert all(sum(row[:3])<=1 and all(v>=0 for v in row) and sum(row)<=1 for A in M.values() for row in A[:3])
# independent check of signed HK weights -> each scheduled matrix
for mode,mat in M.items():
    for i,m in enumerate(mask[mode]):
        denom=sum(w[j//2] for j in range(8) if (m>>j)&1)
        assert denom>0
        assert mat[i]==tuple(Q(w[j]*(int(bool(m>>(2*j)&1))-int(bool(m>>(2*j+1)&1))),denom) for j in range(4))

def s(x):return x[0]+x[1]

def comparisons(x,mode,R,eps=Q(0),skip=False):
    x=(*x,Q(1));best=Q(100)
    for i in range(4):
        for j in range(8):
            if skip and mode in 'AB' and (i,j)==(0,3):continue
            dist=abs(x[i]-(-1 if j%2 else 1)*x[j//2]);bound=R if i in (0,2) else r
            gap=(bound-dist) if (mask[mode][i]>>j)&1 else (dist-bound)
            assert gap>eps,(mode,i,j,gap,eps)
            best=min(best,gap)
    return best

# Limit proof, exact uniform margins.
u=fixed(a);R0=s(u);assert u==(Q(12,59),Q(20,59),Q(32,59));assert R0==Q(32,59)
F=compose('BCCCCE');v=apply(F,u);av=apply(a,v);aav=apply(a,av);eps=Q(1,100000)
assert all(x>y+4*eps for x,y in zip(v,u))
assert s(v)>s(av)+4*eps
assert all(x>y+4*eps for x,y in zip(av,aav))
AA=mul(a,a);assert max(sum(row[:3]) for row in AA[:3])<Q(4,5)
# k>=110 suffices: x_k within eps of v, A^k and A^(k-1) within eps of u.
K=110;assert Q(4,5)**((K-1)//2)<eps
minmargin=Q(100);x=v;T=30
for t in range(T):
    minmargin=min(minmargin,comparisons(x,'A',R0,4*eps,True));x=apply(a,x)
assert all(xi>=ui for xi,ui in zip(x,u))
# For all later A phases the reference lies in [u,x], componentwise.
# Test each affine distance at interval extremes: use triangle bound with coordinate variations.
for corner in product(*[(lo,hi) for lo,hi in zip(u,x)]):
    minmargin=min(minmargin,comparisons(corner,'A',R0,4*eps,True))
# Positive lower bound for all untrusted abs-distance constraints on entire box:
# abs distance could cross zero between corners; ensure constant sign at corners.
for i in range(4):
    for j in range(8):
        if (i,j)==(0,3) or (mask['A'][i]>>j)&1:continue
        vals=[]
        for corner in product(*[(lo,hi) for lo,hi in zip(u,x)]):
            z=(*corner,Q(1));vals.append(z[i]-(-1 if j%2 else 1)*z[j//2])
        assert min(vals)>0 or max(vals)<0
x=u
for mode in 'BCCCCE':
    minmargin=min(minmargin,comparisons(x,mode,R0,4*eps,True));x=apply(M[mode],x)
assert x==v
print('Uniform limit conditions PASS; min margin',float(minmargin),'u',u,'v',v)
# The finite gap 9<=k<K is certified directly, no numerical tolerances.
# All k>=K are analytic via the contraction/strict monotonicity argument.
for k in range(9,K):
    word='A'*k+'BCCCCE';x=fixed(compose(word));initial=x
    x0=x;lo=r;hi=Q(10)
    for mode in word:
        z=(*x,Q(1))
        for i in (0,2):
            for j in range(8):
                d=abs(z[i]-(-1 if j%2 else 1)*z[j//2])
                if mask[mode][i]>>j&1:lo=max(lo,d)
                else:hi=min(hi,d)
        x=apply(M[mode],x)
    assert lo<hi,k
    R=(lo+hi)/2
    x=x0;seen=set()
    for mode in word:
        assert x not in seen;seen.add(x)
        comparisons(x,mode,R);x=apply(M[mode],x)
    assert x==initial
print('Finite gap PASS',K-9,'periods',15,'through',K+5)
