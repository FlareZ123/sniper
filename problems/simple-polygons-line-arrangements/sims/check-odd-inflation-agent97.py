"""Exact finite checks for the all-odd marked-line inflation theorem.

The proof of unbounded inflation is in the manuscript. The optional rational
realization demo is a diagnostic only, not a substitute for that proof.
"""
from fractions import Fraction as F
from itertools import combinations
import argparse

PATCHES = {3: ((-4,3,1),2,0), 7: ((-2,1,2,-4,-9,-5,-3),0,1)}
SEED3 = (0,1,0)
SEED7 = (-2,7,0,3,-8,-7,0)

def lines(b):
    return [(F(i),F(bi)) for i,bi in enumerate(b)]

def orders(L):
    n=len(L)
    assert len({a for a,b in L})==n
    out=[]
    for i,(a,b) in enumerate(L):
        x=[(F(d-b,a-c),j) for j,(c,d) in enumerate(L) if j!=i]
        assert len({v for v,j in x})==n-1
        out.append([j for v,j in sorted(x)])
    return out

def key(i,j):
    return tuple(sorted((i,j)))

def pair(row):
    assert len(row)%2==0
    return list(zip(row[::2],row[1::2]))

def graph_parts(edges,terminals=frozenset()):
    adj={}
    for u,v in edges:
        assert u!=v
        adj.setdefault(u,[]).append(v)
        adj.setdefault(v,[]).append(u)
    assert terminals<=set(adj)
    assert all(len(v)==(1 if u in terminals else 2) for u,v in adj.items())
    seen=set();parts=[]
    for u in adj:
        if u in seen:continue
        comp={u};todo=[u]
        while todo:
            for v in adj[todo.pop()]:
                if v not in comp:comp.add(v);todo.append(v)
        seen|=comp;parts.append(comp)
    return sorted(parts,key=len,reverse=True)

def alternating(L):
    o=orders(L)
    edges=[e for i,row in enumerate(o) for e in pair([key(i,j) for j in row])]
    parts=graph_parts(edges)
    assert set.union(*parts)==set(combinations(range(len(L)),2))
    return parts

def side_signs(L,i):
    o=orders(L)
    return [(1 if L[j][0]>L[i][0] else -1)*(1 if o[j].index(i)%2==0 else -1)
            for j in o[i]]

def bads(s):
    return [i for i,(a,b) in enumerate(pair(s)) if a==b]

def check_seed(b,deficit):
    L=lines(b)
    parts=alternating(L);n=len(L)
    assert list(map(len,parts))==([n*(n-1)//2-3,3] if deficit else [n*(n-1)//2])
    if deficit:assert all(0 not in v for v in parts[1])
    assert len(bads(side_signs(L,0)))==1
    print("seed",n,list(map(len,parts)),"mark 0 signs",side_signs(L,0))

def check_patch(t):
    b,eb,want=PATCHES[t]
    L=lines(b);o=orders(L);edges=[]
    rowpartners=[]
    for r,e in [(-1,0),(-2,eb)]:
        other=[i for i in range(t) if i!=e]
        p=pair(other)
        rowpartners.append({a:c for a,c in p+[(c,a) for a,c in p]})
        edges += [((r,a),(r,c)) for a,c in p]
    for i,row in enumerate(o):
        edges+=pair([(-1,i)]+[key(i,j) for j in row]+[(-2,i)])
    terms={(-1,0),(-2,eb)}
    parts=graph_parts(edges,terms)
    assert len(parts)==1 and len(parts[0])==2*t+t*(t-1)//2
    assert parts[0]==set(combinations(range(t),2))|{(r,i) for r in (-1,-2) for i in range(t)}
    # Marked copy zero; A0 points above. At B0 it is external below
    # (eb=0), or goes toward a higher label, above (eb=t-1).
    signs=[1]+[1 if (o[j].index(0)+1)%2==0 else -1 for j in o[0]]+[-1 if eb==0 else 1]
    assert len(bads(signs))==want
    print("patch",t,"path vertices",len(parts[0]),"mark 0 signs",signs)

def inflate(L,mark,deficit):
    n=len(L);m=n//2
    o=orders(L);sides=side_signs(L,mark);bad=bads(sides)
    assert len(bad)==m%2
    r=bad[0] if bad else 0
    q=2*r;la,lb=o[mark][q:q+2]
    a,b=L[mark]
    xA=(L[la][1]-b)/(a-L[la][0])
    xB=(L[lb][1]-b)/(a-L[lb][0])
    P=(xA+xB)/2
    sign=sides[q];t=3 if m%2 else 7
    pts=lines(PATCHES[t][0])
    rad=max(abs((d-b0)/(a0-c)) for (a0,b0),(c,d) in combinations(pts,2))
    delta=(xB-xA)/(4*(1+rad))
    others=L[:mark]+L[mark+1:]
    # Halve epsilon until the geometric strict order conditions, component
    # sizes and mark condition are verified with exact arithmetic.
    eps=F(1)
    for it in range(1000):
        eps/=2
        copies=[(a+sign*eps*s,b+sign*eps*(delta*c-s*P)) for s,c in pts]
        new=others+copies
        try:
            parts=alternating(new)
            newmark=len(others)
            nn=len(new);N=nn*(nn-1)//2
            if list(map(len,parts))!=([N-3,3] if deficit else [N]):continue
            if len(bads(side_signs(new,newmark)))!=(nn//2)%2:continue
            if deficit and any(newmark in v for v in parts[1]):continue
            return new,newmark
        except AssertionError:continue
    raise AssertionError("demo epsilon search failed")

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--demo",type=int,default=0,help="number of rational inflations per seed")
    args=parser.parse_args()
    check_seed(SEED3,False);check_seed(SEED7,True)
    check_patch(3);check_patch(7)
    for b,deficit in [(SEED3,False),(SEED7,True)]:
        L=lines(b);mark=0
        for _ in range(args.demo):
            L,mark=inflate(L,mark,deficit)
            print("demo",len(L),list(map(len,alternating(L))))
    print("ALL CHECKS PASS")
if __name__=="__main__":main()
