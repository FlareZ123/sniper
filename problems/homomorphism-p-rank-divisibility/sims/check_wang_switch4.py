#!/usr/bin/env python3
"""Exact abstract-profile checks; not a substitute for the group bridges."""
from collections import defaultdict
from itertools import product
import random


def chain_to_minus_one(q):
    n=q-1
    c=[1]; steps=[]; x=1
    for bit in bin(n)[3:]:
        steps.append((x,x)); x*=2; c.append(x)
        if bit=='1':
            steps.append((x,1)); x+=1; c.append(x)
    assert x==n
    seen={1}; seq=[1]; pairs=[]
    for a,b in steps+[((-a)%q,(-b)%q) for a,b in steps]:
        a%=q; b%=q; z=(a+b)%q
        assert a in seen and b in seen and z
        if z not in seen:
            pairs.append((a,b,z)); seq.append(z); seen.add(z)
    assert seen=={(-x)%q for x in seen}
    return seq,pairs


def eval_linear(row,x,q):
    return sum(a*b for a,b in zip(row,x))%q


def intersection_parity(A,S,q):
    return sum(all(a*x%q in S for a in A) for x in range(q))%2


def parity_pair(q,S):
    A={1}; assert 0 in S and len(S)%2==0
    _,pairs=chain_to_minus_one(q)
    for a,b,c in pairs:
        if intersection_parity(A|{c},S,q):
            break
        A.add(c)
    else:
        raise AssertionError('no parity change')
    forms={(u,0) for u in A}|{(0,u) for u in A}|{(a,b),(b,a)}
    h=sum(all(eval_linear(l,x,q) in S for l in forms) for x in product(range(q),repeat=2))
    m=sum(all(eval_linear(l,(x,0),q) in S for l in forms) for x in range(q))
    assert h%2==1 and m%2==0
    assert len(forms)<=8*((q-1).bit_length()-1)-4
    return len(forms)


def cyclic_forms(q):
    n=1
    while n<q-1:n*=2
    rows={tuple(int(j==i) for j in range(n)) for i in range(n)}
    rows|={tuple(int((j-i)%n<q-1) for j in range(n)) for i in range(n)}
    rows=sorted(rows)
    alt=tuple(1 if i%2==0 else -1 for i in range(n))
    axis=(1,)+(0,)*(n-1)
    pos=rows.index(axis)
    return n,rows,alt,pos


def profile_polys(q,p,f):
    n,rows,alt,pos=cyclic_forms(q)
    axis_mask=sum((1<<i) for i,l in enumerate(rows) if l[0])
    s0=axis_mask.bit_count(); repeats=(1-s0)%(p-1); s=s0+repeats
    A=defaultdict(int); B=defaultdict(int)
    for x in product(range(q),repeat=n):
        ys=[eval_linear(l,x,q) for l in rows]
        mask=sum(1<<i for i,y in enumerate(ys) if y)
        w=f[ys[pos]]**repeats
        for y in ys:w*=f[y]
        (B if eval_linear(alt,x,q) else A)[mask]+=w
    assert A[0]==f[0]**(len(rows)+repeats) and B[0]==0
    assert sum(A.values())%2==1 and (sum(A.values())+sum(B.values()))%2==1
    assert B[axis_mask]%p==pow(f[0],len(rows)+repeats-s,p)*(sum(f)-f[0])%p
    assert B[axis_mask]%p!=0
    return len(rows),A,B


def peval(C,x,m):
    ans=0
    for mask,c in C.items():
        w=c%m
        for i,v in enumerate(x):
            if mask>>i&1:w=w*v%m
        ans=(ans+w)%m
    return ans


def edge_root(C,x,y,p,k):
    """x is zero, y nonzero mod p; find a unit affine root and lift."""
    assert peval(C,x,p)==0 and peval(C,y,p)!=0
    z=list(x)
    for i,yi in enumerate(y):
        zz=z[:];zz[i]=yi
        if peval(C,zz,p):
            mod=p**(k+1)
            z0=z[:];z0[i]=0;z1=z[:];z1[i]=1
            a=peval(C,z0,mod); b=(peval(C,z1,mod)-a)%mod
            assert b%p
            z[i]=(pow(b,-1,mod)*(p**k-a))%mod
            assert z[i]%p and peval(C,z,mod)==p**k
            return
        z=zz
    raise AssertionError('no edge')


def check_profile(q,p,f,k):
    n,A,B=profile_polys(q,p,f)
    cube=product((1,2),repeat=n)
    x=next(x for x in cube if peval(B,x,p))
    mod=p**(k+1)
    a=peval(A,x,mod); b=peval(B,x,mod)
    if a%p:
        m=pow(b,-1,mod)*(p**k-a)%mod
        assert m%p and (a+b*m)%mod==p**k
        return 'H'
    y=next(y for y in product((1,2),repeat=n) if peval(A,y,p))
    edge_root(A,x,y,p,k)
    return 'M'


def main():
    rng=random.Random(4273202612084)
    checked=0; max_forms={}
    for q in (3,5,7,11,13,17,19,23,29,31,37,43,61,97):
        mx=0
        cases=[]
        if q<=11:
            cases=[{0}|{i+1 for i in range(q-1) if bits>>i&1}
                   for bits in range(1<<(q-1)) if bits.bit_count()%2]
        else:
            for _ in range(120):
                S={0}|{i for i in range(1,q) if rng.getrandbits(1)}
                if len(S)%2:S.symmetric_difference_update({1})
                cases.append(S)
        for S in cases:
            mx=max(mx,parity_pair(q,S)); checked+=1
        max_forms[q]=mx
    counts=defaultdict(int)
    # q=3,5 keeps the complete fiber-product census small (9/625 tuples).
    for q,p in ((3,5),(3,7),(5,3),(5,7)):
        for _ in range(120):
            f=[rng.randrange(1,20)|1]+[rng.randrange(20) for _ in range(q-1)]
            if f[0]%p==0 or sum(f)%2 or (sum(f)-f[0])%p==0:continue
            counts[check_profile(q,p,f,1+rng.randrange(4))]+=1
    assert counts['H'] and counts['M']
    print('PASS',checked,'parity switches; maximum number of Q coordinates',max_forms)
    print('PASS',dict(counts),'exact profile-root/lift cases (both H and M branches)')

if __name__=='__main__':main()
