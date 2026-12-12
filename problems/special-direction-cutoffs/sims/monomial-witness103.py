"""Exact witnesses; infinity is denoted by p. No external dependencies."""
CASES=[(43,7,21,[(43,9,42),(1,1,21),(42,42,21),(2,6,21),(41,37,21),(3,36,21),(40,7,21),(4,16,0),(39,27,0),(5,6,21),(38,37,21)]),(79,13,39,[(79,12,0),(20,7,39),(59,72,39),(14,72,39),(65,7,39),(5,20,39),(74,59,39),(37,7,39),(42,72,39),(1,7,39),(78,72,39),(23,69,39),(56,10,39),(38,66,39),(41,13,39)])]
def verify(p,d,n,rows):
    k=len(rows); assert len({t for t,a,c in rows})==k
    def L(t,x,y): return y if t==p else (x+t*y)%p
    def R(a,c,u): return (a*pow(u,d,p)+c)%p
    for j in range(d+1):
        assert (sum(a*pow(t,j,p) for t,a,c in rows if t!=p)+sum(a for t,a,c in rows if t==p)*(j==d))%p==0
    assert sum(c for t,a,c in rows)%p==(k-1)*n%p
    V=[]; profiles={}
    for t,a,c in rows:
        r=[R(a,c,u) for u in range(p)]
        assert sum(r)==p*n and len(set(r))>1
        v=sum((z-n)**2 for z in r); assert v%p==0
        V.append(v//p); profiles[t]=r
    assert sum(V)==n*(p-n)
    W=[sum(R(a,c,L(t,x,y)) for t,a,c in rows) for x in range(p) for y in range(p)]
    assert set(W)=={(k-1)*n,(k-1)*n+p}
    S=[(x,y) for x in range(p) for y in range(p) if W[x*p+y]==(k-1)*n+p]
    assert len(S)==p*n
    special=[]
    for t in range(p+1):
        a=[0]*p
        for x,y in S: a[L(t,x,y)]+=1
        if len(set(a))>1:
            special.append(t); assert a==profiles[t]
        else: assert a==[n]*p
    assert set(special)==set(profiles)
    print('p,k,d,n,size',p,k,d,n,len(S),'variances',V,'special',sorted(special))
if __name__=='__main__':
    for case in CASES: verify(*case)
