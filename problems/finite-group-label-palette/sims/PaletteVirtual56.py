#!/usr/bin/env python3
"""Exact scalar checks and literal virtual-branch realizations for Agent 56.
No external packages.  The unbounded star theorem is proved in the manuscript.
The literal examples validate lifting; they are not a graph-size census.
"""
from itertools import product
from collections import defaultdict, deque
from random import Random


def maxres(q,r,b):
    u=q-r
    return u-(u-(7-4*b))%8


def row_options(counts,q,r,a):
    return [b for b in (0,1) if maxres(q,r,b)>=counts[2*a+b]]


def rich_rows_check():
    total=0
    for r in (1,2,3):
        for q in range(1,65):
            m0,m1=[maxres(q,r,b) for b in (0,1)]
            if not (min(m0,m1)>=0 and m0+m1+2>q):
                continue
            for a in range(q+1):
                for b in range(q-a+1):
                    for c in range(q-a-b+1):
                        t=(a,b,c,q-a-b-c)
                        p0=row_options(t,q,r,0);p1=row_options(t,q,r,1)
                        assert p0 and p1
                        assert not (len(p0)==len(p1)==1 and p0!=p1)
                        total+=1
    for q in range(1,1000):
        for r in (1,2,3):
            m0,m1=[maxres(q,r,b) for b in (0,1)]
            if (r==1 and q>=8) or (r==2 and q>=9 and q!=12) or (r==3 and q>=14):
                assert min(m0,m1)>=0 and m0+m1+2>q
    return total


def norm8(t):
    t%=8
    return min(t,8-t)


def options(q,g,counts,a,r,du):
    """g=None for no genuine edge; otherwise forbidden XOR bit."""
    ans=[]
    for b in (0,1):
        if g is not None and (a^b)==g:
            continue
        for m in range(counts[2*a+b],q+1):
            if m and q+(g is not None)-m<r:
                continue
            cost=norm8(-1+4*b-m)
            if cost<=3 and cost<=du-m:
                ans.append((b,m,cost))
    return ans


def star_dp(dv,neighbors):
    """For each alpha/residue/cost keep minimum number of forced branches."""
    for a in (0,1):
        states={(0,0):(0,[])}
        for q,g,counts,r,du in neighbors:
            opts=options(q,g,counts,a,r,du)
            new={}
            for (res,c),(M,ls) in states.items():
                for b,m,cc in opts:
                    if c+cc>3:
                        continue
                    k=((res+m)%8,c+cc)
                    if k not in new or new[k][0]>M+m:
                        new[k]=(M+m,ls+[(b,m,cc)])
            states=new
        for (res,c),(M,ls) in states.items():
            cost=norm8(1+4*a+res)
            if cost+c<=3 and cost<=dv-M:
                return a,ls
    return None


def star_brute(dv,neighbors):
    for a in (0,1):
        for choices in product(*(options(q,g,counts,a,r,du) for q,g,counts,r,du in neighbors)):
            M=sum(x[1] for x in choices)
            cost=norm8(1+4*a+M)
            if sum(x[2] for x in choices)+cost<=3 and cost<=dv-M:
                return True
    return False


def dp_check():
    rng=Random(5602)
    cases=0
    for _ in range(4000):
        h=rng.randrange(1,5)
        ns=[];dv=0
        for j in range(h):
            g=rng.choice([None,0,1])
            q=rng.randrange(1 if g is None else 0,7)
            counts=[0]*4
            for _ in range(q):counts[rng.randrange(4)]+=1
            r=rng.choice([1,2]);du=q+(g is not None)+rng.randrange(5)
            if du%2==0:du+=1
            dv+=q+(g is not None)
            ns.append((q,g,counts,r,du))
        dv+=rng.randrange(5)
        if dv%2==0:dv+=1
        assert (star_dp(dv,ns) is not None)==star_brute(dv,ns)
        cases+=1
    return cases


