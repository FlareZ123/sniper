"""Exact diagnostics for regular-graph contraction and the quartic theorem.
Python standard library only; the proofs do not depend on these tests.
"""
from itertools import combinations
from collections import Counter, deque
from fractions import Fraction as F
import random


def graph(rows):
    n=len(rows);g=[set() for _ in range(2*n)]
    for i,nb in enumerate(rows):
        for j in nb:g[i].add(n+j);g[n+j].add(i)
    return g


def components(g, removed=()):
    unseen=set(range(len(g)))-set(removed);out=[]
    while unseen:
        u=min(unseen);q=[u];unseen.remove(u)
        for i in q:
            fresh=g[i]&unseen;unseen-=fresh;q.extend(sorted(fresh))
        out.append(set(q))
    return out


def shortest(g,a,b,allowed):
    q=deque([a]); prev={a:None}
    while q:
        u=q.popleft()
        if u==b:break
        for v in sorted(g[u]&allowed):
            if v not in prev:prev[v]=u;q.append(v)
    assert b in prev
    path=[];u=b
    while u is not None:path.append(u);u=prev[u]
    return path


def nonseparating(g,a,b):
    assert len(g[a]&g[b])==1
    cs=components(g,(a,b))
    if len(cs)==1:return a,b,False
    assert len(cs)==2
    T,C=cs
    if len(g[a]&T)<2:T,C=C,T
    P=shortest(g,a,b,T|{a,b})
    r=min(g[a]&T-set(P));p=min(g[a]&C)
    assert g[r]&g[p]=={a}
    assert len(components(g,(r,p)))==1
    return r,p,True


def classification(g):
    n=len(g)//2;assert all(len(s)==4 for s in g)
    for v in range(len(g)):
        for a,b in combinations(sorted(g[v]),2):
            if len(g[a]&g[b])==1:
                x,y,sep=nonseparating(g,a,b)
                return 'pair',(x,y),sep
    for v in range(len(g)):
        for S in combinations(sorted(g[v]),3):
            if len(set.intersection(*(g[x] for x in S)))==1:
                assert len(components(g,S))==1
                return 'triple',S,False
    if n==4:return 'complete',(),False
    if n==5:return 'crown',(0,1,2),False
    twins=[tuple(sorted(w for w in range(len(g)) if g[w]==g[v])) for v in range(len(g))]
    assert all(len(x)==2 for x in twins)
    assert all(len({twins[w] for w in g[v]})==2 for v in range(len(g)))
    return 'twin cycle',(),False


def all_regular(n,d):
    rem=[d]*n;rows=[];choices=tuple(combinations(range(n),d))
    def gen():
        left=n-len(rows)
        if not left:
            assert all(x==0 for x in rem)
            yield tuple(rows);return
        must={j for j in range(n) if rem[j]==left};allowed={j for j in range(n) if rem[j]>0}
        for row in choices:
            if not must<=set(row)<=allowed:continue
            for j in row:rem[j]-=1
            rows.append(row);yield from gen();rows.pop()
            for j in row:rem[j]+=1
    yield from gen()


def separating_example(d):
    n=2*d+2;a,b=2*d,2*d+1;rows=[set() for _ in range(n)]
    for j,i in enumerate([0,0]+list(range(1,d-1))):
        for r in range(d+1):
            if r!=i:rows[r].add(j)
    rows[0]|={a,b}
    for r in range(1,d-1):rows[r].add(a)
    for j in range(d):
        for i in range(d+1):
            if i!=j:rows[d+1+i].add(d+j)
    rows[d+1].add(a)
    for i in range(1,d):rows[d+1+i].add(b)
    g=graph(rows);assert all(len(s)==d for s in g)
    assert len(components(g))==1 and len(components(g,(n+a,n+b)))==2
    assert nonseparating(g,n+a,n+b)[2]


def solve(A,b):
    k=len(b);M=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    for i in range(k):
        p=next((j for j in range(i,k) if M[j][i]),None)
        if p is None:raise ZeroDivisionError
        M[i],M[p]=M[p],M[i];c=M[i][i];M[i]=[x/c for x in M[i]]
        for j in range(k):
            if j!=i:
                c=M[j][i];M[j]=[x-c*y for x,y in zip(M[j],M[i])]
    return [row[-1] for row in M]


def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(A,B):return [[dot(a,b) for b in zip(*B)] for a in A]
def inv(A):return list(map(list,zip(*(solve(A,[int(i==j) for i in range(len(A))]) for j in range(len(A))))))


