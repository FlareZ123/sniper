"""Independent exact finite review of cycle spectrum, Dec 12 2026.
Uses spanning-tree GF(2) cycle-space enumeration for small graphs,
path-derived weighted-core polynomial for cone candidates, direct DFS
for each triangle witness, and independently generated square sums.
The graph6 witness data are from A62's spectrum.py blob 89976dcb...
Run with Python 3 (assertions enabled)."""
from itertools import combinations
from math import isqrt
from functools import lru_cache
from base64 import b64decode
from kernel import kernel_coeff, val
CAP=150000
MISSING={1,2,3,4,5,6,8,9,10,11,12,16,17,18,19,20,27,30,32,33,34}
# Read the literal witness string from the pinned original source as data;
# do not import or execute the original checker.
import ast
from pathlib import Path
_source=ast.parse(Path(__file__).with_name('spectrum.py').read_text())
_assign=next(s for s in _source.body if isinstance(s,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='LOW' for t in s.targets))
_call=_assign.value.func.value if isinstance(_assign.value,ast.Call) and isinstance(_assign.value.func,ast.Attribute) else _assign.value
LOW=b64decode(ast.literal_eval(_call.args[0])).decode()

def adj(n,edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        assert 0<=u<v<n and v not in g[u]
        g[u].add(v);g[v].add(u)
    return g

def conn(g,k):
    if len(g)<=k:return False
    for s in range(k):
        for deleted in combinations(range(len(g)),s):
            target=set(range(len(g)))-set(deleted)
            seen={next(iter(target))};front=list(seen)
            while front:
                for w in (g[front.pop()] & target)-seen:
                    seen.add(w);front.append(w)
            if seen!=target:return False
    return True

def space_count(n,edges,limit=None):
    # Each non-tree edge defines one fundamental cycle. A nonzero sum
    # is a simple cycle iff its nonempty edge support is connected and
    # every incident vertex has degree two.
    edges=tuple(edges);m=len(edges);incident=[0]*n
    treeadj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        incident[u]|=1<<i;incident[v]|=1<<i
        treeadj[u].append((v,i));treeadj[v].append((u,i))
    rootpath={0:0};stack=[0];used=set()
    while stack:
        u=stack.pop()
        for v,i in treeadj[u]:
            if v not in rootpath:
                rootpath[v]=rootpath[u]^(1<<i);used.add(i);stack.append(v)
    assert len(rootpath)==n
    span=[0]
    for i,(u,v) in enumerate(edges):
        if i not in used:
            b=rootpath[u]^rootpath[v]^(1<<i)
            span += [s^b for s in span]
    count=0
    for s in span[1:]:
        inc=[(v,s & a) for v,a in enumerate(incident) if s&a]
        if any(a.bit_count()!=2 for v,a in inc):continue
        reached={inc[0][0]};front=list(reached)
        while front:
            for v,i in treeadj[front.pop()]:
                if (s>>i)&1 and v not in reached:
                    reached.add(v);front.append(v)
        if len(reached)==len(inc):
            count+=1
            if limit is not None and count>limit:return count
    return count

def key(n,es):return (n,tuple(sorted(tuple(sorted(e)) for e in es)))

def children(n,es):
    E=set(es)
    for u,v in combinations(range(n),2):
        if (u,v) not in E:yield key(n,E|{(u,v)})
    for u,v in es:
        for w in range(n):
            if w not in (u,v):yield key(n+1,(E-{(u,v)})|{(u,n),(v,n),(w,n)})
    for e,f in combinations(es,2):
        u,v=e;a,b=f
        yield key(n+2,(E-{e,f})|{(u,n),(v,n),(a,n+1),(b,n+1),(n,n+1)})

def exclusions():
    # Basic BG theorem + monotonicity. Check all children of every
    # retained state; deduplicate exact labels. No unproved rank cutoff.
    L={key(4,combinations(range(4),2))};counts=set();sizes=[]
    while L:
        sizes.append(len(L));N=set();examined=set()
        for n,E in L:
            c=space_count(n,E);assert c<=34 and conn(adj(n,E),3)
            counts.add(c)
            for h in children(n,E):
                if h in examined:continue
                examined.add(h)
                if space_count(*h,limit=34)<=34:
                    assert conn(adj(*h),3)
                    N.add(h)
        L=N
        print('BG level',sizes[-1],'children',len(examined), 'next',len(L),flush=True)
    assert sizes==[1,27,1704,240]
    assert set(range(1,35))-counts==MISSING
    print('GF2 exact exclusion',sorted(counts),flush=True)

def theta_cover():
    # Independently generate all multisets of positive interior lengths:
    # loop over possible smallest part, update by unbounded knapsack.
    # q encoded by a bitset; n and m explicit state coordinates.
    M=12;N=isqrt(CAP)
    maxN=[N]+[isqrt(2*CAP//max(2,m)) for m in range(1,M+1)]
    P=[[0]*(maxN[m]+1) for m in range(M+1)];P[0][0]=1
    for a in range(1,N+1):
        shift=a*(a-1)//2
        for m in range(1,M+1):
            for n in range(a,maxN[m]+1):
                P[m][n]|=P[m-1][n-a]<<shift
    covered=set()
    for m in range(2,M+1):
        co=kernel_coeff(2,[(0,1)]*m)
        C0,A,B,D=co; cross=D[0,1]
        assert len(set(A))==len(set(B))==len(set(D.values()))==1
        for n in range(m-1,maxN[m]+1):
            qset=P[m][n]|P[m-1][n]
            # total squared sum = 2q+n; cross n_i*n_j sum=(n*n-2q-n)//2
            base=C0+A[0]*n+cross*n*(n-1)//2
            if cross==B[0]:
                if qset and base<=CAP:covered.add(base)
                continue
            for i,b in enumerate(qset.to_bytes((qset.bit_length()+7)//8,'little')):
                while b:
                    bit=b&-b;b^=bit;q=8*i+bit.bit_length()-1
                    c=base+(B[0]-cross)*q
                    if 1<=c<=CAP:covered.add(c)
    print('theta',len(covered),flush=True)
    assert len(covered)==149574
    return covered

@lru_cache(None)
def arm_states(m,maxN):
    # Generate nondecreasing positive lengths or one zero by recursion.
    out={}
    def go(t,left,lo,ns,N,Q):
        if t==0:
            out.setdefault((N,Q),ns);return
        for a in range(lo,left//t+1):
            go(t-1,left-a,max(1,a),ns+(a,),N+a,Q+a*a)
    go(m,maxN,0,(),0,0)
    return out

def subdiv(n,es,ns):
    edges=[]
    for (u,v),a in zip(es,ns):
        for i in range(a):edges.append((min(u,n),max(u,n)));u=n;n+=1
        edges.append((min(u,v),max(u,v)))
    return n,edges

def direct_cycles(g):
    # Enumerate each undirected simple cycle exactly once by least
    # vertex and ordering of its two incident edges there.
    total=0
    for start in range(len(g)):
        def go(v,first,vis):
            nonlocal total
            if start in g[v] and len(vis)>=3 and first<v:total+=1
            for w in g[v]:
                if w>start and w not in vis:go(w,first,vis|{w})
        for v in g[start]:
            if v>start:go(v,v,{start,v})
    return total

def triangle_cover(want):
    want=set(want);found={};cap=max(want)
    for m1 in range(1,6):
      for m2 in range(m1,6):
       for m3 in range(m2,6):
        ms=(m1,m2,m3);es=[e for e,m in zip(((0,1),(1,2),(0,2)),ms) for _ in range(m)]
        C0,A,B,D=kernel_coeff(3,es);idx=[0,m1,m1+m2];cross={}
        S=[]
        for a,m in enumerate(ms):
            i=idx[a];baseA=A[i];baseB=B[i];intra=D[i,i+1] if m>1 else 0
            assert all(A[j]==baseA and B[j]==baseB for j in range(i,i+m))
            assert all(D[j,k]==intra for j,k in combinations(range(i,i+m),2))
            L=[]
            q=m+ms[(a+1)%3]*ms[(a+2)%3]
            for (N,Q),ns in arm_states(m,isqrt(2*cap//q)+1).items():
                c=baseA*N+baseB*(Q-N)//2+intra*(N*N-Q)//2
                if C0+c<=cap:L.append((c,N,ns))
            S.append(sorted(L))
        for a,b in combinations(range(3),2):
            cross[a,b]=D[idx[a],idx[b]]
            assert all(D[i,j]==cross[a,b] for i in range(idx[a],idx[a]+ms[a]) for j in range(idx[b],idx[b]+ms[b]))
        for c1,n1,v1 in S[0]:
         for c2,n2,v2 in S[1]:
          base=C0+c1+c2+cross[0,1]*n1*n2
          if base>cap:break
          for c3,n3,v3 in S[2]:
            c=base+c3+cross[0,2]*n1*n3+cross[1,2]*n2*n3
            if c>cap and base+c3>cap:break
            if c in want:
                lengths=v1+v2+v3
                assert val((C0,A,B,D),lengths)==c
                n,E=subdiv(3,es,lengths)
                G=adj(n+1,E+[(v,n) for v in range(n)])
                assert conn(G,3) and direct_cycles(G)==c,(c,ms,lengths)
                found[c]=(ms,lengths);want.remove(c)
    print('triangle',len(found),'remaining',len(want),flush=True)
    assert len(found)==290
    return set(found)

def low_cover():
    found=set()
    for line in LOW.splitlines():
        c,s=line.split();c=int(c);n=ord(s[0])-63
        bits=''.join(f'{ord(b)-63:06b}' for b in s[1:]);E=[(i,j) for bit,(i,j) in zip(bits,((i,j) for j in range(n) for i in range(j))) if bit=='1']
        assert conn(adj(n,E),3)
        assert space_count(n,E)==c,(c,n,E)
        found.add(c)
    assert len(found)==115
    return found

if __name__=='__main__':
    import sys
    if 'bg' in sys.argv:exclusions()
    else:
        T=theta_cover();W=set(range(1,CAP+1))-T-MISSING
        assert len(W)==405 and max(W)==4505
        R=triangle_cover(W);L=low_cover()
        assert T|R|L==set(range(1,CAP+1))-MISSING
        print('PASS all positive finite coverage',len(T|R|L),flush=True)
