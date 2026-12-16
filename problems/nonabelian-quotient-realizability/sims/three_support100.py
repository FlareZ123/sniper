#!/usr/bin/env python3
"""Construct three-supported quotient permutations in inversion extensions.
Cyclic kernel specialization, with t=0 or m/2. All arithmetic exact.
Run without arguments for exhaustive normalized construction through m=64.
"""
from math import gcd
from itertools import product


def distribute(total, bounds):
    """Integer intervals [lo,hi]."""
    out = [lo for lo, hi in bounds]
    left = total-sum(out)
    assert 0 <= left <= sum(hi-lo for lo,hi in bounds)
    for i,(lo,hi) in enumerate(bounds):
        x = min(left,hi-lo); out[i] += x; left -= x
    assert left == 0
    return out


def mix_intervals(total, caps, steps):
    """Entries 0..cap or multiples of a common step. Pure components last.
    Caller guarantees the continuous interval bridges the step.
    """
    step = steps[0][0] if steps else 1
    assert all(s == step for s,c in steps)
    C = sum(caps); P = sum(c for s,c in steps)
    p = max(0, (total-C+step-1)//step)
    assert p <= P and p*step <= total
    a = distribute(total-p*step, [(0,c) for c in caps])
    b = distribute(p, [(0,c) for s,c in steps])
    return a, [step*v for v in b]


def even_alloc(q,d,L,kind,b):
    """L=cross-pairs (split), half cross-pairs (other two cases).
    Return local (k,b); k counts crossing pairs.
    """
    assert q > 0 and L > 0 and b%2 == 0
    if kind == 0: # t=0
        unit, maxL, factor, purestep, purecap = 1,d,1,d,1
    elif kind == 1: # t in <a>, nonzero
        unit, maxL, factor, purestep, purecap = 2,d//2,1,d//2,2
    else: # t outside <a>
        unit, maxL, factor, purestep, purecap = 2,d,2,d,2
    # Half-count capacity in active component.
    cap = (lambda ell: factor*(d-ell)) if kind != 1 else (lambda ell: d-2*ell)
    n = min(q,L)
    ell = distribute(L,[(1,maxL)]*n)
    active,pure = mix_intervals(b//2,[cap(l) for l in ell],[(purestep,purecap)]*(q-n))
    return [(unit*l,2*v) for l,v in zip(ell,active)]+[(0,2*v) for v in pure]


def alloc(q,d,k,b,kind):
    if kind == 0:
        if b%2 == 0: return even_alloc(q,d,k,kind,b)
        return [(0,d)]+even_alloc(q-1,d,k,kind,b-d)
    if kind == 1:
        h=d//2
        if k%2 == 0: return even_alloc(q,d,k//2,kind,b)
        if k < 2*q-1:
            ko=1; ls=[1]*((k-1)//2)
        else:
            ko=max(1,k-(q-1)*d)
            ls=distribute((k-ko)//2,[(1,h)]*(q-1))
        assert ko%2 and 1 <= ko <= h
        a,p=mix_intervals((b-h)//2,[h-ko]+[d-2*l for l in ls],[(h,2)]*(q-1-len(ls)))
        return [(ko,h+2*a[0])]+[(2*l,2*v) for l,v in zip(ls,a[1:])]+[(0,2*v) for v in p]
    assert k%2 == 0
    L=k//2
    if b%2 == 0: return even_alloc(q,d,L,kind,b)
    if L < q:
        # Reserve a pure component for the odd d or 3d contribution.
        ls=[1]*L
        a,p=mix_intervals((b-d)//2,[2*(d-1)]*L,[(d,1)]+[(d,2)]*(q-1-L))
        return [(0,d+2*p[0])]+[(2*l,2*v) for l,v in zip(ls,a)]+[(0,2*v) for v in p[1:]]
    lo=max(1,L-(q-1)*d)
    assert lo <= d//2
    ls=distribute(L-lo,[(1,d)]*(q-1))
    a,p=mix_intervals((b-d)//2,[d-2*lo]+[2*(d-l) for l in ls],[])
    return [(2*lo,d+2*a[0])]+[(2*l,2*v) for l,v in zip(ls,a[1:])]


def local(d,k,b,kind):
    """Rows: 0=U,1=V; for kind 2, rows 0,1,2,3=U0,V0,U1,V1.
    Return all edges as a dictionary. Label 0=identity,1=a,2=s.
    """
    rows=4 if kind==2 else 2
    edges={}
    def move(z,label):
        row,x=z
        if label==0: return z
        if label==1: return (row,(x+(1 if row%2==0 else -1))%d)
        if kind==2: return ((row+1)%4,x)
        return (1-row,(x+(d//2 if kind==1 and row==1 else 0))%d)
    def cycle(z, labels):
        start=z
        for label in labels:
            assert z not in edges, (d,k,b,kind,z)
            y=move(z,label);edges[z]=(y,label);z=y
        assert z==start,(d,k,b,kind,start,z)
    if not k:
        assert b%d==0 and b//d<=rows
        for row in range(b//d):cycle((row,0),[1]*d)
    elif kind==0:
        assert b%2==0
        j=b//2
        cycle((0,0),[1]*j+[2]+[1]*j+[2])
        for i in range(j+1,j+k):cycle((0,i),[2,2])
    elif kind==1:
        h=d//2
        if k%2==0:
            j=b//2;u=j//2;v=j-u
            cycle((0,0),[1]*u+[2]+[1]*u+[2]+[1]*v+[2]+[1]*v+[2])
            for i in range(v+1,v+k//2):cycle((0,i),[2]*4)
        else:
            v=(b-h)//2
            seq=[2]+[1]*v+[2]
            # Current upper vertex is h-v. Replace selected a steps by s,s,a,s,s.
            detour={h+u for u in range(1,k-1,2)}
            for i in range(h-v,d):seq.extend([2,2,1,2,2] if i in detour else [1])
            cycle((0,0),seq)
    else:
        l=k//2
        if b%2==0:
            j=min(d-l,b//2);w=b//2-j
            cycle((0,0),[1]*j+[2]+[1]*j+[2]+[1]*w+[2]+[1]*w+[2])
            for i in range(max(j,w)+1,max(j,w)+l):cycle((0,i),[2]*4)
        else:
            M=(b-d)//2
            ds=[d-(2*l-1)]+[1]*(2*l-1)
            ms=distribute(M,[(0,ds[(i+1)%(2*l)]-1) for i in range(2*l)])
            seq=[]
            for di,mi in zip(ds,ms):seq.extend([1]*(di+mi)+[2]+[1]*mi+[2])
            cycle((0,0),seq)
    for row in range(rows):
        for x in range(d):
            if (row,x) not in edges: edges[(row,x)]=((row,x),0)
    assert len(edges)==rows*d and len({y for y,label in edges.values()})==rows*d
    assert sum(label==1 for y,label in edges.values())==b
    assert sum(label==2 for y,label in edges.values())==2*k
    return edges


def signed_arithmetic(m,a,t,k,b):
    """Brute signed split on count of a in the two layers."""
    if k==0:return b*a%m==0
    if k==m:return b==0
    return any(((b-2*x)*a+k*t)%m==0 for x in range(max(0,b-(m-k)),min(b,m-k)+1))


def formula(m,a,t,k,b):
    d=m//gcd(m,a)
    if not k:return b%d==0
    if k==m:return b==0
    if t==0:
        return b%2==0 or (d%2==1 and d<=b<=2*(m-k)-d)
    if t%gcd(m,a)==0:
        h=d//2
        if k%2==0:return b%2==0
        return b%2==h%2 and h<=b<=2*(m-k)-h
    return k%2==0 and (b%2==0 or (d%2==1 and d<=b<=2*(m-k)-d))


def construct(m,a,t,k,b):
    assert 0<a<m and 0<=k<=m and 0<=b<=2*(m-k) and formula(m,a,t,k,b)
    d=m//gcd(m,a)
    kind=0 if t==0 else 1 if t%gcd(m,a)==0 else 2
    ker=d*(2 if kind==2 else 1);q=m//ker
    if k==0:
        # Pure rotations use cycles of a on each of the 2m/d rows.
        counts=distribute(b//d,[(0,4 if kind==2 else 2)]*q)
        block=[(0,v*d) for v in counts]
    else: block=alloc(q,d,k,b,kind)
    assert len(block)==q and sum(x for x,y in block)==k and sum(y for x,y in block)==b
    # Find additive coset representatives of <a,t> in H.
    K={i*a%m for i in range(d)}
    if kind==2:K |= {(x+t)%m for x in K}
    seen=set();reps=[]
    for x in range(m):
        if x not in seen:
            reps.append(x);seen|={(x+y)%m for y in K}
    assert len(reps)==q
    f={};labels=[]
    def actual(rep,z):
        row,x=z;gauge=(rep+x*a+(t if row>=2 else 0))%m
        e=row%2
        return e, ((-gauge if e else gauge)%m)
    for rep,(kk,bb) in zip(reps,block):
        for x,(y,lab) in local(d,kk,bb,kind).items():
            e,u=actual(rep,x);f0,v=actual(rep,y)
            label=(0,0) if lab==0 else (0,a) if lab==1 else (1,0)
            le,lu=label
            assert f0==(e^le) and v==(lu+(-u if le else u)+le*e*t)%m
            f[(e,u)]=(f0,v);labels.append(lab)
    assert len(f)==2*m and len(set(f.values()))==2*m and labels.count(1)==b and labels.count(2)==2*k
    return f


def main(limit=32):
    tested=accepted=0
    # One a for every order suffices; extra noncanonical a tested for small m.
    for m in range(2,limit+1):
        for a in range(1,m):
            if m>12 and a!=gcd(m,a):continue
            for t in (0,m//2) if m%2==0 else (0,):
                for k in range(m+1):
                    for b in range(2*(m-k)+1):
                        expect=signed_arithmetic(m,a,t,k,b)
                        got=formula(m,a,t,k,b)
                        assert got==expect,(m,a,t,k,b,got,expect)
                        tested+=1
                        if got:
                            construct(m,a,t,k,b);accepted+=1
    print(f'PASS signed arithmetic {tested}; literal constructive permutations {accepted}; m <= {limit}')


if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 32)
