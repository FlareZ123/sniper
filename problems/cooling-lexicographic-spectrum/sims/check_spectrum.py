from functools import lru_cache

def cooling(n,edges):
    A=[1<<i for i in range(n)]
    for u,v in edges:A[u]|=1<<v;A[v]|=1<<u
    full=(1<<n)-1
    @lru_cache(None)
    def dp(S):
        if S==full:return 0,0
        p=S;a=S
        while a:
            bit=a&-a;a-=bit;p|=A[bit.bit_length()-1]
        if p==full:return 1,0
        left=full^p;best=0;man=0
        while left:
            bit=left&-left;left-=bit;c,e=dp(p|bit);best=max(best,1+c);man=max(man,1+e)
        return best,man
    return (*dp(0),dp.cache_info().currsize)

def lex_independent(n,edges,h):
    return n*h,[(u*h+i,v*h+j) for u,v in edges for i in range(h) for j in range(h)]

def chain(ms):
    q=len(ms);n=q-1;edges=[];terms=[]
    for i,m in enumerate(ms):
        w=n;n+=1;terms.append(w)
        endpoints=([i-1] if i>0 else [])+([i] if i<q-1 else [])
        if m==1:
            edges += [(u,w) for u in endpoints]
            if len(endpoints)==2:edges.append(tuple(endpoints))
        else:
            a=n;n+=1;edges += [(a,w)]+[(a,u) for u in endpoints]
    return n,edges,terms

def sequence_for(n,k):
    q=n-1
    return ([2,1]*k+[1]*(q-2*k)) if 2*k<=q else ([2,1]*(k-1)+[2])

def maximally_cool(n):
    d=n-1
    if d==1:return 2,[(0,1)]
    edges=[(i,i+1) for i in range(d-2)]
    v=d-1
    for i in range(d-1):edges.append((i,v));v+=1
    for _ in range(2):edges.append((d-2,v));v+=1
    return v,edges

if __name__=='__main__':
    import networkx as nx
    spectra={};states=0;count=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or not nx.is_connected(g):continue
        es=list(g.edges());N,_,s=cooling(n,es);states+=s
        for h in (2,3):
            c,m,s=cooling(*lex_independent(n,es,h));states+=s
            cap=5 if N==3 else 3*N//2
            assert c<=cap,(es,h,N,c)
            spectra.setdefault((N,h),set()).add(c)
        count+=1
    print('atlas',count,states,spectra,flush=True)
    tested=0
    for n in range(3,10):
        N,E=maximally_cool(n);assert cooling(N,E)[0]==n
        for k in range(1,n//2+1):
            ms=sequence_for(n,k);N,E,T=chain(ms)
            a,_,s=cooling(N,E);assert a==n,(n,k,ms,a)
            c,_,s=cooling(*lex_independent(N,E,3));assert c==n+k,(n,k,ms,c)
            tested+=1
            print('chain',n,k,N,flush=True)
    print('PASS',tested)
