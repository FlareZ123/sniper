"""Verify the smaller compressed witnesses, using exact integer arithmetic."""
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return c
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return c
def prod(factors):
    out=[1]
    for f in factors:out=mul(out,f)
    return out
cases=[
 ("C8",[1,-4,-10,10,15,-6,-7,1,1],420,-1155,[-630,-420,-210,105,420,630,840],
 [8130,37632,16415,27371,62720,14847,130560],[7606,36898,15471,26112,61146,13063,128566],586537,290017),
 ("Q8",[144,0,-288,0,144,0,-24,0,1],420,-3108,[-840,-420,-140,560,840,1260,1848],
 [3969,40250,294308,150752,63000,1949346,1556359],[1702,37563,291341,147085,59053,1944979,1551404],8091111,4036235)]
for name,p,M,A,r,n,e,N,b in cases:
    assert min(n)>0 and min(e)>=0
    assert e==[1+A-ri+ni for ri,ni in zip(r,n)]
    assert N==sum(n)+sum(e) and b==N-sum(n)-A
    got=mul([-A,1],prod([[-ri,1] for ri in r]))
    for i,ni in enumerate(n):
        got=add(got,[ni*v for v in prod([[-rj,1] for j,rj in enumerate(r) if j!=i])])
    assert got==[v*M**(8-i) for i,v in enumerate(p)]
    print(name,"order",N+8,"offset",b,"exact identity PASS")
