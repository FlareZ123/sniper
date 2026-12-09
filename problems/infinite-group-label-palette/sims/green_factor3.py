"""Fixed-blue parity-factor construction. Requires networkx 3.x.
Companion to odd_l2_agent3.py. All choices checked on actual expanded graph.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd
from random import Random
import networkx as nx
from odd_l2_agent3 import R,B,G,edge,reroot,neutral,construct,parity_heads


def parity_factor(vertices, edges, bounds):
    """Select indexed edges. bounds[v]=(lo,hi,parity or None).
    parity is the required parity 0/1; lo and hi must have that parity.
    Uses reduction to ordinary perfect matching. Parallel edges permitted.
    """
    incidence=defaultdict(list); H=nx.Graph(); slots={}; dummies={}; glob=[]
    for i,(u,v) in enumerate(edges):
        assert u!=v
        x=('i',i,0);y=('i',i,1)
        H.add_edge(x,y); incidence[u].append(x);incidence[v].append(y)
    lower_sum=0
    for v in vertices:
        l,h,p=bounds[v]
        if p is not None:
            l+=((p-l)%2);h-=((h-p)%2)
        if h>len(incidence[v]):
            h=len(incidence[v]);h-=0 if p is None else (h-p)%2
        if not 0<=l<=h:return None
        lower_sum+=l
        s=[('s',v,j) for j in range(h)];d=[('d',v,j) for j in range(h-l)]
        slots[v]=s;dummies[v]=d;H.add_nodes_from(s+d)
        H.add_edges_from((x,y) for x in incidence[v]+d for y in s)
        if p is None:glob+=d
        else:H.add_edges_from((x,y) for i,x in enumerate(d) for y in d[i+1:])
    if lower_sum%2:glob.append(('global',))
    H.add_nodes_from(glob);H.add_edges_from((x,y) for i,x in enumerate(glob) for y in glob[i+1:])
    M=nx.max_weight_matching(H,maxcardinality=True)
    if 2*len(M)!=len(H):return None
    mat={x:y for a,b in M for x,y in ((a,b),(b,a))}
    chosen=[i for i in range(len(edges)) if mat['i',i,0]!=('i',i,1)]
    deg=Counter(v for i in chosen for v in edges[i])
    for v,(l,h,p) in bounds.items():
        assert l<=deg[v]<=h and (p is None or deg[v]%2==p)
    return chosen


def fixed_blue(root,children,mult,direct,C,root_direct=None):
    """Return pieces (hub endpoints, length, blue-mask), general 2-parent support.
    Parents need not adjacent. Non-support pairs are allowed.
    """
    root=tuple(root);C=set(C);direct={edge(*e) for e in direct}
    seen=set(root);assert len(seen)==3 and len(seen&C)==1
    assert all((u in C)!=(v in C) for u,v in direct)
    u,=seen&C
    if root_direct is None:root_direct=next(e for e in sorted(direct) if set(e)<=seen)
    assert root_direct in direct and u in root_direct and set(root_direct)<=seen
    v,=set(root_direct)-{u};w,=seen-{u,v}
    base={}
    def put(a,b,mask):
        e=edge(a,b);assert e not in base and mult.get(e,0)>0
        base[e]=mask if a<b else mask[::-1]
    put(u,v,(True,False));put(v,w,(False,False));put(w,u,(True,False))
    for x,a,b in children:
        assert x not in seen and a!=b and a in seen and b in seen
        seen.add(x);put(a,x,(False,True));put(b,x,(False,x in C))
    assert seen==set(range(len(seen))) and C<=seen
    assert all(a in seen and b in seen and a<b and m>=1 for (a,b),m in mult.items())
    p=[(a,b,1,(e==root_direct,)) for e in sorted(direct) for a,b in [e]]
    for (a,b),m in sorted(mult.items()):
        for i in range(m):p.append((a,b,2,base.get((a,b),(False,False)) if i==0 else (False,False)))
    return p


def prepare(n,pieces,C,decor=(),wide=False):
    C=set(C);degree=Counter();blue=Counter();words=[];edges=[];payload=[];bounds={};free_count=0;token_count=0
    for a,b,L,mask in pieces:
        assert a!=b and L in (1,2)
        degree[a]+=1;degree[b]+=1
        blue[a]+=mask[0];blue[b]+=mask[-1]
        words.append([B if x else R for x in mask])
        if L==1:assert (a in C)!=(b in C)
    for a,b,L in decor:
        degree[a]+=1
        if b is not None:degree[b]+=1
        assert L>=1 if b is None else L>=4
        words.append(list(neutral(L,b is None)))
    for a,b,L in decor:
        if b is None and L==1 and a in C and degree[a]%2:return None
    for v in range(n):assert blue[v]==(2 if v in C else 1)
    def add_edge(a,b,indices):edges.append((a,b));payload.append(indices)
    def free(v,i,j):
        nonlocal free_count
        p=('free',free_count);free_count+=1;bounds[p]=(0,1,None);add_edge(v,p,((i,j),))
    def xor(a,b,i):
        nonlocal token_count
        p=('xor',token_count);token_count+=1;bounds[p]=(1,1,1)
        add_edge(a,p,((i,0),));add_edge(b,p,((i,1),))
    for i,(a,b,L,mask) in enumerate(pieces):
        if L==1:
            if not mask[0]:add_edge(a,b,((i,0),))
        elif all(mask):
            if a in C or b in C:return None # intentionally excluded
        elif any(mask):
            if a in C and b in C:
                if mask[0]:free(b,i,1)
                else:free(a,i,0)
        elif any(v in C and degree[v]%2==0 for v in (a,b)):
            xor(a,b,i)
        else:free(a,i,0);free(b,i,1)
    inc=Counter(v for e in edges for v in e)
    for v in range(n):
        if v in C:bounds[v]=(0,inc[v],0)
        else:
            h=1
            if wide:
                for g in range(3,inc[v]+1,2):
                    if gcd(degree[v]-2,g)!=1:break
                    h=g
            bounds[v]=(1,h,1)
    return words,edges,payload,bounds,degree


def expanded(n,pieces,words,decor,C):
    actual=[];cnt=defaultdict(lambda:[0,0,0]);fresh=n;seen=set()
    for (a,b,L),word in zip([p[:3] for p in pieces]+list(decor),words):
        assert len(word)==L;z=a
        for i,c in enumerate(word):
            if i==L-1 and b is not None:y=b
            else:y=fresh;fresh+=1
            e=edge(z,y);assert z!=y and e not in seen;seen.add(e);actual.append((z,y,c));cnt[z][c]+=1;cnt[y][c]+=1;z=y
    for x in range(n):
        assert cnt[x][B]==(2 if x in C else 1)
        if x in C:assert cnt[x][G]%2==0
        else:assert cnt[x][G]%2==1 and gcd(sum(cnt[x])-2,cnt[x][G])==1
    for a,b,_ in actual:assert gcd(*(x-y for x,y in zip(cnt[a],cnt[b])))==1
    return actual


def solve(n,pieces,C,decor=(),wide=False):
    data=prepare(n,pieces,C,decor,wide)
    if data is None:return None
    words,edges,payload,bounds,degree=data
    sol=parity_factor(bounds,edges,bounds)
    if sol is None:return None
    for i in sol:
        for j,k in payload[i]:
            assert words[j][k]==R;words[j][k]=G
    return expanded(n,pieces,words,decor,C)


def brute_factor(edges,bounds):
    for mask in product((False,True),repeat=len(edges)):
        deg=Counter(v for i,e in enumerate(edges) if mask[i] for v in e)
        if all(l<=deg[v]<=h and (p is None or deg[v]%2==p) for v,(l,h,p) in bounds.items()):return True
    return False


def random_factor_tests(rng,tests):
    for _ in range(tests):
        n=rng.randrange(1,8);v=list(range(n));es=[]
        for i in range(rng.randrange(0,12)):
            if n>1:es.append(tuple(rng.sample(v,2)))
        deg=Counter(x for e in es for x in e);b={}
        for x in v:
            l=rng.randrange(deg[x]+1);h=rng.randrange(l,deg[x]+1);p=rng.choice((None,0,1));b[x]=(l,h,p)
        assert (parity_factor(v,es,b) is not None)==brute_factor(es,b),(es,b)


def main():
    rng=Random(395421103);random_factor_tests(rng,1000)
    # Strict failure of prior extra-only architecture, repaired by free blue C-C port.
    root=(0,1,2);children=[(3,0,1)];C={0,3};D={(0,1),(0,2),(1,3)};m={(0,1):1,(0,2):1,(1,2):1,(0,3):2,(1,3):1}
    assert parity_heads(m,C) is None
    p=fixed_blue(root,children,m,D,C,(0,1));assert solve(4,p,C) is not None
    roots=accepted=wideaccepted=literal=0;firstfail=None
    for Dmask in range(1,7):
        es=[(0,1),(0,2),(1,2)];D=[e for i,e in enumerate(es) if Dmask>>i&1]
        for u in range(3):
            C={u}
            if not all((a in C)!=(b in C) for a,b in D):continue
            for ms in product(range(1,4),repeat=3):
                p=fixed_blue((0,1,2),[],dict(zip(es,ms)),D,C);roots+=1
                out=solve(3,p,C);w=solve(3,p,C,wide=True)
                accepted+=out is not None;wideaccepted+=w is not None
                if w:literal+=len(w)
                elif firstfail is None:firstfail=(C,D,ms)
    print('roots',roots,accepted,wideaccepted,'firstfail',firstfail,flush=True)
    graphs=accepted=wideaccepted=literal_old=old=0;fail=None
    for _ in range(250):
        n=rng.randrange(3,17);root=(0,1,2);children=[];es=[(0,1),(0,2),(1,2)]
        for v in range(3,n):
            a,b=rng.choice(es);children.append((v,a,b));es.extend((edge(v,a),edge(v,b)))
        C={x for x in range(n) if rng.random()<.5};D=[e for e in es if ((e[0] in C)!=(e[1] in C)) and rng.random()<.5]
        if not D:continue
        root,children=reroot(root,children,rng.choice(D))
        if len(set(root)&C)==2:C=set(range(n))-C
        mm={e:rng.randrange(1,5) for e in es};p=fixed_blue(root,children,mm,D,C)
        out=solve(n,p,C);w=solve(n,p,C,wide=True)
        graphs+=1;accepted+=out is not None;wideaccepted+=w is not None
        if w:literal+=len(w)
        elif fail is None:fail=(root,children,mm,D,C)
        h=parity_heads(mm,C)
        if h is not None:
            old+=1;assert w is not None;literal_old+=len(construct(root,children,mm,D,C,heads=h))
    print('graphs',graphs,accepted,wideaccepted,'old',old,'literal',literal,'old_literal',literal_old,'firstfail',fail)


if __name__=='__main__':main()
