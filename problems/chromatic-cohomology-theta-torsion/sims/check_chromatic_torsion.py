"""Independent direct chromatic d0 Smith-form diagnostic; Python 3 + SymPy."""
from itertools import product
from sympy import zeros
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

def comps(total,n,cap):
    if n==0:
        if total==0: yield ()
        return
    for v in range(max(0,total-cap*(n-1)),min(cap,total)+1):
        for a in comps(total-v,n-1,cap): yield (v,)+a

def cochain(n,edges,m,j):
    d=m-1
    cols=list(comps(j,n,d))
    rows=[(e,b) for e in edges for b in comps(j,n-1,d)]
    ix={r:i for i,r in enumerate(rows)}
    mat=zeros(len(rows),len(cols))
    for k,a in enumerate(cols):
        for u,v in edges:
            if a[u]+a[v]>d: continue
            b=list(a); b[u]+=b[v]; del b[v]
            mat[ix[((u,v),tuple(b))],k]=1
    sm=smith_normal_form(mat,domain=ZZ)
    ds=[abs(sm[i,i]) for i in range(min(sm.shape)) if sm[i,i]]
    return len(rows)-len(ds),[int(x) for x in ds if x>1]

def theta(ls):
    edges=[];n=2
    for l in ls:
        path=[0]+list(range(n,n+l-1))+[1]; n+=l-1
        edges.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
    return n,edges

if __name__=="__main__":
    for m in range(2,7):
        for ls in [(1,2,2),(1,2,3)]:
            n,e=theta(ls)
            r,t=cochain(n,e,m,(m-1)*(n-2)+1)
            assert r==1 and t==[m]*(2 if ls==(1,2,2) and m>2 else 1)
            print("PASS high grading",m,ls,r,t)
    for ls,expected in [((1,2,2),{4:1,5:2}),((1,2,3),{6:2,7:1}),((1,2,4),{7:2,8:4,9:1})]:
        n,e=theta(ls)
        # Highest possible nonzero torsion is below 2*n-2. The tested
        # lower cutoff includes the predicted support and one below it.
        for j in range(min(expected)-1,2*n+1):
            r,t=cochain(n,e,3,j)
            assert t==[3]*expected.get(j,0),(ls,j,t)
        print("PASS A3 support window",ls,expected)
