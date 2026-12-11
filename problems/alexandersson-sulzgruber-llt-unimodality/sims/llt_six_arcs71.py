"""Exact all-order six-arc LLT certificate (Python standard library only)."""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import defaultdict, Counter
from functools import lru_cache
SCALE=24

def canonical(n, E):
    # Degree classes are invariant under relabeling; place them in degree order.
    degree = [0]*n
    for u,v in E:
        degree[u]+=1;degree[v]+=1
    classes = [[v for v in range(n) if degree[v]==d] for d in sorted(set(degree))]
    best = None
    for cls in product(*(permutations(c) for c in classes)):
        order = tuple(v for c in cls for v in c)
        lab = {v:i for i,v in enumerate(order)}
        code = tuple(sorted(tuple(sorted((lab[u],lab[v]))) for u,v in E))
        if best is None or code < best:best=code
    return n,best


def comps():
    # Each connected simple graph arises by adding an edge to a connected
    # graph with one fewer edge, or attaching a new leaf to one.
    skel = {1:{(2,((0,1),))}}
    groups = defaultdict(list)
    for m in range(1,7):
        if m>1:
            next_set=set()
            for n,E in skel[m-1]:
                for e in combinations(range(n),2):
                    if e not in E:next_set.add(canonical(n,E+(e,)))
                for v in range(n):next_set.add(canonical(n+1,E+((v,n),)))
            skel[m]=next_set
        for n,E in sorted(skel[m]):
            for s in range(1<<m):
                es=tuple((v,u) if s>>i&1 else (u,v) for i,(u,v) in enumerate(E))
                groups[m].append((n,es))
    assert [len(skel[m]) for m in range(1,7)]==[1,1,3,5,12,30]
    assert [len(groups[m]) for m in range(1,7)]==[2,4,24,80,384,1920]
    return groups

def graphs(groups,total):
    def go(rem, min_m,min_idx,n,edges):
        if rem==0:yield n,edges
        for m in range(min_m,rem+1):
            start=min_idx if m==min_m else 0
            for i in range(start,len(groups[m])):
                nn,E=groups[m][i]
                yield from go(rem-m,m,i,n+nn,edges+tuple((u+n,v+n) for u,v in E))
    yield from go(total,1,0,0,())

def block_choices(n,E,shape):
    if shape==(2,):
        for e in E:yield (frozenset(e),)
    elif shape==(3,):
        seen=set()
        for e,f in combinations(E,2):
            b=frozenset(e+f)
            if len(b)==3 and e[1]!=f[1]:seen.add(b)
        for b in sorted(seen,key=lambda x:tuple(sorted(x))):yield (b,)
    else:
        for e,f in permutations(E,2):
            if not set(e)&set(f):yield frozenset(e),frozenset(f)

def rooted(block,S):
    indeg={v:0 for v in block}
    for u,v in S:indeg[v]+=1
    sources=[v for v in block if indeg[v]==0]
    if len(sources)!=1:return False
    seen=0
    while sources:
        x=sources.pop();seen+=1
        for u,v in S:
            if u==x:
                indeg[v]-=1
                if indeg[v]==0:sources.append(v)
    return seen==len(block)

@lru_cache(None)
def only_single_prob(E):
    V=sorted(set(v for e in E for v in e))
    if not V:return SCALE
    count=0;total=0
    for p in permutations(V):
        total+=1
        if all(p.index(u)<p.index(v) for u,v in E):count+=1
    assert SCALE*count%total==0
    return SCALE*count//total

