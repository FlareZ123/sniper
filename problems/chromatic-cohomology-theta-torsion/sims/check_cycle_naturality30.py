#!/usr/bin/env python3
"""Exact torsion-generator maps under same-minimum cap tightening.

Uses actual integer relation columns. Unit-pivot elimination keeps the
uneliminated original row generators; on the one residual torsion block a
Smith decomposition with transformation matrices supplies a literal torsion
generator. Its image in a tighter cap box is tested by adjoining that element
as an extra relation and checking that it kills the entire target torsion,
without changing free rank. This is stronger than comparing Smith orders.
"""
from collections import defaultdict,deque
from itertools import product
import math
import random
from sympy import ZZ,Matrix
from sympy.polys.matrices import DomainMatrix
from sympy.polys.matrices.normalforms import smith_normal_decomp
from check_mixed_cycle_caps30 import diagonal_columns,unit_smith,predicted_unscaled


def residual_blocks(n,columns):
    """Eliminate unit relations by substituting the pivot row generator.
    Remaining row generators still represent the same original monomials.
    """
    cols={j:dict(c) for j,c in enumerate(columns) if c};inc=defaultdict(set);todo=deque()
    for j,c in cols.items():
        for i,x in c.items():
            inc[i].add(j)
            if abs(x)==1:todo.append((i,j))
    while todo:
        i,j=todo.popleft();p=cols.get(j)
        if p is None or abs(p.get(i,0))!=1:continue
        s=p[i];others=list(inc[i]-{j})
        for r in p:inc[r].discard(j)
        del cols[j]
        for k in others:
            c=cols[k];z=c.pop(i)*s;inc[i].discard(k)
            for r,x in p.items():
                if r==i:continue
                v=c.get(r,0)-z*x
                if v:
                    c[r]=v;inc[r].add(k)
                    if abs(v)==1:todo.append((r,k))
                elif r in c:
                    del c[r];inc[r].discard(k)
            if not c:del cols[k]
    unseen=set(cols)
    while unseen:
        j=unseen.pop();cs={j};rs=set();stack=[j]
        while stack:
            k=stack.pop()
            for r in cols[k]:
                if r in rs:continue
                rs.add(r)
                for ell in inc[r]:
                    if ell not in cs:cs.add(ell);unseen.discard(ell);stack.append(ell)
        rs=sorted(rs);cs=sorted(cs)
        yield rs, [[cols[k].get(r,0) for k in cs] for r in rs]


def torsion_generator(n,columns,order):
    found=[]
    for rs,mat in residual_blocks(n,columns):
        if len(rs)==1:
            d=math.gcd(*mat[0])
            if d>1:found.append((d,{rs[0]:1}))
            continue
        D,U,V=smith_normal_decomp(DomainMatrix.from_Matrix(Matrix(mat)).convert_to(ZZ))
        D=D.to_Matrix();U=U.to_Matrix()
        for i in range(min(D.shape)):
            d=abs(int(D[i,i]))
            if d>1:
                x=U.inv()[:,i]
                assert all(z.q==1 for z in x)
                found.append((d,{r:int(v) for r,v in zip(rs,x) if v}))
    assert len(found)==1 and found[0][0]==order,found
    return found[0][1]


def rows_at(caps,g):
    # The same deterministic product ordering as diagonal_columns.
    return [r for r in product(*(range(c) for c in caps)) if sum(r)==g]


def check_source(m,caps):
    T=predicted_unscaled(m,caps)
    if not T:return 0,0
    g,b=T;rows=rows_at(caps,g)
    n,cols=diagonal_columns(m,caps)[g]
    assert n==len(rows)
    gen=torsion_generator(n,cols,b)
    # Verify the source generator itself is nontrivial and generates all T.
    free,tors=unit_smith(n,cols)
    assert tors==(b,) and unit_smith(n,cols+[gen])==(free,())
    a=min(caps);tests=0;even_insert=0
    for v,c in enumerate(caps):
        if c<=a:continue
        # All lower caps with unchanged minimum, not only top-cap lowering.
        for k in range(a,c):
            tgt=list(caps);tgt[v]=k;tgt=tuple(tgt)
            assert predicted_unscaled(m,tgt)==T
            target_rows=rows_at(tgt,g);ix={r:i for i,r in enumerate(target_rows)}
            nn,cc=diagonal_columns(m,tgt)[g]
            assert nn==len(target_rows)
            img={ix[rows[i]]:x for i,x in gen.items() if rows[i] in ix}
            ff,tt=unit_smith(nn,cc)
            assert tt==(b,)
            assert unit_smith(nn,cc+[img])==(ff,()),(m,caps,tgt,g,b,gen,img)
            tests+=1
            if c==m:
                marks=[i for i,z in enumerate(caps) if z<m]
                prev=max((i for i in marks if i<v),default=marks[-1]-len(caps))
                nxt=min((i for i in marks if i>v),default=marks[0]+len(caps))
                if (v-prev)%2 and (nxt-v)%2:even_insert+=1
    return tests,even_insert


def main():
    rng=random.Random(301221)
    cases=[]
    for m in range(4,8):
        for a in range((m+3)//2,m):
            # Both odd subgaps (root in an even gap), and the other parity.
            for marks in ((0,1,2),(0,1,2,3)):
                caps=tuple(a if i in marks else m for i in range(5))
                cases.append((m,caps))
            for _ in range(3):
                c=tuple(rng.randint(a,m) for i in range(5))
                if predicted_unscaled(m,c) and max(c)>min(c):cases.append((m,c))
    for m in (4,5):
        a=m-1
        for marks in ((0,1,2),(0,1,2,3),(0,2,4,5,6)):
            c=tuple(a if i in marks else m for i in range(7))
            if math.prod(c)<=20000 and predicted_unscaled(m,c):cases.append((m,c))
    seen=set();sources=maps=even=0
    for m,c in cases:
        if (m,c) in seen:continue
        seen.add((m,c))
        x,y=check_source(m,c);sources+=1;maps+=x;even+=y
        print('PASS',m,c,x,y,flush=True)
    print('FINAL PASS',sources,'sources',maps,'exact generator maps',even,'odd+odd refinements',flush=True)


if __name__=='__main__':main()
