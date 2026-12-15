#!/usr/bin/env python3
"""Independent audit of A51's two-root compiler, with asymmetric-kernel extension.

The catalogue generator is used only to supply the frozen 34-coordinate inputs.
All state construction, local charges, shortest paths, and checks are independent.
Standard library only. Run with --catalogue path/to/conditional_twin_seeds67.js.
"""
import argparse
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import permutations, product
from pathlib import Path
from random import Random
import subprocess

PIVOT=(0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30)
TRIPLES={p:i for i,p in enumerate(permutations(range(3)))}
OLD=set("""
gap:12 gap:15 gap:17 gap:19 gap:20 gap:21 gap:22 gap:23
new55:0rev new55:1rev one:10 one:13 one:14 one:15 one:2 one:5 one:6 one:7
shell10 shell18 shell19 shell26 shell27 shell28 shell31 shell32 shell38
shell39 shell44 shell45 shell48 shell50 shell9
""".split())
OLD.update("rot:"+x for x in (
"shell10 R 192","shell18 L 264","shell19 L 264","shell26 R 552",
"shell27 R 552","shell28 R 504","shell31 R 264","shell32 L 264",
"shell38 L 360","shell39 L 264","shell45 R 480","shell48 L 480",
"shell9 R 192"))
assert len(OLD)==46

def ranktype(seq):
    ranks={x:i for i,x in enumerate(sorted(set(seq)))}
    return tuple(ranks[x] for x in seq)

def K(a,b,u,v):
    return int(a>b) if a>v else int(u>v) if a<v else 0

def first_potential(s,x,u,v):
    return int(x!=s)*K(s,x,u,v)

def left(a,b,u,v,s):
    return K(a,b,u,v)+first_potential(s,a,u,v)-first_potential(s,b,u,v)

def claimed_distance(a,b,x,s,t):
    if a==s or x==t: return 0
    if a<s<b: return int(t<s)+int(a<t<x)
    if b<s<a: return int(s<t<a)
    if a>b: return int(t<a)+int(a<t<x)
    return 0

@lru_cache(None)
def distance_by_rank(key):
    a,b,x,s,t=(4*v for v in key)
    vertices=set(range(-3,4*(max(key)+1)+3))-{a,b,s}
    assert x in vertices and t in vertices
    d={v:10**6 for v in vertices}
    d[t]=0
    pending=set(vertices)
    while pending:
        v=min(pending,key=lambda u:(d[u],u)); pending.remove(v)
        for u in pending:
            cost=left(a,b,u,v,s)
            assert cost>=0
            d[u]=min(d[u],cost+d[v])
    answer=d[x]
    assert answer==claimed_distance(a,b,x,s,t),(key,answer)
    return answer

def dist(a,b,x,s,t):
    return distance_by_rank(ranktype((a,b,x,s,t)))

def root(a,b,u,v,s,t):
    return left(a,b,u,v,s)+dist(a,b,v,s,t)-dist(a,b,u,s,t)

def distance_checks():
    cases=0
    for ltouch,rtouch in product((False,True),repeat=2):
        names=[0,1,2,3]+([] if ltouch else [4])+([] if rtouch else [5])
        for perm in permutations(range(len(names))):
            R=dict(zip(names,perm)); a,b,u,v=(R[i] for i in range(4))
            s=a if ltouch else R[4]; t=v if rtouch else R[5]
            c=left(a,b,u,v,s)
            assert c>=0
            assert root(a,b,u,v,s,t)>=0
            if ltouch: assert root(a,b,u,v,s,t)==0
            cases+=1
    n=0
    for vals in permutations(range(5)):
        s,x,y,u,v=vals
        assert first_potential(s,y,u,v)<=first_potential(s,x,u,v)+K(x,y,u,v)
        n+=1
    print("rank chambers / first triangles",cases,n,"distance types",distance_by_rank.cache_info().currsize)

def raw(w):
    n=len(w); a,b=w[:2]; t,z=w[-2:]; counts=[0]*50
    def add(block,word): counts[block+TRIPLES[ranktype(word)]]+=1
    add(0,w[:3]);add(6,w[-3:])
    for i in range(1,n-3):add(12,w[i:i+3])
    for i in range(1,n-1):add(18,(a,w[i],z))
    for i in range(2,n):add(24,(a,b,w[i]))
    for i in range(1,n-1):add(30,(a,w[i],w[i+1]))
    for i in range(n-2):add(36,(w[i],t,z))
    for i in range(n-2):add(42,(w[i],w[i+1],z))
    counts[48+int(a>z)]+=1
    return counts

