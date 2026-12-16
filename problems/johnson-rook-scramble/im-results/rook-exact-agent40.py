"""Exact two-dimensional rook scramble recurrence; standard library only."""


def costs(m,n):
    cap=m-2
    Q={}
    for a in range(m):
        for b in range(m):
            if min(a,b)==0:
                Q[a,b]=[0]
                continue
            left=Q[a,b-1]; up=Q[a-1,b]
            row=[]
            for e in range(min(cap,a*b)+1):
                x=left[e] if e<len(left) else -1
                f=e-b
                y=b*b+b+2*f+up[f] if 0<=f<len(up) else -1
                row.append(max(x,y))
            Q[a,b]=row
    return {(a,b):[(e,(m+n)*e-(a*a+b*b+a+b-2+4*(e-a-b+1)+Q[a-1,b-1][e-a-b+1]))
                    for e in range(a+b-1,min(cap,a*b)+1)]
            for a in range(1,m) for b in range(1,m-a) }


def packing(m,n,r,table):
    opts=[(a,b,max((e for e,c in v if c<r),default=-1)) for (a,b),v in table.items()]
    opts=[(a,b,e) for a,b,e in opts if e>=0]
    P=[[0]*(n+1) for _ in range(m+1)]
    for i in range(1,m+1):
        for j in range(1,n+1):
            P[i][j]=max(P[i-1][j],P[i][j-1],
                        max((P[i-a][j-b]+e for a,b,e in opts if a<=i and b<=j),default=0))
    return P[m][n]


def solve(m,n):
    m,n=sorted((m,n)); assert m>=2
    N=m*n; d=m+n-2; g=(m-1)*n
    table=costs(m,n)
    lo,hi=d,g+1
    while hi-lo>1:
        r=(lo+hi)//2
        if r+packing(m,n,r,table)<=N:lo=r
        else:hi=r
    assert lo+packing(m,n,lo,table)<=N
    assert lo==g or lo+1+packing(m,n,lo+1,table)>N
    return lo


def brute(m,n):
    """Independent exhaustive check of actual cuts and connected components."""
    cells=[(i,j) for i in range(m) for j in range(n)]; N=m*n; full=(1<<N)-1
    adj=[sum(1<<j for j,(u,v) in enumerate(cells) if i!=j and (u==x or v==y))
         for i,(x,y) in enumerate(cells)]
    d=m+n-2; g=(m-1)*n; cut=[0]*(full+1)
    for S in range(1,full+1):
        low=S&-S; i=low.bit_length()-1; T=S^low
        cut[S]=cut[T]+d-2*(adj[i]&T).bit_count()
    inf=N*d+1
    mc=[cut[S] if S.bit_count()<=N//2 else inf for S in range(full+1)]
    for i in range(N):
        b=1<<i
        for S in range(full+1):
            if not S&b: mc[S]=min(mc[S],mc[S|b])
    max_f=[0]*(g+1)
    for F in range(1,full+1):
        rest=F; largest=0
        while rest:
            todo=rest&-rest; C=0
            while todo:
                b=todo&-todo; todo^=b
                if C&b:continue
                C|=b; todo|=adj[b.bit_length()-1]&rest&~C
            rest^=C; largest=max(largest,mc[C])
        if largest<g: max_f[largest+1]=max(max_f[largest+1],F.bit_count())
    for r in range(1,g+1):max_f[r]=max(max_f[r],max_f[r-1])
    return max(r for r in range(d,g+1) if r+max_f[r]<=N),max_f


if __name__=='__main__':
    for m in range(2,13):
        print(m,[solve(m,n) for n in range(m,m+8)])
    for m,n in [(2,2),(2,3),(2,4),(2,5),(3,3),(3,4),(3,5),(4,4)]:
        x,prof=brute(m,n);tab=costs(m,n)
        for r in range(m+n-2,(m-1)*n+1):
            assert prof[r]==packing(m,n,r,tab),(m,n,r)
        assert x==solve(m,n)
        print('Independent exhaustive check',m,n,x)
    assert solve(6,6)==27
    for m in range(2,10):
        t=(m-2)*(m-1)
        for n in sorted(set([m,max(m,t-1),max(m,t),max(m,t+1)])):
            assert (solve(m,n)==(m-1)*n)==(n>=t),(m,n)
    print('Threshold boundary checks passed m=2..9')
