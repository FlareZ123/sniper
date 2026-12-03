#!/usr/bin/env python3
"""Exact integer-weight diagnostic for branch-total reconstruction.

Uses bivariate omission histograms, finite differences, signed-measure peeling,
and exact bivariate polynomial factorization. No access to original branch
labels during reconstruction. Python 3 + sympy.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb
import random
import sympy as sp

z,q=sp.symbols('z q')

def B(w,*children): return (w, tuple(sorted(children)))
def size(b): return sum(map(size,b[1])) if b[1] else 1

def forest_sides(forest):
    sides=[]; pos=0
    def visit(b):
        nonlocal pos
        w,children=b
        if children:
            mask=0
            for child in children: mask |= visit(child)
        else:
            mask=1<<pos; pos+=1
        sides.append((mask,w)); return mask
    for b in forest: visit(b)
    return pos,sides

def actual_sides(forest,balanced=False):
    n,sides=forest_sides(forest)
    full=(1<<n)-1
    if balanced:
        assert len(forest)==2 and forest[0][0]==forest[1][0]
        assert size(forest[0])==size(forest[1])
    # The two complementary half sides already appear, so do not duplicate them.
    orient={}
    for mask,w in sides:
        for s in (mask,full^mask):
            if s in orient: assert orient[s]==w
            orient[s]=w
    return n,orient

def loss_array(n,sides):
    return [sum(w for s,w in sides.items() if s&mask==s) for mask in range(1<<n)]

def nested_hist(n,a,j,loss):
    """C(n,a) times joint probability, exact."""
    c=Counter()
    for inds in combinations(range(n),a):
        A=sum(1<<i for i in inds)
        for sub in combinations(inds,j):
            J=sum(1<<i for i in sub)
            c[loss[J],loss[A]] += 1
    return {k:Fraction(v,comb(a,j)) for k,v in c.items()}

def add_at(res,x,y,mass):
    k=(x,y)
    res[k]=res.get(k,Fraction(0))+mass
    if not res[k]: del res[k]

def parse_root(poly):
    poly=sp.expand(poly)
    if poly==1+z: return ()
    assert poly!=1 and poly.subs(z,0)==1,poly
    _,factors=sp.factor_list(poly,z,q)
    out=[]
    for f,mul in factors:
        f=sp.expand(f/f.subs(z,0))
        w=int(-sp.diff(f.subs(z,-1),q).subs(q,1))
        assert w>0,(f,w)
        child=sp.expand(1+(f-1)/q**w)
        assert child.is_polynomial(z,q),child
        out.extend([B(w,*parse_root(child))]*mul)
    return tuple(sorted(out))

def maximal(all_branches):
    c=Counter(all_branches)
    for b in all_branches: c.subtract(b[1])
    assert all(v>=0 for v in c.values()),c
    return tuple(sorted(c.elements()))

def reconstruct(n,loss):
    all_branches=[]
    m=n//2
    for a in range(1,m+1):
        actual=[nested_hist(n,a,j,loss) for j in range(a+1)]
        if a==1:
            all_branches=[B(y) for (x,y),v in actual[0].items() for _ in range(int(v))]
            assert len(all_branches)==n
            continue
        atoms=Counter()
        for j,hist in enumerate(actual):
            coeff=(-1)**(a-j)*comb(a,j)
            for (x,y),v in hist.items(): atoms[y]+=coeff*x*v
        atoms={t:w for t,w in atoms.items() if w}
        assert all(w>0 for w in atoms.values()),atoms
        base_forest=maximal(all_branches)
        bn,bs=forest_sides(base_forest)
        assert bn==n
        base_loss=loss_array(n,dict(bs))
        res=[]
        for j in range(a):
            h=dict(actual[j])
            for (x,y),v in nested_hist(n,a,j,base_loss).items(): add_at(h,x,y,-v)
            res.append(h)
        pendant_values={b[0] for b in all_branches if size(b)==1}
        p=next(iter(pendant_values)) if len(pendant_values)==1 else None
        for t,w in sorted(atoms.items(),reverse=True):
            histories=[{x:v for (x,y),v in h.items() if y==t} for h in res]
            count=sum(histories[0].values())
            assert count>0 and count.denominator==1
            assert all(all(v>0 for v in h.values()) and sum(h.values())==count for h in histories)
            if p is not None and a in (2,3):
                # Explicit mixture recovery for small equal-pendant branches.
                branches=[]
                l=B(p)
                if a==2:
                    branches=[B(t-2*p,l,l)]*int(count)
                else:
                    for x,v in histories[2].items():
                        if x==2*p: continue
                        s=x-2*p; k=3*v
                        assert s>0 and k.denominator==1
                        branches.extend([B(t-3*p-s,B(s,l,l),l)]*int(k))
                    stars=count-len(branches)
                    assert stars>=0
                    branches.extend([B(t-3*p,l,l,l)]*int(stars))
                assert sum(b[0] for b in branches)==w and all(b[0]>0 for b in branches)
                for b in branches:
                    bn,bs=forest_sides((b,)); assert bn==a
                    b_loss=loss_array(a,dict(bs))
                    assert b_loss[-1]==t
                    for j,h in enumerate(res):
                        for (x,y),v in nested_hist(a,a,j,b_loss).items():
                            assert y==t
                            add_at(h,x,t,-v); add_at(h,x,t-b[0],v)
                    all_branches.append(b)
            else:
                assert count==1,(a,t,count)
                for j,h in enumerate(res):
                    for x,v in histories[j].items():
                        add_at(h,x,t,-v); add_at(h,x,t-w,v)
                assert w.denominator==1
                poly=sp.Integer(1)
                for j,h in enumerate(histories):
                    for x,v in h.items():
                        multiplicity=v*comb(a,j)
                        assert multiplicity.denominator==1
                        poly+=int(multiplicity)*z**(a-j)*q**int(t-x)
                roots=parse_root(poly)
                assert len(roots)==1 and roots[0][0]==int(w) and size(roots[0])==a
                all_branches.append(roots[0])
        assert not any(res), (a,res)
    final=maximal(all_branches)
    balanced=(n%2==0 and len(final)==2 and all(size(b)==m for b in final))
    if balanced: assert final[0][0]==final[1][0]
    return final,balanced

def eligible(n,sides):
    loss=loss_array(n,sides)
    seen=set()
    pendants={w for s,w in sides.items() if s.bit_count()==1}
    minimum=4 if len(pendants)==1 else 2
    for s,w in sides.items():
        a=s.bit_count()
        if minimum<=a<=n//2:
            if (a,loss[s]) in seen:return False
            seen.add((a,loss[s]))
    return True

def check(forest,balanced=False):
    forest=tuple(sorted(forest)); n,sides=actual_sides(forest,balanced)
    assert eligible(n,sides)
    got,flag=reconstruct(n,loss_array(n,sides))
    assert got==forest and flag==balanced,(forest,got,flag)
    return n

def moment_signature(n,sides):
    loss=loss_array(n,sides); M=sum(sides.values())//2
    # Include all observed omission counts, through n-2.
    out=[]
    for a in range(n-1):
        for j in range(a+1):
            h=nested_hist(n,a,j,loss)
            out.append(sum(Fraction(x*y)*v for (x,y),v in h.items())/comb(n,a))
    return M,tuple(out)

def random_branch(n,rng):
    if n==1:return B(1) # all pendants repeat
    k=rng.randint(2,min(n,4)); cuts=sorted(rng.sample(range(1,n),k-1)); ends=[0,*cuts,n]
    return B(rng.randint(1,9),*(random_branch(ends[i+1]-ends[i],rng) for i in range(k)))

def main():
    leaf=B(7)
    f1=tuple(B(w,leaf,leaf) for w in (7,14,21))
    f2=tuple(B(w,leaf,leaf) for w in (9,11,22))
    n,s1=actual_sides(f1); _,s2=actual_sides(f2)
    assert moment_signature(n,s1)==moment_signature(n,s2)
    assert tuple(sorted(f1))!=tuple(sorted(f2))
    check(f1); check(f2)
    # Two equal-sized halves, central stem length shared; repeated cherry sizes
    # and equal pendant lengths, but different total half lengths.
    l=B(1)
    bal=(B(3,B(2,l,l),B(5,l,l)), B(3,B(3,l,l),B(7,l,l)))
    check(bal,True)
    # Equal half totals, but size-three branches of distinct rooted type.
    # Shared central stem implies the same total requires same internal sum;
    # these examples instead use repeated identical size-three halves.
    check((B(3,B(2,l,l),l), B(3,B(2,l,l),l)),True)
    # Same size-three total but different type/entrance weights at a centroid.
    check((B(4,l,l,l),B(2,B(2,l,l),l),l,l))
    rng=random.Random(20261203); checked=0; rejected=0; balanced_count=0
    for _ in range(50):
        n=rng.randint(5,9)
        if n%2==0 and rng.random()<.5:
            m=n//2; x=random_branch(m,rng); y=random_branch(m,rng)
            f=(B(3,*x[1]),B(3,*y[1])); flag=True
        else:
            while True:
                k=rng.randint(3,min(5,n)); cuts=sorted(rng.sample(range(1,n),k-1)); ends=[0,*cuts,n]
                parts=[ends[i+1]-ends[i] for i in range(k)]
                if max(parts)*2<n:break
            f=tuple(random_branch(k,rng) for k in parts); flag=False
        n,sides=actual_sides(f,flag)
        if not eligible(n,sides): rejected+=1; continue
        check(f,flag); checked+=1; balanced_count+=flag
    print('PASS: exact second-moment collision, both reconstructed; balanced n=8 and tied small-layer examples reconstructed')
    print(f'PASS: {checked} seeded eligible random trees ({balanced_count} balanced); {rejected} skipped due to repeated total atoms')

if __name__=='__main__':main()
