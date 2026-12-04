from itertools import combinations

def check(p, mod):
    n=len(mod); q=p**n
    dig=[tuple((v//p**i)%p for i in range(n)) for v in range(q)]
    def enc(a): return sum(t*p**i for i,t in enumerate(a))
    add=[[enc(tuple((a+b)%p for a,b in zip(u,v))) for v in dig] for u in dig]
    neg=[enc(tuple(-a%p for a in u)) for u in dig]
    def mul(u,v):
        c=[0]*(2*n-1)
        for i,a in enumerate(u):
            for j,b in enumerate(v): c[i+j]=(c[i+j]+a*b)%p
        for i in range(2*n-2,n-1,-1):
            for j,m in enumerate(mod): c[i-n+j]=(c[i-n+j]-c[i]*m)%p
        return enc(c[:n])
    M=[[mul(u,v) for v in dig] for u in dig]
    assert all(any(M[a][b]==1 for b in range(1,q)) for a in range(1,q))
    def orb(v): return min(v,(neg[v[0]],neg[v[1]]))
    reps={orb((a,b)) for a in range(q) for b in range(q) if a or b}
    assert len(reps)==(q*q-1)//2
    def adj(v,w):return add[M[v[0]][w[0]]][M[v[1]][w[1]]] in (1,neg[1])
    x=(1,0); N=[orb((1,t)) for t in range(q)]
    B={w:{v for v in reps if adj(v,w)} for w in N}
    P={}
    for i,j in combinations(range(q),2):
        shared=B[N[i]] & B[N[j]]; assert x in shared and len(shared)==2
        P[i,j]=next(iter(shared-{x}))
    C={v:{w for w in reps if adj(v,w)} for v in set(P.values())}
    count=0; through_pair={k:0 for k in P}
    for i,j,k in combinations(range(q),3):
        pts=[P[i,j],P[i,k],P[j,k]]; assert len(set(pts))==3
        z=C[pts[0]] & C[pts[1]] & C[pts[2]]
        assert len(z)<=1
        if z:
            assert not (z&set(N));count+=1
            for pair in ((i,j),(i,k),(j,k)): through_pair[pair]+=1
    roots=sum(add[add[M[a][a]][neg[a]]][1]==0 for a in range(q))
    assert set(through_pair.values())=={roots}
    assert 6*count==q*(q-1)*roots
    print(f'q={q}: roots={roots}, anchor triples={count}, whole graph cubes={(q*q-1)*count//8}')

for p in (3,5,7,11,13,17,19,23,29,31,37,41,43): check(p,[0])
for p,mod in ((3,[1,0]),(5,[2,0]),(3,[1,2,0]),(7,[1,0])): check(p,mod)
