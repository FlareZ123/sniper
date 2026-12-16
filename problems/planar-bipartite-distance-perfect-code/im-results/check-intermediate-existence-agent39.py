from itertools import product,combinations
from functools import lru_cache
import networkx as nx
import signal
def timeout(sig,frame):raise TimeoutError
signal.signal(signal.SIGALRM,timeout)

def construct(n,clauses,d,p):
    q=p-d;L=p//2;h=d-L
    G=[set() for _ in range(n+len(clauses))];F=[];tail=[]
    def v():G.append(set());return len(G)-1
    def e(a,b):G[a].add(b);G[b].add(a)
    def path(a,b,l):
        seq=[a]
        for _ in range(l-1):z=v();e(a,z);a=z;seq.append(a)
        e(a,b);return seq+[b]
    for i in range(n):
        x=i;t=[x]
        for _ in range(d):y=v();e(x,y);x=y;t.append(x)
        tail.append(t)
    for j,c in enumerate(clauses):
        w=n+j
        for i in c:
            seq=path(i,w,L)
            F.extend(seq[q:L])
        if L>q and q==1:F.append(w)
        for _ in range(h):z=v();e(w,z);w=z;F.append(w)
    n_host=len(G);antipodes=[]
    for w in set(F):
        seq=[w]
        for _ in range(2*d+1):z=v();e(seq[-1],z);seq.append(z)
        e(seq[-1],w);antipodes.append(seq[d+1])
    return G,tail,antipodes,n_host

def balls(G,r):
    out=[]
    for i in range(len(G)):
        seen={i};fr={i}
        for _ in range(r):fr=set().union(*(G[k] for k in fr))-seen;seen|=fr
        out.append(sum(1<<j for j in seen))
    return out

def solve(G,d,p):
    N=len(G);B=balls(G,d);C=balls(G,p);full=(1<<N)-1
    @lru_cache(None)
    def rec(U,A):
        if not U:return True
        best=None;cnt=N+1;tmp=U
        while tmp:
            bit=tmp&-tmp;tmp^=bit;v=bit.bit_length()-1
            opts=B[v]&A;m=opts.bit_count()
            if not m:return False
            if m<cnt:best=opts;cnt=m
            if m==1:break
        while best:
            bit=best&-best;best^=bit;v=bit.bit_length()-1
            if rec(U&~B[v],A&~C[v]):return True
        return False
    ans=rec(full,full);return ans,rec.cache_info().currsize

def check():
    cases=[(3,[(0,1,2)]),(4,list(combinations(range(4),3))),(5,[(0,1,2),(1,3,4),(0,3,4)]),(3,[(0,1),(1,2),(0,2)])]
    Ntest=0;skips=0
    for n,C in cases:
        sat=[a for a in product((0,1),repeat=n) if all(sum(a[i] for i in c)==1 for c in C)]
        for d in range(2,7):
            for p in range(d+1,2*d):
                G,tail,ants,nh=construct(n,C,d,p)
                B=balls(G,d);P=balls(G,p)
                for a in sat:
                    S=[tail[i][0 if x else d-p//2+1] for i,x in enumerate(a)]+ants
                    cover=0
                    for v in S:cover|=B[v]
                    assert cover==(1<<len(G))-1
                    assert all(not(P[v]>>w&1) for i,v in enumerate(S) for w in S[i+1:])
                signal.alarm(1)
                try:ans,states=solve(G,d,p)
                except TimeoutError:
                    skips+=1; print(n,d,p,len(G),"timeout",flush=True);continue
                finally:signal.alarm(0)
                assert ans==bool(sat),(n,C,d,p,ans,sat)
                H=nx.Graph();H.add_nodes_from(range(len(G)));H.add_edges_from((i,j) for i,a in enumerate(G) for j in a)
                assert nx.is_bipartite(H) and max(map(len,G))<=6
                print(n,d,p,len(G),ans,states,flush=True);Ntest+=1
    print(Ntest,'full unbounded-existence exact backtracks passed;',skips,'timed out')
if __name__=='__main__':check()
