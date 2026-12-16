from itertools import product,combinations
from collections import Counter

def H(v,w,alt):
    a,b=v&1,v>>1; c,d=w&1,w>>1
    return (a*d^b*c) if alt else (a*c^b*d)
def F(u,v,mode):
    a,b=u&1,u>>1;c,d=v&1,v>>1
    x=a*c;y=b*d;z=a*d^b*c
    if mode=='alt': return x+2*z
    if mode=='nonalt1': return (x^z)+2*z
    if mode=='nonalt20': return x+2*y
    if mode=='nonalt21': return (x^z)+2*(y^z)
    raise ValueError(mode)
def subsets(xs):
    for i in range(1,1<<len(xs)):
        yield tuple(x for j,x in enumerate(xs) if i>>j&1)
def span2(xs):return len(set(xs)-{0})>=2

def maximal_cliques(adj, vertices):
    def go(R,P,X):
        if not P and not X:
            yield R;return
        pivot=max(P|X,key=lambda v:len(P&adj[v]))
        for v in sorted(P-adj[pivot]):
            yield from go(R+(v,),P&adj[v],X&adj[v]);P.remove(v);X.add(v)
    yield from go((),set(vertices),set())

def templates():
    for mode in ('alt','nonalt1','nonalt20','nonalt21'):
        for U in subsets(tuple(range(4))):
            if not span2(U):continue
            V=tuple(sorted({F(u,v,mode) for u,v in product(U,repeat=2)}))
            if not span2(V):continue
            for c,d in product(V,repeat=2):
                def ok(x,y):
                    v,u=x;w,z=y
                    return F(u,z,mode)==(d if H(v,w,mode=='alt') else c)
                T=[x for x in product(V,U) if ok(x,x)]
                adj={x:{y for y in T if x!=y and ok(x,y)} for x in T}
                for W in maximal_cliques(adj,T):
                    if {v for v,u in W}!=set(V):continue
                    yield mode,U,V,c,d,tuple(sorted(W))

if __name__=='__main__':
    allT=list(templates())
    print(len(allT),'templates',Counter(t[0] for t in allT))
    for t in allT:
        print(*t)
