"""Independent cycle-space and ear-construction certificates (Python stdlib)."""
from itertools import combinations
from collections import Counter, defaultdict
from math import isqrt, prod
from itertools import combinations_with_replacement
from functools import lru_cache
from base64 import b64decode
from pathlib import Path
import ast, subprocess, tempfile

MISSING={1,2,3,4,5,6,8,9,10,11,12,16,17,18,19,20,27,30,32,33,34}

def graph(n, edges):
    g=[0]*n
    for u,v in edges:
        assert 0<=u<v<n and not g[u]>>v&1
        g[u]|=1<<v;g[v]|=1<<u
    return tuple(g)

def edges(g):
    return [(u,v) for u in range(len(g)) for v in range(u+1,len(g)) if g[u]>>v&1]

def bits(x):
    while x:
        b=x&-x;x-=b
        yield b.bit_length()-1

def canon(g):
    """Canonical form by ordered equitable refinement and individualization."""
    n=len(g)
    def refine(p):
        while True:
            masks=[sum(1<<v for v in c) for c in p]
            out=[]
            for c in p:
                d=defaultdict(list)
                for v in c:d[tuple((g[v]&m).bit_count() for m in masks)].append(v)
                out.extend(tuple(d[k]) for k in sorted(d))
            q=tuple(out)
            if len(q)==len(p):return q
            p=q
    def rec(p):
        p=refine(p)
        idx=next((i for i,c in enumerate(p) if len(c)>1),None)
        if idx is None:
            order=[c[0] for c in p]
            return tuple(sum(1<<j for j,w in enumerate(order) if g[v]>>w&1) for v in order)
        c=p[idx]
        return min(rec(p[:idx]+((v,),tuple(w for w in c if w!=v))+p[idx+1:]) for v in c)
    return rec((tuple(range(n)),))

def cycle_space_count(g,cap=None):
    """Enumerate all even edge sets via spanning-tree fundamental cycles."""
    n=len(g); E=edges(g); adj=[[] for _ in g]
    for i,(u,v) in enumerate(E):adj[u].append((v,i));adj[v].append((u,i))
    tree=set();paths={0:0};stack=[0]
    while stack:
        u=stack.pop()
        for v,i in adj[u]:
            if v not in paths:
                paths[v]=paths[u]^(1<<i);tree.add(i);stack.append(v)
    assert len(paths)==n
    basis=[paths[u]^paths[v]^(1<<i) for i,(u,v) in enumerate(E) if i not in tree]
    old=0;count=0
    for k in range(1,1<<len(basis)):
        old ^= basis[(k&-k).bit_length()-1]
        sub=[0]*n;bad=False;used=0
        for i in bits(old):
            u,v=E[i];sub[u]|=1<<v;sub[v]|=1<<u;used|=(1<<u)|(1<<v)
            if sub[u].bit_count()>2 or sub[v].bit_count()>2:
                bad=True;break
        if bad:continue
        seen=used&-used;todo=seen
        while todo:
            b=todo&-todo;todo-=b;new=sub[b.bit_length()-1]&~seen
            seen|=new;todo|=new
        if seen==used:
            count+=1
            if cap is not None and count>cap:return cap+1
    return count

def connected(g,removed=0):
    n=len(g);rem=((1<<n)-1)&~removed;seen=rem&-rem;todo=seen
    while todo:
        b=todo&-todo;todo-=b;new=g[b.bit_length()-1]&rem&~seen
        seen|=new;todo|=new
    return seen==rem

def is_k_connected(g,k):
    return len(g)>k and all(connected(g,sum(1<<v for v in S)) for S in combinations(range(len(g)),k-1))

def bg(g):
    E=edges(g);n=len(g)
    for u,v in combinations(range(n),2):
        if not g[u]>>v&1:yield graph(n,E+[(u,v)])
    for u,v in E:
        base=[e for e in E if e!=(u,v)]+[(u,n),(v,n)]
        for w in range(n):
            if w not in (u,v):yield graph(n+1,base+[(w,n)])
    for (u,v),(s,t) in combinations(E,2):
        yield graph(n+2,[e for e in E if e not in ((u,v),(s,t))]+[(u,n),(v,n),(s,n+1),(t,n+1),(n,n+1)])

