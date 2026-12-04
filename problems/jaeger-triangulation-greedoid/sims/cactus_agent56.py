"""Exact small cactus sanity tests for the analytic block theorem (stdlib)."""
from itertools import product
from random import Random
from collections import deque
from rank_threshold_agent56 import tours, compatible

def make_cactus(rng,k):
    n=1; E=[]; cycles=[]; bridges=[]
    for _ in range(k):
        v=rng.randrange(n)
        if rng.randrange(3)==0:
            u=n;n+=1;bridges.append(len(E));E.append((v,u) if rng.randrange(2) else (u,v));v=u
        ell=rng.choice((4,4,6));vs=[v,*range(n,n+ell-1)];n+=ell-1
        pos=set(rng.sample(range(ell),ell//2));ee=[]
        for i in range(ell):
            a,b=vs[i],vs[(i+1)%ell];ee.append(len(E));E.append((a,b) if i in pos else (b,a))
        cycles.append((vs,ee,pos))
    R=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):R[u].append(i);R[v].append(i)
    for rr in R:rng.shuffle(rr)
    v=rng.randrange(n);base=(v,rng.choice(R[v]))
    return E,cycles,bridges,R,base

def predict(E,cycles,bridges,R,base):
    n=len(R);blocks=[(vs,ee) for vs,ee,_ in cycles]+[(list(E[e]),[e]) for e in bridges]
    at=[[] for _ in R]
    for i,(vs,es) in enumerate(blocks):
        for v in vs:at[v].append(i)
    seen=set();order=[];allowed={};todo=deque([(base[0],None,{base[1]})])
    positions=[{e:i for i,e in enumerate(rr)} for rr in R]
    while todo:
        v,parent,incoming=todo.popleft()
        for b in at[v]:
            if b==parent:continue
            assert b not in seen;seen.add(b)
            vs,es=blocks[b]
            if len(es)==1:
                w=next(u for u in vs if u!=v)
                todo.append((w,b,{es[0]}));continue
            order.append(b)
            k=vs.index(v);ell=len(es);a,c=es[k],es[(k-1)%ell]
            first=set()
            for i in incoming:
                first.add(min((a,c),key=lambda j:(positions[v][j]-positions[v][i])%len(R[v])))
            if len(first)>1:return False,None,None
            f=next(iter(first));direction=1 if f==a else -1
            eorder=[es[(k+j)%ell] if direction==1 else es[(k-j-1)%ell] for j in range(ell)]
            vorder=[vs[(k+j*direction)%ell] for j in range(ell)]
            idx=[j for j,e in enumerate(eorder) if E[e][0]==vorder[j]]
            assert len(idx)==ell//2
            allowed[b]={eorder[j] for j in idx}
            for j in range(1,ell):
                I=set()
                if max(idx)>=j:I.add(eorder[j-1])
                if min(idx)<j:I.add(eorder[j])
                assert I
                todo.append((vorder[j],b,I))
    assert len(seen)==len(blocks)
    return True,allowed,order

def run():
    rng=Random(560812);passed=[0,0]
    for k in range(1,6):
        for t in range(32):
            E,C,L,R,base=make_cactus(rng,k)
            opts=[ee for vs,ee,pos in C]
            J=tours(E,R,base,[frozenset(x) for x in product(*opts)])
            signvecs={tuple(next(i for i,e in enumerate(ee) if e in b) in pos for vs,ee,pos in C) for b in J}
            tri=len(signvecs)==1
            ok,allowed,order=predict(E,C,L,R,base)
            assert ok==tri
            if ok:
                assert set(J)=={frozenset(x) for x in product(*(allowed[i] for i in range(k)))}
            else:
                assert any(not compatible(E,b,c) for b in J for c in J)
            assert len(J)==__import__('math').prod(len(ee)//2 for vs,ee,pos in C)
            passed[tri]+=1
    print('PASS 160 exact random cactus instances (nontri,tri)',passed)

if __name__=='__main__':run()
