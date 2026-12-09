"""Exact signed branch/forest formula versus general DP; Python 3, stdlib only."""
import argparse

def P(n,N,p):
    return p*N*(n-N-1)-(n-1)*p*(p-1)//2+p*(p-1)*(2*p-1)//6

def h(n,N,p,j):
    return (n-2*N-2*j)*(p-j)+n-2

def closed(n,s,p,m,branch):
    N=s-m
    if branch and m:
        return P(n,N,p)-m*(n-2)+h(n,N,p,m)+sum(max(0,h(n,N,p,j)) for j in range(1,m))
    return P(n,N,p)-m*(n-2)+sum(max(0,h(n,N,p,j)) for j in range(1,m+1))

def verify(n):
    H=n//2
    F=[{} for _ in range(H+1)]
    G=[{} for _ in range(H+1)]
    G[0][0,0]=0
    count=0
    for s in range(1,H+1):
        for (p,m),x in G[s-1].items():
            for a,b in [(0,0),(1,0),(0,1)]:
                p1,m1=p+a,m+b
                z=x+(n-2*s)*(p1-m1)
                F[s][p1,m1]=max(F[s].get((p1,m1),-10**30),z)
        for (p,m),x in F[s].items():
            y=closed(n,s,p,m,True)
            assert x==y,(n,s,p,m,x,y,"F")
            count+=1
        if n<2*s+2:
            continue
        for u in range(1,s+1):
            for (p,m),x in F[u].items():
                for (q,l),y in G[s-u].items():
                    i,j=p+q,m+l
                    G[s][i,j]=max(G[s].get((i,j),-10**30),x+y)
        for (p,m),x in G[s].items():
            y=closed(n,s,p,m,False)
            assert x==y,(n,s,p,m,x,y,"G")
            count+=1
    return count

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-n",type=int,default=59)
    a=ap.parse_args()
    total=sum(verify(n) for n in range(2,a.max_n+1))
    print("PASS",a.max_n,total,"branch and forest states")
