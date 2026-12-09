"""Exact diagnostics for balanced universal trees with dyadic primary support."""
from collections import defaultdict
from itertools import product
from math import isqrt,prod
from random import Random
from check_exact_caps678_agent5 import base,split


def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def primes(P):return [p for p in range(P+1,2*P+1) if prime(p)]
def choices(p,a):return [p**r-1 for r in range(1,a+1)]
def diffs(p,a):return {x-y for x in choices(p,a) for y in choices(p,a)}

def group_partition(S):
    B=len(S);root=isqrt(B)
    if root*root<B:root+=1
    t=1
    while 7**t<=max(B,1):t+=1
    rem=list(S);out=[]
    while rem and len(rem)>=root:
        g=[];D={0}
        for _ in range(t):
            for i,(p,a) in enumerate(rem):
                E=diffs(p,a)
                if D.intersection(E)=={0}:
                    D={d+e for d in D for e in E}
                    g.append(rem.pop(i));break
            else:break
        assert g
        out.append(g)
    out.extend([[q] for q in rem])
    return out,t


def half(w,sign):
    x=len(w);adj=[[] for _ in w];signs=[-sign]*x
    def new(vs):
        u=len(adj);adj.append([]);signs.append(sign)
        for v in vs:adj[u].append(v);adj[v].append(u)
        return u
    for i in range(x-1):new([i,i+1])
    attach=None
    for i,v in enumerate(w):
        for _ in range(v+2-len(adj[i])):
            u=new([i])
            if i==x-1:attach=u
    assert attach is not None
    return adj,signs,attach


def graph(w,v,k,J):
    a,s,i=half(w,1);b,t,j=half(v,-1);n=len(a)
    a.extend([[u+n for u in row] for row in b]);s.extend(t);j+=n
    a[i].append(j);a[j].append(i)
    assert sum(s)==0 and max(map(len,a))<=k+2 and len(a)==2*J+2*(len(w)+len(v))
    parent=[-2]*len(a);parent[0]=-1;order=[0]
    for u in order:
        for x in a[u]:
            if x!=parent[u]:parent[x]=u;order.append(x)
    assert len(order)==len(a)
    z=s[:]
    for u in reversed(order[1:]):z[parent[u]]+=z[u]
    assert z[0]==0 and all(0<abs(q)<=J for q in z[1:])
    return z[1:]


def construct(S,k):
    J=max(p for p,a in S);B=len(S)
    G,t=group_partition([(p,a) for p,a in S if p!=J]) if B>1 else ([],1)
    w=base(J,k);v=w[:]
    initial=graph(w,v,k,J)
    target={J:1}
    for i,g in enumerate(G,1):
        for p,a in g:target[p]=5+i
    pp=[];z=0
    for a in w[:-1]:z+=a;pp.append(z)
    for p,a in S:
        if p==J:continue
        old=sum(q%p==0 for q in initial)
        pp.extend([p-1]*(target[p]-old))
    pp.sort();w=[b-a for a,b in zip([0]+pp,pp+[J-1])]
    assert all(0<=a<=k for a in w)
    cuts=graph(w,v,k,J)
    assert len(cuts)+1<=2*J+4*len(v)+2*(B-1)*(5+len(G))
    assert {p:sum(q%p==0 for q in cuts) for p,a in S}==target
    for g in G:
        total={sum(c) for c in product(*(choices(p,a) for p,a in g))}
        assert len(total)==prod(a for p,a in g)
    return cuts,target,G,t


def main():
    rng=Random(17051207);graphs=popchecks=signchecks=groupchecks=0
    for P in list(range(3,81))+[100,200,300,500,700,1000,2000]:
        ps=primes(P)
        if not ps:continue
        for k in [1,2,5,17]:
            S=[(p,rng.choice([2,3])) for p in ps]
            cuts,target,G,t=construct(S,k);graphs+=1;groupchecks+=len(G)
            n=len(cuts)+1;B=len(S);L=(1+4*P*P*B).bit_length()-1
            assert 2*L*(n-1)>=B*B+B*L
            # Recover exact types from the sum in each bin.
            for _ in range(5):
                ranks={p:rng.randint(1,a) for p,a in S};dig=defaultdict(int)
                for p,a in S:dig[target[p]]+=p**ranks[p]-1
                J=max(ps);assert dig[1]==J**ranks[J]-1
                for g in G:
                    e=target[g[0][0]]
                    opts=[r for r in product(*(range(1,a+1) for p,a in g)) if sum(p**j-1 for (p,a),j in zip(g,r))==dig[e]]
                    assert opts==[tuple(ranks[p] for p,a in g)];popchecks+=1
            # Exhaustively evaluate the signed histogram polynomial on small
            # complete primary-type families, not just individual bins.
            if B<=6:
                h=prod(p**a for p,a in S);seen=set()
                for ranks in product(*(range(1,a+1) for p,a in S)):
                    dig=defaultdict(int)
                    for (p,a),j in zip(S,ranks):dig[target[p]]+=p**j-1
                    dig[0]=h-1-sum(dig.values())
                    val=(1-h)**(n-1)+sum(c*(1-h)**e for e,c in dig.items())
                    assert val not in seen;seen.add(val);signchecks+=1
                assert len(seen)==prod(a for p,a in S)
    print('PASS',graphs,'literal balanced trees;',groupchecks,'sum-injective groups;',popchecks,'group decodes;',signchecks,'exhaustive signed-count values')

if __name__=='__main__':main()