def check_small_3conn():
    level={canon(graph(4,list(combinations(range(4),2))))};cnts=Counter();levels=[];orders=Counter()
    while level:
        nxt=set();levels.append(len(level))
        for g in level:
            c=cycle_space_count(g);assert c<=34 and is_k_connected(g,3)
            cnts[c]+=1;orders[len(g)]+=1
            for h in bg(g):
                if cycle_space_count(h,34)<=34:nxt.add(canon(h))
        level=nxt
    assert levels==[1,3,11,1] and sum(cnts.values())==16 and max(orders)==8
    assert set(range(1,35))-set(cnts)==MISSING
    print('3conn iso levels',levels,'orders',sorted(orders.items()),'counts',sorted(cnts.items()),flush=True)

def cone_count(g,cap):
    """Enumerate paths from the lesser endpoint; use cycle space for cycles."""
    n=len(g);allmask=(1<<n)-1;total=0
    def dfs(s,v,free):
        nonlocal total
        if v>s:
            total+=1
            if total>cap:return
        for w in bits(g[v]&free):
            dfs(s,w,free^(1<<w))
            if total>cap:return
    for s in range(n):
        dfs(s,s,allmask^(1<<s))
        if total>cap:return cap+1
    return total+cycle_space_count(g,cap-total)

CAP=150000

