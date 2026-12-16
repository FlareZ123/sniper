"""Polynomial exact region-pi coloring for rooted trees of depth <=2.
Python 3 + NetworkX. See radius-two-exact-agent15.md for the proof.
A witness is (direct_leaf_colors, [(center_color, grandchild_colors), ...]).
"""
from itertools import product, combinations
from collections import defaultdict
import random
import networkx as nx
from bases15 import partitions


def cap(q,j):
    return j*q-j*(j+1)//2


def prefix_ok(p,q,r,bonus):
    s=0
    for j,x in enumerate(sorted(p,reverse=True)[:r],1):
        s+=x
        if s>cap(q,j)+min(j,bonus):return False
    return True


def valid(p,b,q,w):
    if w is None:return False
    direct,blocks=w
    if len(direct)!=b or len(blocks)!=len(p):return False
    c=[0,*direct];N=[{0}]+[{0,i} for i in range(1,b+1)]
    N[0].update(range(1,b+1))
    for size,(a,L) in zip(p,blocks):
        if len(L)!=size:return False
        x=len(c);c.append(a);N.append({0,x});N[0].add(x)
        for z in L:
            y=len(c);c.append(z);N.append({x,y});N[x].add(y)
    if any(not (0<=a<=q) for a in c):return False
    seen={}
    for x,S in enumerate(N):
        if any(c[x]==c[y] for y in S if y!=x):return False
        sig=frozenset(c[y] for y in S)
        if sig in seen and seen[sig]!=S:return False
        seen[sig]=S
    return True


def flow_pairs(q,r,loads,eligible,bonus):
    """loads indexed 1..r; all q nonzero colors available as leaf endpoints."""
    G=nx.DiGraph();s=('s',);t=('t',);z=('z',)
    G.add_nodes_from((s,t,z));G.add_edge(z,t,capacity=bonus)
    for a,d in enumerate(loads,1):
        G.add_edge(s,('a',a),capacity=d)
        if a in eligible:G.add_edge(('a',a),z,capacity=1)
    for a,b in combinations(range(1,q+1),2):
        if a>r:continue
        e=('e',a,b);G.add_edge(e,t,capacity=1)
        G.add_edge(('a',a),e,capacity=1)
        if b<=r:G.add_edge(('a',b),e,capacity=1)
    v,f=nx.maximum_flow(G,s,t)
    if v!=sum(loads):return None
    zeros=set();colors={a:[] for a in range(1,r+1)}
    for a in colors:
        for node,w in f[('a',a)].items():
            if not w:continue
            if node==z:zeros.add(a)
            else:colors[a].append(node[2] if node[1]==a else node[1])
    return colors,zeros


def finish(p,b,q,r,jobs,forced,optional,colors):
    """jobs[a] is list of original job indices. forced maps bins to mandatory job.
    optional is set of bins with a zero resource. colors[a] are distinct nonzero pairs.
    """
    zero_jobs=set(forced.values())
    for a in optional:zero_jobs.add(next(i for i in jobs[a] if p[i]>=2))
    blocks=[None]*len(p)
    for a,idx in jobs.items():
        L=list(colors[a]);sizes={i:p[i]-int(i in zero_jobs) for i in idx}
        assert len(L)==sum(sizes.values())
        problem=[i for i in idx if sizes[i]==r-1]
        if r<q and problem:
            assert len(problem)==1
            x=problem[0]
            outside=next((v for v in L if v>r),None)
            if outside is None:
                L[0]=r+1;outside=r+1
            L.remove(outside)
            ls=[outside]+[L.pop() for _ in range(sizes[x]-1)]
            if x in zero_jobs:ls.append(0)
            blocks[x]=(a,ls)
        for i in idx:
            if blocks[i] is not None:continue
            ls=[L.pop() for _ in range(sizes[i])]
            if i in zero_jobs:ls.append(0)
            blocks[i]=(a,ls)
        assert not L
    unavailable=set(forced)|optional
    direct=[a for a in jobs if not jobs[a]]
    assert not unavailable.intersection(direct)
    direct += [a for a in jobs if a not in unavailable and a not in direct][:b-len(direct)]
    assert len(direct)==b
    w=direct,blocks
    assert valid(p,b,q,w),(p,b,q,r,w)
    return w


