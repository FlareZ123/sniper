"""Literal and compressed directed token-sliding SCCs of transitive blow-ups."""
from itertools import product,combinations
from random import Random
from math import comb,prod

def acyclic(a,s):
    ds=[(a[i]&s).bit_count() for i in range(len(a)) if s>>i&1]
    return len(ds)==len(set(ds))

def scc(nodes,edges):
    nodes=list(nodes); adj={v:tuple(edges(v)) for v in nodes}; rev={v:[] for v in nodes}
    for u,vs in adj.items():
        for v in vs:rev[v].append(u)
    seen=set();order=[]
    for u in nodes:
        if u in seen:continue
        seen.add(u);stack=[(u,iter(adj[u]))]
        while stack:
            v,it=stack[-1]
            w=next(it,None)
            if w is None:order.append(v);stack.pop()
            elif w not in seen:seen.add(w);stack.append((w,iter(adj[w])))
    result=[];seen.clear()
    for u in reversed(order):
        if u in seen:continue
        c={u};seen.add(u);stack=[u]
        while stack:
            for v in rev[stack.pop()]:
                if v not in seen:seen.add(v);c.add(v);stack.append(v)
        result.append(frozenset(c))
    return result

def quotient_from_bits(q,b):
    a=[0]*q
    for z,(i,j) in enumerate(combinations(range(q),2)):
        if b>>z&1:a[i]|=1<<j
        else:a[j]|=1<<i
    return tuple(a)

def expand(q,ns):
    parts=[];off=0
    for n in ns:parts.append(tuple(range(off,off+n)));off+=n
    pm=tuple(sum(1<<j for j in p) for p in parts)
    a=[0]*off
    for i,p in enumerate(parts):
        out=sum(pm[j] for j in range(len(q)) if q[i]>>j&1)
        for z,v in enumerate(p):a[v]=out+sum(1<<w for w in p[z+1:])
    return tuple(a),pm

def count_components(q,ns,k):
    P={s for s in range(1<<len(q)) if acyclic(q,s)}
    V={c for c in product(*(range(n+1) for n in ns)) if sum(c)==k and sum(1<<i for i,x in enumerate(c) if x) in P}
    def edges(c):
        for i,x in enumerate(c):
            if not x:continue
            for j,y in enumerate(c):
                if y==ns[j] or not q[i]>>j&1:continue
                d=list(c);d[i]-=1;d[j]+=1;d=tuple(d)
                if d in V:yield d
    return scc(V,edges)

def literal_components(a,k):
    V={sum(1<<i for i in I) for I in combinations(range(len(a)),k)}
    V={s for s in V if acyclic(a,s)}
    def edges(s):
        for i in range(len(a)):
            if not s>>i&1:continue
            vs=a[i]&~s
            while vs:
                b=vs&-vs;vs-=b;t=s^(1<<i)^b
                if t in V:yield t
    return scc(V,edges)

def check(q,ns):
    a,pm=expand(q,ns);count=0
    for k in range(sum(ns)+1):
        C=count_components(q,ns,k); L=literal_components(a,k)
        key={}; predsize={}; npred=0
        for i,c in enumerate(C):
            const=tuple(j for j in range(len(q)) if len({v[j] for v in c})==1)
            npred+=prod(comb(ns[j],next(iter(c))[j]) for j in const)
            predsize[i]=sum(prod(comb(ns[j],v[j]) for j in range(len(q)) if j not in const) for v in c)
            for v in c:key[v]=(i,const)
        def classify(s):
            v=tuple((s&m).bit_count() for m in pm);i,js=key[v]
            return i,tuple(s&pm[j] for j in js)
        assert len(L)==npred
        seen=set()
        for B in L:
            cls={classify(s) for s in B};assert len(cls)==1
            z=cls.pop();assert z not in seen;seen.add(z)
            assert len(B)==predsize[z[0]],(q,ns,k,z,len(B),predsize[z[0]])
            count+=len(B)
    return count

def positive_parts(n,q):
    for p in combinations(range(1,n),q-1):
        x=(0,)+p+(n,);yield tuple(b-a for a,b in zip(x,x[1:]))

def obstruction():
    a=(110,12,120,96,107,66,2)
    assert len(scc(range(7),lambda i:[j for j in range(7) if a[i]>>j&1]))==1
    for order in [(0,1,2,3),(2,4,3,5,6),(4,0,5,6,1)]:
        assert all(a[i]>>j&1 for i,j in combinations(order,2))
    from itertools import permutations
    u=[sum(1<<j for j in range(5) if (j-i)%5 in (1,2)) for i in range(5)]
    u[0]^=1<<1;u[1]^=1
    def code(a,vs):
        return tuple((a[i]>>j)&1 for i,j in combinations(vs,2))
    U={code(u,p) for p in permutations(range(5))}
    assert all(code(a,p) not in U for p in combinations(range(7),5))
    C=literal_components(a,4);assert sorted(map(len,C))==[3,15]
    V=set().union(*C)
    edges={s:{s^(1<<i)^(1<<j) for i in range(7) if s>>i&1 for j in range(7) if not s>>j&1 and a[i]>>j&1 and s^(1<<i)^(1<<j) in V} for s in V}
    assert all(edges[s] for s in V) and set().union(*edges.values())==V
    sink={105,108,120}
    assert frozenset(sink) in C and all(edges[s]<=sink for s in sink)
    print("PASS 7-vertex U5-free obstruction")

def main():
    obstruction()
    instances=states=0
    for q in range(1,5):
        for b in range(1<<(q*(q-1)//2)):
            a=quotient_from_bits(q,b)
            for n in range(q,8):
                for ns in positive_parts(n,q):
                    instances+=1;states+=check(a,ns)
        print('exhaustive through quotient',q,'instances',instances,'states',states,flush=True)
    rng=Random(615122026)
    for q in range(5,9):
        for j in range(100):
            a=quotient_from_bits(q,rng.randrange(1<<(q*(q-1)//2)))
            n=rng.randrange(q,11);ns=rng.choice(list(positive_parts(n,q)))
            instances+=1;states+=check(a,ns)
    assert (instances,states)==(2969,280177)
    print('PASS',instances,'instances',states,'literal states',flush=True)
if __name__=='__main__':main()