def linear_relation_section(g,S,data):
    seed=set.intersection(*(g[x] for x in S));assert 1<=len(seed)<len(S)
    a,b=S[:2];edge=lambda u,v:tuple(sorted((u,v)))
    seeds=sorted(seed);v={a:[F(1),F(0),F(0)]}
    if len(S)==2:
        r=seeds[0];lam=F(data[edge(r,b)])/data[edge(r,a)]
        if not lam:raise ZeroDivisionError
        v[b]=[lam,F(0),F(0)]
    else:
        c=S[2];v[b]=[F(0),F(1),F(0)]
        if len(seeds)==1:
            r=seeds[0];lam=F(1);mu=F(data[edge(r,c)]-data[edge(r,a)])/data[edge(r,b)]
        else:
            lam,mu=solve([[data[edge(r,a)],data[edge(r,b)]] for r in seeds],[data[edge(r,c)] for r in seeds])
        if not lam or not mu:raise ZeroDivisionError
        v[c]=[lam,mu,F(0)]
    order=seeds[:];seen=set(S)|seed
    for r in order:
        add=g[r]-seen;seen|=add;order+=sorted(add)
    assert len(seen)==len(g)
    for r in reversed(order):
        nb=sorted(g[r]&set(v))
        if r in seed:nb.remove(S[-1])
        k=len(nb);assert k<=3
        for coords in combinations(range(3),k):
            free=[i for i in range(3) if i not in coords];out=[F(1+r+i*i) for i in range(3)]
            rhs=[F(data[edge(r,j)])-sum(v[j][i]*out[i] for i in free) for j in nb]
            try:x=solve([[v[j][i] for i in coords] for j in nb],rhs)
            except ZeroDivisionError:continue
            for i,z in zip(coords,x):out[i]=z
            v[r]=out;break
        else:raise ZeroDivisionError
    assert all(dot(v[u],v[w])==value for (u,w),value in data.items())
    return v


def twin_cycle(A,B):
    k=len(A);I=[[F(1),F(0)],[F(0),F(1)]];R=[I];L=[]
    for i in range(k):
        L.append(inv(mul(A[i],R[i])))
        if i+1<k:R.append(mul(inv(B[i]),mul(A[i],R[i])))
    M=mul(L[-1],B[-1]);mi=inv(M)
    V1=[[F(1),F(0)],[F(0),F(1)],[F(0),F(0)]]
    for t in (1,2,3):
        if t*mi[0][0]+mi[1][0]:break
    else:raise AssertionError
    W=mul([[F(1),F(0)],[F(0),F(1)],[F(t),F(1)]],mi)
    V2=[[w[0],v[1]] for w,v in zip(W,V1)];V=[V1,V2]+[W]*(k-2)
    u1=[[v[0],v[1],w[0]-v[0]] for v,w in zip(V1,W)]
    u2=[[v[0],v[1],w[1]-v[1]] for v,w in zip(V2,W)]
    U=[inv(u1)[:2],inv(u2)[:2]]+[[row+[F(0)] for row in M]]*(k-2)
    U=[mul(inv(l),u) for l,u in zip(L,U)];V=[mul(v,inv(r)) for v,r in zip(V,R)]
    assert all(mul(U[i],V[i])==A[i] and mul(U[i],V[(i+1)%k])==B[i] for i in range(k))


def main():
    examples={}
    for n in range(4,7):
        c=Counter();sep=0
        for rows in all_regular(n,4):
            g=graph(rows)
            if len(components(g))!=1:c['disconnected']+=1;continue
            typ,S,changed=classification(g);c[typ]+=1;sep+=changed;examples.setdefault(typ,(g,S))
        print(n,dict(sorted(c.items())),'separating replacements',sep,flush=True)
    for d in range(3,10):separating_example(d)
    print('explicit separating examples d=3,...,9 pass',flush=True)
    rng=random.Random(479341);ct=Counter()
    for typ,(g,S) in examples.items():
        if typ not in ('pair','triple','crown'):continue
        edges=[(u,v) for u,nb in enumerate(g) for v in nb if u<v]
        for _ in range(100):
            data={e:F(rng.randrange(1,30)) for e in edges}
            try:linear_relation_section(g,S,data);ct[typ]+=1
            except ZeroDivisionError:pass
    print('random exact relation charts:',dict(ct),flush=True)
    for k in range(3,31):
        for trial in range(5):
            def mat():
                while True:
                    X=[[F(rng.randrange(-8,9)) for _ in range(2)] for _ in range(2)]
                    if X[0][0]*X[1][1]!=X[0][1]*X[1][0]:return X
            twin_cycle([mat() for _ in range(k)],[mat() for _ in range(k)])
    print('140 exact invertible-block twin-cycle realizations pass',flush=True)


if __name__=='__main__':main()
