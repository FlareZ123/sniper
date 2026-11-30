#!/usr/bin/env python3
"""Exhaustive bipartite monochromatic equitable quotient search for mixed cells."""
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
from math import prod
from runpy import run_path
from pathlib import Path
import sys
base=run_path(str(Path(__file__).with_name('subcubic-equitable-mixed-agent10.py')))
for name in ('P','partitions','components','kernel_vectors','skeleton_realizations','attachments','singleton_graphs','feasible_sums'):
    globals()[name]=base[name]

def colors(n,edges):
    g=[[] for _ in range(n)]
    for i,j in edges:g[i].append(j);g[j].append(i)
    c=[-1]*n
    for i in range(n):
        if c[i]>=0:continue
        c[i]=0;todo=[i]
        for u in todo:
            for v in g[u]:
                if c[v]==c[u]:return None
                if c[v]<0:c[v]=1-c[u];todo.append(v)
    return c

def colored_sigs(multiset):
    groups=Counter(multiset)
    for counts in product(*(range(c+1) for c in groups.values())):
        L=tuple(a for a,c in zip(groups,counts) for _ in range(c))
        R=tuple(a for a,c in zip(groups,counts) for _ in range(groups[a]-c))
        if not L or not R or L>R:continue
        sizes=L+R;ell=len(L);rlen=len(R);k=len(sizes)
        X=[];D=[0]*rlen
        opts=[]
        for a in L:
            vals=[]
            for b in R:
                vals.append(tuple((r,a*r//b) for r in range(min(3,b)+1) if a*r%b==0 and a*r//b<=min(3,a)))
            rows=[]
            def rowrec(j,row,cd,total):
                if j==rlen:rows.append((row,cd,total));return
                for r,c in vals[j]:
                    if total+r<=3:rowrec(j+1,row+(r,),cd+(c,),total+r)
            rowrec(0,(),(),0);opts.append(rows)
        def rec(i,leftdeg):
            if i==ell:
                # Lexicographically minimal flattened matrix in every within-size
                # row/column orbit satisfies both sorted-row and sorted-column conditions.
                for j in range(1,rlen):
                    if R[j]==R[j-1] and tuple(x[j-1] for x in X)>tuple(x[j] for x in X):return
                if any(a>=4 and not d for a,d in zip(R,D)):return
                A=[[int(i==j) for j in range(k)] for i in range(k)]
                for i,row in enumerate(X):
                    for j,r in enumerate(row):
                        A[ell+j][i]=r;A[i][ell+j]=L[i]*r//R[j]
                yield sizes,tuple(tuple(row) for row in A),leftdeg+tuple(D)
                return
            for row,cd,total in opts[i]:
                if L[i]>=4 and not total:continue
                if i and L[i]==L[i-1] and row<X[-1]:continue
                if any(a+b>3 for a,b in zip(D,cd)):continue
                for j,c in enumerate(cd):D[j]+=c
                X.append(row);yield from rec(i+1,leftdeg+(total,));X.pop()
                for j,c in enumerate(cd):D[j]-=c
        yield from rec(0,())

def small_skeletons():
    expected={5:(2,0,0),6:(5,0,0),7:(6,0,0),8:(16,2,9),9:(25,0,0),10:(57,11,100),11:(86,7,46)}
    for m in range(5,12):
        c=Counter()
        for part in partitions(m):
            if sum(part)!=m or len(part)<2 or max(part)==2:continue
            for sizes,A,D in colored_sigs(part):
                c['sig']+=1
                opts=skeleton_realizations(sizes,A);nr=prod(map(len,opts))
                if nr<=1:continue
                c['multi']+=1;c['realizations']+=nr
                fs0=None
                for blocks in product(*opts):
                    fs=feasible_sums(sizes,sum(blocks,()))
                    if fs0 is None:fs0=fs
                    else:assert fs==fs0,(sizes,A)
        assert tuple(c[k] for k in ('sig','multi','realizations'))==expected[m]
        print('SMALL',m,dict(c),flush=True)

def lift_test_setup(sizes,E):
    m=sum(sizes);rows=[{i} for i in range(m)]
    for u,v in E:rows[u].add(v);rows[v].add(u)
    A=[];off=0
    for a in sizes:
        for i in range(off+1,off+a):A.append([int(j in rows[i])-int(j in rows[off]) for j in range(m)])
        off+=a
    off=0
    for a in sizes:
        A.append([int(off<=j<off+a) for j in range(m)]);off+=a
    # Row reduction on [A|I] once; RHS for a target is zeros and target cell sums.
    a=[row+[int(i==j) for j in range(m)] for i,row in enumerate(A)];piv=[];k=0
    for j in range(m):
        p=next((i for i in range(k,m) if a[i][j]%P),None)
        if p is None:continue
        a[k],a[p]=a[p],a[k];iv=pow(a[k][j],-1,P);a[k]=[x*iv%P for x in a[k]]
        for i in range(k+1,m):
            v=a[i][j]%P
            if v:a[i]=[(x-v*y)%P for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
    free=[j for j in range(m) if j not in piv];offset=2*m-len(sizes)
    @lru_cache(None)
    def liftable(target):
        rhs=[sum(x*y for x,y in zip(row[offset:],target))%P for row in a]
        if any(rhs[i] for i in range(k,m)):return False
        z=[0]*m
        for vals in product((-1,0,1),repeat=len(free)):
            for j,v in zip(free,vals):z[j]=v
            for i,j in reversed(list(enumerate(piv))):
                v=(rhs[i]-sum(a[i][l]*z[l] for l in range(j+1,m)))%P
                if v>P//2:v-=P
                if abs(v)>1:break
                z[j]=v
            else:
                assert all(sum(x*y for x,y in zip(row,z))==v for row,v in zip(A,[0]*(m-len(sizes))+list(target)))
                return True
        return False
    return liftable

def search(n):
    total=Counter()
    for multiset in partitions(n):
        m=sum(multiset)
        if m<12 or len(multiset)<2 or max(multiset)==2:continue
        s=n-m;k=len(multiset);cnt=Counter()
        for sizes,A,D in colored_sigs(multiset):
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
                    if len(set(components(k+s,Qedges)))>1 or colors(k+s,Qedges) is None:continue
                    cnt['quot']+=1
                    C=[list(row)+[0]*s for row in A]+[[0]*(k+s) for _ in range(s)]
                    for j,i in enumerate(at):
                        C[k+j][k+j]=1
                        if i>=0:C[i][k+j]=sizes[i];C[k+j][i]=1
                    for i,j in H:C[k+i][k+j]=C[k+j][k+i]=1
                    pos={z[:k] for z in kernel_vectors(C,list(sizes)+[1]*s) if sum(z)>0}
                    if not pos:continue
                    cnt['positive_quot']+=1
                    if any(all(v%a==0 for v,a in zip(z,sizes)) for z in pos):continue
                    cnt['nonuniform_positive']+=1
                    if opts is None:
                        opts=skeleton_realizations(sizes,A)
                        nr=prod(map(len,opts));cnt['realizations']+=nr
                        if nr<=1:unique=True;break
                        reps=[]
                        for blocks in product(*opts):
                            E=sum(blocks,());reps.append((E,lift_test_setup(sizes,E)))
                    ext=[(m+i,m+j) for i,j in H]
                    for j,i in enumerate(at):
                        if i>=0:ext.extend((u,m+j) for u in range(sum(sizes[:i]),sum(sizes[:i+1])))
                    seen={}
                    for E,lift in reps:
                        if len(set(components(n,list(E)+ext)))>1:continue
                        value=any(lift(z) for z in pos);seen[value]=E
                        if len(seen)>1:
                            print('FOUND',n,sizes,A,at,H,pos,seen,flush=True);return False
                    cnt['compared']+=1
                if unique:break
        total.update(cnt)
        if cnt['sig']:print(n,multiset,dict(cnt),flush=True)
    expected={13:(457,62,3,3,4,2),14:(1070,222,6,2,2,0),15:(1983,534,5,5,9,2)}
    if n in expected:assert tuple(total[k] for k in ('sig','quot','positive_quot','nonuniform_positive','realizations','compared'))==expected[n]
    print('TOTAL',n,dict(total),flush=True);return True

def witness():
    census=run_path(str(Path(__file__).with_name('review-layer-pair-agent10.py')))['census']
    for e,expected in [(0,{0:1}),(1,{-2:2,0:3,2:2})]:
        E=[]
        for i,j in [(0,4),(1,4),(2,4),(1,3),(2,3)]:
            E.extend((2*i+a,2*j+(a^(e and (i,j)==(2,3)))) for a in range(2))
        E += [(0,10),(0,11),(1,12),(1,13),(6,14),(7,14),(14,15)]
        rows=[{i} for i in range(16)]
        for a,b in E:rows[a].add(b);rows[b].add(a)
        assert len(set(components(16,E)))==1 and max(len(r) for r in rows)==4 and colors(16,E) is not None
        got=census(rows);assert got==expected
        print('16-vertex witness crossed=',e,dict(sorted(got.items())))

if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3]) if len(sys.argv)>2 else (13,15)
    small_skeletons()
    for n in range(lo,hi+1):
        if not search(n):
            assert n>=16
            break
    else:print('PASS: no mixed-cell monochromatic bipartite subcubic pair in range',flush=True)
    witness()
