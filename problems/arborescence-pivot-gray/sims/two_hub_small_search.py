#!/usr/bin/env python3
from itertools import product
from functools import lru_cache
from collections import Counter
from time import monotonic

# parent labels -1 A, -2 B, -3 exit; for hub labels -3 exit, -1/-2 opposite hub, or vertex index.
A,B,EXIT=-1,-2,-3

def valid(parent, la, lb, x):
    n=len(parent)
    p={i:(EXIT if x>>i&1 else parent[i]) for i in range(n)}
    p[A]=la;p[B]=lb
    for v in p:
        seen=set()
        while v!=EXIT:
            if v in seen:return False
            seen.add(v);v=p[v]
    return True

def all_ends(xs):
    xs=tuple(xs);n=len(xs)
    adj=[[j for j,y in enumerate(xs) if (x^y).bit_count()==1] for x in xs]
    out={x:{} for x in xs}
    for i,x in enumerate(xs):
        def go(k,mask,path):
            if mask==(1<<n)-1:
                out[x][xs[k]]=tuple(xs[t] for t in path);return
            for j in adj[k]:
                if mask>>j&1==0:go(j,mask|1<<j,path+[j])
        go(i,1<<i,[i])
    return out

def layer_solver(parent, aa, bb, table=None):
    if table is None:
        table={}
        for a,b in product([EXIT,B,*range(len(parent))],[EXIT,A,*range(len(parent))]):
            xs=tuple(x for x in range(1<<len(parent)) if valid(parent,a,b,x))
            if xs:table[a,b]=all_ends(xs)
    labels=[(a,b) for a,b in product(aa,bb) if (a,b) in table]
    if not labels:return []
    ends=[table[t] for t in labels];L=len(labels)
    adj=[[j for j,(u,v) in enumerate(labels) if j!=i and (a==u or b==v)] for i,(a,b) in enumerate(labels)]
    calls=0
    @lru_cache(None)
    def go(mask,i,x):
        nonlocal calls
        calls+=1
        if mask==(1<<L)-1:return ()
        opts=[]
        for j in adj[i]:
            if mask>>j&1 or x not in ends[j]:continue
            for y,p in ends[j][x].items():
                onward=sum(1 for k in adj[j] if k!=i and mask>>k&1==0 and y in ends[k])
                opts.append((onward,j,y,p))
        # Fail-first path through sparse layers; x is exact shared assignment.
        opts.sort(key=lambda t:(t[0],t[1],t[2]))
        for _,j,y,p in opts:
            z=go(mask|1<<j,j,y)
            if z is not None:return ((j,p),)+z
        return None
    starts=[]
    for i in range(L):
        for x,e in ends[i].items():
            for y,p in e.items():
                starts.append((sum(y in ends[k] for k in adj[i]),i,y,p))
    starts.sort(key=lambda t:(t[0],t[1],t[2]))
    for _,i,y,p in starts:
        q=go(1<<i,i,y)
        if q is not None:
            out=[]
            for j,pp in ((i,p),)+q:
                out.extend((*labels[j],x) for x in pp)
            return out
    return None

def subsets(a):
    for m in range(1,1<<len(a)):
        yield [a[j] for j in range(len(a)) if m>>j&1]

def check(parent,aa,bb,p):
    truth={(a,b,x) for a,b in product(aa,bb) for x in range(1<<len(parent)) if valid(parent,a,b,x)}
    assert len(p)==len(set(p))==len(truth) and set(p)==truth
    for (a,b,x),(u,v,y) in zip(p,p[1:]):
        assert (a!=u)+(b!=v)+(x^y).bit_count()==1
    return len(p)

def main():
    count=states=0;bad=[];t=monotonic()
    # Representatives up to permutation and hub exchange.
    for parent in [(A,B),(A,A,B),(A,0,B)]:
        table={}
        for a,b in product([EXIT,B,*range(len(parent))],[EXIT,A,*range(len(parent))]):
            xs=tuple(x for x in range(1<<len(parent)) if valid(parent,a,b,x))
            if xs:table[a,b]=all_ends(xs)
        c=s=0
        for aa in subsets([EXIT,B,*range(len(parent))]):
            for bb in subsets([EXIT,A,*range(len(parent))]):
                p=layer_solver(parent,aa,bb,table)
                if p is None:bad.append((parent,tuple(aa),tuple(bb)))
                else:
                    s+=check(parent,aa,bb,p);c+=1
        count+=c;states+=s
        print(parent,'success',c,s,'bad so far',len(bad),'time',monotonic()-t,flush=True)
    print('total',count,states,'bad',len(bad))
    print(*bad[:100],sep='\n')

if __name__=='__main__':main()
