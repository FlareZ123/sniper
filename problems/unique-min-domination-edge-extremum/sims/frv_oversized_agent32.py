from itertools import product, combinations

def check(h, patterns, group, misses):
    n=4+3*h+len(misses)
    adj=[1<<i for i in range(n)]
    def edge(a,b):
        adj[a]|=1<<b; adj[b]|=1<<a
    for a in range(1,4): edge(0,a)
    edge(2,3)
    blocks=[[0,1]]
    for i in range(h):
        g=4+3*i; a=g+1; b=g+2
        edge(g,a);edge(g,b)
        for z in [a,b]:edge(z,2);edge(z,3)
        blocks.append([g,a,b])
    arcs=[]
    for (i,j),pat in zip(combinations(range(h),2),patterns):
        src,tgt=(i,j) if pat<2 else (j,i)
        t=pat%2
        for a in [5+3*src,6+3*src]:edge(a,5+3*tgt+t)
        arcs.append((src,tgt,t))
    for q,b in enumerate(misses):
        w=4+3*h+q
        edge(w,0); edge(w,4+3*group); edge(w,2);edge(w,3)
        for i in range(h):
            for z in range(2):
                if i!=group or z!=b:edge(w,5+3*i+z)
        for j in range(q):edge(w,4+3*h+j)
        blocks[group+1].append(w)
    full=(1<<n)-1
    D=tuple(x[0] for x in blocks)
    unique=True
    for S in product(*blocks):
        if S==D:continue
        covered=0
        for v in S:covered|=adj[v]
        if covered==full:
            unique=False;break
    indeg=[0]*h; incoming=[set() for _ in range(h)]
    for u,v,t in arcs:indeg[v]+=1;incoming[v].add(t)
    predicted=(sorted(indeg)==list(range(h)) and all(len(s)<=1 for s in incoming))
    if misses:predicted &= (indeg[group]==h-1 and len(set(misses))==1 and incoming[group]=={1-misses[0]})
    assert unique==predicted,(h,patterns,group,misses,unique,predicted)
    return unique

if __name__=='__main__':
    total=accepted=0
    for h in range(2,5):
        count=valid=0
        for pats in product(range(4),repeat=h*(h-1)//2):
            for group,misses in [(None,())]+[(g,m) for g in range(h) for m in [(0,),(1,),(0,1)]]:
                valid+=check(h,pats,group,misses);count+=1
        print(h,count,valid,flush=True)
        total+=count;accepted+=valid
    print('PASS',total,accepted)
