#!/usr/bin/env python3
"""Independent diagnostic for the co-cluster-resource palette proof.
Pure Python; deterministic seed. No external dependencies.
"""
from collections import defaultdict, Counter
from itertools import combinations
import random

class Expr:
    def __init__(self):
        self.nodes=[]; self.parents=[]; self.leaf={}; self.edges=set(); self.parts={}; self.root=None
    def new(self, labs, children=(), op=None):
        j=len(self.nodes); self.nodes.append((tuple(frozenset(s) for s in labs),tuple(children),op)); self.parents.append(None)
        for c in children:
            assert self.parents[c] is None
            self.parents[c]=j
        self.root=j; return j
    def vertex(self, label, part=None):
        v=len(self.leaf); a=[set() for _ in range(3)]; a[label].add(v)
        n=self.new(a); self.leaf[v]=n
        if part is not None: self.parts[v]=part
        return n
    def union(self,a,b):
        return self.new([self.nodes[a][0][i] | self.nodes[b][0][i] for i in range(3)],(a,b))
    def join(self,a,i,j):
        labs=self.nodes[a][0]
        for x in labs[i]:
            for y in labs[j]: self.edges.add(tuple(sorted((x,y))))
        return self.new(labs,(a,),('join',i,j))
    def relabel(self,a,i,j):
        if i==j:return a
        labs=list(self.nodes[a][0]); labs[j]=labs[j]|labs[i]; labs[i]=frozenset()
        return self.new(labs,(a,),('relabel',i,j))
    def batch(self,a,label,n,part=None):
        for _ in range(n): a=self.union(a,self.vertex(label,part)) if a is not None else self.vertex(label,part)
        return a
    def chain(self,node):
        while node is not None:
            yield node; node=self.parents[node]
    def dfs(self,node=None):
        if node is None:node=self.root
        labs,children,_=self.nodes[node]
        if not children: return list(next(x for x in labs if x))
        return [v for c in children for v in self.dfs(c)]
    def depths(self):
        d={self.root:0}; stack=[self.root]
        while stack:
            n=stack.pop()
            for c in self.nodes[n][1]:d[c]=d[n]+1; stack.append(c)
        return d
    def neighbors(self,v):
        if not hasattr(self,'_adj'):
            self._adj=defaultdict(set)
            for a,b in self.edges:self._adj[a].add(b);self._adj[b].add(a)
        return self._adj[v]

def cyc(start,n,q):return [(start+i)%q for i in range(n)]
def tint(seq,start,q):return dict(zip(seq,cyc(start,len(seq),q)))
def classes(expr,copies):
    at=defaultdict(set)
    for c in copies:at[c[0]].add(c)
    out=[]
    for labs,_,_ in expr.nodes:
        out.append(tuple(frozenset(c for v in lab for c in at[v]) for lab in labs))
    return out

def class_of(labs,c):
    return next(A for A in labs if c in A)

def pure_joins(expr,cs):
    for n,(labs,_,op) in enumerate(expr.nodes):
        if op and op[0]=='join':
            i,j=op[1:]
            for a,b in ((i,j),(j,i)):
                if cs[n][a] and not cs[n][b] and labs[b]: yield n,cs[n][a],b

def path_color(paths,batches,expr,q):
    d=expr.depths(); done=[]; col={};
    order=sorted(batches,key=lambda B:d[paths[B[0]][0]] if paths[B[0]] else -1)
    for B in order:
        P=paths[B[0]]; assert all(paths[x]==P for x in B)
        used=Counter()
        if not P:
            for x in B:
                c=min(range(q),key=lambda c:(used[c],c));col[x]=c;used[c]+=1
            continue
        top=P[0]; up=set(expr.chain(top)); Pset=set(P)
        for x in B:
            reach=[-1]*q;last=[-1]*q
            for Q,c in done:
                common=Pset & Q
                if common:reach[c]=max(reach[c],max(d[y] for y in common))
                common=up & Q
                if common:last[c]=max(last[c],max(d[y] for y in common))
            c=min(range(q),key=lambda c:(reach[c],last[c] if reach[c]<0 else 0,used[c],c))
            col[x]=c;used[c]+=1;done.append((Pset,c))
    return col