def lpt_case(p,b,q,r):
    """r=q or q-1 >=3. All r active colors must occur on root neighbors."""
    t=len(p);Z=r-b
    if Z<0 or t+b<r:return None
    large=sum(x>=2 for x in p);M=sum(p)
    if not prefix_ok(p,q,r,Z):return None
    if not prefix_ok([x-(x>=2) for x in p],q,r,0):return None
    if M>cap(q,r)+min(Z,large):return None
    mandatory={i for i,x in enumerate(p) if r==q and x==q-1}
    if r==q:
        if any(x>q-1 for x in p) or len(mandatory)>Z:return None
        if not prefix_ok([x-(i in mandatory) for i,x in enumerate(p)],q,r,Z-len(mandatory)):return None
    d=[0]*r;jobs={a:[] for a in range(1,r+1)}
    for i in sorted(range(t),key=lambda i:-p[i]):
        a=min(range(r),key=lambda a:d[a]);d[a]+=p[i];jobs[a+1].append(i)
    eligible={a for a,I in jobs.items() if any(p[i]>=2 for i in I)}
    forced={a:i for a,I in jobs.items() for i in I if i in mandatory}
    assert len(forced)==len(mandatory)
    assert all(p[i]==1 or i==forced[a] for a in forced for i in jobs[a])
    e=[x-(a in eligible) for a,x in enumerate(d,1)]
    f=[x-(a in forced) for a,x in enumerate(d,1)]
    assert prefix_ok(d,q,r,Z) and prefix_ok(e,q,r,0)
    assert prefix_ok(f,q,r,Z-len(forced))
    result=flow_pairs(q,r,f,eligible-set(forced),Z-len(forced))
    assert result is not None,(p,b,q,r,d,eligible,forced)
    colors,optional=result
    return finish(p,b,q,r,jobs,forced,optional,colors)


def distinct_case(p,b,q):
    """r=t+b<q-1, r>=3. Give every root child a distinct color."""
    t=len(p);r=t+b
    adj=[x-(x>=2) for x in p]
    if not prefix_ok(adj,q,t,0):return None
    jobs={a:([a-1] if a<=t else []) for a in range(1,r+1)}
    forced={i+1:i for i,x in enumerate(p) if x>=2}
    result=flow_pairs(q,r,adj+[0]*b,set(),0)
    assert result is not None
    colors,optional=result
    return finish(p,b,q,r,jobs,forced,optional,colors)


def small_degree(p,b,q):
    """At most two root children. Enumerate child colors and outside intersection count."""
    t=len(p)
    for children in product(range(1,min(2,q)+1),repeat=t+b):
        centers=children[:t];direct=list(children[t:]);A=set(children)
        # Palette symmetry: the occupied child colors may be taken as 1..r.
        r=len(A)
        if A!=set(range(1,r+1)):continue
        options=[]
        for a,x in zip(centers,p):
            o=[]
            for z in range(1+(x>=2)):
                for subset in [(),*[(c,) for c in A if c!=a]]:
                    k=x-z-len(subset)
                    if 0<=k<=q-r:o.append((z,list(subset),k))
            options.append(o)
        for opts in product(*options):
            if t==0:outside=[[]]
            elif t==1:outside=[[list(range(r+1,r+1+opts[0][2]))]]
            else:
                x,y=opts[0][2],opts[1][2]
                outside=[]
                for z in range(max(0,x+y-(q-r)),min(x,y)+1):
                    L=list(range(r+1,r+1+x));R=L[:z]+list(range(r+1+x,r+1+x+y-z))
                    outside.append([L,R])
            for out in outside:
                blocks=[(a,inside+L+([0] if z else [])) for a,(z,inside,_),L in zip(centers,opts,out)]
                w=direct,blocks
                if valid(p,b,q,w):return w
    return None


