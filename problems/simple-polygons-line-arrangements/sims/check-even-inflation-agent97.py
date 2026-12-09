"""Exact finite checks for the all-even five-line inflation proof."""
from fractions import Fraction as F
from itertools import combinations
import argparse

PATCHES={
    0:((-6,1,-1,3,-2),3),
    1:((1,-5,-2,3,5),1),
}
LOCAL_MATE=(2,3,0,1,5,4)
SEEDS=[
    ((-6,3,-10,6),(2,3,0,1),1),
    ((9,3,-5,-2,7,5),(4,2,1,5,0,3),3),
]

def lines(b):
    return [(F(i),F(bi)) for i,bi in enumerate(b)]
def key(i,j):
    return tuple(sorted((i,j)))
def pairs(row):
    assert len(row)%2==0
    return list(zip(row[::2],row[1::2]))
def orders(L):
    n=len(L)
    assert len({a for a,b in L})==n
    out=[]
    for i,(a,b) in enumerate(L):
        xx=[((d-b)/(a-c),j) for j,(c,d) in enumerate(L) if j!=i]
        assert len({x for x,j in xx})==n-1
        out.append([j for x,j in sorted(xx)])
    return out
def one_component(edges,expected,terminals=frozenset()):
    adj={}
    for u,v in edges:
        assert u!=v
        adj.setdefault(u,[]).append(v);adj.setdefault(v,[]).append(u)
    assert set(adj)==expected
    assert all(len(v)==(1 if u in terminals else 2) for u,v in adj.items())
    u=next(iter(adj));seen={u};todo=[u]
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen:seen.add(v);todo.append(v)
    assert seen==expected
def bad_pairs(s):
    return [i for i,(x,y) in enumerate(pairs(s)) if x==y]
def valid_mate(mate,n):
    assert len(mate)==n and all(0<=j<n and j!=i and mate[j]==i for i,j in enumerate(mate))
def check_full(L,mate,mark,show=False):
    n=len(L);valid_mate(mate,n);o=orders(L)
    act=[row.index(mate[i])%2 for i,row in enumerate(o)]
    assert not any(act[i] and act[mate[i]] for i in range(n))
    rr=[[j for j in row if j!=mate[i]] for i,row in enumerate(o)]
    edges=[e for i,row in enumerate(rr) for e in pairs([key(i,j) for j in row])]
    one_component(edges,{(i,j) for i,j in combinations(range(n),2) if mate[i]!=j})
    s=[(1 if L[j][0]>L[mark][0] else -1)*(1 if rr[j].index(mark)%2==0 else -1) for j in rr[mark]]
    p=o[mark].index(mate[mark])//2
    assert act[mark] and bad_pairs(s)==([p] if n%4==0 else [])
    if show:print("seed",n,"active",act,"mark",mark,"signs",s)
    return o,rr,s,p
def check_patch(par):
    b,mark=PATCHES[par];mate=LOCAL_MATE;t=5;J=5
    L=lines(b);orders(L);assert len(set(b))==5
    o=[]
    for i,(a,bi) in enumerate(L):
        xx=[((d-bi)/(a-c),j) for j,(c,d) in enumerate(L) if j!=i]+[(F(0),J)]
        assert len({x for x,j in xx})==5
        o.append([j for x,j in sorted(xx)])
    o.append(sorted(range(t),key=lambda j:b[j]))
    valid_mate(mate,6)
    pos=lambda i,j:o[i].index(j)+(i!=J)
    act=[pos(i,mate[i])%2 for i in range(6)]
    assert not any(act[i] and act[mate[i]] for i in range(6))
    edges=[];eb=4 if par==0 else 0;rp=[]
    for r,e in [(-1,0),(-2,eb)]:
        row=[i for i in range(t) if i!=e]
        pp=pairs(row);rp.append({a:c for a,c in pp+[(c,a) for a,c in pp]})
        edges += [((r,a),(r,c)) for a,c in pp]
    rr=[[j for j in row if j!=mate[i]] for i,row in enumerate(o)]
    for i,row in enumerate(rr):
        v=[key(i,j) for j in row]
        if i!=J:v=[(-1,i)]+v+[(-2,i)]
        edges+=pairs(v)
    expected={(i,j) for i,j in combinations(range(6),2) if mate[i]!=j}|{(r,i) for r in (-1,-2) for i in range(t)}
    assert len(expected)==22
    one_component(edges,expected,{(-1,0),(-2,eb)})
    i=mark
    left=1 if i==0 or rp[0][i]<i else -1
    right=(1 if eb==4 else -1) if i==eb else (1 if rp[1][i]>i else -1)
    s=[left]+[(1 if j==J or j>i else -1)*(1 if (rr[j].index(i)+(j!=J))%2==0 else -1)
              for j in rr[i]]+[right]
    p=pos(i,mate[i])//2
    assert act[i] and bad_pairs(s)==([p] if par==0 else [])
    print("patch",par,"active",act,"mark",mark,"signs",s,"22-vertex path")
def inflate(L,mate,mark):
    n=len(L);o,rr,s,p=check_full(L,mate,mark);i=mark;j=mate[i]
    la,lb=rr[i][2*p:2*p+2]
    a,b=L[i];c,d=L[j]
    x0=(d-b)/(a-c)
    xA=(L[la][1]-b)/(a-L[la][0]);xB=(L[lb][1]-b)/(a-L[lb][0])
    assert xA<x0<xB
    sign=s[2*p];C=1/(sign*(c-a))
    bv,mi=PATCHES[(n//2)%2];pts=lines(bv)
    rad=max(abs((d0-b0)/(a0-c0)) for (a0,b0),(c0,d0) in combinations(pts,2))
    delta=min(x0-xA,xB-x0)/(2*(1+rad))
    others=L[:i]+L[i+1:];oldidx=lambda h:h-(h>i)
    newmate=[None]*(n+4)
    for k in range(n):
        if k not in (i,j):newmate[oldidx(k)]=oldidx(mate[k])
    f=lambda h:len(others)+h if h<5 else oldidx(j)
    for h in range(6):newmate[f(h)]=f(LOCAL_MATE[h])
    newmark=f(mi);eps=F(1)
    for _ in range(1000):
        eps/=2
        if any(1+eps*s0*C<=0 for s0,b0 in pts):continue
        copies=[(a+sign*eps*s0/(1+eps*s0*C),b+sign*eps*(delta*b0-s0*x0)/(1+eps*s0*C)) for s0,b0 in pts]
        new=others+copies
        try:
            check_full(new,newmate,newmark)
            return new,newmate,newmark
        except AssertionError:continue
    raise AssertionError("demo epsilon search failed")
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--demo",type=int,default=0)
    args=parser.parse_args()
    for b,mate,mark in SEEDS:check_full(lines(b),mate,mark,True)
    check_patch(0);check_patch(1)
    for b,mate,mark in SEEDS:
        L=lines(b)
        for _ in range(args.demo):
            L,mate,mark=inflate(L,mate,mark)
            print("demo",len(L),len(L)*(len(L)-2)//2)
    print("ALL CHECKS PASS")
if __name__=="__main__":main()