class Graph:
    def __init__(self,n):
        self.n=n;self.edges=[];self.adj=[[] for _ in range(n)]
    def vertex(self):
        v=self.n;self.n+=1;self.adj.append([]);return v
    def edge(self,u,v):
        i=len(self.edges);self.edges.append((u,v));self.adj[u].append((v,i));self.adj[v].append((u,i));return i
    def degree(self,v):return len(self.adj[v])


def euler_orient(n,edges,removed):
    """Orient remaining even-degree multigraph by Euler circuit traversal."""
    adj=[[] for _ in range(n)];spins=[None]*len(edges)
    for i,(u,v,_) in enumerate(edges):
        if i not in removed:
            adj[u].append((v,i));adj[v].append((u,i))
    assert all(len(row)%2==0 for row in adj)
    used=set()
    for root in range(n):
        stack=[root]
        while stack:
            u=stack[-1]
            while adj[u] and adj[u][-1][1] in used:adj[u].pop()
            if not adj[u]:stack.pop();continue
            v,i=adj[u].pop();used.add(i)
            spins[i]=1 if edges[i][0]==u else -1
            stack.append(v)
    assert len(used)==len(edges)-len(removed)
    return spins


def pure_rich_k6(q,rng):
    n=6;edges=[]
    for u in range(n):
        for v in range(u+1,n):
            fs=[(0,0),(0,1),(1,0),(1,1)]+[(rng.randrange(2),rng.randrange(2)) for _ in range(q-4)]
            rng.shuffle(fs)
            edges.extend((u,v,f) for f in fs)
    d=5*q;neighbors=[]
    for u in range(1,n):
        counts=[0]*4
        for x,y,f in edges:
            if x==0 and y==u:counts[2*f[0]+f[1]]+=1
        neighbors.append((q,None,counts,1,d))
    # The rich-row proof gives all-zero residual spins, not just a small cost.
    found=None
    for a in (0,1):
        rows=[row_options(c,q,1,a) for q,_,c,_,_ in neighbors]
        for bs in product(*rows):
            ms=[maxres(q,1,b) for b in bs]
            if (1+4*a+sum(ms))%8==0:
                found=a,bs,ms;break
        if found:break
    assert found
    a,bs,ms=found;forced=set()
    for u,(b,m) in enumerate(zip(bs,ms),1):
        ids=[i for i,(x,y,_) in enumerate(edges) if x==0 and y==u]
        must=[i for i in ids if edges[i][2]==(a,b)]
        extra=[i for i in ids if i not in must]
        assert len(must)<=m<=q-1
        forced.update(must+extra[:m-len(must)])
    spins=euler_orient(n,edges,forced)
    for i in forced:spins[i]=-1
    return n,edges,spins


def pure_k6_cut(rng):
    n=6;edges=[(u,v,(rng.randrange(2),rng.randrange(2))) for u in range(n) for v in range(u+1,n)]
    cut={i for i,(u,v,_) in enumerate(edges) if u<3<=v}
    spins=euler_orient(n,edges,cut)
    for i in cut:spins[i]=-1
    return n,edges,spins


def parity_completion(G,vertices,edgeids,demands,bits):
    """All edgeids are internal to this connected branch, no fixed edge."""
    root=vertices[0];allowed=set(edgeids);seen={root};tree=[];order=[root]
    for u in order:
        for v,i in G.adj[u]:
            if i in allowed and v not in seen:
                seen.add(v);tree.append((v,u,i));order.append(v)
    assert len(seen)==len(vertices)
    for i in edgeids:bits[i]=0
    p=dict(demands)
    for v,u,i in reversed(tree):
        bits[i]=p[v];p[u]^=p[v]
    assert p[root]==0


