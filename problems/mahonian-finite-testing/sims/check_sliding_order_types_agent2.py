"""Exact witnesses for A2 sliding order types; Python 3 standard library."""
import itertools, math, collections, heapq, random

def std(a):
    r={v:i for i,v in enumerate(sorted(a))}
    return tuple(r[v] for v in a)

def paircodes(k):
    def go(rem):
        if not rem:
            yield ()
        else:
            for a,b in itertools.combinations(rem,2):
                for rest in go(tuple(x for x in rem if x!=a and x!=b)):
                    yield (a,b)+rest
    return list(go(tuple(range(2*k))))

def euler_codes(k):
    es=paircodes(k)
    a=collections.defaultdict(list)
    for e in reversed(es):
        a[std(e[:-2])].append((std(e[2:]),e))
    stack=[(tuple(range(2*(k-1))),None)]; out=[]
    while stack:
        v,e=stack[-1]
        if a[v]:
            t,c=a[v].pop(); stack.append((t,c))
        else:
            stack.pop()
            if e is not None:out.append(e)
    out.reverse()
    assert len(out)==len(es) and len(set(out))==len(es)
    assert all(std(out[i][2:])==std(out[(i+1)%len(out)][:-2]) for i in range(len(out)))
    return out

def realize_pairs(k,L):
    es=euler_codes(k); E=[es[t%len(es)] for t in range(L)]
    edges=set()
    for t,e in enumerate(E):
        seq=sorted(range(2*k),key=e.__getitem__)
        edges.update((2*t+i,2*t+j) for i,j in itertools.combinations(seq,2))
    n=2*(L+k-1)
    g=[[] for _ in range(n)]; deg=[0]*n
    for i,j in edges:g[i].append(j);deg[j]+=1
    q=[i for i in range(n) if deg[i]==0]; heapq.heapify(q); ranks=[-1]*n
    for r in range(n):
        i=heapq.heappop(q); ranks[i]=r
        for j in g[i]:
            deg[j]-=1
            if deg[j]==0:heapq.heappush(q,j)
    assert all(std(ranks[2*t:2*(t+k)])==E[t] for t in range(L))
    return ranks

def zig(L):
    return [t//2 if t%2==0 else L-1-t//2 for t in range(L)]

def make_sliding(k,L,guards=None):
    g=guards or list(range(L+k-1,-1,-1)); p=realize_pairs(k,L)
    w=[]
    for h in range(L+k-1):
        w.extend([g[h],p[2*h]+len(g),p[2*h+1]+len(g)])
    return tuple(w+[g[-1]])

def marker_starts(w):
    return {i for i in range(1,len(w)-2) if min(w[i:i+2])>max(w[i-1],w[i+2])}

def sliding_code(w,i,k):
    guards=[w[i-1+3*h] for h in range(k)]
    pairs=[v for h in range(k) for v in sorted(w[i+3*h:i+3*h+2])]
    return std(guards),std(pairs)

def sliding_data(w,k,L):
    z=zig(L); pos={t:i for i,t in enumerate(z)}
    c={sliding_code(w,1+3*h,k):z[h] for h in range(L)}
    assert len(c)==L
    steps={t:pos[(t+1)%L]-pos[t] for t in range(L)}
    assert set(steps.values())<={-2,-1,1,2}
    return c,steps

def sliding_graph(w,k,c,s):
    m=marker_starts(w)
    types={i:c[code] for i in m if all(i+3*h in m for h in range(k)) if (code:=sliding_code(w,i,k)) in c}
    ed={}
    for i,t in types.items():
        j=i+3*s[t]
        if types.get(j)==(t+1)%len(c) and w[min(i,j)-1]>w[max(i,j)+3*k-1]:
            ed[i]=j
    return ed

def corrected_value(w,k,c,s):
    ed=sliding_graph(w,k,c,s)
    return sum(a>b for h,a in enumerate(w) for b in w[h+1:])+sum((1-2*(w[i]>w[i+1]))*(w[j]>w[j+1]) for i,j in ed.items())

def coeff_value(w,k,c,s):
    n=len(w); B=3*k; v=0
    for a in range(n):
        for b in range(a+1,n):
            v+=w[a]>w[b]
            if b-a not in (B+3,B+6):continue
            local=w[a:b+1]
            ed=sliding_graph(local,k,c,s)
            r=b-a-B+1
            for i,j in [(1,r),(r,1)]:
                if ed.get(i)==j:
                    v+=(1-2*(local[i]>local[i+1]))*(local[j]>local[j+1])
    return v

def check():
    guards=[13,11,6,5,12,10,2,4,8,9,1,3,7,0]
    w=make_sliding(2,12,guards); c,s=sliding_data(w,2,12); ed=sliding_graph(w,2,c,s)
    assert w==(13,14,15,11,16,18,6,17,25,5,23,24,12,22,27,10,21,26,2,19,20,4,28,30,8,29,37,9,35,36,1,34,39,3,33,38,7,31,32,0)
    assert len(ed)==12
    print("degree 14, L=12, n=40:",ed)
    for k in (3,4):
        L=math.factorial(2*k)//2**k
        w0=make_sliding(k,L); c0,s0=sliding_data(w0,k,L)
        assert len(sliding_graph(w0,k,c0,s0))==L
        print("degree",3*k+8,"L",L,"first failure",len(w0))
    rng=random.Random(27)
    for r in range(1000):
        v=list(w)
        for i in marker_starts(v):
            if rng.randrange(2):v[i],v[i+1]=v[i+1],v[i]
        assert sliding_graph(v,2,c,s)==ed
        assert corrected_value(v,2,c,s)==coeff_value(v,2,c,s)
    for r in range(100):
        v=list(range(rng.randrange(1,80)));rng.shuffle(v)
        assert corrected_value(v,2,c,s)==coeff_value(v,2,c,s)
    print("PASS: witnesses, 1000 orientations, 100 arbitrary random permutations")

if __name__=="__main__":check()
