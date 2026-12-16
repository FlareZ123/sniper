import networkx as nx

def counts_tree(H,Y):
    n=len(H)
    adj=[sum(1<<j for j in H[i]) for i in range(n)]
    ym=sum(1<<i for i in Y)
    N=delta=0
    for s in range(1,1<<n):
        rem=s
        comps=0
        bad=False
        while rem:
            seen=0
            fr=rem&-rem
            while fr:
                seen |= fr
                nbr=0
                b=fr
                while b:
                    j=(b&-b).bit_length()-1
                    nbr |= adj[j]
                    b &= b-1
                fr=nbr&rem&~seen
            rem &= ~seen
            comps+=1
            bad |= not bool(seen&ym)
        N += comps==1
        delta+=bad
    return N,delta

def check(Nmax=10):
    cases=eqs=0
    for n in range(3,Nmax+1):
        nn=0
        for H in nx.nonisomorphic_trees(n):
            H=nx.convert_node_labels_to_integers(H)
            leaves={i for i in H if H.degree(i)==1}
            internals=set(H)-leaves
            for markmask in range(1<<len(internals)):
                Y=leaves|{i for j,i in enumerate(sorted(internals)) if markmask>>j&1}
                k=len(Y); Z=set(H)-Y; m=len(Z)
                if m==0: continue
                N,d=counts_tree(H,Y)
                for E in (1,2,3,7):
                    gap=E*(d-(1<<(m-1)))+(1<<k)+k+m-1-N
                    expected_eq=(m==1 and all(H.has_edge(next(iter(Z)),y) for y in Y)) or (m==2 and E==1 and H.has_edge(*Z) and all(H.degree(y)==1 for y in Y))
                    assert gap>=0,(n,list(H.edges),Y,E,N,d,gap)
                    assert (gap==0)==expected_eq,(n,list(H.edges),Y,E,gap,expected_eq)
                    cases+=1; nn+=1; eqs+=gap==0
        print(n,nn,flush=True)
    print('PASS',cases,'cases; equality',eqs)
if __name__=='__main__': check()
