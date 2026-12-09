from itertools import product,combinations
from functools import lru_cache
import importlib.util
from pathlib import Path
import signal
spec=importlib.util.spec_from_file_location("existence",Path(__file__).with_name("check-intermediate-existence-agent39.py"))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
construct,balls=m.construct,m.balls

def count(G,d,p):
    n=len(G); B=balls(G,d); P=balls(G,p); full=(1<<n)-1
    @lru_cache(None)
    def rec(U,A):
        if not U: return 1
        best=0; m=n+1; W=U
        while W:
            bit=W&-W; W^=bit; v=bit.bit_length()-1
            opts=B[v]&A; k=opts.bit_count()
            if k==0:return 0
            if k<m:best=opts;m=k
            if k==1:break
        total=0
        while best:
            bit=best&-best;best^=bit;v=bit.bit_length()-1
            total+=rec(U&~B[v],A&~P[v])
            A^=bit
        return total
    return rec(full,full)

def f(s,d,p):return 2*(d+1-max(s+1,p+1-s))+1

def factors(d,p):
    q=p-d;L=p//2;h=d-L;b=p+1-2*L;R=min(d,2*h+1)
    A=1
    for k in range(q,L):A*=f(k,d,p)
    B={}
    for r in range(b,R+1):
        B[r]=1
        for k in range(q,L):B[r]*=f(min(r+k,2*L-k),d,p)
    C=1
    for j in range(0 if q==1 and L>q else 1,h+1):C*=f(L+j,d,p)
    return A,B,C

def expected(n,clauses,d,p):
    A,B,C=factors(d,p); degrees=[sum(i in c for c in clauses) for i in range(n)]
    result=0
    for a in product((0,1),repeat=n):
        if not all(sum(a[i] for i in c)==1 for c in clauses):continue
        weight=C**len(clauses)
        for i,x in enumerate(a):weight*=A**degrees[i] if x else sum(z**degrees[i] for z in B.values())
        result+=weight
    return result

def host_sum(n,clauses,d,p):
    G,t,ants,nh=construct(n,clauses,d,p)
    H=[set(v for v in ns if v<nh) for ns in G[:nh]]
    F=[i for i in range(nh) if any(v>=nh for v in G[i])]
    B=balls(H,d);P=balls(H,p);Q=balls(H,p-d-1);mask=(1<<nh)-1
    db=[balls(H,r) for r in range(d+1)]
    total=0
    for S in product(*t):
        union=0;sm=sum(1<<v for v in S)
        for v in S:union|=B[v]
        if union!=mask or any((P[v]&sm).bit_count()!=1 for v in S) or any(Q[w]&sm for w in F):continue
        weight=1
        for w in F:
            s=next(r for r in range(d+1) if db[r][w]&sm)
            weight*=f(s,d,p)
        total+=weight
    return total

def check():
    cases=[(2,[(0,1)]),(3,[(0,1,2)]),(3,[(0,1),(1,2),(0,2)]),(3,[(0,1,2)]*3),(4,list(combinations(range(4),3))),(6,[(0,1,2),(0,1,3),(0,3,4),(1,4,5),(2,3,5),(2,4,5)])]
    passes=0;timeouts=0;hs=0
    for n,C in cases:
        for d in range(2,7):
            for p in range(d+1,2*d):
                e=expected(n,C,d,p)
                assert host_sum(n,C,d,p)==e,(n,C,d,p,e)
                hs+=1
                if d>4:continue
                G,*_=construct(n,C,d,p)
                signal.alarm(1)
                try:c=count(G,d,p)
                except TimeoutError:
                    timeouts+=1;continue
                finally:signal.alarm(0)
                assert c==e,(n,C,d,p,e,c)
                print(n,d,p,len(G),c,flush=True);passes+=1
    print('host sums',hs,'literal full counts',passes,'timeouts',timeouts)
if __name__=='__main__':check()
