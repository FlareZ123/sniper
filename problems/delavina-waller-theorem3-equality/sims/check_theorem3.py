import itertools
import networkx as nx

def invariants(G):
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)]; full=(1<<n)-1
    independent=[False]*(1<<n);independent[0]=True
    a=0;inds=[];g=n
    for s in range(1,1<<n):
        bit=s&-s;i=bit.bit_length()-1;r=s^bit
        independent[s]=independent[r] and not(N[i]&r)
        if independent[s]:
            z=s.bit_count()
            if z>a:a=z;inds=[s]
            elif z==a:inds.append(s)
        if s.bit_count()<g:
            reached=bit;u=bit;cov=0
            while u:
                x=u&-u;u^=x;j=x.bit_length()-1;cov|=N[j];new=N[j]&s&~reached;reached|=new;u|=new
            if reached==s and cov|s==full:g=s.bit_count()
    b=0
    for s in range(1<<n):
        if not independent[s]:continue
        rem=full^s;t=rem
        while True:
            if independent[t]:b=max(b,(s|t).bit_count())
            if not t:break
            t=(t-1)&rem
    return a,b,g,inds

def check_partition(G,A):
    B=set(G)-A
    if not B or not A or any(u in A and v in A for u,v in G.edges):return False
    C=list(nx.connected_components(G.subgraph(B)))
    if any(G.subgraph(c).number_of_edges()!=len(c)*(len(c)-1)//2 for c in C):return False
    if not B<=set(nx.articulation_points(G)):return False
    if any(sum(bool(set(G[a])&c) for c in C)>2 for a in A):return False
    states=[[(None,None)]+[(v,None) for v in c]+[(None,v) for v in c]+list(itertools.permutations(c,2)) for c in C]
    for choices in itertools.product(*states):
        red={r for r,b in choices if r is not None};blue={b for r,b in choices if b is not None}
        defect=len(red)+len(blue)-len(C)
        if defect>0 and sum(bool(set(G[a])&red) and bool(set(G[a])&blue) for a in A)<defect:return False
    return True

def main():
    checked=eq=parts=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or not nx.is_connected(G):continue
        a,b,g,As=invariants(G);e=(n-g==2*a-b+1);checked+=1;eq+=e
        for mask in As:
            A={i for i in G if mask>>i&1};parts+=1
            assert check_partition(G,A)==e,(G.edges,A,a,b,g)
        cuts=set(nx.articulation_points(G));noncuts=set(G)-cuts
        anygood=False
        for k in range(len(cuts)+1):
            for T in itertools.combinations(cuts,k):
                A=noncuts|set(T)
                if check_partition(G,A):
                    assert e and len(A)==a,(G.edges,A,a,b,g)
                    anygood=True
        assert anygood==e
    print('connected atlas graphs',checked,'equality graphs',eq,'maximum-independent partitions',parts,'PASS')
if __name__=='__main__':main()
