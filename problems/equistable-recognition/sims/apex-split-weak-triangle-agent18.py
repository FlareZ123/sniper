"""Exact bounded regression for the split deletion one theorem. Python 3, stdlib."""
def max_sets(adj):
    n=len(adj); V=(1<<n)-1; out=[]
    def bk(R,P,X):
        if not (P|X): out.append(R); return
        U=P|X; pivot=(U&-U).bit_length()-1
        cand=P&~adj[pivot]
        while cand:
            b=cand&-cand; v=b.bit_length()-1; cand-=b
            bk(R|b,P&adj[v],X&adj[v]); P-=b; X|=b
    bk(0,V,0)
    return out

def good_stable(adj,S):
    n=len(adj); V=(1<<n)-1; outside=V^S
    for v in range(n):
        if outside>>v&1:
            Q=adj[v]&outside&~((1<<(v+1))-1)
            while Q:
                b=Q&-Q; Q-=b; u=b.bit_length()-1
                if not (S&adj[v]&adj[u]): return False
    return True

def cover_pairs(sets,pairs):
    return all(any((m&p)==p for m in sets) for p in pairs)

def analyze(a,b,mask,ax,sx):
    n=a+b+1;x=n-1; C=(1<<a)-1; S=((1<<b)-1)<<a; X=1<<x
    adj=[0]*n
    for i in range(a): adj[i]=C^(1<<i)
    for i in range(a):
        for j in range(b):
            if (mask>>(i*b+j))&1: adj[i]|=1<<(a+j); adj[a+j]|=1<<i
    adj[x]=ax|(sx<<a)
    for i in range(x):
        if adj[x]>>i&1: adj[i]|=X
    comp=[((1<<n)-1)^adj[i]^(1<<i) for i in range(n)]
    cl=max_sets(adj); st=max_sets(comp)
    gc=[m for m in cl if good_stable(comp,m)]
    gs=[m for m in st if good_stable(adj,m)]
    edges=[(1<<i)|(1<<j) for i in range(n) for j in range(i+1,n) if adj[i]>>j&1]
    nonedges=[(1<<i)|(1<<j) for i in range(n) for j in range(i+1,n) if comp[i]>>j&1]
    if not (cover_pairs(gc,edges) and cover_pairs(gs,nonedges)): return 0
    B=C&~ax; D=sx<<a
    if not B or not D: return 1
    vals={bool(adj[i]>>j&1) for i in range(a) if B>>i&1 for j in range(a,a+b) if D>>j&1}
    assert len(vals)==1
    if not next(iter(vals)):
        adj,comp=comp,adj; C,S=S,C; cl,st=st,cl; gc,gs=gs,gc; edges,nonedges=nonedges,edges
    perst=[m for m in st if m&C]
    percl=[m for m in cl if m&S]
    assert all(m in gs for m in perst)
    assert all(m in gc for m in percl)
    assert all(m&k for m in perst for k in cl)
    if S in gs:
        clsel=percl; stsel=perst+[S]
    else:
        clsel=gc; stsel=perst
    assert cover_pairs(clsel,edges) and cover_pairs(stsel,nonedges)
    assert all(m&k for m in stsel for k in clsel)
    return 2

def main():
    counts=[0,0,0]
    for a,b in [(1,1),(1,2),(2,2),(2,3),(3,3),(3,4)]:
        cc=[0,0,0]
        for mask in range(1<<(a*b)):
            for ax in range(1<<a):
                for sx in range(1<<b):
                    cc[analyze(a,b,mask,ax,sx)]+=1
        print(a,b,cc)
        counts=[x+y for x,y in zip(counts,cc)]
    assert counts==[462546,58144,38710],counts
    print(counts,"PASS")

if __name__=="__main__": main()
