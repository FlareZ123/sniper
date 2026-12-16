"""Finite geometry certificate over Z[1/6], valid in characteristic !=2,3."""
from fractions import Fraction as F
from itertools import permutations, combinations
from collections import defaultdict
U=[(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,-1),(0,1,1)]
def unit(x):
    n=abs(F(x).numerator)
    if n==0:return False
    for p in (2,3):
        while n%p==0:n//=p
    d=F(x).denominator
    for p in (2,3):
        while d%p==0:d//=p
    return n==d==1

def rr(A,ncols=None):
    A=[list(map(F,row)) for row in A]
    nr=len(A); nc=len(A[0]) if ncols is None else ncols; piv=[]
    for j in range(nc):
        if len(piv)==nr:break
        i=len(piv); choices=[k for k in range(i,nr) if A[k][j]]
        if not choices:continue
        k=next((k for k in choices if unit(A[k][j])),None)
        assert k is not None, ('nonunit pivot',j,A)
        A[i],A[k]=A[k],A[i]
        d=A[i][j];A[i]=[x/d for x in A[i]]
        for k in range(nr):
            if k!=i and A[k][j]:
                d=A[k][j];A[k]=[x-d*y for x,y in zip(A[k],A[i])]
        piv.append(j)
    return tuple(tuple(r) for r in A),tuple(piv)

def mat(cols): return tuple(tuple(F(c[i]) for c in cols) for i in range(3))
def mm(A,B):return tuple(tuple(sum(x*y for x,y in zip(r,c)) for c in zip(*B)) for r in A)
def kernel(A):
    R,piv=rr(A);free=[j for j in range(len(A[0])) if j not in piv];out=[]
    for j in free:
        v=[F(0)]*len(A[0]);v[j]=F(1)
        for i,k in enumerate(piv):v[k]=-R[i][j]
        out.append(tuple(v))
    return tuple(out)
def norm(v):
    d=next(x for x in v if x);assert unit(d)
    return tuple(x/d for x in v)

def rank(A):return len(rr(A)[1])
P=mat(U)
# 24 assignments, collapse exactly equal full row spaces over Z[1/6].
Rs={}
for perm in permutations(range(3)):
    for flips in [(0,0,0),(0,1,1),(1,0,1),(1,1,0)]:
        p=tuple(2*perm[i]+(j^flips[i]) for i in range(3) for j in range(2))
        Q=mat([U[i] for i in p]);R,piv=rr(Q);assert len(piv)==3
        Rs.setdefault(R,p)
assert len(Rs)==12
for g in range(6):
    J=[i for i in range(6) if i!=g]; M=mat([U[i] for i in J]);K=kernel(M)
    assert len(K)==2
    KT=tuple(zip(*K)); groups=defaultdict(list);systems=[];targets=[]
    for j,p in enumerate(Rs.values()):
        A=mat([U[p[i]] for i in J]);b=U[p[g]]
        assert rank(A)==3
        B=mm(A,KT);rk=rank(B)
        if rk==0:
            groups['all'].append(j)
            # A and M have equal kernel. Solve A z=b, then M z is unique.
            aug=tuple(r+(F(t),) for r,t in zip(A,b));R,piv=rr(aug,ncols=5)
            z=[F(0)]*5
            for i,k in enumerate(piv):z[k]=R[i][5]
            w=tuple(sum(a*b for a,b in zip(r,z)) for r in M)
            assert w in (tuple(map(F,U[g])),tuple(-F(x) for x in U[g]))
            targets.append(w)
        elif rk==1:
            line=norm(kernel(B)[0]);assert line in [(1,0),(0,1),(1,1),(1,-1)]
            groups[line].append(j)
        else: assert rk==2
        systems.append((A,tuple(map(F,b))))
    assert groups['all']
    assert len(set(targets))<=2
    # For every possible actual relation line in ker M (2D), the special
    # slope keys are distinct mod p>=5. All other slopes are 'generic'.
    for key in ['generic']+[k for k in groups if k!='all']:
        cand=groups['all']+(groups[key] if key!='generic' else [])
        # Equal augmented rowspaces give equal affine planes in E=K^5,
        # hence equal affine lines in E/actual relation line.
        lines={}
        for i in cand:
            A,b=systems[i]; aug=tuple(r+(-t,) for r,t in zip(A,b))
            R,piv=rr(aug);assert len(piv)==3
            lines.setdefault(R,i)
        ls=list(lines.values()); edges=[]
        for i,j in combinations(ls,2):
            A,b=systems[i];B,d=systems[j];stack=A+B
            aug=tuple(r+(-t,) for r,t in zip(stack,b+d))
            if rank(stack)==rank(aug):edges.append((i,j))
        assert len(edges)<=2,(g,key,ls,edges)
        print('g=',g,'kernel=',key,'lines=',ls,'edges=',edges)
print('all pivots are units in Z[1/6]; target and no-triangle checks passed')
