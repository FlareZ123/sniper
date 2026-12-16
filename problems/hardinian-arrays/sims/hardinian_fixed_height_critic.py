from math import comb, factorial, pi, prod
from collections import defaultdict

def pascal_complement(n):
    m=n-1
    p=[[comb(v,i) if i<=v else 0 for i in range(m+1)] for v in range(m)]
    # C = P^T K P, by the hockey-stick identity.
    return [[sum(p[v][j]*(p[v][i]+2*p[v][i+1]) for v in range(max(i,j),m))
             for j in range(m)] for i in range(m)]

def coeff(n,h):
    if h==0:return 1
    C=pascal_complement(n); m=n-1; CT=list(zip(*C)); V=C
    tr=[0]; e=[1]
    for k in range(1,h+1):
        tr.append(sum(V[i][i] for i in range(m)))
        q=sum((-1)**(t-1)*e[k-t]*tr[t] for t in range(1,k+1))
        assert q%k==0
        e.append(q//k)
        if k<h: V=[[sum(a*b for a,b in zip(row,col)) for col in CT] for row in V]
    return e[-1]

def direct_count(n,h):
    r=n-1-h
    dp={():1}
    for i in range(n):
        nxt=defaultdict(int)
        for old,num in dp.items():
            def go(row):
                j=len(row)
                if j==n: nxt[tuple(row)]+=num;return
                lo=max(0,max(i,j)-r);hi=min(max(i,j),h)
                if i:lo=max(lo,old[j]);hi=min(hi,old[j]+1)
                if j:lo=max(lo,row[-1]);hi=min(hi,row[-1]+1)
                if i and j:lo=max(lo,old[j-1]);hi=min(hi,old[j-1]+1)
                for x in range(lo,hi+1):go(row+[x])
            go([])
        dp=nxt
    return sum(v for a,v in dp.items() if a[-1]==h)

if __name__=='__main__':
    pairs=0
    for n in range(2,8):
        for h in range(n):
            assert coeff(n,h)==direct_count(n,h),(n,h)
            pairs+=1
    print(pairs,'exact direct-array comparisons')
    for h in range(1,4):
        R=h*(h-1)//2
        c=2.**(R-2*h)*prod(factorial(j) for j in range(h))/(3.**(2*R)*pi**(h/2))
        for n in [20,40,80]:
            ratio=coeff(n,h)/(4**(h*n))*n**(h*h/2)/c
            print(h,n,format(ratio,'.9f'),flush=True)
