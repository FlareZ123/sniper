"""Exact small checks for Agent43's Lee-core and one-singleton theorem."""
from itertools import product, permutations, combinations
from collections import defaultdict

def det(x,y):
    return ((x&1)*((y>>1)&1)) ^ (((x>>1)&1)*(y&1))

def signed_graph(blue,a):
    n=len(blue); singles={}; D=[]; twist=[]
    for layer,cyc in enumerate((list(range(n)),list(blue))):
        i=cyc.index(a); q=cyc[i+1:]+cyc[:i]
        for j in range(0,n-1,2):
            x,y=layer*n+q[j],layer*n+q[j+1]; singles[x]=y; singles[y]=x
        for j in range(1,n-2,2):
            D.append((layer*n+q[j],layer*n+q[j+1])); twist.append(0)
        D.append((layer*n+q[0],layer*n+q[-1])); twist.append(1)
    cycles=[]; seen=set()
    for v in singles:
        if v in seen: continue
        q=[]; u=v; typ=0
        while u not in seen:
            seen.add(u); q.append(u)
            u=singles[u] if typ==0 else (u+n)%(2*n); typ^=1
        assert u==v and typ==0 and len(q)%4==0
        cycles.append(q)
    assert sum(map(len,cycles))==2*(n-1)
    return cycles,D,twist

def interlace(cycle,D):
    p={v:i for i,v in enumerate(cycle)}
    ch=[sorted((p[u],p[v])) for u,v in D]; adj=[0]*len(D)
    for i,(a,b) in enumerate(ch):
        for j,(c,d) in enumerate(ch[:i]):
            if a<c<b<d or c<a<d<b: adj[i]|=1<<j; adj[j]|=1<<i
    return adj

def gf2(rows,n):
    rows=list(rows); r=0; piv=[]
    for i in range(n):
        j=next((j for j in range(r,len(rows)) if rows[j]>>i&1),None)
        if j is None: continue
        rows[r],rows[j]=rows[j],rows[r]
        for j in range(len(rows)):
            if j!=r and rows[j]>>i&1: rows[j]^=rows[r]
        piv.append(i); r+=1
    if any(row==1<<n for row in rows): return None
    return sum(((rows[j]>>n)&1)<<i for j,i in enumerate(piv))

def general_solution(cycles,D,twist,types):
    s={v:t for e,t in zip(D,types) for v in e}; p={}; c={}
    for i,cyc in enumerate(cycles):
        t=0
        for v in cyc: p[v]=t; c[v]=i; t^=s[v]
        if t: return None
    bits=2*len(cycles); rows=[]
    for (u,v),e,t in zip(D,twist,types):
        mask=0
        for w in (u,v): mask^=((det(t,1))|(det(t,2)<<1))<<(2*c[w])
        rows.append(mask|((e^det(t,p[u]^p[v]))<<bits))
    x=gf2(rows,bits)
    if x is None: return None
    incoming={v:((x>>(2*c[v]))&3)^p[v] for v in p}
    for (u,v),e,t in zip(D,twist,types):
        A={incoming[u],incoming[u]^t}; B={incoming[v],incoming[v]^t}
        assert (A==B if e==0 else A.isdisjoint(B))
    return incoming

def parity_ok(adj,twist,types):
    return all(sum(types[i]!=types[j] for j in range(len(adj)) if a>>j&1)%2==twist[i]
               for i,a in enumerate(adj))

def restricted(adj,twist):
    m=len(adj)//2; mask=(1<<m)-1
    rr=[a&mask for a in adj[:m]]; bb=[a>>m for a in adj[m:]]
    C=[a>>m for a in adj[:m]]; CT=[a&mask for a in adj[m:]]
    assert all(a.bit_count()%2==0 for a in C+CT)
    lr=[a^((a.bit_count()%2)<<i) for i,a in enumerate(rr)]
    lb=[a^((a.bit_count()%2)<<i) for i,a in enumerate(bb)]
    for x in range(1<<m):
        rows=[]
        for i,a in enumerate(lr):
            t=twist[i]^((a&x).bit_count()%2)
            if x>>i&1:
                if t: break
            else: rows.append(C[i]^(t<<m))
        else:
            for j,a in enumerate(lb):
                u=(CT[j]&x).bit_count()%2
                rows.append(a^(u<<j)^((twist[m+j]^u)<<m))
            y=gf2(rows,m)
            if y is not None:
                col=tuple(2 if x>>i&1 else 1 for i in range(m))+tuple(3 if y>>j&1 else 1 for j in range(m))
                assert parity_ok(adj,twist,col); return col
    return None

def literal_small(blue,a):
    # n=5,7: four odd classes besides singleton a are all singleton,
    # or one triple and three singleton. Test original gaps, independently.
    n=len(blue)
    if n==5: return True
    assert n==7
    p={v:i for i,v in enumerate(blue)}
    for T in combinations([v for v in range(n) if v!=a],3):
        if all(all((q[(i+1)%3]-q[i])%n%2 for i in range(3))
               for q in (sorted(T),sorted(p[v] for v in T))): return True
    return False