def realize_and_label(n,edges,spins):
    """Realize any all-negative virtual input, then lift its certified spins."""
    G=Graph(n);root_d=[0]*n
    for u,v,_ in edges:root_d[u]+=1;root_d[v]+=1
    assert all(d%2 for d in root_d)
    B=[(d//2)%2 for d in root_d]
    root_s=[0]*n
    for (u,v,_),s in zip(edges,spins):root_s[u]+=s;root_s[v]-=s
    f=[((s+1)//2)%2 for s in root_s]
    al=[((s-(2*c-1))//4)%2 for s,c in zip(root_s,f)]
    assert sum(f)%2==1
    branches=[];elementary_colors=[0]*n
    for (u,v,F),s in zip(edges,spins):
        x,y,w,z=[G.vertex() for _ in range(4)]
        elementary_colors += [1,1,0,1]
        bx=B[u]^F[0];by=B[v]^F[1]
        kx=1 if bx else 3;ky=1 if by else 3
        kw=0 if ((kx+ky+2)//2)%2 else 2
        eu=G.edge(u,x);ev=G.edge(v,y);start=len(G.edges)
        xw=G.edge(x,w);yw=G.edge(y,w);wz=G.edge(w,z)
        vertices=[x,y,w,z];outside=[];cycles={}
        def pair(a,b):
            A,Bb=G.vertex(),G.vertex();vertices.extend([A,Bb]);outside.append((A,Bb));elementary_colors.extend([0,1])
            ea=G.edge(a,A);mid=G.edge(A,Bb);eb=G.edge(Bb,b)
            return ea,mid,eb
        xa,ab,bz=pair(x,z);ya,cd,dz=pair(y,z)
        cycles[x]=[xw,wz,bz,ab,xa];cycles[y]=[yw,wz,dz,cd,ya]
        for a,k in [(x,kx-1),(y,ky-1),(w,kw)]:
            for _ in range(k//2):pair(a,a)
        end=len(G.edges)
        assert len(outside)%2==1
        assert (G.degree(x)//2)%2==bx and (G.degree(y)//2)%2==by
        branches.append((u,v,x,y,w,z,eu,ev,vertices,outside,list(range(start,end)),cycles,s,F))
    assert len(set(tuple(sorted(e)) for e in G.edges))==len(G.edges)
    assert sum(elementary_colors)%2==0
    assert sum(G.degree(v)//2 for v in range(G.n))%2==1
    assert all((G.degree(u)%2!=G.degree(v)%2) or (elementary_colors[u]!=elementary_colors[v]) for u,v in G.edges)
    bits=[None]*len(G.edges)
    # Root weights are fixed by the certified orientation.
    rootW=[(2*d+s)%8 for d,s in zip(root_d,root_s)]
    for u,v,x,y,w,z,eu,ev,vertices,outside,internals,cycles,s,F in branches:
        bits[eu]=(s+1)//2;bits[ev]=1-bits[eu]
        defect=None
        if f[u]==f[v]:c=1-f[u]
        else:
            # Anti-aligned branches can expose either end. Otherwise an allowed
            # high pair has at least one endpoint differing from its rigid high.
            anti=(bits[eu]!=f[u])
            assert anti==(bits[ev]!=f[v])
            if anti or al[u]!=F[0]:c=f[u];defect=(u,x)
            else:
                assert al[v]!=F[1]
                c=f[v];defect=(v,y)
        colors={x:c,y:c,w:1-c,z:c}
        for a,b in outside:colors[a]=0;colors[b]=1
        demands={t:((G.degree(t)//2)%2)^colors[t] for t in vertices}
        demands[x]^=bits[eu];demands[y]^=bits[ev]
        parity_completion(G,vertices,internals,demands,bits)
        if defect:
            r,t=defect
            def weight(v):return (G.degree(v)+2*sum(bits[i] for _,i in G.adj[v]))%8
            if weight(t)==rootW[r]:
                assert (bits[eu] if t==x else bits[ev])!=f[r]
                cyc=cycles[t]
                assert bits[cyc[0]]==bits[cyc[-1]]
                for i in cyc:bits[i]^=1
                assert weight(t)!=rootW[r]
    assert None not in bits
    weights=[(G.degree(v)+2*sum(bits[i] for _,i in G.adj[v]))%8 for v in range(G.n)]
    assert all(weights[u]!=weights[v] for u,v in G.edges)
    return G.n,len(G.edges)



def components(n,edges,omit):
    adj=[[] for _ in range(n)]
    for i,(u,v,F) in enumerate(edges):
        if u not in omit and v not in omit:adj[u].append(v);adj[v].append(u)
    seen=set(omit);out=[]
    for u in range(n):
        if u in seen:continue
        seen.add(u);C=[u]
        for v in C:
            for w in adj[v]:
                if w not in seen:seen.add(w);C.append(w)
        out.append(set(C))
    return out


def spin_data(n,edges,spins):
    s=[0]*n
    for (u,v,F),x in zip(edges,spins):s[u]+=x;s[v]-=x
    f=[((x+1)//2)%2 for x in s]
    al=[((x-(2*c-1))//4)%2 for x,c in zip(s,f)]
    return s,f,al


def one_aligned(n,edges):
    """Construct the unrestricted PURE all-virtual theorem's orientation."""
    deg=[0]*n;adj=[defaultdict(list) for _ in range(n)]
    for i,(u,v,F) in enumerate(edges):
        deg[u]+=1;deg[v]+=1;adj[u][v].append(i);adj[v][u].append(i)
    assert n%4==2 and all(d%2 for d in deg)
    noncut=[v for v in range(n) if len(components(n,edges,{v}))==1]
    v=next((v for v in noncut if deg[v]%4==3),None);u=None
    mode='all anti' if v is not None else None
    if v is None and n==2:
        v,u=0,1;q=deg[v];assert q%4==1 and q>=5
        a=((1-q)//4)%2
        e=next((i for i,(_,_,F) in enumerate(edges) if F!=(a,a)),None)
        red={e} if e is not None else set(range(3))
        spins=[1 if i in red else -1 for i in range(len(edges))]
        return spins,'two-root 1' if e is not None else 'two-root 3',False
    if v is None:
        v=next((v for v in noncut if len(adj[v])==1),None)
        if v is not None:u=next(iter(adj[v]));mode='leaf'
        else:
            for vv in noncut:
                for uu,ids in adj[vv].items():
                    if uu in noncut and deg[uu]-len(ids)>=2 and len(components(n,edges,{vv,uu}))==1:
                        v,u=vv,uu;break
                if v is not None:break
            assert v is not None
            mode='pair 2' if deg[u]-len(adj[v][u])==2 else 'pair large'
    chosen=None if u is None else adj[v][u][0]
    spins=[None]*len(edges);red=[0]*n
    def setspin(i,w,s):
        x,y,F=edges[i];assert w in (x,y)
        spins[i]=s if w==x else -s
    def inc(i,w):return spins[i] if edges[i][0]==w else -spins[i]
    for w,ids in adj[v].items():
        for i in ids:
            x=1 if i==chosen else -1;setspin(i,v,x);red[v]+=(x+1)//2;red[w]+=(1-x)//2
    desired=[((d-1)//2+(w==v))%2 for w,d in enumerate(deg)]
    # Start with arbitrary orientation on remaining edges. A tree reversal
    # sets each leaf's red parity, and global parity fixes the tree root.
    for i,(x,y,F) in enumerate(edges):
        if spins[i] is None:spins[i]=1;red[x]+=1
    root=next(w for w in range(n) if w!=v);seen={v,root};tree=[];order=[root]
    for x in order:
        for y,ids in adj[x].items():
            if y not in seen:seen.add(y);order.append(y);tree.append((y,x,ids[0]))
    assert len(seen)==n
    for y,x,i in reversed(tree):
        if red[y]%2!=desired[y]:
            old=inc(i,y);spins[i]*=-1;red[y]-=old;red[x]+=old
    assert all(red[w]%2==desired[w] for w in range(n))
    _,f,al=spin_data(n,edges,spins);toggled=False
    if chosen is not None:
        x,y,F=edges[chosen]
        if (al[x],al[y])==F:
            for C in components(n,edges,{v,u}):
                ids=[i for w in C for i in adj[u].get(w,[])]
                plus=[i for i in ids if inc(i,u)==1];minus=[i for i in ids if inc(i,u)==-1]
                same=plus if len(plus)>=2 else minus
                if len(same)<2:continue
                i,j=same[:2]
                x=edges[i][1] if edges[i][0]==u else edges[i][0]
                y=edges[j][1] if edges[j][0]==u else edges[j][0]
                queue=[x];pred={x:None}
                for a in queue:
                    if a==y:break
                    for b,es in adj[a].items():
                        if b in C and b not in pred:pred[b]=(a,es[0]);queue.append(b)
                assert y in pred
                while y!=x:y,k=pred[y];spins[k]*=-1
                spins[i]*=-1;spins[j]*=-1;toggled=True;break
            assert toggled
    _,f,al=spin_data(n,edges,spins)
    assert f==[int(w==v) for w in range(n)]
    for (x,y,F),s in zip(edges,spins):
        assert f[x]==f[y] or s!=2*f[x]-1 or (al[x],al[y])!=F
    return spins,mode,toggled


def pure_families(rng):
    def add(E,u,v,q):
        for _ in range(q):E.append((u,v,(rng.randrange(2),rng.randrange(2))))
    # Each construction has root-edge connectivity >=3. Degrees odd.
    for q in (3,5,9,13):
        E=[];add(E,0,1,q)
        if q%4==1:
            a=((1-q)//4)%2;E=[(u,v,(a,a)) for u,v,F in E]
        yield 2,E
    for n in (6,10,14):
        for q in (3,5):
            E=[]
            for u in range(1,n):add(E,0,u,q)
            yield n,E
        for _ in range(5):
            E=[]
            for u in range(n):add(E,u,(u+1)%n,2)
            vs=list(range(n));rng.shuffle(vs)
            for u,v in zip(vs[::2],vs[1::2]):add(E,u,v,1)
            yield n,E
        E=[]
        for u in range(n):add(E,u,(u+1)%n,3 if u%2==0 else 2)
        yield n,E
    # Five K6 blocks with one shared articulation, all degrees 1 mod4.
    E=[]
    for j in range(5):
        block=[0]+list(range(1+5*j,6+5*j))
        for k,u in enumerate(block):
            for v in block[k+1:]:add(E,u,v,1)
    yield 26,E
    # K3,3: all degrees 3 mod4.
    E=[]
    for u in range(3):
        for v in range(3,6):add(E,u,v,1)
    yield 6,E


def one_aligned_check():
    rng=Random(5631);stats=defaultdict(int);V=E=0;toggles=0
    for _ in range(10):
        for n,es in pure_families(rng):
            s,mode,toggle=one_aligned(n,es);stats[mode]+=1;toggles+=toggle
            v,e=realize_and_label(n,es,s);V+=v;E+=e
    return dict(stats),toggles,V,E


if __name__=='__main__':
    print('rich forbidden-count distributions:',rich_rows_check())
    print('DP versus brute profiles:',dp_check())
    rng=Random(5603);vertices=edges=0
    for _ in range(30):
        for maker in (lambda r:pure_rich_k6(r.choice([9,11,13]),r),pure_k6_cut):
            V,E=realize_and_label(*maker(rng));vertices+=V;edges+=E
    print('PASS 60 literal simple-graph realizations;',vertices,'vertices and',edges,'edge comparisons')
    print('one-aligned theorem literal lifts:',one_aligned_check())
