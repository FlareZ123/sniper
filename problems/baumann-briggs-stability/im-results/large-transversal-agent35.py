from functools import lru_cache
import networkx as nx

def calc(G):
    n=len(G); adj=[sum(1<<v for v in G[u]) for u in range(n)]; full=(1<<n)-1
    @lru_cache(None)
    def e(X):
        if not X: return 0
        z=X&-X
        return (adj[z.bit_length()-1]&(X^z)).bit_count()+e(X^z)
    @lru_cache(None)
    def w(X):
        if not X: return 0
        z=X&-X
        return max(w(X^z),1+w((X^z)&adj[z.bit_length()-1]))
    @lru_cache(None)
    def s(X):
        if not X: return 0
        r=w(X); Q=X; best=0
        while Q:
            if Q.bit_count()==r and e(Q)==r*(r-1)//2:
                R=X^Q
                D=sum((Q&~adj[v]).bit_count()-1 for v in range(n) if R>>v&1)
                best=max(best,D+s(R))
            Q=(Q-1)&X
        return best
    @lru_cache(None)
    def match(A,B):
        if not A or not B: return 0
        z=A&-A; v=z.bit_length()-1; T=B&~adj[v]; ans=match(A^z,B)
        while T:
            t=T&-T
            ans=max(ans,1+match(A^z,B^t))
            T^=t
        return ans
    return n,adj,full,e,w,s,match

def check(G):
    n,adj,full,e,w,s,match=calc(G); sig=s(full)
    inds=[A for A in range(1,full+1) if not e(A)]
    pairs=0; families=0
    for i,A in enumerate(inds):
        for B in inds[i+1:]:
            if A&B or not e(A|B): continue
            pairs+=1
            assert match(A,B)<=sig,(list(G.edges()),A,B,match(A,B),sig)
    big=[A for A in inds if A.bit_count()>sig+1]
    def visit(T,U,start):
        nonlocal families
        for i in range(start,len(big)):
            A=big[i]
            if A&U or any(not e(A|B) for B in T): continue
            V=U|A; families+=1
            assert w(V)>=len(T)+1,(list(G.edges()),sig,T,A)
            visit(T+[A],V,i+1)
    visit([],0,0)
    return pairs,families

if __name__=='__main__':
    p=f=0
    for G in nx.graph_atlas_g():
        a,b=check(G); p+=a; f+=b
    print('missing-matching pairs:',p,'large-group families:',f)
