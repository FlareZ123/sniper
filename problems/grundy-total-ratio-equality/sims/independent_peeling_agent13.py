import networkx as nx
from functools import lru_cache

def data(G):
    n=len(G); V=list(G); idx={v:i for i,v in enumerate(V)}
    N=[sum(1<<idx[w] for w in G[v]) for v in V]
    C=[x|1<<i for i,x in enumerate(N)]
    return N,C

def optimum(N):
    @lru_cache(None)
    def f(U):
        return max((1+f(U|x) for x in N if x&~U),default=0)
    return f(0)

def independent(N):
    for I in range(1<<len(N)):
        if all(not(I&N[i]) for i in range(len(N)) if I>>i&1): yield I

def peel(N,I,marks=0):
    while I:
        removable=I&marks
        for x in N:
            y=x&I
            if y and not(y&(y-1)): removable|=y
        if not removable:return False
        I^=removable&-removable
    return True

def quotient(N,C):
    blocks={}
    for i,c in enumerate(C):blocks.setdefault(c,[]).append(i)
    B=list(blocks.values()); Q=[]; marks=0
    for i,b in enumerate(B):
        Q.append(sum(1<<j for j,d in enumerate(B) if i!=j and N[b[0]]>>d[0]&1))
        if len(b)>1:marks|=1<<i
    return Q,marks

if __name__=='__main__':
    count=eq=strict=split=0
    for G in nx.graph_atlas_g():
        if not G or any(d==0 for _,d in G.degree()):continue
        N,C=data(G); g,t=optimum(C),optimum(N); IS=list(independent(N)); a=max(map(int.bit_count,IS)); r=max(I.bit_count() for I in IS if peel(N,I))
        assert 2*r<=t<=g+r<=g+a<=2*g
        assert (t==2*g)==(r==g)
        Q,D=quotient(N,C); IQ=list(independent(Q)); aq=max(map(int.bit_count,IQ)); gq=optimum([x|1<<i for i,x in enumerate(Q)])
        assert a==aq and g==gq
        assert (t==2*g)==(g==a and any(peel(Q,I,D) for I in IQ if I.bit_count()==a))
        if len(set(C))==len(C):
            assert t<=2*g-1
            strict+=t==2*g-1
        if nx.is_bipartite(G) and len(set(C))==len(C): assert t<=2*g-2
        for I in IS:
            if I.bit_count()!=a:continue
            J=((1<<len(N))-1)^I
            if any((C[i]&J)!=J for i in range(len(N)) if J>>i&1):continue
            c=[N[i]&I for i in range(len(N)) if J>>i&1]
            assert g==a+int(any(not(x&y) for x in c for y in c))
            if g==a:assert (t==2*g)==peel(N,I)
            split+=1;break
        count+=1;eq+=t==2*g
    print(dict(atlas=count,equality=eq,sharp_true_twin_free=strict,split=split))