def theta_covered():
    # Use sum of squares Q instead of triangular q, and a complete N range
    # N^2 <= 2C/m (from Q<=N^2). Distinct m, N, Q states by bitsets.
    maxN=isqrt(CAP);dp=[1]+[0]*maxN;cover=set()
    for m in range(1,13):
        lim=isqrt(2*CAP//max(2,m));cur=[0]*(lim+1)
        for k in range(1,lim+1):
            for N in range(k,lim+1):
                cur[N] |= dp[N-k]<<(k*k)
        if m>=2:
            for N in range(1,lim+1):
                q=cur[N]|dp[N]
                # m>=2, at most one empty arm. If m=2,N=0 excluded.
                base=m*(m+1)+2*(m-1)*N*N+3*m*N
                for i,byte in enumerate(q.to_bytes((q.bit_length()+7)//8,'little')):
                    while byte:
                        low=byte&-byte;Q=8*i+low.bit_length()-1;byte-=low
                        twice=base-(m-2)*Q
                        assert twice%2==0
                        C=twice//2
                        if 1<=C<=CAP:cover.add(C)
        dp=cur
    return cover

@lru_cache(None)
def bundle_states(m,nmax):
    out={}
    # Iterate all sorted sequences, first entry may be zero; others >=1.
    def go(t,n,q,lo,vec):
        if not t:
            out.setdefault((n,q),vec);return
        for k in range(lo,(nmax-n)//t+1):go(t-1,n+k,q+k*k,max(k,1),vec+(k,))
    go(m,0,0,0,())
    return out

def H_from_bundles(vec):
    n=3;E=[]
    for (u,v),ls in zip(((0,1),(1,2),(0,2)),vec):
        for k in ls:
            path=[u]+list(range(n,n+k))+[v];n+=k
            E.extend(tuple(sorted((a,b))) for a,b in zip(path,path[1:]))
    return graph(n,E)

def triangle_cover(want):
    # Independently derive candidates by endpoint-pair counting. At a bundle
    # i, M_i=m_i+m_j*m_k terminal paths. Pairs of internal vertices on the
    # same arm have M_i paths; different arms have 2(M_i-1).
    # Cross-bundle pair term is m_i*m_j+m_k*(m_i+m_j-1).
    # Confirm each accepted value by literal path enumeration + cycle space.
    cap=max(want);found={};want=set(want)
    for ms in combinations_with_replacement(range(1,6),3):
        M=tuple(ms[i]+prod(ms[j] for j in range(3) if j!=i) for i in range(3))
        baseline=sum(M)+sum(x*(x-1)//2 for x in ms)+prod(ms)
        states=[]
        for i in range(3):
            m,q=ms[i],M[i];lim=isqrt(2*cap//q)+1
            vals=[]
            for (N,Q),v in bundle_states(m,lim).items():
                # terminal/internal: two endpoints times M_i; third pole
                # through either incident bundle: m_i(m_j+m_k)
                lin=2*q+m*(sum(ms)-m)
                twice=2*(q-1)*N*N+(2*lin-q)*N-(q-2)*Q
                assert twice%2==0
                c=twice//2
                if c+baseline<=cap:vals.append((c,N,v))
            states.append(vals)
        B=lambda i,j:ms[i]*ms[j]+ms[3-i-j]*(ms[i]+ms[j]-1)
        for c1,n1,v1 in states[0]:
            for c2,n2,v2 in states[1]:
                a=baseline+c1+c2+B(0,1)*n1*n2
                if a>cap:continue
                for c3,n3,v3 in states[2]:
                    c=a+c3+B(0,2)*n1*n3+B(1,2)*n2*n3
                    if c in want:
                        h=H_from_bundles((v1,v2,v3));assert is_k_connected(h,2)
                        assert cone_count(h,c)==c,(c,ms,v1,v2,v3)
                        want.remove(c);found[c]=(v1,v2,v3)
                if not want:return found
    return found

def parse_cone_witnesses(output):
    found=set()
    for line in output.splitlines():
        if ' : ' not in line:continue
        c,rest=line.split(' : ');c=int(c);n,*ee=rest.split();n=int(n)
        h=graph(n,[tuple(map(int,e.split(','))) for e in ee]);assert is_k_connected(h,2)
        assert cone_count(h,c)==c
        found.add(c)
    return found

def decode6(s):
    n=ord(s[0])-63
    b=''.join(f'{ord(c)-63:06b}' for c in s[1:]);assert len(b)>=n*(n-1)//2
    return graph(n,[(u,v) for (u,v),bit in zip(((u,v) for v in range(1,n) for u in range(v)),b) if bit=='1'])
def author_witnesses():
    # Read only the explicit witness data, never execute the author checker.
    source=Path(__file__).with_name('spectrum.py').read_text()
    node=next(x for x in ast.parse(source).body if isinstance(x,ast.Assign)
              and any(isinstance(t,ast.Name) and t.id=='LOW' for t in x.targets))
    return b64decode(ast.literal_eval(node.value.func.value.args[0])).decode('ascii')

def check_low():
    found=set()
    for line in author_witnesses().splitlines():
        c,s=line.split();c=int(c);g=decode6(s);assert is_k_connected(g,3)
        assert cycle_space_count(g,c)==c,(c,s)
        found.add(c)
    assert len(found)==115
    return found

if __name__=='__main__':
    check_small_3conn()
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'cone99')
        subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('UniversalCone99.cpp')),'-o',exe],check=True)
        output=subprocess.check_output([exe],text=True)
    co=parse_cone_witnesses(output)
    print(next(x for x in output.splitlines() if x.startswith('orders:')))
    print(next(x for x in output.splitlines() if x.startswith('missing:')))
    assert 'iso total 5036' in output.splitlines() and len(co)==365
    assert max(set(range(1,451))-co)==174
    th=theta_covered();assert len(th)==149574;print('theta',len(th),flush=True)
    print('independent cone witnesses',len(co),flush=True)
    remaining=set(range(451,CAP+1))-th
    print('remaining above 450',len(remaining),'max',max(remaining),flush=True)
    tri=triangle_cover(remaining);print('triangle',len(tri),flush=True)
    assert set(tri)==remaining,sorted(remaining-set(tri))
    low=check_low();assert th|co|set(tri)|low==set(range(1,CAP+1))-MISSING
    print('PASS positive all through',CAP,'universal above 174',flush=True)