def independent(expr,copies,palette):
    copies=sorted(copies); q=len(palette)
    if not copies:return {}
    assert 1<=q<=len(copies)
    if q==1:return {x:palette[0] for x in copies}
    cs=classes(expr,copies); d=expr.depths(); joins=list(pure_joins(expr,cs))
    big=lambda A:len(A)>=q
    fam=set(A for _,A,_ in joins if big(A)); minimal=[A for A in fam if not any(B<A for B in fam)]
    reserved={}
    for A in minimal:
        for c,i in zip(sorted(A),range(q)):
            assert c not in reserved;reserved[c]=i
    region=[any(big(A) for A in row) for row in cs]
    marks={n for n,A,_ in joins if region[n] and not big(A)}
    paths={};batches=defaultdict(list)
    for x in copies:
        if x in reserved:continue
        chain=list(expr.chain(expr.leaf[x[0]]));
        if region[expr.leaf[x[0]]]:
            paths[x]=();batches["bigleaf",x[0]].append(x);continue
        paths[x]=tuple(reversed([n for n in chain if n in marks and not big(class_of(cs[n],x))]))
        block=next(n for n in chain if expr.parents[n] is None or region[expr.parents[n]])
        assert not region[block]
        label=next(i for i,A in enumerate(cs[block]) if x in A)
        batches[block,label].append(x)
    col=reserved|path_color(paths,list(batches.values()),expr,q)
    # Use every color of the assigned palette; splitting a duplicated color cannot reduce diversity.
    cnt=Counter(col.values())
    for k in range(q):
        if cnt[k]:continue
        x=next(x for x,c in col.items() if cnt[c]>1)
        cnt[col[x]]-=1;col[x]=k;cnt[k]+=1
    col={x:palette[c] for x,c in col.items()}
    for v in expr.leaf:
        adj=expr.neighbors(v); seen=[x for x in copies if x[0] in adj];r=len({col[x] for x in seen})
        assert r==q or len(seen)<=5*r,("independent",v,len(seen),r,q)
    return col

def extreme(seq,part,q):
    if not seq:return {}
    cnt=Counter(); hit=None; n=0
    for n,x in enumerate(seq,1):
        cnt[part[x[0]]]+=1
        if cnt[part[x[0]]]==q:
            hit=part[x[0]];break
        if n==3*q:break
    if hit is not None:
        aa=[x for x in seq[:n] if part[x[0]]==hit]
        bb=[x for x in seq[:n] if part[x[0]]!=hit]
        if len(bb)<q: bb=[x for x in seq if part[x[0]]!=hit][:q]
        col=tint(aa,0,q)|tint(bb,0,q)
    elif n==3*q:
        group=set();s=0
        for p,m in cnt.items():
            group.add(p);s+=m
            if s>=q:break
        assert q<=s<=2*q and n-s>=q
        aa=[x for x in seq[:n] if part[x[0]] in group];bb=[x for x in seq[:n] if part[x[0]] not in group]
        col=tint(aa,0,q)|tint(bb,0,q)
    else:col=tint(seq,0,q)
    assert max(Counter(col.values()).values(),default=0)<=4
    # Independently check the reserve implication for all prefixes and all excluded parts.
    ps=set(part.values())|{-1}
    for p in ps:
        pal=set();outside=False
        for k,x in enumerate(seq,1):
            if part[x[0]]==p:continue
            if x in col:pal.add(col[x])
            else:outside=True
            assert len(pal)==q or not outside,("extreme",p,k,q)
    return col

