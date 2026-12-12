import heapq, math

def apery(m, gs):
    ds=[10**100]*m; ds[0]=0; q=[(0,0)]
    while q:
        d,x=heapq.heappop(q)
        if ds[x]!=d: continue
        for g in gs:
            y=(x+g)%m; w=d+g
            if w<ds[y]: ds[y]=w; heapq.heappush(q,(w,y))
    return ds

def params(m):
    n=math.isqrt(4*m)
    if n*n<4*m:n+=1
    r=next(i for i in range(1,n//2+1) if i*(n-i)>=m)
    M=n-r; ep=r*M-m
    return r,M,ep

def formula(m,r):
    a=[]
    for x in range(m):
        u,k=divmod(x,r); a.append(m*(2*k+max(0,u-k))+x)
    return a

def verify(m):
    r,M,ep=params(m)
    assert 2<=r<=M and 0<=ep<r and ep<=M-r
    gs=[m+r,2*m+1,2*m+1+r]
    ds=apery(m,gs); f=formula(m,r)
    assert ds==f,(m,r,M,ep,[(i,a,b) for i,(a,b) in enumerate(zip(ds,f)) if a!=b][:10])
    pf={x for x,w in enumerate(ds) if all(w+g>ds[(x+g)%m] for g in gs)}
    expect={r*u+k for k in range(r) for u in [(m-1-k)//r]}|{r*u+r-1 for u in range(r-1)}
    assert pf==expect and len(pf)==2*r-1,(m,pf,expect)
    return len(pf)
if __name__=='__main__':
    for m in range(100,3001): verify(m)
    for m in [4096,4097,5000,10000,10007,65537,99991,100000]: print(m,params(m),verify(m))
    print('PASS 2909 exact Dijkstra Apéry vectors and PF sets')
