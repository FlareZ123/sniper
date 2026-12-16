#!/usr/bin/env python3
"""Exact necessary residue-domain certificate for pure primitive W2, p^a q r.

Frequency rank = compressed p-order exponent; low two mask bits are the
thin q,r coordinates. All arithmetic is finite integer/set arithmetic.
This is not a census of graphs and does not require bounded prime powers.
"""
from itertools import product

# state (first grade, second grade, line type): 0 scalar, 1 sheet 0,
# 2 sheet 1, 3 mixed. Origin has the constant mixed line in grade zero.
ST = [(a,b,t) for a in range(1,5) for b in range(a,5)
      for t in ([0] if a == b else [1,2,3])] + [(0,1,3),(0,2,3)]
NZ = (1 << (len(ST)-2)) - 1
OR = (1 << (len(ST)-2)) | (1 << (len(ST)-1))


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length()-1
        x -= l


def pick(x, pred):
    return sum(1 << i for i in bits(x) if pred(ST[i]))


def shape(s,d):
    a,b,t = s
    return 0 if d<a else 4 if d>=b else t


def proj(t):
    return (0,1,2,3,3)[t]


def pure(t):
    return (0,1,2,0,3)[t]


def parts(a=(0,)):
    if len(a)==4:
        yield a
    else:
        for k in range(max(a)+2):
            yield from parts(a+(k,))


def refines(a,b):
    return all(a[i]!=a[j] or b[i]==b[j]
               for i in range(4) for j in range(i))


def signatures(p):
    # Diagonal blocks fix the ORDERED pair of residues of Rhat, Shat.
    # Mixed lines permit either orientation as a necessary relaxation.
    out=[]
    for a,b,t in ST[:-2]:
        x,y=p[a-1],p[b-1]
        v=1 << (4*y+x if t==2 else 4*x+y)
        if t==3:
            v |= 1 << (4*y+x)
        out.append(v)
    return out


def triples():
    ps=list(parts()); assert len(ps)==15
    sg={p:signatures(p) for p in ps}
    for pp in product(ps,repeat=3):
        if any(refines(pp[(i+1)%3],pp[i]) and
               refines(pp[(i+2)%3],pp[i]) for i in range(3)):
            continue  # no greatest residue partition in a no-grid example
        yield pp, tuple(sg[p] for p in pp)


def cell(x,m):
    return 4*x+m