def core(blue,a,b):
    n=len(blue); adj=defaultdict(list); edges=[]
    def add(u,v):
        i=len(edges); edges.append((u,v)); adj[u].append(i); adj[v].append(i)
    for layer,cyc in enumerate((list(range(n)),list(blue))):
        x,y=cyc.index(a),cyc.index(b)
        for j,u in enumerate(cyc):
            if 2-((j-x)%n%2)-((j-y)%n%2): add((layer,u),(layer,cyc[(j+1)%n]))
    for x in range(n):
        if x not in (a,b): add((0,x),(1,x))
    V={v for v,l in adj.items() if len(l)==3}; E=[]; seen=set()
    for v in V:
        for e in adj[v]:
            if e in seen: continue
            u=v
            while True:
                seen.add(e); x,y=edges[e]; u=y if x==u else x
                if u in V: break
                assert len(adj[u])==2; e=next(f for f in adj[u] if f!=e)
            E.append((v,u))
    assert len(E)*2==len(V)*3
    return V,E

def evenarc(n,d): return d if d%2==0 else n-d

def core_colour(V,E):
    if any(u==v for u,v in E): return False
    used={v:0 for v in V}
    def go(E):
        if not E: return True
        i=min(range(len(E)),key=lambda i:(7&~(used[E[i][0]]|used[E[i][1]])).bit_count())
        u,v=E[i]; m=7&~(used[u]|used[v]); rest=E[:i]+E[i+1:]
        while m:
            c=m&-m; m^=c; used[u]^=c; used[v]^=c
            if go(rest): return True
            used[u]^=c; used[v]^=c
        return False
    return go(E)

def main():
    tested=onecycle=restricted_tests=0
    for n in (5,7):
        for tail in permutations(range(1,n)):
            # rotate a to red label 0: a=0 and all blue orders exhaust every a.
            blue=(0,)+tail; a=0
            cycles,D,twist=signed_graph(blue,a)
            alltypes=list(product((1,2,3),repeat=n-2))
            witness=next(((1,)+t for t in alltypes if general_solution(cycles,D,twist,(1,)+t) is not None),None)
            assert (witness is not None)==literal_small(blue,a); tested+=1
            if len(cycles)==1:
                adj=interlace(cycles[0],D); onecycle+=1
                witness2=next(((1,)+t for t in alltypes if parity_ok(adj,twist,(1,)+t)),None)
                assert (witness2 is not None)==(witness is not None)
                m=(n-1)//2
                brute=any(parity_ok(adj,twist,x+y) for x in product((1,2),repeat=m) for y in product((1,3),repeat=m))
                assert brute==(restricted(adj,twist) is not None); restricted_tests+=1
                assert not any(parity_ok(adj,twist,t) for t in product((1,2),repeat=n-1))
    blue=(0,1,2,4,6,3,5); cycles,D,twist=signed_graph(blue,1)
    assert len(cycles)==1 and interlace(cycles[0],D)==[44,52,27,53,46,27]
    assert not any(parity_ok(interlace(cycles[0],D),twist,t) for t in product((1,2,3),repeat=6))
    blue=(0,4,1,6,2,5,3); n=7; p={v:i for i,v in enumerate(blue)}
    a=sorted((evenarc(n,b-a)+evenarc(n,abs(p[b]-p[a])),a,b) for a,b in combinations(range(n),2))
    assert [z for z in a if z[0]==4]==[(4,0,5),(4,4,6)]
    assert all(not core_colour(*core(blue,x,y)) for _,x,y in a if _==4)
    assert core_colour(*core(blue,0,1))
    for r in range(1,21):
        d=2*r+1;n=2*r*r+2*r+1;blue=[d*i%n for i in range(n)];p={v:i for i,v in enumerate(blue)}
        assert min(evenarc(n,j)+evenarc(n,p[j]) for j in range(1,n))==2*d
        V,E=core(blue,0,d-1);assert len(V)==4*r
        if r==1: assert core_colour(V,E)
        else:
            R=lambda i:(0,i);B=lambda j:(1,d*j%n)
            es={frozenset(e) for e in E}
            assert all(frozenset(e) in es for e in [(R(1),B(d)),(R(1),B(d-1)),(R(d-2),B(1)),(R(d-2),B(2))])
            # all path edges and these four give the stated triangle-contracted Hamilton cycle
            assert all(frozenset((R(i),R(i+1))) in es for i in range(1,d-2))
            assert all(frozenset((B(i),B(i+1))) in es for i in range(1,d))
    print(f'PASS {tested} all-order fixed-singleton comparisons; {onecycle} one-cycle parity and {restricted_tests} restricted-palette comparisons; 20 sharp lattice cores')
if __name__=='__main__': main()
