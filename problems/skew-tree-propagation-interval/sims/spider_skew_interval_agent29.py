"""Exact synchronous skew forcing checks (Python 3 + NetworkX)."""
from itertools import combinations
import networkx as nx

def pt(a,B):
    W=((1<<len(a))-1)^B;t=0
    while W:
        hit=0
        for N in a:
            x=N&W
            if x and x&(x-1)==0:hit|=x
        if not hit:return -1
        W^=hit;t+=1
    return t

def spider(a,b):
    G=nx.Graph();G.add_node(0)
    x=list(range(1,2*a+2));y=list(range(2*a+2,2*a+2+2*b));z=2*a+2+2*b
    for path in [x,y,[z]]:nx.add_path(G,[0]+path)
    return G,x,y,z

def adj(G):return [sum(1<<j for j in G[i]) for i in range(len(G))]

def check_family(a,b):
    G,x,y,z=spider(a,b);A=adj(G)
    assert pt(A,0)==-1
    seeds={x[2*i]:max(b+1,(a+2)//2,a-i,i+1) for i in range(a+1)}
    seeds[z]=a+b+1
    assert {v:t for v in G if (t:=pt(A,1<<v))>=0}==seeds
    want=set(range(max(b+1,(a+2)//2),max(a,b)+2))|{a+b+1}
    assert set(seeds.values())==want

def check_small():
    count=0;bad=[];sets_tested=0
    for n in range(1,12):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        num=0;gaps=0
        for G in trees:
            G=nx.convert_node_labels_to_integers(G,ordering='sorted');A=adj(G)
            for k in range(n+1):
                times=set()
                for B in combinations(range(n),k):
                    t=pt(A,sum(1<<v for v in B));sets_tested+=1
                    if t>=0:times.add(t)
                if times:break
            if len(times)!=max(times)-min(times)+1:
                gaps+=1;bad.append((n,nx.to_graph6_bytes(G,header=False).decode().strip(),sorted(times),k))
            num+=1
        count+=num;print('order',n,'trees',num,'gaps',gaps)
    print('total trees',count,'seed masks tested',sets_tested,'gaps',bad)

if __name__=='__main__':
    for a in range(1,21):
        for b in range(1,21):check_family(a,b)
    print('400 spider parameter pairs PASS')
    check_small()
