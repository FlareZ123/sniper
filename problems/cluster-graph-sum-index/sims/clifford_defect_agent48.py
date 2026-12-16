"""Exact finite diagnostic for Clifford rank-defect extremizers, Agent48."""
from itertools import combinations

def add(a,b,p,sign=1):
    z=dict(a)
    for i,c in b.items():
        z[i]=(z.get(i,0)+sign*c)%p
        if not z[i]: del z[i]
    return z

def action(v,g,x,p):
    n=len(v);phi=[sum(v[i]*g[i][j] for i in range(n))%p for j in range(n)]
    y={}
    for mask,a in x.items():
        for j in range(n):
            c=phi[j] if mask>>j&1 else v[j]
            if c:
                m=mask^(1<<j)
                s=-1 if (mask&((1<<j)-1)).bit_count()%2 else 1
                y[m]=(y.get(m,0)+s*a*c)%p
    return {i:c for i,c in y.items() if c}

checks=0
for p in (3,5,7,11):
    for t in range(5,10):
        n=t-1; K=1<<n
        g=[[1 if i==j==0 else 0 if i==0 or j==0 else -1 if i==j else 1 for j in range(n)] for i in range(n)]
        v=[[int(j==0) for j in range(n)],[-int(j==0) for j in range(n)]]+[[int(j==i) for j in range(n)] for i in range(1,n)]
        for i in range(t):
            q=1 if i<2 else -1
            for mask in range(K):
                x={mask:1}
                assert action(v[i],g,action(v[i],g,x,p),p)=={mask:q%p}
                checks+=1
        for i,j in combinations(range(t),2):
            b=[a+c for a,c in zip(v[i],v[j])]
            if (i,j)==(0,1):
                assert not any(b)
                continue
            k=next(k for k in range(t) if sum(b[a]*g[a][c]*v[k][c] for a in range(n) for c in range(n))%p)
            w=v[k]; coeff=2*sum(b[a]*g[a][c]*w[c] for a in range(n) for c in range(n))%p
            for mask in range(K):
                x={mask:1}
                bx=action(b,g,x,p)
                assert not action(b,g,bx,p)
                assert add(action(b,g,action(w,g,x,p),p),action(w,g,bx,p),p)=={mask:coeff}
                checks+=1
print(checks,'basis-vector square and anticommutator checks PASS')