def Q(w):
    return sum(K(w[i],w[i+1],w[j-1],w[j])
               for i in range(len(w)-2) for j in range(i+2,len(w)))

def qroot(w,L=3,k=1):
    a=k;b=len(w)-k-1;s,t=w[a],w[b]
    return sum(root(w[i],w[i+1],w[j-1],w[j],s,t)
               for i in range(a,b+1) for j in range(i+L,b+1))

def cost(win,rank):
    # Markers 0,1,2,3 are the first, second, penultimate, last letters.
    a,s,t,z=(rank[i] for i in range(4)); x=win[-1]; X=rank[x]
    f=[]; charge=0
    def add(offset,*ids):
        f.append(offset+TRIPLES[ranktype(tuple(rank[i] for i in ids))])
    if x==0: f.append(48+int(a>z))
    if x not in (0,3):add(18,0,x,3)
    if x not in (0,1):add(24,0,1,x)
    if x not in (2,3):add(36,x,2,3)
    if x not in (0,1):charge+=int(a>s and a>X)
    if x not in (0,2,3):charge+=int(t>z and X<z)
    if len(win)>=2:
        y=win[-2];Y=rank[y]
        charge+=int(Y>X)
        if y!=0:
            add(30,0,y,x)
            charge+=int(Y>X and a<X)
        if x!=3:add(42,y,x,3)
        if y!=0 and x!=3:charge+=int(Y>X and Y>z)
    if len(win)==3:
        p,y,x=win; P,Y=rank[p],rank[y]
        add(0 if p==0 else 6 if x==3 else 12,p,y,x)
        if p!=0 and x!=3:charge+=K(P,Y,Y,X)
        if p not in (0,1) and x!=3:charge+=first_potential(s,P,Y,X)
        if p!=0 and x not in (2,3):charge+=dist(P,Y,X,s,t)
    return charge,tuple(f)

def literal_path(w):
    n=len(w); labels=(0,1)+tuple(range(4,n))+ (2,3)
    rank=dict(zip(labels,w)); v=0; f=[0]*50
    for j in range(n):
        c,fs=cost(labels[max(0,j-2):j+1],rank)
        v+=c
        for i in fs:f[i]+=1
    assert f==raw(w),(w,f,raw(w))
    d=sum(x>y for x,y in zip(w,w[1:]))
    assert v==Q(w)+d-qroot(w),(w,v,Q(w),d,qroot(w))
    return v

def canonical(p,win,order):
    ren={i:i for i in range(4)}
    for j,i in enumerate(x for x in win if x>=4):ren[i]=4+j
    return p,tuple(ren[i] for i in win),tuple(ren[i] for i in order if i in ren)

def graph(chamber):
    start=(0,(),chamber); states=[start]; index={start:0}; edges=[]; ends=[]
    for i,(p,win,order) in enumerate(states):
        if p==4:
            ends.append(i);continue
        choices=[(p+1,p,order)]
        if p==2:
            fresh=6
            assert fresh not in order
            choices.extend((p,fresh,order[:j]+(fresh,)+order[j:])
                           for j in range(len(order)+1))
        for pp,x,oo in choices:
            full=win+(x,)
            rank={v:j for j,v in enumerate(oo)}
            c,f=cost(full,rank)
            v=canonical(pp,full[-2:],oo)
            if v not in index:index[v]=len(states);states.append(v)
            edges.append((i,index[v],c,f))
    rev=defaultdict(list)
    for u,v,_,_ in edges:rev[v].append(u)
    reachable=set(ends); todo=list(ends)
    while todo:
        for u in rev[todo.pop()]:
            if u not in reachable:reachable.add(u);todo.append(u)
    assert len(reachable)==len(states)
    return states,edges,ends

def exact_graph_check(g,W):
    states,edges,ends=g;n=len(states)
    edges=[(u,v,c+sum(W[i] for i in f)) for u,v,c,f in edges]
    d=[None]*n;d[0]=0
    for iteration in range(n):
        dd=d.copy()
        for u,v,c in edges:
            if d[u] is not None and (dd[v] is None or dd[v]>d[u]+c):
                dd[v]=d[u]+c
        if dd==d:break
        d=dd
    else:
        return None
    assert all(v is not None for v in d)
    assert all(d[v]<=d[u]+c for u,v,c in edges)
    return min(d[v] for v in ends)

