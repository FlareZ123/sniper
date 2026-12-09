"""Exact saturation closure at orders 17 and 18; input: low_palette_paths output."""
from fractions import Fraction as F
from itertools import permutations
import sys

def reduce(v, rows):
    v = list(map(F, v))
    for p, r in rows:
        q = v[p]
        if q:
            v = [x-q*y for x,y in zip(v,r)]
    return tuple(v)

def add(rows, v):
    p = next(i for i,x in enumerate(v) if x)
    r = tuple(x/v[p] for x in v)
    return tuple(sorted([(q,tuple(x-a[p]*y for x,y in zip(a,r))) for q,a in rows]+[(p,r)]))

def mixed(v):
    return min(v)<0<max(v)

def path(a):
    r = len(a)
    w = {(i,j):max(0,2*a[i]-3) if i==j else a[i]+a[j]-1
         for i in range(r) for j in range(i,r)}
    d, prev = {}, {}
    for i,j in w:
        choices = [(d[i-1,j],(i-1,j))] if i else []
        if j>i:
            choices.append((d[i,j-1],(i,j-1)))
        b,p = max(choices,default=(0,None))
        d[i,j],prev[i,j] = b+w[i,j],p
    p=(r-1,r-1); chain=[]
    while p is not None:
        if w[p]: chain.append(p)
        p=prev[p]
    return d[r-1,r-1],w,chain[::-1]

def exclude(a):
    r=len(a); cap=3*sum(a)-5
    score,w,chain=path(a)
    if score>cap: return None
    assert score==cap,(a,score,cap)
    def form(p):
        i,j=p
        return tuple(int(k<i)+int(k<j) for k in range(r-1))
    groups=[]
    for (i,j),z in w.items():
        if not z or (i,j) in chain: continue
        g=[]
        for k,l in chain:
            if w[k,l]<z or (i<=k and j<=l) or (i>=k and j>=l):continue
            v=tuple(x-y for x,y in zip(form((i,j)),form((k,l))))
            g.append(((i,j),(k,l),v))
        groups.append(g)
    nodes=0;seen=set();trace=[]
    def dfs(rows):
        nonlocal nodes
        if rows in seen:return
        seen.add(rows);nodes+=1
        if any(not mixed(v) for _,v in rows):
            trace.append(('positive-gap contradiction',rows));return
        best=None
        for g in groups:
            cand=[];sat=False
            for p,q,v in g:
                z=reduce(v,rows)
                if not any(z):sat=True;break
                if mixed(z):cand.append((p,q,z))
            if sat:continue
            if not cand:
                trace.append(('no admissible pair',g));return
            if best is None or len(cand)<len(best):best=cand
        if best is None:raise AssertionError(('unclosed equality model',a,rows))
        for p,q,z in best:
            trace.append(('forced' if len(best)==1 else 'branch',p,q,tuple(str(x) for x in z)))
            dfs(add(rows,z))
    dfs(())
    print('PROFILE',*a,'cap',cap,'groups',len(groups),'nodes',nodes,'EXCLUDED')
    if '--trace' in sys.argv:
        for s in trace:print(s)
    return nodes

def main():
    partitions=[]
    for line in open(sys.argv[1]):
        if line.startswith('SURVIVE '):
            _,t,*a=line.split();t=int(t)
            if t>=17:partitions.append((t,tuple(map(int,a))))
    assert partitions==[(17,(3,3,2,2,2,2,2,1)),(18,(3,3,2,2,2,2,2,1,1))],partitions
    count=nodes=0
    for t,p in partitions:
        for a in sorted(set(permutations(p))):
            if a[0]>a[-1]:continue
            n=exclude(a)
            if n is not None:count+=1;nodes+=n
    assert count==4
    print('PASS profiles',count,'nodes',nodes)
if __name__=='__main__':main()