def brute(p,b,q,root_mode=None):
    """Independent exact search; root color 0, children first, first-use color symmetry.
    root_mode is 'full' or 'less' or None; restrict actual distinct nonzero child colors.
    """
    t=len(p);n=1+b+t+sum(p)
    adj=[set() for _ in range(n)]
    def edge(u,v):adj[u].add(v);adj[v].add(u)
    for i in range(1,1+b+t):edge(0,i)
    k=1+b+t
    for i,x in enumerate(p):
        for j in range(k,k+x):edge(1+b+i,j)
        k+=x
    N=[adj[i]|{i} for i in range(n)]
    finish_at=[[] for _ in range(n)]
    for i,S in enumerate(N):finish_at[max(S)].append(i)
    c=[-1]*n;c[0]=0;seen={}
    prev={};last={}
    for i in range(1,n):
        if len(adj[i])==1:
            key=next(iter(adj[i]));prev[i]=last.get(key);last[key]=i
    def go(i,used):
        if i==1+b+t:
            r=len(set(c[1:i]))
            if root_mode=='full' and r!=q:return None
            if root_mode=='less' and r>=q:return None
        if i==n:
            direct=c[1:1+b];blocks=[];k=1+b+t
            for j,x in enumerate(p):blocks.append((c[1+b+j],c[k:k+x]));k+=x
            return direct,blocks
        lower=0 if prev.get(i) is None else c[prev[i]]+1
        for a in range(lower,min(q+1,used+1)):
            if any(c[j]==a for j in adj[i]):continue
            c[i]=a;added=[];ok=True
            for j in finish_at[i]:
                s=frozenset(c[v] for v in N[j])
                if s in seen:
                    if seen[s]!=N[j]:ok=False;break
                else:seen[s]=N[j];added.append(s)
            if ok:
                w=go(i+1,max(used,a+1))
                if w is not None:return w
            for s in added:del seen[s]
            c[i]=-1
        return None
    if n==1:return ([],[])
    if n>2 and n>2**(q+1)-1:return None
    return go(1,1)


def solve(p,b,q,root_mode=None):
    assert all(x>0 for x in p) and b>=0 and q>=0
    n=1+b+len(p)+sum(p)
    if n==1:return ([],[])
    if q==0:return None
    if b>q:return None
    if q<=3:return brute(p,b,q,root_mode)
    if len(p)+b<=2:
        if root_mode=='full':return None
        return small_degree(p,b,q)
    if root_mode!='less':
        w=lpt_case(p,b,q,q)
        if w is not None:return w
    if root_mode!='full':
        r=min(q-1,len(p)+b)
        if b<=r:
            w=lpt_case(p,b,q,r) if r==q-1 else distinct_case(p,b,q)
            if w is not None:return w
    return None


def test():
    checked=0;roots=0
    for n in range(1,15):
        for b in range(n):
            # p has t jobs, total leaves n-1-b-t
            for t in range(n-b):
                m=n-1-b-t
                if t==0 and m!=0:continue
                if t>0 and m<t:continue
                for p in partitions(m,m):
                    if len(p)!=t:continue
                    for q in range(min(n,8)):
                        w=solve(p,b,q);v=brute(p,b,q)
                        assert (w is None)==(v is None),(p,b,q,w,v)
                        if w is not None:assert valid(p,b,q,w)
                        checked+=1
                        if q>=4 and len(p)+b>=3:
                            for mode in ('full','less'):
                                w1=solve(p,b,q,mode);v1=brute(p,b,q,mode)
                                assert (w1 is None)==(v1 is None),(p,b,q,mode,w1,v1)
                                if w1 is not None:assert valid(p,b,q,w1)
                                roots+=1
                        if w is not None:break
    print('exhaustive decisions',checked,'root-mode decisions',roots,flush=True)
    rng=random.Random(15);yes=0
    for i in range(1000):
        q=rng.randrange(4,26);b=rng.randrange(0,q+2)
        t=rng.randrange(0,3*q);p=[rng.randrange(1,q+2) for _ in range(t)]
        w=solve(p,b,q)
        if w is not None:
            assert valid(p,b,q,w);yes+=1
    print('large random cases 1000, witnesses',yes,flush=True)

if __name__=='__main__':test()
