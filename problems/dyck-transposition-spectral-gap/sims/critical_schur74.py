"""Exact rational Schur complement for the local Dyck Hodge residual.
No external dependencies.  The theorem in the accompanying note is analytical;
this script tests its exact formula and sharp negative-index construction.
"""
from fractions import Fraction as F
from random import Random


def data(gaps):
    assert all(g >= 1 for g in gaps)
    s = [2, *gaps]
    u = [*gaps, 2]
    l = sum(s)
    S = [sum(s[:i+1]) for i in range(len(s))]
    T = [sum(u[i:]) for i in range(len(u))]
    return s,u,l,S,T


def coefficients(gaps):
    s,u,l,S,T = data(gaps)
    n = len(s)
    a = [F(T[i]-2,S[i]*u[i]) for i in range(n)]
    b = [F(S[i]-2,T[i]*s[i]) for i in range(n)]
    c = [1-F(l,S[i]*T[i]) for i in range(n)]
    d = [F(l,S[i]*T[i+1])-1 for i in range(n-1)]
    return a,b,c,d


def schur(gaps):
    a,b,c,d = coefficients(gaps)
    diag = d[:]
    off = []
    for i,(x,y,z) in enumerate(zip(a,b,c)):
        h = x+y+z
        if i < len(d):
            diag[i] += x*(y+z)/h
        if i > 0:
            diag[i-1] += y*(x+z)/h
        if 0 < i < len(d):
            off.append(-x*y/h)
    return diag,off


def inertia(A):
    """Symmetric exact congruence, including zero pivots."""
    A = [[F(x) for x in row] for row in A]
    pos=neg=zero=0
    while A:
        k=len(A)
        idx=next((i for i in range(k) if A[i][i]),None)
        if idx is not None:
            A[0],A[idx]=A[idx],A[0]
            for row in A: row[0],row[idx]=row[idx],row[0]
            p=A[0][0]
            pos+=p>0; neg+=p<0
            A=[[A[i][j]-A[i][0]*A[0][j]/p for j in range(1,k)] for i in range(1,k)]
        else:
            pair=next(((i,j) for i in range(k) for j in range(i+1,k) if A[i][j]),None)
            if pair is None:
                zero+=k;break
            i,j=pair; perm=[i,j]+[x for x in range(k) if x not in pair]
            A=[[A[a][b] for b in perm] for a in perm];p=A[0][1]
            pos+=1;neg+=1
            A=[[A[i][j]-(A[i][0]*A[1][j]+A[i][1]*A[0][j])/p for j in range(2,k)] for i in range(2,k)]
    return pos,neg,zero


def direct(gaps):
    s,u,l,_,_=data(gaps)
    cells=[(i,j) for i in range(len(s)) for j in range(i,len(s))]
    return [[F((l-1)*(i==p and j==q),s[i]*u[j])+
             (int(i<=q and p<=j)*F(s[i]-(i==p),s[i])*F(u[j]-(j==q),u[j]))
             for p,q in cells] for i,j in cells]


def reconstruct(gaps,Z,W):
    """Build the exact minimum weighted-norm triangular array for marginals.
    W includes zeros at both endpoints: W[0]=W[t]=0.
    """
    s,u,l,S,T=data(gaps); t=len(s)
    r=[Z[i]-W[i] for i in range(t)]
    c=[Z[i]-W[i+1] for i in range(t)]
    # Start with the merged last row; reverse each merge.
    rows=[[F(c[-1])]]
    for k in range(t-2,-1,-1):
        total=rows.pop(0)
        old=[F(S[k],S[k+1])*x+F(u[j],T[k+1])*(W[k+1]-F(S[k],S[k+1])*Z[k+1])
             for j,x in enumerate(total,k+1)]
        new=[x-y for x,y in zip(total,old)]
        rows.insert(0,new);rows.insert(0,[F(c[k])]+old)
    assert [sum(row) for row in rows]==r
    assert [sum(rows[i][j-i] for i in range(j+1)) for j in range(t)]==c
    return rows


def objective(gaps,rows):
    s,u,l,S,T=data(gaps);t=len(s)
    r=[sum(row) for row in rows];c=[sum(rows[i][j-i] for i in range(j+1)) for j in range(t)]
    Z=[sum(r[:i+1])-sum(c[:i]) for i in range(t)]
    W=[0]+[sum(r[:i+1])-sum(c[:i+1]) for i in range(t)]
    E=sum(x*x/F(s[i]*u[i+j]) for i,row in enumerate(rows) for j,x in enumerate(row))
    return l*E-sum(x*x/F(w) for x,w in zip(r,s))-sum(x*x/F(w) for x,w in zip(c,u))+sum(x*x for x in Z)-sum(x*x for x in W)


def exact_check(gaps,rng):
    t=len(gaps)+1
    a,b,c,d=coefficients(gaps)
    diag,off=schur(gaps)
    mat=[[diag[i] if i==j else off[min(i,j)] if abs(i-j)==1 else F(0) for j in range(t-1)] for i in range(t-1)]
    p,n,z=inertia(mat)
    assert inertia(direct(gaps))==(p+t*(t+1)//2-(t-1),n,z),gaps
    assert n<=max(0,t-3)
    W=[0]+[F(rng.randrange(-7,8)) for _ in range(t-1)]+[0]
    Z=[(a[i]*W[i+1]+b[i]*W[i])/(a[i]+b[i]+c[i]) for i in range(t)]
    rows=reconstruct(gaps,Z,W)
    v=objective(gaps,rows)
    rhs=sum(diag[i]*W[i+1]**2 for i in range(t-1))+2*sum(off[i]*W[i+1]*W[i+2] for i in range(t-2))
    assert v==rhs,(gaps,v,rhs)
    flat=[x for row in rows for x in row]
    direct_mat=direct(gaps)
    assert v==sum(x*y*direct_mat[i][j] for i,x in enumerate(flat) for j,y in enumerate(flat))


if __name__=='__main__':
    rng=Random(74)
    count=0
    from itertools import product
    for t in range(1,6):
        for gaps in product(range(1,5),repeat=t-1):
            exact_check(gaps,rng);count+=1
    for t in range(6,10):
        for _ in range(20):
            exact_check([rng.randrange(1,30) for _ in range(t-1)],rng);count+=1
    for t in range(4,16):
        g=5*(t-1)+2; diag,off=schur([g]*(t-1));
        mat=[[diag[i] if i==j else off[min(i,j)] if abs(i-j)==1 else F(0) for j in range(t-1)] for i in range(t-1)]
        assert inertia(mat)[1]==t-3
    print(f'{count} exact congruence/reconstruction cases; sharpness t=4..15: PASS')