def unitmask(c,P):
    return (c%4) | (4 if c//4==P else 0)


def sumcells(a,b):
    x,u=divmod(a,4); y,v=divmod(b,4)
    hi=max(x,y); lo=0 if x==y else hi
    return [cell(z,w) for z in range(lo,hi+1) for w in range(4)
            if w&(u^v)==u^v and w&~(u|v)==0]


def specs():
    # case 0: coatom A misses p; B has p-unit, thin mask 0,1,2.
    # case 1: A misses r (swap q,r if necessary); B has r-unit.
    # x is the nonunit rank of A in case 0 and rank of B in case 1.
    for case in range(2):
        for P in range(1,6):
            for x,c,d,g,bm,gm in product(range(P+1),range(P),range(P),
                                          range(P),range(4),range(1,4)):
                if g==0 and gm!=3:
                    continue  # last grade not on a primary axis
                if case==0 and (bm==3 or x==P):
                    continue
                if case==1 and (bm<2 or (bm==3 and x==P)):
                    continue
                if set((0,P,x,c,d,g))!=set(range(P+1)):
                    continue  # compress only distinct retained ranks
                A,B=(cell(x,3),cell(P,bm)) if case==0 else (cell(P,1),cell(x,bm))
                yield case,P,A,B,cell(c,1),cell(d,2),cell(g,gm)


def setup(spec):
    case,P,A,B,C,D,G=spec
    n=4*(P+1); E=cell(P,0)
    domains=[OR]+[NZ]*(n-1)
    # Each witness has a projection on the given sheet at degree one;
    # coatom witnesses are pure0. Any unit-containing first block has
    # the designated pure coordinate by degree two (no-grid upgrade).
    witnesses=[(A,0,True),(B,0,unitmask(B,P).bit_count()==2),
               (C,1,False),(D,1,False),(E,1,False)]
    for c in range(1,n):
        um=unitmask(c,P); m=c%4
        def admissible(z):
            a,b,t=z
            if um and a==1 and t==3 and b!=2:
                return False
            if um.bit_count()>=2 and a==1 and t!=1:
                return False
            if um.bit_count()==3:
                return z==(2,3,1)
            if m==0 or (c//4==0 and m.bit_count()==1):
                if b>3 or proj(shape(z,2))!=3:
                    return False
                if c//4==0 and m.bit_count()==1 and a==b:
                    return False  # scalar entire thin axis -> grid
            return True
        domains[c]=pick(domains[c],admissible)
    for c,s,ispure in witnesses:
        domains[c]=pick(domains[c],lambda z: proj(shape(z,1))&(1<<s)
                        and (not ispure or shape(z,1)==1))
    domains[G]=pick(domains[G],lambda z:z[1]==4 and z[0]<4)
    # Min-plus closure gives ONLY guaranteed projections/pure vectors.
    # No upper bound on the unselected first supports is assumed.
    pp=[[9,9] for _ in range(n)]; uu=[[9,9] for _ in range(n)]
    pp[0]=[0,0]; uu[0]=[2,2]
    for c,s,ispure in witnesses:
        pp[c][s]=1
        uu[c][s]=min(uu[c][s],1 if ispure else 2)
    sums=[(a,b,sumcells(a,b)) for a in range(n) for b in range(a,n)]
    changed=True
    while changed:
        changed=False
        for a,b,targets in sums:
            for s in range(2):
                v=pp[a][s]+pp[b][s]
                u=min(uu[a][s]+pp[b][s],pp[a][s]+uu[b][s])
                if v>4 and u>4:
                    continue
                for c in targets:
                    if v<pp[c][s]:
                        pp[c][s]=v; changed=True
                    if u<uu[c][s]:
                        uu[c][s]=u; changed=True
    for c in range(n):
        def admits(z):
            for d in range(5):
                sh=shape(z,d)
                for s in range(2):
                    if pp[c][s]<=d and not proj(sh)&(1<<s):
                        return False
                    if uu[c][s]<=d and not pure(sh)&(1<<s):
                        return False
            return True
        domains[c]=pick(domains[c],admits)
    if not all(domains):
        return None
    # All selected blocks in a prime fiber have the same eigenvalue
    # residue multiset; ignore comparisons involving the principal label.
    fibers=[]
    for m in range(4):
        f=tuple(cell(x,m) for x in range(P+1) if cell(x,m))
        if len(f)>1:
            fibers.append((0,f))
    for x,i,k in product(range(P+1),range(2),range(2)):
        m=k<<(1-i); a=cell(x,m); b=cell(x,m|(1<<i))
        if a:
            fibers.append((i+1,(a,b)))
    return domains,fibers


def union(d,sg):
    u=0
    for i in bits(d):
        u|=sg[i]
    return u


def consistent(data,sg,P):
    d,fibers=data; d=d[:]
    changed=True
    while changed:
        changed=False
        for r,cs in fibers:
            common=0xffff
            for c in cs:
                common &= union(d[c],sg[r])
            if not common:
                return False
            for c in cs:
                new=sum(1<<i for i in bits(d[c]) if sg[r][i]&common)
                if not new:
                    return False
                if new!=d[c]:
                    d[c]=new; changed=True
        # All actual p-unit frequencies are the four top-rank masks.
        # If their only possible unordered residue pair is one common
        # pair, the uniform-residue slab theorem excludes this branch.
        u=set()
        for m in range(4):
            for sig in bits(union(d[cell(P,m)],sg[0])):
                a,b=divmod(sig,4); u.add(tuple(sorted((a,b))))
        if len(u)<=1:
            return False
    return True


def main():
    ts=list(triples()); count=[0,0]; tests=[0,0]; surv=[]
    for spec in specs():
        case,P,*_=spec; data=setup(spec)
        if data is None:
            continue
        count[case]+=1
        for pp,sg in ts:
            missing=0 if case==0 else 2
            if pp[missing][0]!=pp[missing][1]:
                continue  # pure coatom first vs pure primitive second
            tests[case]+=1
            if consistent(data,sg,P):
                surv.append((spec,pp))
    print('nonempty rank specs by case:',count)
    print('residue tests by case:',tests)
    print('survivors:',len(surv))
    assert count==[238,82] and tests==[163982,56498] and not surv
    print('PASS: pure primitive W2 with d=4 excluded at arbitrary p exponent.')


if __name__=='__main__':
    main()
