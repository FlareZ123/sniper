"""Exact core-radius certificate for the six-ray triangular-prism cone.
No external dependencies. Optional integer arguments select symmetry cases.
"""
from itertools import permutations, combinations
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache

Q=1<<60
G4=tuple(tuple(4 if i==j else 1 if i//3==j//3 or i%3==j%3 else -2 for j in range(6)) for i in range(6))
G=tuple(tuple(F(x,4) for x in row) for row in G4)
DELTA=F(1,100)

def parts(n,k):
    def rec(a,m):
        if len(a)==n:
            if m==k:
                yield tuple(tuple(i for i,v in enumerate(a) if v==j) for j in range(k))
            return
        for j in range(min(m+1,k)):
            yield from rec(a+[j],max(m,j+1))
    yield from rec([0],1)

def can(p):
    maps=[tuple((i//3^s)*3+q[i%3] for i in range(6)) for s in range(2) for q in permutations(range(3))]
    return min(tuple(sorted(tuple(sorted(m[i] for i in g)) for g in p)) for m in maps)

def local_centers(p):
    grp={j:i for i,g in enumerate(p) for j in g}
    out=[]
    for T in combinations(range(6),3):
        if len({grp[i] for i in T})<3:
            continue
        neg=[i for i in T if sum(G[i][j]<0 for j in T if i!=j)==2]
        if len(neg)!=1:
            continue
        unique=neg[0]
        v=tuple(F(3 if j==unique else 2 if j in T else 0,7) for j in range(6))
        beta=tuple(v[next(i for i in T if grp[i]==grp[j])] for j in range(6))
        a=tuple(G[next(i for i in T if grp[i]==grp[j])][j] for j in range(6))
        c=tuple(1/b+F(1,4) for b in beta)
        bmin=min(beta)
        assert all(1+DELTA**2/(4*(bmin-DELTA))<=c[j]*(beta[j]-DELTA) for j in range(6))
        M=tuple(tuple(7*G[i][j]-a[i]*a[j]-(c[i]*(G[i][j]-a[i]*a[j]) if grp[i]==grp[j] else 0) for j in range(6)) for i in range(6))
        grad=tuple(sum(M[i][j]*v[j] for j in range(6)) for i in range(6))
        assert all(x>=0 for x in grad) and all(grad[i]==0 for i in T)
        I=[j for j in range(6) if j not in T]
        Z=[j for j in I if grad[j]==0]
        P=[j for j in I if grad[j]>0]
        r,s,j0=T
        A,B,C=M[r][r],M[r][s],M[s][s]
        det=A*C-B*B
        assert A>0 and det>0
        H={(i,j):M[i][j]-(C*M[i][r]*M[r][j]-B*(M[i][r]*M[s][j]+M[i][s]*M[r][j])+A*M[i][s]*M[s][j])/det for i in I for j in I}
        assert all(H[i,j]>=0 for i in Z for j in Z)
        assert all(H[i,i]>0 for i in Z)
        bound=max([F(0)]+[-H[i,j] for i in I for j in I if i in P or j in P])
        if P:
            assert (1-DELTA/bmin)*min(grad[j] for j in P)>bound*DELTA
        out.append(tuple(int(7*x) for x in v))
    return out

def cert(p, limit=5000000):
    centers=local_centers(p)
    @lru_cache(maxsize=200000)
    def vdata(w):
        s=sum(w)
        t=sum(w[:3])-sum(w[3:])
        c=[w[i]+w[i+3] for i in range(3)]
        x=-2*c[0]+c[1]+c[2]
        y=c[1]-c[2]
        n=(s*s+3*t*t+x*x+3*y*y)//2
        z=0
        for g in p:
            a=sum(G4[i][j]*w[i]*w[j] for i in g for j in g)
            assert a>=0
            z+=isqrt(a-1)+1 if a else 0
        return (s,t,x,y),z*z-7*n,z*z
    def dd(a,b):
        s,t,x,y=(u-v for u,v in zip(a,b))
        return (s*s+3*t*t+x*x+3*y*y)//2
    def ip2(a,b):
        return a[0]*b[0]+3*a[1]*b[1]+a[2]*b[2]+3*a[3]*b[3]
    root=tuple(tuple(Q if i==j else 0 for i in range(6)) for j in range(6))
    stack=[(root,0)]
    nleaf=nn=depth=nlocal=0
    while stack:
        vs,d=stack.pop()
        nn+=1
        depth=max(depth,d)
        if nn>limit:
            raise RuntimeError(('node limit',p,nn,depth))
        if any(all(100*sum(abs(7*w[j]-Q*v[j]) for j in range(6))<=7*Q for w in vs) for v in centers):
            nleaf+=1
            nlocal+=1
            continue
        data=[vdata(v) for v in vs]
        ms=[x[1] for x in data]
        top=max(ms)
        if top>=0:
            raise RuntimeError(('nonnegative vertex',p,nn,top,vs[ms.index(top)]))
        pairs=[(dd(data[i][0],data[j][0]),i,j) for i in range(6) for j in range(i+1,6)]
        diam,i,j=max(pairs)
        if 12*top+35*diam<0 or all(ms[i]+ms[j]+7*q<=0 for q,i,j in pairs):
            nleaf+=1
            continue
        cs=tuple(sum(v[0][i] for v in data) for i in range(4))
        if all(72*v[2]-7*(12*ip2(cs,v[0])-ip2(cs,cs))<0 for v in data):
            nleaf+=1
            continue
        a,b=vs[i],vs[j]
        if any((u+v)%2 for u,v in zip(a,b)):
            raise RuntimeError(('depth resolution',p,d))
        m=tuple((u+v)//2 for u,v in zip(a,b))
        v1=list(vs)
        v2=list(vs)
        v1[i]=m
        v2[j]=m
        stack.append((tuple(v2),d+1))
        stack.append((tuple(v1),d+1))
    print(p,'centers',len(centers),'nodes',nn,'leaves',nleaf,'local',nlocal,'depth',depth,flush=True)
    return len(centers),nn,nleaf,nlocal,depth

EXPECTED=[
    (1,30543,15272,492,66),(2,54181,27091,801,66),
    (2,39707,19854,634,66),(2,102385,51193,1934,66),
    (2,110309,55155,2016,66),(0,753,377,0,14),
    (1,24289,12145,413,66),(3,152865,76433,2634,67),
    (1,15235,7618,351,64),(2,30931,15466,418,66),
    (4,176961,88481,3079,102),(6,423947,211974,6369,102),
    (2,59931,29966,1366,102),(0,963,482,0,13)
]
if __name__=='__main__':
    import sys
    raw=list(parts(6,3))
    assert len(raw)==90
    pp=sorted(set(can(p) for p in raw))
    assert len(pp)==14
    select=set(map(int,sys.argv[1:])) if len(sys.argv)>1 else set(range(14))
    assert select and select<=set(range(14))
    for i,p in enumerate(pp):
        if i in select:
            assert cert(p)==EXPECTED[i]
    print('PASS: exact prism core radius and equality cases',sorted(select))
