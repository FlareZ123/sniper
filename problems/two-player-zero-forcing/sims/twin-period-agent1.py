"""Exact residual-force DP for one homogeneous twin class; Python 3.10+."""
from functools import lru_cache

def twin_solver(adj, J, clique):
    n = len(adj)
    full = (1 << n)-1
    def bits(s):
        while s:
            z = s & -s
            yield z
            s ^= z
    @lru_cache(None)
    def value(A, B, flags, r):
        W = full ^ (A|B)
        w = W.bit_count()+r
        if w == 0:
            return (0,0)
        t = 0 if w%2 else 1
        target = [0,0]
        for c, C in enumerate((A,B)):
            for z in bits(C):
                white = adj[z.bit_length()-1] & W
                rr = r if z&J else 0
                if white.bit_count()+rr==1:
                    target[c] |= white or (1<<n)
            if flags & (1<<c):
                white = W&J
                rr = r if clique else 0
                if white.bit_count()+rr==1:
                    target[c] |= white or (1<<n)
        board = W | ((1<<n) if r else 0)
        safe = board & ~(target[0]|target[1])
        legal = (safe | target[t]) if safe else board
        best = None
        for z in bits(legal):
            if z==(1<<n):
                a = value(A,B,flags|(1<<t),r-1)
            else:
                a = value(A|(z if t==0 else 0), B|(z if t==1 else 0),flags,r)
            a = (a[0]+int(t==0 and bool(z&target[t])), a[1]+int(t==1 and bool(z&target[t])))
            if best is None or (a[t],a[1-t])>(best[t],best[1-t]):
                best=a
        return best
    return value

def explicit(adj,J,clique,m):
    n=len(adj)
    full=(1<<(n+m))-1
    rows=[a | ((((1<<m)-1)<<n) if J>>i&1 else 0) for i,a in enumerate(adj)]
    rows += [J | ((((1<<m)-1)<<n) ^ (1<<(n+i)) if clique else 0) for i in range(m)]
    @lru_cache(None)
    def solve(A,B):
        W=full^(A|B)
        if not W:return {(0,0)}
        t=0 if W.bit_count()%2 else 1
        F=[0,0]
        for c,C in enumerate((A,B)):
            for i,row in enumerate(rows):
                if C>>i&1:
                    q=row&W
                    if q and q&(q-1)==0:F[c]|=q
        safe=W&~(F[0]|F[1]); legal=(safe|F[t]) if safe else W
        pairs=set()
        while legal:
            z=legal&-legal;legal^=z
            for a,b in solve(A|(z if t==0 else 0),B|(z if t==1 else 0)):
                pairs.add((a+int(t==0 and bool(F[t]&z)),b+int(t==1 and bool(F[t]&z))))
        opt=max(x[t] for x in pairs)
        return {x for x in pairs if x[t]==opt}
    t=0 if (n+m)%2 else 1
    return max(solve(0,0),key=lambda x:(x[t],x[1-t]))

def check():
    from itertools import combinations
    checked=0;period=0
    for n in range(4):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            adj=[0]*n
            for i,(a,b) in enumerate(edges):
                if mask>>i&1:adj[a]|=1<<b;adj[b]|=1<<a
            for J in range(1<<n):
                for clique in (False,True):
                    f=twin_solver(adj,J,clique)
                    for m in range(1,5):
                        assert f(0,0,0,m)==explicit(adj,J,clique,m),(adj,J,clique,m)
                        checked+=1
                    R=4*(n+2)+1
                    for m in range(R,R+4):
                        assert f(0,0,0,m)==f(0,0,0,m+2)
                        period+=1
    print('explicit set-valued agreement',checked,'root periodicity',period)
    a=[96,160,192,128,128,131,133,126] # arXiv graph6 G?BDB{
    n=len(a);f=twin_solver(a,(1<<n)-1,True)
    assert all(sum(f(0,0,0,m))==5 for m in range(3,4*(n+2)+3))
    a=[x|(1<<n) for x in a]+[(1<<n)-1];f=twin_solver(a,(1<<(n+1))-1,False)
    assert all(sum(f(0,0,0,m))==5 for m in range(2,4*(n+3)+3))
    print('source gap-two witness: all clique and star join sizes, exact finite reduction')
if __name__=='__main__':check()