def multipartite(expr,weights,q):
    part=expr.parts
    copies=[(v,i) for v in expr.dfs() if v in part for i in range(weights.get(v,0))]
    for u,v in combinations([v for v in part if weights.get(v,0)],2):
        assert (tuple(sorted((u,v))) in expr.edges)==(part[u]!=part[v])
    prefix=extreme(copies,part,q);suffix=extreme([x for x in reversed(copies) if x not in prefix],part,q)
    col=prefix|suffix;rem=[x for x in copies if x not in col]
    if not rem:return col,0,0,0,0
    cs=classes(expr,rem); allcls={A for row in cs for A in row if A}; final=[A for A in cs[expr.root] if A]
    root=final[0]
    for A in final[1:]:root=root|A;allcls.add(root)
    homogeneous=lambda A:len({part[x[0]] for x in A})==1
    mixed=lambda A:not homogeneous(A)
    atoms=[A for A in allcls if homogeneous(A) and not any(A<B and homogeneous(B) for B in allcls)]
    T=set(atoms)|{A for A in allcls if mixed(A)}
    children={A:[] for A in T}
    for A in T:
        if A==root:continue
        B=min((B for B in T if A<B),key=len);children[B].append(A)
    for A in T:
        if mixed(A):assert len(children[A])==2 and children[A][0]|children[A][1]==A,("tree",A,children[A])
        else:assert not children[A]
    joins=list(pure_joins(expr,cs));selected={}; nsel=0
    def side(A,B):
        nonlocal nsel
        assert mixed(A)
        opts=[C for n,C,_ in joins if A in cs[n] and (C<=B if homogeneous(B) else C==B)]
        if not opts:return frozenset()
        S=max(opts,key=len)
        assert all(C<=S for C in opts),("nest",A,B,opts)
        nsel+=1;selected[A,B]=S;return S
    inside={}
    def small(A,S,offset):
        assert len(A)<q and S<=A
        inside.update(tint(sorted(S)+sorted(A-S),offset,q))
    def atom(A,S,offset):
        assert homogeneous(A) and S<=A
        for C,b in ((S,offset),(A-S,offset+len(S))):
            if C:inside.update(independent(expr,C,cyc(b,min(q,len(C)),q)))
    def build(A,offset):
        if len(A)<q:small(A,frozenset(),offset);return
        if homogeneous(A):atom(A,frozenset(),offset);return
        L,R=children[A];bigmix=[B for B in (L,R) if mixed(B) and len(B)>=q]
        if len(bigmix)==2:
            build(L,offset);build(R,offset);return
        if len(bigmix)==1:
            B=bigmix[0];C=R if B==L else L;S=side(B,C)
            if len(C)<q:small(C,S,offset)
            else:assert homogeneous(C);atom(C,S,offset)
            build(B,offset+len(S));return
        if len(L)<q and len(R)<q:
            small(L,frozenset(),offset);small(R,frozenset(),offset+len(L));return
        build(L,offset);build(R,offset)
    build(root,0); assert set(inside)==set(rem)
    col.update(inside)
    for A in T:
        if mixed(A):assert len({col[x] for x in A})==min(q,len(A))
    for A in atoms:
        for v in expr.leaf:
            N=expr.neighbors(v);xs=[x for x in A if x[0] in N];r=len({col[x] for x in xs});assert r==q or len(xs)<=10*r
    # Check pure phase and post-mix contributions separately by actual edge creation.
    maxpure=maxpost=0
    for v in expr.leaf:
        N=expr.neighbors(v);xs=[x for x in copies if x[0] in N];r=len({col[x] for x in xs})
        if r==q:continue
        chain=list(expr.chain(expr.leaf[v]));firstmix=next((n for n in chain if any(v in lab and A for lab,A in zip(expr.nodes[n][0],cs[n]))),None)
        pure=set()
        for n in chain:
            if n==firstmix:break
            labs,_,op=expr.nodes[n]
            if op and op[0]=='join':
                i,j=op[1:]
                if v in labs[i]:pure|=cs[n][j]
                if v in labs[j]:pure|=cs[n][i]
        post={x for x in rem if x[0] in N}-pure
        assert len(pure)<=52*r,("pure",len(pure),r,q,v)
        assert len(post)<=20*r,("post",len(post),r,q,v)
        assert len([x for x in xs if x in prefix or x in suffix])<=8*r
        maxpure=max(maxpure,len(pure));maxpost=max(maxpost,len(post))
        assert len(xs)<=80*r
    return col,len(atoms),nsel,maxpure,maxpost

