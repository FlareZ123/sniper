from fractions import Fraction
from itertools import product
from collections import Counter
import random

# F_27=F_3[a]/(a^3-a-1), W=<1,a>_F3, a proper additive subspace generating F_27.
p=3; q=27; W=tuple(range(9)); basis=(1,3)
dig=[(i%3,(i//3)%3,i//9) for i in range(q)]
def enc(v): return sum((x%3)*3**i for i,x in enumerate(v))
ADD=[[enc([x+y for x,y in zip(dig[a],dig[b])]) for b in range(q)] for a in range(q)]
MUL=[]
for a in range(q):
    row=[]
    for b in range(q):
        c=[0]*5
        for i,x in enumerate(dig[a]):
            for j,y in enumerate(dig[b]):c[i+j]+=x*y
        for k in (4,3):c[k-3]+=c[k];c[k-2]+=c[k]
        row.append(enc(c[:3]))
    MUL.append(row)
assert len({MUL[3][a] for a in range(q)})==q
for a in range(1,q):assert any(MUL[a][b]==1 for b in range(1,q))
neg=[enc([-x for x in dig[a]]) for a in range(q)]
wt={a:(10 if a==0 else 1) for a in W} # rho=1/2, denominator 18

def rank(mat,ncols):
    a=[list(r) for r in mat];s=0
    for j in range(ncols):
        k=next((k for k in range(s,len(a)) if a[k][j]%3),None)
        if k is None:continue
        a[s],a[k]=a[k],a[s];v=a[s][j]%3;a[s]=[(v*x)%3 for x in a[s]]
        for k in range(len(a)):
            if k!=s and a[k][j]%3:
                c=a[k][j]%3;a[k]=[(x-c*y)%3 for x,y in zip(a[k],a[s])]
        s+=1
    return s

def row_product(r,rows):
    P={0:1}
    for row in rows:
        Q={}
        for m,v in P.items():
            for j,x in enumerate(row):
                if not(m>>j&1):
                    z=m|1<<j;Q[z]=ADD[Q.get(z,0)][MUL[v][x]]
        P={m:v for m,v in Q.items() if v}
    return P

def trilinear_tensor(r,H,phi):
    # matrix C[coordinate i and W basis a][coordinate j and W basis b][coordinate k and W basis c]
    D=2*r;C=[[[0]*D for _ in range(D)] for _ in range(D)]
    full=(1<<r)-1
    for i,j,k in product(range(r),repeat=3):
        if len({i,j,k})<3:continue
        c=H.get(full^((1<<i)|(1<<j)|(1<<k)),0)
        for a,b,d in product(range(2),repeat=3):C[2*i+a][2*j+b][2*k+d]=phi(MUL[MUL[MUL[c][basis[a]]][basis[b]]][basis[d]])
    return C

def coords(x):return [z for a in x for z in dig[a][:2]]
def wprod(xs):
    w=1
    for x in xs:w*=wt[x]
    return w
def check_rank_mask(r,H,phi):
    D=2*r;C=trilinear_tensor(r,H,phi)
    mat=[[C[i][j][k] for k in range(D)] for i,j in product(range(D),repeat=2)]
    avg=Fraction(0)
    for m in range(1<<r):
        ids=[2*i+a for i in range(r) if m>>i&1 for a in range(2)]
        h=rank([[row[j] for j in ids] for row in mat],len(ids))
        avg+=Fraction(1,2**r*3**h)
    z=0
    for xs in product(W,repeat=r):
        a=coords(xs)
        if all(sum(x*y for x,y in zip(row,a))%3==0 for row in mat):z+=wprod(xs)
    assert avg==Fraction(z,18**r),(r,avg,Fraction(z,18**r))

def check_conditional_quad(U,T,phi):
    r=3;H={0:1};C=trilinear_tensor(r,H,phi);D=2*r
    ids=[2*i+a for i in T for a in range(2)]
    mat=[[C[i][j][k] for k in ids] for i,j in product(range(D),repeat=2)]
    h=rank(mat,len(ids));zero=(0,)*len(ids)
    def B(X,Y):
        a=coords(X);b=coords(Y)
        return tuple(sum(a[i]*b[j]*C[i][j][k] for i,j in product(range(D),repeat=2))%3 for k in ids)
    Pu=Counter();Pv=Counter();target=B(U,U)
    for X in product(W,repeat=r):
        b=B(U,X);Pu[b]+=wprod(X)
        w=1
        for u,v in zip(U,X):
            a=MUL[2][ADD[u][v]];b=MUL[2][ADD[u][neg[v]]]
            w*=wt[a]*wt[b]
        Pv[B(X,X)]+=w
    denu=sum(Pu.values());denv=sum(Pv.values());assert denu==18**r
    ans=Fraction(sum(w*Pv[tuple((a+b)%3 for a,b in zip(k,target))] for k,w in Pu.items()),denu*denv)
    # eta=1/(4 |W|^2); epsilon=eta^4 * (1-cos(2pi/3)).
    eps=Fraction(3,2)*Fraction(1,4*len(W)**2)**4
    bound=(1-eps)*Fraction(Pu[zero],denu)+eps*Fraction(1,3**h)
    assert ans<=bound,(U,T,ans,bound)

rng=random.Random(23)
for r in (3,4,5):
    for _ in range(2):
        H=row_product(r,[[rng.choice(W) for j in range(r)] for _ in range(r-3)])
        check_rank_mask(r,H,lambda z:dig[z][2])
print('PASS F27 proper generating W: exact masked rank/trace visibility, r=3,4,5')
for i in range(12):
    U=tuple(rng.choice(W) for j in range(3));T=tuple(j for j in range(3) if rng.randrange(2))
    check_conditional_quad(U,T,lambda z:dig[z][i%3])
print('PASS F27 conditional quadratic contraction, 12 exact cases')
