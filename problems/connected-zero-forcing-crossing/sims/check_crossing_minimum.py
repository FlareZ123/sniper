"""Exhaustive nonisomorphic-tree crossing census through order 10."""
from itertools import combinations
import networkx as nx

def direct(T):
    n=len(T); vs=list(T); ix={v:i for i,v in enumerate(vs)}
    adj=tuple(sum(1<<ix[u] for u in T[v]) for v in vs)
    allmask=(1<<n)-1; out=[0]*(n+1)
    def bits(m):
        while m:
            a=m&-m;yield a.bit_length()-1;m^=a
    for mask in range(1,allmask+1):
        reach=mask&-mask
        while True:
            r=reach
            for i in bits(reach):r|=adj[i]&mask
            if reach==r:break
            reach=r
        if reach!=mask:continue
        blue=mask
        while True:
            new=blue
            for i in bits(blue):
                w=adj[i]&~blue
                if w and not w&(w-1):new|=w
            if new==blue:break
            blue=new
        if blue==allmask:out[n-mask.bit_count()]+=1
    return tuple(out)

def changes(A,B):
    d=[(a>b)-(a<b) for a,b in zip(A,B) if a!=b]
    return sum(a!=b for a,b in zip(d,d[1:]))

def run(nmax=10):
    first={}; num=0; pairs=0; first_sub={}; largest={}
    for n in range(2,nmax+1):
        trees=[]
        for T in nx.nonisomorphic_trees(n):
            p=sum(T.degree(v)==1 for v in T); deg=max(dict(T.degree).values())
            F=direct(T);trees.append((p,deg,F));num+=1
        for (p,d,A),(q,e,B) in combinations(trees,2):
            r=changes(A,B);pairs+=1
            typ='same' if p==q else 'distinct'
            largest[(n,typ)]=max(largest.get((n,typ),0),r)
            if r>=2:
                first.setdefault(typ,n)
                if max(d,e)<=3:first_sub.setdefault(typ,n)
        print(n,len(trees),{t:largest.get((n,t),0) for t in ('same','distinct')},flush=True)
    assert first=={'distinct':8,'same':10},first
    print('PASS',num,'trees,',pairs,'pairs, first orders',first,'subcubic first',first_sub)
    return first,first_sub
if __name__=='__main__':run()
