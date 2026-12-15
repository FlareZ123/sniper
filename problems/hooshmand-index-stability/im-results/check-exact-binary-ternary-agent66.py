"""Finite corroboration of exact elementary abelian thresholds, Agent66."""
from itertools import combinations, product

def add(x,y,p,r):
    a=0
    q=1
    for _ in range(r):
        a+=((x+y)%p)*q  # only low base-p digits are relevant here
        x//=p; y//=p; q*=p
    return a

def diff(x,y,p,r):
    if p==2: return x^y
    z=0; q=1
    for _ in range(r):
        z+=((x-y)%p)*q
        x//=p; y//=p; q*=p
    return z

def plus(x,y,p,r):
    return x^y if p==2 else add(x,y,p,r)

def ds(A,p,r):
    return {diff(x,y,p,r) for x in A for y in A}

def packing(A,B,p,r,maximal=False):
    D=ds(A,p,r)
    assert len(set(A))==len(A) and len(set(B))==len(B)
    assert ds(B,p,r)&D=={0}
    if maximal: assert len({plus(d,b,p,r) for d in D for b in B})==p**r

def extend(A,B,p,r):
    D=ds(A,p,r); B=list(B)
    covered={plus(d,b,p,r) for d in D for b in B}
    for b in range(p**r):
        if b not in covered:
            B.append(b); covered.update(plus(d,b,p,r) for d in D)
    packing(A,B,p,r,True)
    return B

def binary_seed(r):
    if r==5: return [0,1,2,4,8,16],31,[0,7,25,30]
    if r==6: return [0,33,2,4,8,16,35,37,38,63],32,[0,1,14,15]
    a=(r-1)//2; b=r-1-a
    v=1<<(r-1)
    w1=1|(1<<a); w2=2|(2<<a)
    W=[0,w1,w2,w1^w2]
    S=sorted(set(range(1<<a))|{i<<a for i in range(1<<b)})
    A=[]; used=set()
    for x in S:
        c=min(x^w for w in W)
        if c in used: x^=v; c=min(x^w for w in W)
        assert c not in used
        used.add(c); A.append(x)
    return A,v,W

def pad_binary(A,v,W,k,r):
    A=list(A); used={min(x^w for w in W) for x in A}
    forbidden=set(A)|{x^v for x in A}
    for x in range(1<<r):
        if len(A)==k: break
        c=min(x^w for w in W)
        if c in used or x in forbidden: continue
        A.append(x); used.add(c); forbidden.update((x,x^v))
    assert len(A)==k
    return A

def check_binary():
    checked=0
    for r in range(5,12):
        A,v,W=binary_seed(r)
        packing(A,[0,v],2,r,True); packing(A,W,2,r)
        lo=6 if r==5 else 10 if r==6 else (1<<(r-3))+1
        hi=1<<(r-2)
        for k in sorted({lo,(lo+hi)//2,hi}):
            C=pad_binary(A,v,W,k,r)
            packing(C,[0,v],2,r,True)
            assert len(extend(C,W,2,r))>=4
            checked+=1
    A=[0,1,12,19,32,33,65,86,103]
    B=[38,61,84,87,98,105,108]; C=[4,21,26,29,35,42,50,78]
    for P in (B,C): packing(A,P,2,7,True)
    assert len(B)!=len(C)
    # Character arithmetic used in the exceptional-case proof.
    assert [e for e in range(-5,6,2) if 7+2*e in (1,9,25,49)]==[-3,1]
    # Binary length-4 code cap, with one word normalized to zero.
    assert all((x^y).bit_count()<=2 for x,y in combinations(range(16),2)
               if x.bit_count()>=3 and y.bit_count()>=3)
    print("BINARY CONSTRUCTIONS AND EXCEPTION LOCAL CHECKS PASS",checked)

def ternary_grid(t):
    base=[0,4,14,24]
    if t==2:
        lines=[[0,1,2],[0,3,6],[0,4,8],[0,5,7]]
        A=[x+27*y for x,L in zip(base,lines) for y in L]
    else:
        cube=[sum(d*3**i for i,d in enumerate(v)) for v in product((0,1),repeat=t)]
        A=[x+27*y for x in base for y in cube]
    full=[x+27*y for x in base for y in range(3**t)]
    return A,full

def check_ternary():
    seeds=[
        ([0,20,24,68,71],[1,6,15,19,24,35,47,61,73],[3,14,20,29,38,59,67]),
        ([0,18,38,43,50,66],[16,22,34,58,64,71,79],[11,32,37,38,45,71]),
        ([0,19,27,34,36,42,54],[3,7,20,44,72],[0,31,44,55,68,78])]
    for A,B,C in seeds:
        for P in (B,C): packing(A,P,3,4,True)
        assert len(B)!=len(C)
    checked=0
    for t in range(5):
        A,full=ternary_grid(t); r=t+3
        packing(A,[0,1,2],3,r,True); packing(A,[0,1,3,9],3,r)
        lo=4 if t==0 else 8 if t==1 else 4*3**(t-1)+1
        hi=4*3**t
        rem=[x for x in full if x not in set(A)]
        for k in sorted({lo,(lo+hi)//2,hi}):
            C=A+rem[:k-len(A)]
            assert len(C)==k
            packing(C,[0,1,2],3,r,True)
            assert len(extend(C,[0,1,3,9],3,r))>=4
            checked+=1
    # Exhaustive tiny-code check with one word fixed to zero.
    words=[v for v in product(range(3),repeat=4) if sum(v)%3==0 and sum(x!=0 for x in v)>=3]
    assert not any(all(sum(x!=y for x,y in zip(a,b))>=3 for a,b in combinations(C,2))
                   for C in combinations(words,4))
    print("TERNARY CONSTRUCTIONS AND HYPERPLANE CODE CAP PASS",checked)

if __name__=="__main__":
    check_binary()
    check_ternary()
