from itertools import combinations
import random

def minimal_forts(adj):
    n=len(adj); a=[sum(1<<j for j in v) for v in adj]; out=[]
    for s in range(1,1<<n):
        if any(s&t==t for t in out): continue
        if all((a[i]&s).bit_count()!=1 for i in range(n) if not s>>i&1): out.append(s)
    return out

def product(xs):
    p=1
    for x in xs:p*=x
    return p

def combine(xs):
    A=product(a for a,b,c,d in xs)
    B=sum(b*product(a2 for j,(a2,b2,c2,d2) in enumerate(xs) if j!=i) for i,(a,b,c,d) in enumerate(xs))
    C=sum(c for a,b,c,d in xs)+sum(x[3]*y[3] for x,y in combinations(xs,2))
    D=sum(d for a,b,c,d in xs)
    return A,B,C,D

def clique(xs):
    T=[a+b for a,b,c,d in xs]; P=[d for a,b,c,d in xs]
    A=P[0] if len(xs)==1 else sum(T)+product(P)
    B=xs[0][0] if len(xs)==1 else 0
    C=sum(c for a,b,c,d in xs)+sum(t*u for t,u in combinations(T,2))
    D=sum(t*product(p for j,p in enumerate(P) if j!=i) for i,t in enumerate(T))
    return A,B,C,D

def states(adj, blocks, root):
    inc=[[] for _ in adj]
    for b,vs in enumerate(blocks):
        for v in vs: inc[v].append(b)
    def dfs(x, parent):
        msgs=[]
        for b in inc[x]:
            if b==parent: continue
            msg=clique([dfs(v,b) for v in blocks[b] if v!=x]); assert msg[0]+msg[1]>0
            msgs.append(msg)
        a,b,c,d=combine(msgs)
        assert a+b or d
        return a,b,c,d
    return dfs(root,None)

def actual(adj,root,fs):
    vs=[v for v in range(len(adj)) if v!=root]; idx={v:i for i,v in enumerate(vs)}
    h=[{idx[w] for w in adj[v] if w!=root} for v in vs]
    hs=minimal_forts(h); mask=sum(1<<idx[w] for w in adj[root])
    D=sum((f&mask).bit_count()==1 for f in hs)
    A=B=C=0
    for f in fs:
        if not (f>>root&1):C+=1;continue
        s=(f&((1<<root)-1))|((f>>(root+1))<<root)
        if any(t&s==t for t in hs): B+=1
        else:A+=1
    return A,B,C,D

def check(g,blocks):
    fs=minimal_forts(g)
    for x in range(len(g)):
        s=states(g,blocks,x); a=actual(g,x,fs)
        if s!=a: raise AssertionError((g,blocks,x,s,a))

def attach(g,blocks,x,t):
    n=len(g); b=[x]+list(range(n,n+t)); h=[set(v) for v in g]+[set() for i in range(t)]
    for i,j in combinations(b,2):h[i].add(j);h[j].add(i)
    return h,blocks+[b]

def grow(nmax):
    todo=[([set()],[])]; counts=[0]*(nmax+1)
    while todo:
        adj,blocks=todo.pop(); n=len(adj); counts[n]+=1; check(adj,blocks)
        for t in range(1,nmax-n+1):
            for x in range(n):todo.append(attach(adj,blocks,x,t))
    print('PASS recursive clique-block assemblies by order:',counts[1:], 'rooted four-count comparisons:',sum(i*c for i,c in enumerate(counts)))

def random_checks(ncases=200):
    rng=random.Random(1387); count=0
    for _ in range(ncases):
        n=rng.randrange(8,13); g,b=[set()],[]
        while len(g)<n:g,b=attach(g,b,rng.randrange(len(g)),rng.randint(1,min(4,n-len(g))))
        check(g,b);count+=n
    print('PASS seeded larger cases:',ncases,'rooted four-count comparisons:',count)

if __name__=='__main__':grow(7);random_checks()
