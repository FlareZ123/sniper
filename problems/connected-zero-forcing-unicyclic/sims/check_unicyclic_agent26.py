"""Independent graph and two-leaf polynomial diagnostics; Python 3 + networkx."""
from itertools import product
from collections import Counter, defaultdict
import networkx as nx

def direct(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    N=[sum(1<<j for j in G[i]) for i in range(n)]; full=(1<<n)-1
    count=[0]*(n+1)
    for B in range(1,full+1):
        if B.bit_count()<2: continue
        seen=B&-B; frontier=seen
        while frontier:
            bit=frontier&-frontier; frontier^=bit
            new=N[bit.bit_length()-1]&B&~seen
            seen|=new; frontier|=new
        if seen!=B: continue
        W=full^B
        while W:
            C=full^W; step=0
            while C:
                bit=C&-C; C^=bit; w=N[bit.bit_length()-1]&W
                if w and not w&(w-1): step|=w
            if not step: break
            W^=step
        if not W: count[n-B.bit_count()]+=1
    return tuple(count)

def unicyclic(n):
    buckets={}
    for T in nx.nonisomorphic_trees(n):
        for u,v in nx.non_edges(T):
            G=T.copy(); G.add_edge(u,v)
            c=len(nx.cycle_basis(G)[0]); p=sum(d==1 for _,d in G.degree())
            key=(c,p,tuple(sorted(d for _,d in G.degree())),nx.weisfeiler_lehman_graph_hash(G))
            b=buckets.setdefault(key,[])
            if any(nx.is_isomorphic(G,H) for H in b): continue
            b.append(G); yield G,c,p

def lc(P):
    return all(P[i]**2>=P[i-1]*P[i+1] for i in range(1,len(P)-1))

def mul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): C[i+j]+=a*b
    return C

def two(c,a,b,d):
    e=c-d
    P=[1]+[max(d-m,0)+max(e-m,0) for m in range(1,c-1)]
    Q=[1]+[c-m for m in range(1,c-1)]
    R=[1]+[c-sum(max(m+2-r,0) for r in (d,e) if r>=2) for m in range(1,c-1)]
    F=[0]*(c+a+b+1)
    for k,L in [(0,mul(mul([1]*a,[1]*b),P)),(a,mul([1]*b,Q)),
                (b,mul([1]*a,Q)),(a+b,R)]:
        for i,t in enumerate(L): F[k+i]+=t
    return tuple(F)

def gaps(c,a,b,d):
    P=[0]*(c+a+b+1)
    for i,j in product(range(a+1),range(b+1)): P[i+j]+=1
    for m in range(1,c-1):
        for start in range(c):
            choices=[]
            for k,L in zip(((r-start)%c for r in (0,d)),(a,b)):
                if k<m: choices.append([(L,k+1)])
                else:
                    choices.append([(t,0 if k==c-1 and t==L else
                                     m+1 if k==m and t==L else None) for t in range(L+1)])
            for (i,u),(j,v) in product(*choices):
                if u is not None and v is not None and abs(u-v)>=2: continue
                P[m+i+j]+=1
    return tuple(P)

def split_graph(c,a,b,d):
    G=nx.cycle_graph(c)
    nx.add_path(G,[0]+list(range(c,c+a)))
    nx.add_path(G,[d]+list(range(c+a,c+a+b)))
    return G

def main():
    for n,total,nbad in zip(range(3,10),[1,2,5,13,33,89,240],[0,0,0,0,1,2,5]):
        pol=defaultdict(list); bad=0
        for G,c,p in unicyclic(n):
            P=direct(G); pol[p].append(P); bad+=not lc(P)
            if p==1:
                L=n-c
                A=[1]+[c-m for m in range(1,c-1)]
                C=[1]+[c]*(c-2)
                expected=mul([1]*L,A)+[0,0,0]
                for i,t in enumerate(C): expected[L+i]+=t
                assert tuple(expected)==P
        assert sum(map(len,pol.values()))==total and bad==nbad
        for p,L in pol.items():
            mn=tuple(map(min,zip(*L))); mx=tuple(map(max,zip(*L)))
            assert (mn in L,mx in L)==(p<=1,p==0 or p==1 and n<=6),(n,p)
        print(n,total,bad)
    by_n=Counter(); bad=[]; ngap=ndirect=0
    for n in range(5,21):
        for c in range(3,n-1):
            for a in range(1,(n-c)//2+1):
                b=n-c-a
                for d in range(1,c//2+1):
                    F=two(c,a,b,d); assert F==gaps(c,a,b,d); ngap+=1
                    if n<=12:
                        by_n[n]+=1; ndirect+=1
                        assert F==direct(split_graph(c,a,b,d))
                        if not lc(F): bad.append((n,c,a,b,d,F))
    assert ngap==1404 and ndirect==150
    assert [by_n[n] for n in range(5,13)]==[1,3,6,11,17,26,36,50]
    assert bad==[(12,8,2,2,3,(1,8,19,32,36,34,26,20,14,6,0,0,0))]
    for c in range(9,100):
        F=two(c,1,3,1)
        assert F[c-1:c+2]==(c+16,c+9,c+4)
        assert F[c]**2<F[c-1]*F[c+1]
    print('gap checks',ngap,'direct split checks',ndirect,'unique minimum',bad[0])

if __name__=='__main__': main()
