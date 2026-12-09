from functools import lru_cache
from itertools import combinations

def bits(s):
    while s:
        x = s & -s
        yield x.bit_length() - 1
        s ^= x

def solve(n, edges):
    F = (1 << n) - 1
    N = [0]*n
    for u,v in edges:
        N[u] |= 1<<v
        N[v] |= 1<<u
    C = [N[v] | 1<<v for v in range(n)]
    H = [F ^ C[v] for v in range(n)]
    delta = min(x.bit_count() for x in N)
    D = n-delta-1
    @lru_cache(None)
    def closed(s):
        if s == F: return (0,1)
        best, count = -1,0
        for m in C:
            if m & ~s:
                val,cnt = closed(s|m); val += 1
                if val > best: best,count = val,cnt
                elif val == best: count += cnt
        return best,count
    @lru_cache(None)
    def lgrundy(s):
        seen = 0
        for v in bits(s): seen |= N[v]
        return max([0] + [1+lgrundy(s|1<<v) for v in bits(F^s) if C[v]&~seen])
    closedval, closedcount = closed(0)
    lval = lgrundy(0)
    roots = [v for v in range(n) if N[v].bit_count()==delta]
    def perfect(L,R):
        if not L: return 1
        x = L & -L; v=x.bit_length()-1
        return min(2, sum(perfect(L^x,R^(1<<w)) for w in bits(R & C[v])))
    def legal_orders(L,R):
        if not L: return 1
        ans=0
        for v in bits(L):
            target=C[v]&R
            if target and target&(target-1)==0:
                ans += legal_orders(L^(1<<v),R^target)
        return ans
    if D == 0:
        predictedclosed, predictedcount = True,n
    else:
        count=0
        for a in roots:
            for b in roots:
                if H[a]>>b&1:
                    L=H[b]^(1<<a); R=H[a]^(1<<b)
                    u=perfect(L,R)==1
                    o=legal_orders(L,R)
                    assert u==bool(o), (n,edges,a,b,u,o)
                    count+=o
        predictedclosed,predictedcount=bool(count),(delta+1)*count
    assert predictedclosed==(closedval==D+1),(n,edges,closedval,D)
    if predictedclosed: assert closedcount==predictedcount,(n,edges,closedcount,predictedcount)
    def peel(b):
        Q=F^N[b]; assert Q>>b&1
        removed=[]
        while Q:
            options = []
            for v in bits(Q):
                if not N[v]&Q: options.append(v)
            for v in range(n):
                s=N[v]&Q
                if s and not s&(s-1): options.append(s.bit_length()-1)
            if not options: return False
            v=b if b in options else min(options)
            Q ^= 1<<v; removed.append(v)
        seq=list(reversed(removed))+[next(bits(N[b]))]
        seen=0
        for v in seq:
            assert C[v]&~seen
            seen |= N[v]
        assert len(seq)==n-delta+1 and len(set(seq))==len(seq)
        return True
    predictedl=delta>0 and any(peel(b) for b in roots)
    assert predictedl==(lval==n-delta+1),(n,edges,lval,delta)
    return predictedclosed,predictedl

if __name__=='__main__':
    total=cc=lc=0
    for n in range(1,7):
        E=list(combinations(range(n),2)); c=l=0
        for mask in range(1<<len(E)):
            a,b=solve(n,[E[i] for i in bits(mask)])
            c+=a;l+=b
        total+=1<<len(E);cc+=c;lc+=l
        print(n,1<<len(E),c,l,flush=True)
    print('PASS',total,cc,lc)