def matrix_prob(edges,rank,h):
    allowed={};single=[];G=set(range(h+1))
    for u,v in edges:
        a,b=rank.get(u),rank.get(v)
        if a is not None and b is not None:
            if a>=b:return None
        elif a is not None:allowed[v]=allowed.get(v,G)&set(range(a+1,h+1))
        elif b is not None:allowed[u]=allowed.get(u,G)&set(range(b+1))
        else:single.append((u,v))
    if any(not s for s in allowed.values()):return None
    if not allowed:
        w=only_single_prob(tuple(single))
        return [[w]*(h+1) for _ in range(h+1)]
    marks=list(allowed)
    assert len(marks)<=2
    if len(marks)==1 and single and marks[0] in single[0]:
        assert len(single)==1
        y=single[0][1] if single[0][0]==marks[0] else single[0][0]
        marks.append(y);allowed[y]=G
    if len(marks)==1:
        x=marks[0];w=only_single_prob(tuple(single))
        return [[w*(int(p in allowed[x])+int(q in allowed[x]))//2 for q in range(h+1)] for p in range(h+1)]
    x,y=marks
    assert not single or (len(single)==1 and set(single[0])=={x,y})
    out=[[0]*(h+1) for _ in range(h+1)]
    for p in range(h+1):
        for q in range(h+1):
            w=0
            for gx,gy in [(p,q),(q,p)]:
                if gx not in allowed[x] or gy not in allowed[y]:continue
                if not single:w+=SCALE//2
                elif gx==gy:w+=SCALE//4
                elif (gx<gy)==(single[0]==(x,y)):w+=SCALE//2
            out[p][q]=w
    return out

def matrices(n,E,shape):
    h=len(shape);r=sum(shape)-h;d=h+1
    B=[[[0]*d for _ in range(d)] for j in range(3)]
    for blocks in block_choices(n,E,shape):
        rank={v:i for i,b in enumerate(blocks) for v in b}
        local=[tuple((u,v) for u,v in E if u in b and v in b) for b in blocks]
        cross=tuple((u,v) for u,v in E if u not in rank or v not in rank or rank[u]!=rank[v])
        choices=[]
        for b,es in zip(blocks,local):
            choices.append([s for k in range(len(b)-1,len(es)+1) for s in combinations(es,k) if rooted(b,s)])
        for ss in product(*choices):
            shift=sum(map(len,ss))-r
            assert shift in (0,1)
            for k in range(3-shift):
                for xs in combinations(cross,k):
                    P=matrix_prob(xs,rank,h)
                    if P is None:continue
                    A=B[shift+k]
                    for i in range(d):
                        for j in range(d):A[i][j]+=P[i][j]
    a0=B[0][0][0]
    assert all(v==a0 for row in B[0] for v in row)
    assert all(2*B[1][i][j]==B[1][i][i]+B[1][j][j] for i in range(d) for j in range(d))
    D1=[B[1][i][i]-a0 for i in range(d)]
    D2=[[B[1][i][j]-B[2][i][j] for j in range(d)] for i in range(d)]
    assert all(D2[i][j]==D2[j][i] for i in range(d) for j in range(d))
    return D1,D2

def dot(x,y):return sum(a*b for a,b in zip(x,y))
def Q(B,x,y=None):
    if y is None:y=x
    return sum(B[i][j]*x[i]*y[j] for i in range(len(x)) for j in range(len(x)))

def cone_rays(D):
    d=len(D)
    unit=[tuple(int(i==j) for i in range(d)) for j in range(d)]
    out=[p for p,a in zip(unit,D) if a<=0]
    for i,j in combinations(range(d),2):
        if D[i]*D[j]<0:
            out.append(tuple(abs(D[j])*unit[i][k]+abs(D[i])*unit[j][k]
                             for k in range(d)))
    return out


def certify(n,E,shape,D,B):
    d=len(D);b=n-sum(shape);M0=max(2,b)
    if min(D)>=0:return 'mean'
    if min(map(min,B))>=0:return 'entrywise'
    # M=0 or M=1: at most one actual singleton in a valid partition.
    if b<=1:
        assert all(D[i]>=0 or B[i][i]>=0 for i in range(d)), (n,E,shape,D,B)
    R=cone_rays(D)
    assert R
    # On the cone {x>=0, D.x<=0}, both quadratic forms are nonnegative,
    # because every pair of generating rays has nonnegative bilinear value.
    C=[[2*M0*B[i][j]-B[i][i]-B[j][j] for j in range(d)] for i in range(d)]
    for x,y in combinations_with_replacement(R,2):
        assert Q(B,x,y)>=0, (n,E,shape,D,B,x,y)
        assert Q(C,x,y)>=0, (n,E,shape,D,B,x,y)
    return 'cone'


def main():
    G=comps();counts=Counter();total=Counter()
    for m in (5,6):
        for n,E in graphs(G,m):
            total[m]+=1
            for shape in ((2,),) if m==5 else ((2,),(3,),(2,2)):
                D,B=matrices(n,E,shape)
                verdict=certify(n,E,shape,D,B)
                counts[(m,shape,verdict)]+=1
    assert dict(total)=={5:754,6:3913}
    expected={(5,(2,),'mean'):736,(5,(2,),'cone'):18,
              (6,(2,),'mean'):3893,(6,(2,),'cone'):20,
              (6,(3,),'mean'):3743,(6,(3,),'entrywise'):18,(6,(3,),'cone'):152,
              (6,(2,2),'mean'):3805,(6,(2,2),'cone'):108}
    assert counts==expected,(counts,expected)
    for k in sorted(counts):print(k,counts[k])
    print('PASS: all',sum(counts.values()),'shape cases')

if __name__=='__main__':main()
