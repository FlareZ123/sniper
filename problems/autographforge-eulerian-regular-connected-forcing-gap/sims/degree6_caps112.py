"""Exact independent finite checks of the degree-six family in sharp-degree-threshold-agent112.md."""
from itertools import combinations

def graph(N):
    n=N+6
    adj=[0]*n
    def edge(i,j):
        adj[i]|=1<<j
        adj[j]|=1<<i
    for i in range(N):
        for j in range(i+1,min(N,i+4)):
            edge(i,j)
    for side in range(2):
        p,q=(0,2) if side==0 else (N-1,N-3)
        w,x,y=N+3*side,N+3*side+1,N+3*side+2
        for i,j in ((w,p),(w,q),(w,x),(w,y),(p,x),(p,y)):
            edge(i,j)
    return adj

def closure(adj,mask):
    while True:
        after=mask
        s=mask
        while s:
            b=s&-s;s-=b;i=b.bit_length()-1
            w=adj[i]&~mask
            if w and not w&(w-1):
                after|=w
        if after==mask:
            return mask
        mask=after

def total(adj,mask):
    return all(adj[i]&mask for i in range(len(adj)) if mask>>i&1)

def conn(adj,mask):
    if not mask:
        return False
    reach=mask&-mask
    while True:
        after=reach;s=reach
        while s:
            b=s&-s;s-=b;i=b.bit_length()-1
            after|=adj[i]&mask
        if after==reach:
            return reach==mask
        reach=after

def find(N):
    adj=graph(N); full=(1<<len(adj))-1
    assert max(a.bit_count() for a in adj)==6
    assert all(a.bit_count()%2==0 for a in adj)
    best=[None]*3
    for k in range(2,N+1):
        for s in combinations(range(len(adj)),k):
            mask=sum(1<<i for i in s)
            if not (mask&((1<<(N+1))|(1<<(N+2))) and mask&((1<<(N+4))|(1<<(N+5)))):
                continue
            if closure(adj,mask)!=full:
                continue
            if best[0] is None:best[0]=(k,s)
            if total(adj,mask) and best[1] is None:best[1]=(k,s)
            if conn(adj,mask) and best[2] is None:best[2]=(k,s)
        if all(best):
            return best
    raise AssertionError("no seed found")

if __name__=="__main__":
    for N in range(7,16):
        ans=find(N)
        assert [x[0] for x in ans]==[5,6,(N+1)//3+4], (N,ans)
        print(N,ans,flush=True)
    print("PASS 9 exact all-seed forcing computations")
