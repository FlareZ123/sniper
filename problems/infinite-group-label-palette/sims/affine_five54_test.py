#!/usr/bin/env python3
"""Literal graph diagnostics for affine_five54.cpp; no proof by samples."""
from collections import Counter
from itertools import product
from math import gcd
from random import Random
import subprocess,sys


def primitive(p,q):
    return gcd(*(a-b for a,b in zip(p,q)))==1


def pair(a,b):
    return tuple(int(i==a)+int(i==b) for i in range(3))


def fill(P,Q,L,a,b):
    if L==2:
        assert primitive(P,pair(a,b)) and primitive(Q,pair(a,b))
        return [a,b]
    levels=[{(a,x):None for x in range(3) if primitive(P,pair(a,x))}]
    for i in range(2,L):
        nxt={}
        for x,y in levels[-1]:
            for z in ([b] if i==L-1 else range(3)):
                if z!=x and (i<L-1 or primitive(Q,pair(y,z))):nxt[y,z]=(x,y)
        assert nxt,(P,Q,L,a,b)
        levels.append(nxt)
    state=next(iter(levels[-1]));rev=[state[1]]
    for level in reversed(levels[1:]):
        state=level[state];rev.append(state[1])
    rev.append(state[0]);return rev[::-1]


def twotree(n,rng):
    bulk=[0,1,2];es=[(0,1),(0,2),(1,2)];parents=[]
    for u in range(3,n):
        v,w=rng.choice(es);parents.append((v,w));bulk.append(3-bulk[v]-bulk[w]);es.extend([(v,u),(w,u)])
    return bulk,es,parents


def construct(proc,bulk,es,parents,pieces):
    n=len(bulk);d=[0]*n;nf=[[0,0] for _ in range(n)];ports=[[[],[]] for _ in range(n)];fixed=[[0,0] for _ in range(n)];ends=[]
    def role(u,v):return (bulk[v]-bulk[u])%3-1
    for u,v in es:nf[u][role(u,v)]+=1;nf[v][role(v,u)]+=1
    for i,(u,v,L) in enumerate(pieces):
        d[u]+=1
        if v is not None:d[v]+=1
        ends.append([bulk[u],None if v is None else bulk[v]])
        if v is not None and L==1:
            color=bulk[min(u,v)];ends[i]=[color,color];w=max(u,v);fixed[w][role(w,min(u,v))]+=1
        elif v is not None and L==2:
            ports[u][role(u,v)].append((i,0));ports[v][role(v,u)].append((i,1))
    boost=[]
    for u,(f,g) in enumerate(nf):
        b=0
        if max(f,g)<=2 and d[u]>=32:
            b=1 if len(ports[u][0])>=len(ports[u][1]) else 2
            assert len(ports[u][b-1])>=max(13,(d[u]-3)//2), (u,d[u],list(map(len,ports[u])))
        boost.append(b)
    proc.stdin.write(str(n)+'\n')
    for u,(f,g) in enumerate(nf):proc.stdin.write(f'{f} {g} {d[u]} {boost[u]}\n')
    for u,v in parents:proc.stdin.write(f'{u} {v}\n')
    proc.stdin.flush();line=proc.stdout.readline();vals=list(map(int,line.split()));assert len(vals)==2*n,line
    P=[];symbolic=0
    for u in range(n):
        a,b=vals[2*u:2*u+2];p=[0]*3;p[bulk[u]],p[(bulk[u]+1)%3],p[(bulk[u]+2)%3]=d[u]-a-b,a,b;P.append(tuple(p))
        if max(a,b)>13:symbolic+=1
        for k,q in enumerate((a,b)):
            need=q-fixed[u][k];assert 0<=need<=len(ports[u][k])
            for i,side in ports[u][k][:need]:ends[i][side]=(bulk[u]+k+1)%3
    edges=[];nextv=n
    for (u,v,L),(a,b) in zip(pieces,ends):
        if L==1:
            if v is None:v=nextv;nextv+=1
            edges.append((u,v,a));continue
        if v is None:
            word=[a,next(x for x in range(3) if primitive(P[u],pair(a,x)))]
            while len(word)<L:word.append((word[-2]+1)%3)
            v=nextv;nextv+=1
        else:word=fill(P[u],P[v],L,a,b)
        path=[u]+list(range(nextv,nextv+L-1))+[v];nextv+=L-1;edges.extend(zip(path,path[1:],word))
    count=[[0]*3 for _ in range(nextv)]
    for u,v,c in edges:count[u][c]+=1;count[v][c]+=1
    assert list(map(tuple,count[:n]))==P
    assert all(primitive(count[u],count[v]) for u,v,c in edges)
    return len(edges),sum(b>0 for b in boost),symbolic


def run(exe):
    rng=Random(54120754);tot=Counter()
    with open('/tmp/affine_five54_test_closure.log','w') as err:
        proc=subprocess.Popen([exe,'2','stream'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=err,text=True)
        assert proc.stdout.readline().strip()=='PASS'
        def test(b,es,p,ps):
            e,h,s=construct(proc,b,es,p,ps);tot.update(graphs=1,edges=e,boost=h,large=s)
        b,es,p=twotree(3,rng)
        for m in product((5,6,11,16,31,61),repeat=3):
            base=[(u,v,2) for (u,v),k in zip(es,m) for _ in range(k)]
            for mask in range(8):test(b,es,p,base+[(u,v,1) for i,(u,v) in enumerate(es) if mask>>i&1])
        for j in range(500):
            n=rng.randrange(3,60) if j<490 else rng.randrange(200,1001);b,es,p=twotree(n,rng);ps=[];d=[0]*n;ng=[[0,0] for _ in b]
            for u,v in es:
                ng[u][(b[v]-b[u])%3-1]+=1;ng[v][(b[u]-b[v])%3-1]+=1
                k=rng.choice([5,5,5,6,7,10,13,16,31,61]);ps.extend([(u,v,2)]*k);d[u]+=k;d[v]+=k
                if rng.randrange(2):ps.append((u,v,1));d[u]+=1;d[v]+=1
            # Extra pieces at high-geometric or still-small low-geometric hubs.
            def extra(u,v,L):
                delta=Counter([u]+([] if v is None else [v]));
                if any(max(ng[x])<=2 and d[x]+k>31 for x,k in delta.items()):return
                ps.append((u,v,L));
                for x,k in delta.items():d[x]+=k
            for u,v in es:
                if rng.randrange(3)==0:extra(u,v,3)
                if rng.randrange(4)==0:extra(u,v,rng.randrange(4,10))
            for u in range(n):
                if rng.randrange(2)==0:extra(u,None,rng.randrange(1,8))
                if rng.randrange(4)==0:extra(u,u,rng.randrange(4,10))
            test(b,es,p,ps)
        proc.stdin.write('0\n');proc.stdin.flush();assert proc.wait()==0
    print('PASS',dict(tot))

if __name__=='__main__':run(sys.argv[1] if len(sys.argv)>1 else './affine_five54')
