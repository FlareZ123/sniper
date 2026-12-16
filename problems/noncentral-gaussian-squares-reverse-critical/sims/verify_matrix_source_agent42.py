"""Exact arithmetic diagnostics for arbitrary symmetric sources and tight frames.
The general theorem is analytical; these finite checks are not a proof.
"""
from fractions import Fraction as F
from itertools import product
from random import Random


def transpose(a): return list(map(list,zip(*a)))
def matmul(a,b): return [[sum(x*y for x,y in zip(r,c)) for c in zip(*b)] for r in a]
def tr(a): return sum(a[i][i] for i in range(len(a)))
def identity(n): return [[F(i==j) for j in range(n)] for i in range(n)]
def inverse(a):
    n=len(a); b=[list(map(F,r))+s for r,s in zip(a,identity(n))]
    for i in range(n):
        j=next(j for j in range(i,n) if b[j][i]); b[i],b[j]=b[j],b[i]
        v=b[i][i]; b[i]=[x/v for x in b[i]]
        for j in range(n):
            if i==j: continue
            v=b[j][i]; b[j]=[x-v*y for x,y in zip(b[j],b[i])]
    return [r[n:] for r in b]
def adddiag(a,s): return [[x+(s[i] if i==j else 0) for j,x in enumerate(r)] for i,r in enumerate(a)]
def subtract(a,b): return [[x-y for x,y in zip(r,s)] for r,s in zip(a,b)]


def schur_checks():
    rng=Random(42); count=0
    for n in range(3,10):
        for _ in range(25):
            A=[[F(rng.randrange(-4,5),rng.randrange(1,5)) for _ in range(n)] for _ in range(n)]
            J=adddiag(matmul(transpose(A),A),[F(1)]*n)
            H=[[F(0)]*n for _ in range(n)]
            for i in range(n):
                for j in range(i,n): H[i][j]=H[j][i]=F(rng.randrange(-5,6),rng.randrange(1,5))
            t=J[0][0]; q=J[0][1:]
            K=[[J[i+1][j+1]-q[i]*q[j]/t for j in range(n-1)] for i in range(n-1)]
            T=[[-x/t for x in q]]+identity(n-1)
            Heff=matmul(matmul(transpose(T),H),T)
            s=[F(rng.randrange(0,8),rng.randrange(1,4)) for _ in range(n-1)]
            L=tr(matmul(H,subtract(inverse(adddiag(J,[0]+s)),inverse(J))))
            R=tr(matmul(Heff,subtract(inverse(adddiag(K,s)),inverse(K))))
            assert L==R
            count+=1
    return count


def triangle_coefficients(H,beta,k):
    i,j=[x for x in range(3) if x!=k]
    out=[F(0)]*4
    # Complete three-vertex graph, signed edges B_ij=-1. Enumerate ordered
    # trace walks (dividing by length) and resolvent paths. Only i,j once.
    for L in range(3,6):
        for walk in product(range(3),repeat=L):
            if walk.count(i)!=1 or walk.count(j)!=1 or not walk.count(k): continue
            if any(a==b for a,b in zip(walk,walk[1:])): continue
            r=walk.count(k)
            out[r]+=H[walk[0]][walk[-1]]*(-1)**(L-1)
            if walk[-1]!=walk[0]: out[r]+=F(beta,L)*(-1)**L
    return out


def triangle_checks():
    count=0
    for d0,d1,d2,h01,h02,h12 in product(range(-2,3),repeat=6):
        H=[[d0,h01,h02],[h01,d1,h12],[h02,h12,d2]]
        S=h01+h02+h12
        for beta in (F(1,2),F(2)):
            vals=[]
            for k in range(3):
                i,j=[x for x in range(3) if x!=k]
                c=triangle_coefficients(H,beta,k)
                expected=[F(0),2*(S-beta),beta-2*(H[i][k]+H[j][k]+H[k][k]),2*H[k][k]]
                assert c==expected
                val=c[1]+2*c[2]+2*c[3]
                assert val==2*(H[i][j]-H[i][k]-H[j][k])
                vals.append(val)
            assert sum(vals)==-2*S
            assert 2*(S-beta)<0 or min(vals)<0
            count+=1
    return count


def frame_checks():
    # Two independent nonorthogonal unit directions; each effect has norm 1/3.
    # Pair eigenvalues are (1 +/- 3/5)/3, disjoint from possible nonzero sums.
    a=b=F(1,3); cross=F(1,5)
    roots=[F(8,15),F(2,15)]
    for z in roots: assert z*z-(a+b)*z+a*b-cross*cross==0
    assert set(roots).isdisjoint({0,a,b,a+b})
    # General rational Gram obstruction for independent, nonorthogonal pairs.
    count=0
    for p,q in product(product(range(-3,4),repeat=2),repeat=2):
        aa=sum(x*x for x in p); bb=sum(y*y for y in q); cc=sum(x*y for x,y in zip(p,q))
        if not 0<cc*cc<aa*bb: continue
        for z in {0,aa,bb,aa+bb}: assert z*z-(aa+bb)*z+aa*bb-cc*cc!=0
        count+=1
    return count

if __name__=='__main__':
    print('PASS',schur_checks(),'arbitrary symmetric-source Schur identities')
    print('PASS',triangle_checks(),'signed triangle obstruction instances')
    print('PASS',frame_checks(),'rank-one pair spectral exclusions')
