from math import comb
from functools import lru_cache
from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csc_matrix

@lru_cache(None)
def kernels(m,k):
    n=k+1
    M=[[int(i==j) for j in range(n)] for i in range(n)]
    for _ in range(2*m-1):
        M=[[(M[i-1][j] if i>0 else 0)+(M[i+1][j] if i<n-1 else 0) for j in range(n)] for i in range(n)]
    return [((M[i-1][i] if i>0 else 0)+(M[i+1][i] if i<n-1 else 0))*2**(2*m-1)-sum(M[i])*comb(2*m,m) for i in range(n)]

@lru_cache(None)
def cones(k):
    a=k//2+1;b=(k-1)//2+1;n=a+b
    def A(i):return min(i,k-i)
    def B(i):return a+min(i,k-1-i)
    rows=set()
    def add(pos,neg=()):
        w=[0]*n
        for i in pos:w[i]+=1
        for i in neg:w[i]-=1
        if any(w):rows.add(tuple(w))
    for i in range(n):add([i])
    for w,fn in [(k,A),(k-1,B)]:
        for i in range(w+1):
            for j in range(i+2,w-i+1,2):add([fn(j)],[fn(i)])
    for i in range(k):
        add([A(i)],[B(i)]);add([A(i+1)],[B(i)])
        for j in range(i+2,k-i,2):add([A(j),B(i)],[A(i),B(j)])
    return sorted(rows)

def target(m,k):
    a=k//2+1;b=(k-1)//2+1
    d=[0]*(a+b)
    for i,x in enumerate(kernels(m,k)):d[min(i,k-i)]+=x
    for i,x in enumerate(kernels(m,k-1)):d[a+min(i,k-1-i)]-=x
    return d

def exact_solve(cols,d):
    n=len(d);p=len(cols);M=[[F(c[i]) for c in cols]+[F(d[i])] for i in range(n)]
    piv=[];r=0
    for c in range(p):
        j=next((j for j in range(r,n) if M[j][c]),None)
        if j is None:continue
        M[r],M[j]=M[j],M[r];t=M[r][c];M[r]=[x/t for x in M[r]]
        for j in range(n):
            if j!=r and M[j][c]:
                t=M[j][c];M[j]=[x-t*y for x,y in zip(M[j],M[r])]
        piv.append(c);r+=1
    if any(row[-1] for row in M[r:]):return None
    x=[F(0)]*p
    for j,c in enumerate(piv):x[c]=M[j][-1]
    if min(x,default=0)<0:return None
    if any(sum(x[j]*cols[j][i] for j in range(p))!=d[i] for i in range(n)):return None
    return x

@lru_cache(None)
def lp_matrix(k):return csc_matrix(np.array(cones(k),dtype=float).T)

def certificate(m,k):
    d=target(m,k);scale=max(map(abs,d))
    if not scale:return []
    C=cones(k);res=linprog(np.ones(len(C)),A_eq=lp_matrix(k),b_eq=np.array([v/scale for v in d]),bounds=(0,None),method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
    if not res.success:raise RuntimeError(('lp',m,k,res.message))
    for eps in [1e-7,1e-9,1e-12,0]:
        supp=[i for i,v in enumerate(res.x) if v>eps]
        x=exact_solve([C[i] for i in supp],d)
        if x is not None:return [(i,v) for i,v in zip(supp,x) if v]
    raise RuntimeError(('exact',m,k,scale,[(i,v) for i,v in enumerate(res.x) if v>0]))

def verify(m,k,cert):
    C=cones(k);d=target(m,k)
    assert all(0<=i<len(C) and v>=0 for i,v in cert)
    assert all(sum(v*C[i][j] for i,v in cert)==x for j,x in enumerate(d))

def large_width(m):
    L=2*m-1;B=comb(2*m,m);D=[]
    for i in range(L):
        p=sum(comb(L,(L+t)//2) for t in range(-i,i+2) if (L+t)%2==0 and abs(t)<=L)
        b=comb(2*m,m+i+1) if i+1<=m else 0
        D.append(B*(2**L-p)-2**L*b)
    assert all(sum(D[i::2])>=0 for i in range(L))
    assert kernels(m,2*L)==D+[0]+D[::-1]
    assert kernels(m,2*L+1)==D+[0]*2+D[::-1]

if __name__=='__main__':
    import sys,time,json
    low=int(sys.argv[1]) if len(sys.argv)>1 else 2
    high=int(sys.argv[2]) if len(sys.argv)>2 else 16
    certs={};start=time.monotonic()
    for m in range(low,high+1):
        large_width(m)
        for k in range(1,4*m-2+1):
            c=certificate(m,k);verify(m,k,c)
            certs[f'{m},{k}']=[[i,str(v)] for i,v in c]
        print(m,len(certs),round(time.monotonic()-start,2),flush=True)
    if len(sys.argv)>3:
        with open(sys.argv[3],'w') as f:json.dump(certs,f,separators=(',',':'))