def decode(key):
    assert len(key)==34
    W=[0]*50
    for p,x in zip(PIVOT,key):W[p]=int(x,36)-12
    return W

def catalogue_check(path):
    out=subprocess.check_output(["node",str(path)],text=True)
    data=dict(row.split("|") for row in out.splitlines() if row.strip())
    assert len(data)==186 and OLD<=data.keys()
    data={name:decode(data[name]) for name in sorted(OLD)}
    minima={name:10**6 for name in data};counts=[0,0]
    for chamber in permutations(range(4)):
        g=graph(chamber);counts[0]+=len(g[0]);counts[1]+=len(g[1])
        for name,W in data.items():
            ans=exact_graph_check(g,W)
            assert ans is not None and ans>=0,(name,chamber,ans)
            minima[name]=min(minima[name],ans)
    print("independent exact graph",counts,"all",len(minima),"former failures PASS")
    print("minimum terminal costs",sorted(Counter(minima.values()).items()))
    print("46 labels:",",".join(sorted(minima)))

def signed_function(which,*seq):
    t=ranktype(seq); z=which+sum((i+2)*(x+3)**2 for i,x in enumerate(t))
    return z%29-14

def asymmetric_check_one(w,r,s,p,q):
    n=len(w); h=r; b=n-s; U=w[:r];V=w[b:]
    def Phi(v,G):return signed_function(1,*(U+v+G+V))
    def Psi(E,v):return signed_function(2,*(U+E+v+V))
    def delta(E,G):
        return Phi(E[1:],G)-Phi(E[:-1],G)+Psi(E,G[1:])-Psi(E,G[:-1])
    direct=0; base=0; loc=0
    for i in range(h,b-p+1):
        for j in range(i+p,b-q+1):
            E=w[i:i+p];G=w[j:j+q]
            direct+=delta(E,G)
            base+=K(E[0],E[1],G[0],G[1])
    for j in range(h+p-1,b-q+1):
        G=w[j:j+q]
        loc+=Phi(w[j-p+1:j],G)-Phi(w[h:h+p-1],G)
    for i in range(h,b-p-q+2):
        E=w[i:i+p]
        loc+=Psi(E,w[b-q+1:b])-Psi(E,w[i+p:i+p+q-1])
    assert direct==loc,(w,r,s,p,q,direct,loc)
    R=s+q-2
    leftc=rightc=near=0
    for i in range(n-2):
        for j in range(i+2,n):
            c=K(w[i],w[i+1],w[j-1],w[j])
            if i<r:leftc+=c
            elif j>=n-R:rightc+=c
            elif j-i<=p:near+=c
    assert Q(w)-base==leftc+rightc+near,(w,r,s,p,q,base)
    return direct,loc

def asymmetric_checks():
    ncases=0; rng=Random(118)
    for n in range(2,12):
        for r,s,p,q in product(range(1,4),range(1,4),range(2,5),range(2,5)):
            if r+s>n:continue
            for _ in range(8):
                w=tuple(rng.sample(range(n),n))
                asymmetric_check_one(w,r,s,p,q);ncases+=1
    for n in range(4,8):
        for w in permutations(range(n)):
            for p,q in ((2,2),(2,3),(3,2)):
                asymmetric_check_one(w,1,1,p,q);ncases+=1
    print("asymmetric telescope and complement",ncases,"exact checks")

def pareto_witness():
    lo=hi=None; count=0
    for w in permutations(range(6)):
        s,a,b,u,v,t=w
        old=K(a,b,u,v);new=root(a,b,u,v,s,t)
        if old<new and lo is None:lo=(w,old,new)
        if new<old and hi is None:hi=(w,old,new)
        count+=1
    assert lo and hi
    print("incomparability witnesses (word, literal, root)",lo,hi,"rank types",count)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--catalogue",type=Path)
    parser.add_argument("--maxn",type=int,default=8)
    args=parser.parse_args()
    distance_checks()
    count=0
    for n in range(4,args.maxn+1):
        for w in permutations(range(n)):
            literal_path(w);count+=1
    print("independent literal paths",count)
    asymmetric_checks();pareto_witness()
    if args.catalogue:catalogue_check(args.catalogue)

if __name__=="__main__":main()
