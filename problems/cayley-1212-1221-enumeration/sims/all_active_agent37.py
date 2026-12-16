#!/usr/bin/env python3
"""Exact all-active saturated triple diagrams, with distinguished or canonical cut.

All arithmetic is exact. The dynamic program adds labels in increasing order,
assigning each witness's middle token when its minimum container appears.
"""
from collections import defaultdict, Counter
from argparse import ArgumentParser
from math import factorial
from fractions import Fraction


def add_poly(d,key,p,m=1,shift=0):
    if m == 0:
        return
    q = d.get(key)
    if q is None:
        q = d[key] = [0]*(len(p)+shift)
    elif len(q)<len(p)+shift:
        q.extend([0]*(len(p)+shift-len(q)))
    for i,c in enumerate(p):
        q[i+shift] += m*c


def add_scalar(d,key,p,m=1,shift=0):
    if m:
        d[key] += m*p


def dp(N,polynomial=True):
    """Return pairs (cut-marked counts, uncut counts), each polynomial in t.

    One-frontier state (l,f): l=left event count, f=left ends with F.
    Two-frontier state (l,i,j,f): i=private left gap count, j=private right.
    Total prior tokens are 3n-1 or 3n-2 respectively, since pending roots
    have no M yet. Each non-merge insertion gets one factor t.
    """
    if polynomial:
        one={(1,True):[1]}; two={}; unit=[1]
        ad=add_poly
    else:
        one={(1,True):1}; two={}; unit=1
        ad=add_scalar
    results=[(unit,unit)]
    for n in range(1,N+1):
        finish=defaultdict(int) if not polynomial else {}
        for (l,f),p in one.items():
            ad(finish,'cut',p,3*n-1)
            if f:
                ad(finish,'uncut',p,3*n-2)
        for (l,i,j,f),p in two.items():
            ad(finish,'cut',p,i*j)
            if f:
                ad(finish,'uncut',p,i*j)
        results.append((finish.get('cut',[] if polynomial else 0),finish.get('uncut',[] if polynomial else 0)))
        if n==N:
            break
        u=defaultdict(int) if not polynomial else {}
        v=defaultdict(int) if not polynomial else {}
        for (l,f),p in one.items():
            r=3*n-1-l
            # New interval contains the old root: choose a private M gap,
            # then insert its new enclosing endpoints. Cut-adjacent left
            # marker destroys canonical-last-opening flag.
            ad(u,(l+2,f),p,l-1)
            ad(u,(l+2,False),p)
            ad(u,(l+1,f),p,r)
            # Cross old root: no adoption. Extend left, insert L in right;
            # or extend right, insert F in left (last gap makes flag True).
            for j in range(1,r+1):
                ad(v,(l+1,1,j,f),p,shift=1)
            for i in range(1,l+1):
                ad(v,(l+1,i,1,(f or i==l)),p,shift=1)
        for (l,i,j,f),p in two.items():
            # Both pending roots adopted: private markers at opposite sides.
            ad(u,(l+2,f),p,i*j)
            # Adopt only left (right): marker + endpoint extend its side;
            # opposite endpoint falls in one of the opposite private gaps.
            for h in range(1,j+1):
                ad(v,(l+2,i+2,h,f),p,i,1)
            for h in range(1,i+1):
                ad(v,(l+1,h,j+2,f),p,j,1)
        one,two=u,v
    return results


def words(n):
    """Literal witness triple words on [n], three copies of each rank."""
    counts=[3]*n; a=[]
    def go():
        if len(a)==3*n:
            yield tuple(a)
            return
        for i,c in enumerate(counts):
            if c:
                counts[i]-=1; a.append(i)
                yield from go()
                a.pop(); counts[i]+=1
    yield from go()


def literal(n):
    if n==0:
        return [1],[1],1,1
    cut=Counter(); uncut=Counter(); seen=valid=0
    for w in words(n):
        seen+=1
        pos=[[] for _ in range(n)]
        for i,a in enumerate(w): pos[a].append(i)
        F=[p[0] for p in pos]; M=[p[1] for p in pos]; L=[p[2] for p in pos]
        maxf,minl=max(F),min(L)
        if maxf>=minl:
            continue
        p=[]; bad=False
        for a in range(n):
            cs=[b for b in range(n) if F[b]<F[a] and L[a]<L[b]]
            if any(b<a for b in cs): bad=True; break
            p.append(min(cs,default=n))
        if bad: continue
        for b in range(n):
            for a in range(p[b]):
                if F[a]<M[b]<L[a]:
                    c=a
                    while c<b: c=p[c]
                    if c!=b: bad=True; break
            if bad:break
        if bad:continue
        valid+=1
        e=sum(any(F[b]<x<L[b] for b in range(a))
              for a in range(n) for x in (F[a],L[a]))
        uncut[e]+=1
        cut[e]+=minl-maxf
        # Reconstruct actual event word and check avoidance literally.
        real=[p[a] if i==M[a] else a for i,a in enumerate(w)]
        for a in range(n):
            c=Counter(real[F[a]+1:L[a]])
            assert all(v<=1 for b,v in c.items() if b>a)
    def vec(c): return [c[i] for i in range(max(c,default=0)+1)]
    return vec(cut),vec(uncut),seen,valid


def renewal_coefficients(max_length):
    """Uniform leading lower coefficients from full two-frontier excursions."""
    M=max_length-1
    prev=[Fraction(i) for i in range(2*M+2)]
    coeff=[Fraction(3)]
    for m in range(max_length-1):
        L=m+2
        coeff.append(2*prev[1]*Fraction(3,2)**L/L)
        nxt=[Fraction(0)]*max(2,len(prev)-2)
        partial=Fraction(0)
        for i in range(1,len(nxt)):
            partial+=prev[i]
            nxt[i]=i*prev[i+2]/(m+2)+partial
        prev=nxt
    return coeff


def check_renewal():
    c=renewal_coefficients(80)
    assert c[:3]==[Fraction(3),Fraction(9,4),Fraction(45,8)]
    total=sum(c[i]/Fraction(51,10)**(i+1) for i in range(80))
    assert total>1
    print('PASS exact 80-length renewal certificate: sum c_L/(51/10)^L > 1')


def main():
    parser=ArgumentParser()
    parser.add_argument('--literal',type=int,default=4)
    parser.add_argument('--poly',type=int,default=15)
    parser.add_argument('--scalar',type=int,default=50)
    args=parser.parse_args()
    check_renewal()
    vals=dp(max(args.literal,args.poly),True)
    seen=valid=0
    for n in range(args.literal+1):
        c,u,a,b=literal(n)
        assert vals[n]==(c,u),(n,vals[n],c,u)
        seen+=a;valid+=b
        print(f'n={n}: cut={c}; uncut={u}')
    print(f'PASS {seen} literal witness words, {valid} all-active saturated diagrams')
    for n in range(args.poly+1):
        c,u=vals[n]
        print(f'n={n}: total_cut={sum(c)} total_uncut={sum(u)} polynomial={u}')
    scalars=dp(args.scalar,False)
    for n in range(min(args.scalar,args.poly)+1):
        assert tuple(map(sum,vals[n]))==scalars[n]
    for n in [5,10,15,20,30,40,50,60,80,100]:
        if n<=args.scalar:
            c,u=scalars[n]; norm=(u/factorial(n))**(1/n)
            print(f'n={n}: uncut={u} factorial-root={norm:.8f} cut-ratio={c/u:.8f}')

if __name__=='__main__':
    main()
