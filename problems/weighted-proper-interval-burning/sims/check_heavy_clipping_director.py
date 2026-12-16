from itertools import product

def orders(n):
    def rec(a):
        i=len(a)
        if i==n:
            yield a; return
        for j in range(max(a[-1] if a else 0,min(i+1,n-1)),n):
            yield from rec(a+[j])
    yield from rec([])

def distances(adj,w):
    n=len(w); d=[[0 if i==j else w[i] if adj[i][j] else 10**9 for j in range(n)] for i in range(n)]
    for k in range(n):
        for i in range(n):
            for j in range(n): d[i][j]=min(d[i][j],d[i][k]+d[k][j])
    return d

def ball(d,c,r):
    return sum(1<<j for j,x in enumerate(d[c]) if x<=r)

def optimum(d):
    n=len(d); full=(1<<n)-1; states={0:()}
    for r in range(n):
        new={}
        for mask,centers in states.items():
            for c in range(n): new.setdefault(mask|ball(d,c,r),centers+(c,))
        if full in new: return new[full]
        states=new
    raise AssertionError

def repair(adj,w,W):
    n=len(w); H={i for i in range(n) if w[i]>W}
    D=sorted(H|{j for i in H for j in range(n) if adj[i][j]})
    masks=[sum(1<<j for j in D if (c==j or adj[c][j]) and (c not in H or c==j)) for c in range(n)]
    need=sum(1<<j for j in D); left=need; chosen=[]
    while left:
        bit=left&-left
        c=max((c for c in range(n) if masks[c]&bit),key=lambda c:masks[c].bit_length())
        chosen.append(c); left &= ~masks[c]
    dp={0:0}
    for m in masks:
        for a,k in list(dp.items()): dp[a|m]=min(dp.get(a|m,n+1),k+1)
    assert len(chosen)==dp[need]<=2*len(H)
    return chosen

def check():
    total=0; improvements=0; maxgap=0
    for n in range(1,6):
        for ends in orders(n):
            adj=[[i!=j and max(i,j)<=ends[min(i,j)] for j in range(n)] for i in range(n)]
            for w in product((1,2,5),repeat=n):
                d=distances(adj,w); b=len(optimum(d)); full=(1<<n)-1
                for W in (1,2,5):
                    e=distances(adj,[min(x,W) for x in w]); centers=optimum(e); T=len(centers)
                    C=repair(adj,w,W); k=len(C)
                    extra=C if T>W else []
                    cover=0
                    for r,c in enumerate(centers+tuple(extra)): cover |= ball(d,c,r)
                    assert cover==full and T<=b<=T+len(extra)
                    maxgap=max(maxgap,b-T)
                    improvements+=k<2*sum(x>W for x in w)
                    total+=1
    print(f'PASS {total} weighted graph/threshold triples; {improvements} strict repair-count improvements; largest observed optimum gap {maxgap}')

if __name__=='__main__': check()
