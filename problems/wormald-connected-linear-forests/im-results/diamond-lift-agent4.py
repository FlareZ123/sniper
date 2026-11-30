"""Constructive witnesses for uniform and neutral diamond expansions."""
from collections import Counter
from random import Random
from importlib.machinery import SourceFileLoader
from pathlib import Path
_t = SourceFileLoader('triangle_lift', str(Path(__file__).with_name('triangle-lift-agent4.py'))).load_module()
balanced, histogram, incidence, triangle = _t.balanced, _t.histogram, _t.incidence, _t.triangle

def gadget(i,c,a):
    p,q,s,t=range(i,i+4)
    es=[(p,s),(p,t),(q,s),(q,t),(s,t)]
    same={1:{2,4},2:{0,3},3:{0,4}}[a]
    return es,[c if j in same else 1-c for j in range(5)]

def all_edges(n,edges,col):
    out=[];colors=[];N=n
    for (u,v),c in zip(edges,col):
        es,cs=gadget(N,c,2)
        out.extend([(u,N),(v,N+1)]+es);colors.extend([c,c]+cs);N+=4
    return N,out,colors

def neutral(n,edges,col,j):
    u,v=edges[j];c=col[j];inc=incidence(n,edges)
    def size(r):
        seen={r};q=[r]
        for w in q:
            for k in inc[w]:
                if k==j or col[k]!=c:continue
                x,y=edges[k];z=y if x==w else x
                if z not in seen:seen.add(z);q.append(z)
        return len(q)
    x,y=size(u),size(v)
    assert x+y<=7
    a=y if y<=3 else 4-x
    assert 1<=a<=3
    es,cs=gadget(n,c,a)
    return n+4,edges[:j]+edges[j+1:]+[(u,n),(v,n+1)]+es,col[:j]+col[j+1:]+[c,c]+cs

def check(n,e,rng):
    c=balanced(n,e);N,E,C=all_edges(n,e,c)
    H=Counter({2:n//2,3:3*n//4,4:n//2})
    assert histogram(N,E,C)==[H,H]
    for _ in range(5):
        N,E,C=neutral(N,E,C,rng.randrange(len(E)));H[3]+=1
        assert histogram(N,E,C)==[H,H]
    N,E,C=triangle(n,e,c)
    out=E[len(e):];colors=C[len(e):]
    for (u,v),b in zip(E[:len(e)],C[:len(e)]):
        es,cs=gadget(N,b,2);out.extend([(u,N),(v,N+1)]+es);colors.extend([b,b]+cs);N+=4
    H=Counter({2:n//2,3:5*n//4,4:n//2})
    assert histogram(N,out,colors)==[H,H]

def main():
    rng=Random(423467);count=0
    k4=[(i,j) for i in range(4) for j in range(i+1,4)]
    check(4,k4,rng);check(4,[(0,1)]*3+[(2,3)]*3,rng);check(8,k4+[(u+4,v+4) for u,v in k4],rng)
    a=[e for e in k4 if e!=(0,1)]+[(0,4),(1,4)]
    b=[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5)]
    b=[e for e in b if e!=(0,1)]+[(0,6),(1,6)]
    check(12,a+[(u+5,v+5) for u,v in b]+[(4,11)],rng)
    for n in range(4,81,4):
        for _ in range(50):
            while True:
                s=list(range(n))*3;rng.shuffle(s);e=list(zip(s[::2],s[1::2]))
                if all(u!=v for u,v in e):break
            check(n,e,rng);count+=1
    print('passed',count+4,'bases; five neutral insertions each; both uniform constructions')
if __name__=='__main__':main()
