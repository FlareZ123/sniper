"""Exact rational certificate for the star-dominant weighted moment endpoint."""
import json, math, itertools
from fractions import Fraction as Q
from pathlib import Path

def partitions(n,lo=1):
    if n==0: yield ()
    else:
        for j in range(lo,n+1):
            for tail in partitions(n-j,j): yield (j,)+tail
PARTS=[(a,p) for a in range(7) for p in partitions(6-a)]
assert len(PARTS)==30

def evaluate(v):
    x,*y=v
    p=[0]+[sum(a**j for a in y) for j in range(1,7)]
    return [x**a*math.prod(p[j] for j in pp) for a,pp in PARTS]

def second(v,w):
    x,*y=v; z,*h=w
    p={j:(sum(a**j for a in y),j*sum(a**(j-1)*b for a,b in zip(y,h)),math.comb(j,2)*sum(a**(j-2)*b*b for a,b in zip(y,h)) if j>=2 else 0) for j in range(1,7)}
    out=[]
    for a,pp in PARTS:
        u=(x**a,a*x**(a-1)*z if a>=1 else 0,math.comb(a,2)*x**(a-2)*z*z if a>=2 else 0)
        for j in pp:
            v0,v1,v2=p[j]
            u=(u[0]*v0,u[0]*v1+u[1]*v0,u[0]*v2+u[1]*v1+u[2]*v0)
        out.append(u[2])
    return out

def target(a,b,cw,sw):
    C,S=[],[]
    for i,j in itertools.combinations(range(1,8),2):
        w=[0]*8; w[0]=-2*b; w[i]=w[j]=a; C.append(w)
    for i in range(1,8):
        w=[0]*8;w[i]=b;S.append(w)
    out=[0]*30
    for v,m in [(C[0],21),(S[0],7)]:
        for w,k in [(w,cw) for w in C]+[(w,sw) for w in S]:
            out=[x+m*k*y for x,y in zip(out,second(v,w))]
    return out

def solve(mat):
    A=[[Q(x) for x in row] for row in mat]
    n=len(A[0])-1; m=len(A)
    for j in range(n):
        i=next((i for i in range(j,m) if A[i][j]),None)
        assert i is not None,('rank',j)
        A[j],A[i]=A[i],A[j]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(j+1,m):
            if A[i][j]:
                v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    assert all(not row[-1] for row in A[n:]),'inconsistent residual'
    x=[Q(0)]*n
    for j in reversed(range(n)):
        x[j]=A[j][-1]-sum(A[j][k]*x[k] for k in range(j+1,n))
    assert all(sum(a*v for a,v in zip(row[:-1],x))==row[-1] for row in mat)
    return x

def check():
    obj=json.loads(Path(__file__).with_name('star_endpoint44.json').read_text())
    B=Q(obj['upper']); d=obj['degree']; cw,sw=obj['cw'],obj['sw']; terms=obj['terms']
    assert B==Q(9,50) and d==1 and (cw,sw)==(1,2) and len(terms)==37
    rows=[]
    for t in range(d+7):
        u=B*t; a,b=u.numerator,u.denominator
        cols=[]
        for p,k in terms:
            assert len(p)==15 and 0<=k<=d
            m=math.comb(d,k)*t**k*(1-t)**(d-k)
            v=[b*p[0],*[b*y+a*z for y,z in zip(p[1:8],p[8:15])]]
            cols.append([m*x for x in evaluate(v)])
        rows.extend([list(z)+[r] for z,r in zip(zip(*cols),target(a,b,cw,sw))])
    weights=solve(rows)
    assert all(w>0 for w in weights),'nonpositive weight'
    print(f'PASS {len(weights)} positive rational Bernstein weights, {len(rows)} exact identities; 0 <= u <= {B}')
if __name__=='__main__': check()
