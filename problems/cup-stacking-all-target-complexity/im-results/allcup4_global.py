"""Replay the constructive all-target proof using original-graph BFS distances."""
from collections import deque
from itertools import product
import random
from allcup4_cert import CERT

def construct(q,T):
    g={}; A=('a',);R=('r',)
    def e(x,y):g.setdefault(x,set()).add(y);g.setdefault(y,set()).add(x)
    e(A,R);occ=[x for t in T for x in (t,t)];ux={x:[i for i,t in enumerate(occ) if t[0]==x] for x in range(q)}
    for c in range(3):
        for i in range(q):e(A,('y',c,i));e(A,('z',c,i))
        for i,(x,y,z) in enumerate(occ):e(('s',c,i),('y',c,y));e(('s',c,i),('z',c,z))
        for x,os in ux.items():
            for i in range(len(os)-1):
                b=('b',c,x,i);h=('h',c,x,i);e(A,b);e(b,h)
                for j in os:e(h,('s',c,j))
                for j in range(3):
                    w,p,u,v=[(k,c,x,i,j) for k in 'wpuv'];e(b,w);e(w,p);e(A,p);e(p,u);e(p,v);e(u,v)
    d={}
    for v in g:
        dv={v:0};Q=deque([v])
        while Q:
            u=Q.popleft()
            for w in g[u]:
                if w not in dv:dv[w]=dv[u]+1;Q.append(w)
        d[v]=dv
    return g,d,occ,ux

def replay(g,d,occ,ux,M,t):
    A=('a',);R=('r',); k=d[A][t]; cs={x:1 for x in g}; num=0
    def mv(x,y):
        nonlocal num
        assert cs[x]>0 and cs[y]>0 and d[x][y]==cs[x],(t,x,y,cs[x],cs[y],d[x][y]);cs[y]+=cs[x];cs[x]=0;num+=1
    def chain(*ls):
        for x,y in zip(ls,ls[1:]):mv(x,y)
        mv(ls[-1],t)
    def star(root,*ls):
        for v in ls:mv(v,root)
        mv(root,t)
    SB=[];UB=[]
    for c in range(3):
        for x,i in M.items():
            _,y,z=occ[i];SB.append((x,c,('y',c,y),('s',c,i),('z',c,z)))
            left=[j for j in ux[x] if j!=i]
            if t[0] in ('b','h') and t[1:3]==(c,x):
                j=left.index(i^1); left[t[3]],left[j]=left[j],left[t[3]]
            for l,j in enumerate(left):
                b=('b',c,x,l);h=('h',c,x,l);s=('s',c,j)
                bs=[tuple((v,c,x,l,jj) for v in 'wpuv') for jj in range(3)]
                UB.append((b,h,s,bs))
    ownS=None;exS=None;ownU=None
    for x,c,y,s,z in SB:
        if t in (y,s,z):ownS=(y,s,z);continue
        if t[0] in ('b','h') and t[1:3]==(c,x):exS=(y,s,z);continue
        if k==0:chain(y,s);mv(z,t)
        elif k==1:star(s,y,z)
        elif d[y][t]==1:mv(y,t);chain(z,s)
        elif d[z][t]==1:mv(z,t);chain(y,s)
        elif d[y][t]==3:chain(s,z,y)
        elif d[z][t]==3:chain(s,y,z)
        else:star(s,y,z)
    for b,h,s,bs in UB:
        if t in (b,h,s) or any(t in br for br in bs):ownU=(b,h,s,bs);continue
        if k==0:
            for w,p,u,v in bs:chain(p,w);chain(v,u)
            chain(s,h);mv(b,t)
        elif k==1:
            for w,p,u,v in bs:star(u,p,v)
            chain(s,h,bs[0][0]);chain(b,bs[1][0],bs[2][0])
        else:
            start=0
            if d[b][t]==2:
                w,p,u,v=bs[0];chain(h,s);chain(w,b);star(p,u,v);start=1
            else:chain(h,s,b)
            for w,p,u,v in bs[start:]:mv(p,w);mv(w,u);mv(v,u);mv(u,t)
    if t==A:mv(R,t)
    elif t==R:mv(A,t)
    elif ownS:
        y,s,z=ownS
        if t==y:chain(A,R);chain(s,z)
        elif t==z:chain(A,R);chain(s,y)
        else:chain(A,y,R);mv(z,t)
    else:
        b,h,s,bs=ownU
        # Place target branch first and swap helper twins if necessary.
        if t in (b,h,s):key=t[0]
        else:
            j=next(j for j,br in enumerate(bs) if t in br);bs[0],bs[j]=bs[j],bs[0]
            if t[0]=='v':w,p,u,v=bs[0];bs[0]=(w,p,v,u);key='u0'
            else:key=t[0]+'0'
        Mloc={'a':A,'r':R,'b':b,'h':h,'s':s}
        for j,br in enumerate(bs):Mloc.update({v+str(j):x for v,x in zip('wpuv',br)})
        if exS:
            y,c,z=exS;Mloc.update({'y':y,'c':c,'z':z})
        xs=CERT[key].split()
        for x,y in zip(xs[::2],xs[1::2]):mv(Mloc[x],Mloc[y])
    assert num==len(g)-1 and cs[t]==len(g) and sum(x>0 for x in cs.values())==1

def main():
    rng=random.Random(20261210);N=V=0
    for q in (1,2,3,4):
        for _ in range(4):
            ps=list(range(q));qs=list(range(q));rng.shuffle(ps);rng.shuffle(qs)
            T=[(x,ps[x],qs[x]) for x in range(q)]
            rest=list(set(product(range(q),repeat=3))-set(T));T+=rng.sample(rest,min(len(rest),rng.randrange(0,2*q+1)))
            g,d,occ,ux=construct(q,T);M={x:2*x for x in range(q)}
            for t in g:replay(g,d,occ,ux,M,t)
            N+=1;V+=len(g);print('PASS',q,len(T),len(g),flush=True)
    print('ALL TARGETS PASS',N,V)
if __name__=='__main__':main()
