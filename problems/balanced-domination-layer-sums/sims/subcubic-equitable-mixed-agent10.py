#!/usr/bin/env python3
"""Exhaustive mixed-cell subcubic equitable search, n<=12; all-2 cells separate."""
from itertools import combinations, combinations_with_replacement, product, permutations
from functools import lru_cache
from collections import Counter, defaultdict
import sys
P=10007

def partitions(n,lo=2):
    yield ()
    for i in range(lo,n+1):
        for tail in partitions(n-i,i):yield (i,)+tail

def components(n,edges):
    parent=list(range(n))
    def root(i):
        while parent[i]!=i:i=parent[i]
        return i
    for a,b in edges:
        a,b=root(a),root(b)
        if a!=b:parent[a]=b
    return tuple(root(i) for i in range(n))

def kernel_vectors(A,bounds):
    """Every bounded integer kernel vector, exact because max residual < P."""
    m=len(bounds);a=[list(r) for r in A];n=len(a);k=0;piv=[]
    for j in range(m):
        p=next((i for i in range(k,n) if a[i][j]%P),None)
        if p is None:continue
        a[k],a[p]=a[p],a[k];iv=pow(a[k][j],-1,P)
        a[k]=[x*iv%P for x in a[k]]
        for i in range(k+1,n):
            v=a[i][j]%P
            if v:a[i]=[(x-v*y)%P for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
        if k==n:break
    free=[j for j in range(m) if j not in piv];z=[0]*m
    for vals in product(*(range(-bounds[j],bounds[j]+1) for j in free)):
        for j,v in zip(free,vals):z[j]=v
        for i,j in reversed(list(enumerate(piv))):
            v=-sum(a[i][l]*z[l] for l in range(j+1,m))%P
            if v>P//2:v-=P
            if abs(v)>bounds[j]:break
            z[j]=v
        else:
            assert all(sum(x*y for x,y in zip(row,z))==0 for row in A)
            yield tuple(z)

@lru_cache(None)
def regular(a,d,root=False):
    if d==0:return ((),)
    if d==a-1:return (tuple(combinations(range(a),2)),)
    if d==1:
        if a%2:return ()
        if root:return (tuple((i,i+1) for i in range(0,a,2)),)
        def rec(v):
            if not v:yield ();return
            for j in v[1:]:
                for E in rec(tuple(w for w in v[1:] if w!=j)):yield ((v[0],j),)+E
        return tuple(rec(tuple(range(a))))
    assert d==2
    if root:
        def parts(n,lo=3):
            if n==0:yield ();return
            for i in range(lo,n+1):
                for t in parts(n-i,i):yield (i,)+t
        def make(part):
            k=0;E=[]
            for i in part:
                E.extend((k+j,k+(j+1)%i) for j in range(i));k+=i
            return tuple(E)
        return tuple(make(p) for p in parts(a))
    def rec(v):
        if not v:yield ();return
        for length in range(3,len(v)+1):
            for C in combinations(v[1:],length-1):
                rest=tuple(w for w in v[1:] if w not in C)
                if len(rest) in (1,2):continue
                for order in permutations(C):
                    if order[0]>order[-1]:continue
                    cycle=(v[0],)+order
                    E=tuple((cycle[i],cycle[(i+1)%length]) for i in range(length))
                    for F in rec(rest):yield E+F
    return tuple(rec(tuple(range(a))))

@lru_cache(None)
def biregular(a,b,r,c,sort_child=False):
    """a is parent, b child if sort_child: child neighborhoods sorted."""
    if r==0:return ((),)
    if r==b:return (tuple(product(range(a),range(b))),)
    opts=tuple(combinations(range(a),c))
    if sort_child:iterator=combinations_with_replacement(opts,b)
    else:
        def rec(i,left):
            if i==b:
                if not any(left):yield ()
                return
            for row in opts:
                if any(left[j]==0 for j in row):continue
                new=tuple(x-(j in row) for j,x in enumerate(left))
                if max(new)>b-i-1:continue
                for tail in rec(i+1,new):yield (row,)+tail
        iterator=rec(0,(r,)*a)
    out=[]
    for rows in iterator:
        if any(sum(j in row for row in rows)!=r for j in range(a)):continue
        out.append(tuple((i,j) for j,row in enumerate(rows) for i in row))
    return tuple(out)

def skeleton_signatures(sizes,s):
    k=len(sizes);D=[0]*k;A=[[0]*k for _ in sizes]
    pairs=list(combinations(range(k),2))
    def diagonal(i):
        if i==k:yield tuple(tuple(row) for row in A),tuple(D);return
        if sizes[i]>=4 and D[i]==0:return
        for d in range(min(2,sizes[i]-1,3-D[i])+1):
            if d*sizes[i]%2:continue
            if d==2 and sizes[i]<3:continue
            if D[i]==0 and not s:continue
            if D[i]==0 and s and sizes[i]>3:continue
            A[i][i]=d+1;D[i]+=d
            yield from diagonal(i+1)
            D[i]-=d
    def cross(p):
        if p==len(pairs):yield from diagonal(0);return
        i,j=pairs[p];a,b=sizes[i],sizes[j]
        for r in range(min(b,3-D[i])+1):
            if a*r%b:continue
            c=a*r//b
            if c>min(a,3-D[j]):continue
            A[i][j]=c;A[j][i]=r;D[i]+=r;D[j]+=c
            yield from cross(p+1)
            D[i]-=r;D[j]-=c
    yield from cross(0)

def skeleton_realizations(sizes,A):
    k=len(sizes);offs=[sum(sizes[:i]) for i in range(k)];parent={};roots=[];tree=[]
    for i in range(k):
        if i in parent:continue
        roots.append(i);parent[i]=-1;todo=[i]
        for u in todo:
            for v in range(k):
                if v!=u and A[u][v] and v not in parent:
                    parent[v]=u;todo.append(v);tree.append((u,v))
    options=[]
    for i,a in enumerate(sizes):
        graphs=regular(a,A[i][i]-1,i in roots)
        options.append(tuple(tuple((offs[i]+u,offs[i]+v) for u,v in E) for E in graphs))
    tree_set={tuple(sorted(e)) for e in tree}
    for i,j in tree+[(i,j) for i,j in combinations(range(k),2) if A[i][j] and (i,j) not in tree_set]:
        graphs=biregular(sizes[i],sizes[j],A[j][i],A[i][j],(i,j) in tree)
        options.append(tuple(tuple((offs[i]+u,offs[j]+v) for u,v in E) for E in graphs))
    return options

def singleton_graphs(caps):
    s=len(caps);D=[0]*s;E=[]
    def rec(i):
        if i==s:yield tuple(E);return
        avail=[j for j in range(i+1,s) if D[j]<caps[j]]
        for a in range(min(caps[i]-D[i],len(avail))+1):
            for C in combinations(avail,a):
                if D[i]+a==0 and caps[i]==3:continue
                for j in C:D[j]+=1;E.append((i,j))
                yield from rec(i+1)
                for j in C:D[j]-=1;E.pop()
    yield from rec(0)

def attachments(sizes,D,s):
    def rec(i,at):
        if i==len(sizes):
            if s and not at:return
            yield at+(-1,)*(s-len(at));return
        for a in range(min(3-D[i],s-len(at))+1 if sizes[i]<=3 else 1):
            yield from rec(i+1,at+(i,)*a)
    yield from rec(0,())

def feasible_sums(sizes,E):
    m=sum(sizes);rows=[{i} for i in range(m)]
    for u,v in E:rows[u].add(v);rows[v].add(u)
    A=[];off=0;cells=[]
    for a in sizes:
        C=range(off,off+a);cells.append(tuple(C))
        for i in range(off+1,off+a):A.append([int(j in rows[i])-int(j in rows[off]) for j in range(m)])
        off+=a
    return {tuple(sum(z[j] for j in C) for C in cells) for z in kernel_vectors(A,[1]*m)}

def main(lo=10,hi=12):
    for n in range(lo,hi+1):
        total=Counter()
        for sizes in partitions(n):
            if len(sizes)<2 or max(sizes)==2:continue
            m=sum(sizes);s=n-m;k=len(sizes);cnt=Counter()
            for A,D in skeleton_signatures(sizes,s):
                cnt['sig']+=1
                edges=[(i,j) for i,j in combinations(range(k),2) if A[i][j]]
                comps=components(k,edges)
                if len(set(comps))>1 and not s:continue
                if s and any(not any(sizes[i]<=3 and D[i]<3 for i in range(k) if comps[i]==c) for c in set(comps)):continue
                opts=None;reps=None;unique=False
                for at in attachments(sizes,D,s):
                    if s and any(not any(i>=0 and comps[i]==c for i in at) for c in set(comps)):continue
                    caps=tuple(3 if i<0 else 3-sizes[i] for i in at)
                    for H in singleton_graphs(caps):
                        Qedges=edges+[(i,k+j) for j,i in enumerate(at) if i>=0]+[(k+i,k+j) for i,j in H]
                        if len(set(components(k+s,Qedges)))>1:continue
                        cnt['quot']+=1
                        C=[list(row)+[0]*s for row in A]+[[0]*(k+s) for _ in range(s)]
                        for j,i in enumerate(at):
                            C[k+j][k+j]=1
                            if i>=0:C[i][k+j]=sizes[i];C[k+j][i]=1
                        for i,j in H:C[k+i][k+j]=C[k+j][k+i]=1
                        pos={z[:k] for z in kernel_vectors(C,list(sizes)+[1]*s) if sum(z)>0}
                        if not pos:continue
                        cnt['positive_quot']+=1
                        if opts is None:
                            opts=skeleton_realizations(sizes,A)
                            nreps=1
                            for o in opts:nreps*=len(o)
                            cnt['realizations']+=nreps
                            if nreps<=1:unique=True;break
                            reps=[]
                            for blocks in product(*opts):
                                E=sum(blocks,());fs=feasible_sums(sizes,E)
                                reps.append((E,fs))
                            if all(fs==reps[0][1] for E,fs in reps):unique=True;break
                        ext=[(m+i,m+j) for i,j in H]
                        for j,i in enumerate(at):
                            if i>=0:ext.extend((u,m+j) for u in range(sum(sizes[:i]),sum(sizes[:i+1])))
                        seen={}
                        for E,fs in reps:
                            if len(set(components(n,list(E)+ext)))>1:continue
                            val=bool(fs&pos);seen[val]=E
                            if len(seen)>1:
                                print('FOUND',n,sizes,A,at,H,pos,seen,flush=True);return False
                        cnt['ambig_positive_quot']+=1
                    if unique:break
            total.update(cnt)
            if cnt['sig']:print(n,sizes,dict(cnt),flush=True)
        print('TOTAL',n,dict(total),flush=True)
    print('PASS: no mixed-cell subcubic pair below order 13',flush=True)
    return True

def witness():
    for neg,expected in [(False,{-2:12,0:17,2:12}),(True,{0:3})]:
        E=[]
        for i,j in [(0,1),(0,2),(1,2)]:
            E.extend((2*i+e,2*j+(e^(neg and (i,j)==(1,2)))) for e in range(2))
        E += [(4,6),(5,6)]
        E += [(6+i,6+j) for i,j in [(0,6),(1,5),(2,5),(3,4),(4,5),(4,6)]]
        rows=[{i} for i in range(13)]
        for a,b in E:rows[a].add(b);rows[b].add(a)
        assert len(set(components(13,E)))==1
        assert max(len(r) for r in rows)==4
        def image(x,off):return tuple(sum(x[j-off] for j in row if off<=j<off+len(x)) for row in rows)
        left=defaultdict(Counter)
        for x in product((-1,0,1),repeat=6):left[image(x,0)][sum(x)]+=1
        counts=Counter()
        for y in product((-1,0,1),repeat=7):
            for w,c in left[tuple(-v for v in image(y,6))].items():counts[w+sum(y)]+=c
        assert counts==expected
        print('witness crossed=',neg,dict(sorted(counts.items())))

if __name__=='__main__':
    assert main(*map(int,sys.argv[1:]))
    witness()