def random_expr(rng,n):
    e=Expr();pool=[e.vertex(rng.randrange(3)) for _ in range(n)]
    while len(pool)>1:
        a=pool.pop(rng.randrange(len(pool)));b=pool.pop(rng.randrange(len(pool)));a=e.union(a,b)
        for _ in range(rng.randrange(5)):
            i,j=rng.sample(range(3),2)
            a=e.join(a,i,j) if rng.random()<.65 else e.relabel(a,i,j)
        pool.append(a)
    e.root=pool[0]
    # Greedily grow random complete-multipartite resource subset.
    verts=list(e.leaf);rng.shuffle(verts);chosen=[];parts={}
    for v in verts:
        if rng.random()<.18:continue
        non={u for u in chosen if tuple(sorted((u,v))) not in e.edges}
        if not non:
            parts[v]=max(parts.values(),default=-1)+1;chosen.append(v)
        else:
            p=parts[next(iter(non))]
            if non=={u for u in chosen if parts[u]==p}:parts[v]=p;chosen.append(v)
    e.parts=parts;return e

def structured(rng,nparts,branch):
    e=Expr();nextpart=[0]
    def make(k):
        # Return label 0 = mixed resources and mixed targets, 2 = pure targets, 1 empty.
        if k>=4 and branch and rng.random()<.65:
            a=make(k//2);b=make(k-k//2)
            b=e.relabel(b,0,1)
            a=e.union(a,b);a=e.join(a,0,1);a=e.relabel(a,1,0)
        else:
            a=None
            for _ in range(k):
                p=nextpart[0];nextpart[0]+=1
                a=e.batch(a,2,rng.randint(0,3))
                m=rng.randint(1,5)
                for j in range(m):
                    a=e.batch(a,1,1,p)
                    if rng.random()<.65:a=e.join(a,1,2)
                    if rng.random()<.25:a=e.batch(a,2,1)
                a=e.join(a,0,1)
                if rng.random()<.35:a=e.relabel(a,2,1)
                a=e.relabel(a,1,0)
        # Some pure targets mix with resources; remaining pure targets can be joined later.
        if rng.random()<.4:a=e.relabel(a,2,0)
        a=e.batch(a,2,rng.randint(0,2));return a
    e.root=make(nparts);return e

def main():
    rng=random.Random(4620261203);stats=Counter(); maxima=[0,0]
    for kind in ('random','linear','branch'):
        for i in range(140 if kind=='random' else 100):
            e=random_expr(rng,rng.randint(8,28)) if kind=='random' else structured(rng,rng.randint(3,14),kind=='branch')
            for q in (2,3,5,8):
                weights={v:rng.randint(0,8) for v in e.parts}
                col,a,s,p,h=multipartite(e,weights,q)
                stats['cases']+=1;stats['atoms']+=a;stats['selected']+=s;maxima[0]=max(maxima[0],p);maxima[1]=max(maxima[1],h)
                for v in e.leaf:
                    N=e.neighbors(v);xs=[x for x in col if x[0] in N];r=len({col[x] for x in xs})
                    assert r==q or len(xs)<=80*r
                    stats['target_checks']+=1
                    if r<q:stats['missing_checks']+=1
            stats[kind]+=1
        print(kind,dict(stats),maxima,flush=True)
    print('PASS',dict(stats),'maxpure/post',maxima)
if __name__=='__main__':main()
