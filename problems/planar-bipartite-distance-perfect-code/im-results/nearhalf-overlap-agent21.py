"""Exact overlap identities and stub-realization regression, no dependencies.
Run: python nearhalf-overlap-agent21.py
Only finite checks; see the companion analytic theorem for all h.
"""
from collections import Counter, defaultdict, deque
from random import Random

def quotient(h):
    M=2*h+1
    f=[3]+[2 if i%2 else 1 for i in range(1,M)]+[0]
    w=[1]+[3]*(M-1)+[1]
    return M,f,w

def even_basis(h):
    # Return 3*p_j(B), with p_0=1, p_1=(B+I)/3.
    n=h+1
    B=[[(0,-1),(1,3)]]+ [[(i-1,1),(i+1,1)] for i in range(1,h)]+[[(h-1,1),(h,1)]]
    P0=[[3*int(i==j) for j in range(n)] for i in range(n)]
    P1=[[int(i==j) for j in range(n)] for i in range(n)]
    for i,rs in enumerate(B):
        for j,x in rs:P1[i][j]+=x
    P=[P0,P1]
    for k in range(2,h+1):
        P.append([[sum(x*P[-1][j][l] for j,x in B[i])-P[-2][i][l] for l in range(n)] for i in range(n)])
    return P

def tables(h,u,P=None):
    M,f,w=quotient(h);a=sum(u);P=P or even_basis(h)
    A=[[sum(u[k]*P[k][i][j] for k in range(h+1)) for j in range(h+1)] for i in range(h+1)]
    assert all(x%3==0 for x in A[0]);A[0]=[x//3 for x in A[0]]
    C=[[0]*(M+1) for _ in range(M+1)]
    for i in range(h+1):
        for j in range(h+1):C[2*i][2*j]=C[M-2*i][M-2*j]=A[i][j]
    E=[]
    for i in range(M):
        row=[];prev=0
        for j in range(M+1):
            v=f[i]*C[i][j] if (i+j)%2==0 else (3-f[i+1])*C[i+1][j]
            v-=prev
            if j==M:assert v==0
            else:row.append(v)
            prev=v
        E.append(row)
    return C,E

def support(C,E):
    M=len(E);V=[(i,j) for i in range(M+1) for j in range(M+1) if C[i][j]>0]
    adj={v:set() for v in V}
    for i in range(M):
        for j in range(M):
            if E[i][j]<=0:continue
            v,w=((i,j),(i+1,j+1)) if (i+j)%2==0 else ((i,j+1),(i+1,j))
            assert v in adj and w in adj;adj[v].add(w);adj[w].add(v)
    return adj

def components(adj):
    remain=set(adj);out=[]
    while remain:
        v=min(remain);S={v};q=[v]
        for x in q:
            for y in adj[x]:
                if y not in S:S.add(y);q.append(y)
        remain-=S;out.append(S)
    return out

def check_tables(h,u,C,E):
    M,f,w=quotient(h);a=sum(u);k=a-u[0]
    assert all(C[i][j]==C[j][i]==C[M-i][M-j] for i in range(M+1) for j in range(M+1))
    assert all(E[i][j]==E[j][i]==E[M-1-i][M-1-j] for i in range(M) for j in range(M))
    assert C[0][::2]==list(u)
    assert [sum(r) for r in C]==[a*x for x in w]
    assert [sum(r) for r in E]==[a*w[i]*f[i] for i in range(M)]
    def e(i,j):return E[i][j] if 0<=i<M and 0<=j<M else 0
    for i in range(M+1):
        for j in range(i%2,M+1,2):
            assert e(i,j)+e(i,j-1)==f[i]*C[i][j]
            assert e(i-1,j)+e(i-1,j-1)==(3-f[i])*C[i][j]
            assert e(i,j)+e(i-1,j)==f[j]*C[i][j]
            assert e(i,j-1)+e(i-1,j-1)==(3-f[j])*C[i][j]
    assert E[2][2]==3*u[0]+u[1]-u[2]
    for d in range(3,h+1):assert E[2][2*d-2]==u[d-2]+u[d-1]-u[d]
    D=2*sum(u[j]*(2*h-1+j if j%2 else 4*h-j) for j in range(1,h+1))
    assert D==(6*h+2)*a-sum(C[i][i] for i in range(M+1))
    assert 4*h*k<=D<=(8*h-4)*k
    full_edges=3*((6*h+2)*a)//2-sum(E[i][i] for i in range(M))
    assert full_edges==3*D//2+4*k
    assert sum(E[i][j] for i in range(M) for j in range(M) if (i+j)%2)==8*sum(j*u[j] for j in range(1,h+1))
    return D

def realize(h,u,C,E,rng):
    """Produce 3-fold simple lift, then merge shared-cell components."""
    M,f,w=quotient(h);adj=support(C,E)
    ty=[];stubs=defaultdict(list)
    def e(i,j):return E[i][j] if 0<=i<M and 0<=j<M else 0
    for i,j in sorted(adj):
        n=C[i][j];lo=max(0,f[i]+f[j]-3);hi=min(f[i],f[j]);rem=e(i,j)-n*lo
        assert 0<=rem<=n*(hi-lo)
        for _ in range(n):
            p=lo+min(rem,hi-lo);rem-=p-lo
            v=len(ty);ty.append((i,j))
            for di,dj,c in ((1,1,p),(1,-1,f[i]-p),(-1,1,f[j]-p),(-1,-1,3-f[i]-f[j]+p)):
                stubs[((i,j),(i+di,j+dj))]+=[v]*c
        assert rem==0
    mult=Counter()
    for a,b in list(stubs):
        if a>=b:continue
        L=stubs[a,b];R=stubs[b,a];assert len(L)==len(R)
        rng.shuffle(R)
        for x,y in zip(L,R):mult[tuple(sorted((x,y)))]+=1
    n=len(ty);t=3;G=[set() for _ in range(t*n)];T=[x for x in ty for _ in range(t)]
    for (x,y),c in mult.items():
        assert c<=3
        for s in range(c):
            for k in range(t):
                v=t*x+k;z=t*y+(k+s)%t;assert z not in G[v];G[v].add(z);G[z].add(v)
    assert all(len(q)==3 for q in G)
    # Merge components sharing an edge type. Each cell has a common majority-majority incidence.
    while True:
        cc=components({i:q for i,q in enumerate(G)});seen={};found=None
        for c,S in enumerate(cc):
            for v in S:
                for z in G[v]:
                    if v>z:continue
                    k=tuple(sorted((T[v],T[z])))
                    if k in seen and seen[k][0]!=c:found=(*seen[k][1],v,z);break
                    seen[k]=(c,(v,z))
                if found:break
            if found:break
        if not found:break
        a,b,c,d=found
        if T[a]!=T[c]:c,d=d,c
        assert T[a]==T[c] and T[b]==T[d]
        for v,z in ((a,b),(c,d)):G[v].remove(z);G[z].remove(v)
        for v,z in ((a,d),(c,b)):assert z not in G[v];G[v].add(z);G[z].add(v)
    assert len(components({i:q for i,q in enumerate(G)}))==len(components(adj))
    return G,T

def verify_pair(h,G,T,u):
    M,f,w=quotient(h);n=len(G);ct=Counter(T);edge=Counter();sign=[set() for _ in G];changed=[set() for _ in G]
    for v,(i,j) in enumerate(T):
        assert len(G[v])==3
        assert sorted(T[z][0] for z in G[v])==[i-1]*(3-f[i])+[i+1]*f[i]
        assert sorted(T[z][1] for z in G[v])==[j-1]*(3-f[j])+[j+1]*f[j]
        for z in G[v]:
            p,q=T[z]
            if (p-i)!=(q-j):sign[v].add(z)
            if i!=j or p!=q:changed[v].add(z)
            if v<z:edge[min(i,p),min(j,q)]+=1
    a=sum(u);C,E=tables(h,[3*x for x in u]);assert all(ct[i,j]==C[i][j] for i in range(M+1) for j in range(M+1))
    assert all(edge[i,j]==E[i][j] for i in range(M) for j in range(M))
    k=3*(a-u[0]);D=sum(i!=j for i,j in T);S=sum(i==j and bool(changed[v]) for v,(i,j) in enumerate(T))
    assert S==4*k and D==check_tables(h,[3*x for x in u],C,E)
    assert all(len(q) in (0,2) for q in sign)
    assert sum(map(len,sign))//2==8*3*sum(j*u[j] for j in range(1,h+1))
    X={v for v,(i,j) in enumerate(T) if i==0};Y={v for v,(i,j) in enumerate(T) if j==0}
    def dist(S):
        d=[-1]*n;Q=deque(S)
        for v in S:d[v]=0
        while Q:
            v=Q.popleft()
            for z in G[v]:
                if d[z]<0:d[z]=d[v]+1;Q.append(z)
        return d
    assert dist(X)==[i for i,j in T] and dist(Y)==[j for i,j in T]
    # Every component of full port disagreement independently switches.
    for U in components({i:q for i,q in enumerate(changed) if q}):
        b=[j if v in U else i for v,(i,j) in enumerate(T)]
        for v,i in enumerate(b):assert sorted(b[z] for z in G[v])==[i-1]*(3-f[i])+[i+1]*f[i]
        kk=len(X-{v for v,i in enumerate(b) if i==0});assert kk>=1 and len(U)<=8*h*kk
    return len(components({i:q for i,q in enumerate(G)}))

def main():
    rng=Random(20261202);basis=0;random_tables=0;realizations=0;connected=0
    for h in range(2,31):
        P=even_basis(h)
        for j in range(h+1):
            u=[int(i==j) for i in range(h+1)];C,E=tables(h,u,P);check_tables(h,u,C,E);basis+=1
        for _ in range(10):
            u=[rng.randrange(5) for i in range(h+1)];C,E=tables(h,u,P);check_tables(h,u,C,E);random_tables+=1
    for h in range(2,9):
        P=even_basis(h)
        cases=[[1]+[0]*h,[0]+[1]*h,[3]+[1]*h]
        for _ in range(20):cases.append([rng.randrange(6)]+[rng.randrange(3) for _ in range(h)])
        for u in cases:
            if not sum(u):continue
            C,E=tables(h,u,P)
            if min(map(min,C))<0 or min(map(min,E))<0:continue
            G,T=realize(h,u,C,E,rng);cc=verify_pair(h,G,T,u);realizations+=1;connected+=cc==1
    print(dict(basis=basis,random_tables=random_tables,simple_realizations=realizations,connected_realizations=connected))

if __name__=='__main__':main()
