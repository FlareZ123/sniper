"""Exact small-instance diagnostics with arbitrary slope subspaces.

For each candidate, reconstruct the entire first-grade slope eigenspace from
(A-lambda_1 I) on the layerwise linear coordinates, then test its Schur-power
filtration. The theorem is analytic, not inferred from this finite diagnostic.
"""
from fractions import Fraction as F
from parallel_layers27 import candidates, orthogonalize


def nullspace(M,m):
    M=[list(map(F,row)) for row in M]; piv=[]; h=0
    for j in range(m):
        i=next((i for i in range(h,len(M)) if M[i][j]),None)
        if i is None: continue
        M[h],M[i]=M[i],M[h]
        a=M[h][j]; M[h]=[x/a for x in M[h]]
        for i in range(len(M)):
            if i==h or not M[i][j]: continue
            a=M[i][j]; M[i]=[x-a*y for x,y in zip(M[i],M[h])]
        piv.append(j); h+=1
    basis=[]
    for j in range(m):
        if j in piv: continue
        v=[F(0)]*m; v[j]=1
        for i,k in enumerate(piv): v[k]=-M[i][j]
        basis.append(v)
    return basis


def independent(vectors):
    B=[]
    for v in vectors:
        u=orthogonalize(v,B)
        if any(u): B.append(u)
    return B


def arbitrary_slope_full_q(rows,x,m,l):
    n=m*l; a=sum(v<l for v in rows[0]); b=sum(l<=v<2*l for v in rows[0]); lam=a-b
    local=[]
    for i in range(m):
        mean=sum(F(x[v]) for v in range(i*l,(i+1)*l))/l
        local.append([F(x[v])-mean if v//l==i else F(0) for v in range(n)])
    M=[[sum(u[w] for w in rows[v])-lam*u[v] for u in local] for v in range(n)]
    W=nullspace(M,m)
    if not W or any(all(not w[i] for w in W) for i in range(m)): return None
    basis=[]; eigen=[]; powers=[[F(1)]*m]
    for r in range(l+1):
        if r==0: cand=[[1]*n]
        else:
            powers=independent([[a*b for a,b in zip(u,w)] for u in powers for w in W])
            cand=[[x[v]**j if v//l==i else 0 for v in range(n)]
                  for i in range(m) for j in range(r)]
            cand += [[u[v//l]*x[v]**r for v in range(n)] for u in powers]
        grade=[]
        for v in cand:
            u=orthogonalize(v,basis+grade)
            if any(u): grade.append(u)
        if not grade: return None
        theta=None
        for u in grade:
            Au=[sum(u[w] for w in rows[v]) for v in range(n)]
            j=next(j for j in range(n) if u[j]); s=Au[j]/u[j]
            if any(Au[v]!=s*u[v] for v in range(n)): return None
            if theta is not None and s!=theta: return None
            theta=s
        if theta in eigen: return None
        eigen.append(theta); basis+=grade
        if len(basis)==n: return len(W),tuple(eigen)
    return None


def is_complete_bipartite(rows,m):
    n=len(rows); side=rows[0]; other=set(range(n))-side
    return len(side)==len(other)==m and all(rows[v]==other for v in side) and all(rows[v]==side for v in other)


def main():
    checked=accepted=0
    for m,l in [(2,2),(3,2),(4,2),(5,2),(2,3),(3,3),(2,4)]:
        coords=[list(range(l))*m,
                [3*i+j*j for i in range(m) for j in range(l)],
                [i*i+(i+1)*(j*j+j) for i in range(m) for j in range(l)]]
        for rows in candidates(m,l):
            for x in coords:
                checked+=1
                out=arbitrary_slope_full_q(rows,x,m,l)
                if out is not None:
                    accepted+=1
                    assert l==2 and is_complete_bipartite(rows,m)
                    assert out==(m-1,(F(m),F(0),F(-m)))
    assert accepted>0
    print(f"PASS: {checked} arbitrary-slope exact graph/embedding checks; {accepted} full-Q cases, all complete bipartite")


if __name__=='__main__': main()
