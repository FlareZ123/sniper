#!/usr/bin/env python3
"""Independent finite diagnostics for triangular cross differences and Freiman lifts.
The all-parameter theorem is analytic; these tests are not its premises."""
from itertools import product
from math import gcd
from random import Random

def diff(A, B, mod):
    return {tuple((x-y)%m for x,y,m in zip(a,b,mod)) for a in A for b in B}

def translate(A, t, mod):
    return {tuple((x+y)%m for x,y,m in zip(a,t,mod)) for a in A}

def is_translate(A,B,mod):
    a=next(iter(A))
    return any(translate(A,tuple((y-x)%m for x,y,m in zip(a,b,mod)),mod)==B for b in B)

def cyclic_sections(m,q):
    for high in product(range(m//q),repeat=q):
        yield tuple(x+q*h for x,h in enumerate(high))

def ap(C,m):
    C=set(C)
    return any({(a+i*d)%m for i in range(len(C))}==C
               for a in C for d in range(1,m) if gcd(d,m)==1)

def normalized_maps(C,m,n):
    """Enumerate all Freiman maps C->Z/n with image of C[0] zero.
    C is indexed by quotient residue. A map's increments are determined
    by the two possible physical unit-residue increments in a binary half-section."""
    q=len(C)
    bits=tuple(((C[(i+1)%q]-C[i])%m-1)//q for i in range(q))
    assert set(bits)=={0,1}
    answers=set()
    for a,d in product(range(n),repeat=2):
        v=[0]
        for bit in bits:
            v.append((v[-1]+a+bit*d)%n)
        if v[-1]: continue
        seen={}
        for i,j in product(range(q),repeat=2):
            key=(C[i]-C[j])%m
            val=(v[i]-v[j])%n
            if key in seen and seen[key]!=val: break
            seen[key]=val
        else: answers.add(tuple(v[:-1]))
    return answers

def triangular(mod,qs):
    """Generate all common-order triangular sections."""
    sizes=[]; n=1
    for m,q in zip(mod,qs):
        n*=q; sizes.append(n)
    tables=[product(range(m//q),repeat=n) for m,q,n in zip(mod,qs,sizes)]
    for h in product(*tables):
        A=set()
        for x in product(*(range(q) for q in qs)):
            idx=0; row=[]
            for j,(m,q) in enumerate(zip(mod,qs)):
                idx=idx*q+x[j]
                row.append(x[j]+q*h[j][idx])
            A.add(tuple(row))
        yield A

def phi(n):
    return sum(gcd(a,n)==1 for a in range(n))

def count_formula(mod,qs):
    result=1
    for i,(m,q) in enumerate(zip(mod,qs)):
        aps=m*phi(m)//2
        others=(2**q-aps) if m==2*q else 0
        apways=otherways=1
        for n in mod[i+1:]:
            apways*=n; otherways*=gcd(m,n)
        result*=aps*apways+others*otherways
    return result

def main():
    freiman_tests=0
    for q in (2,4,8):
        m=2*q; num_ap=0
        for C in cyclic_sections(m,q):
            is_ap=ap(C,m); num_ap+=is_ap
            for n in (2,3,4,5,8,16):
                maps=normalized_maps(C,m,n)
                assert len(maps)==(n if is_ap else gcd(m,n)),(C,n,maps)
                if not is_ap:
                    expected={tuple((a*(x-C[0]))%n for x in C)
                              for a in range(n) if (m*a)%n==0}
                    assert maps==expected
                freiman_tests+=1
        assert num_ap==m*phi(m)//2
    print("binary Freiman map families",freiman_tests,"PASS")

    pair_tests=0
    for m,q in ((4,2),(8,4),(8,2),(9,3),(16,8)):
        sections=[{(x,) for x in C} for C in cyclic_sections(m,q)]
        if len(sections)>128: pairs=((sections[i],sections[j]) for i,j in
                                    ((i,(i*17+3)%len(sections)) for i in range(len(sections))))
        else: pairs=product(sections,repeat=2)
        for A,B in pairs:
            s=len(diff(A,B,(m,)))
            assert s>=2*q-1
            if s==2*q-1:
                assert is_translate(A,B,(m,))
                assert m==2*q or ap([x[0] for x in A],m)
            pair_tests+=1
    print("cyclic cross pairs",pair_tests,"PASS")

    self_tests=cross_tests=0
    rng=Random(281208)
    for mod,qs in (((4,4),(2,2)),((4,8),(2,2)),((4,9),(2,3)),((8,4),(4,2))):
        sections=list(triangular(mod,qs))
        M=1
        for q in qs:M*=2*q-1
        minima=0
        for A in sections:
            val=len(diff(A,A,mod))
            assert val>=M
            minima+=val==M
            self_tests+=1
        assert minima==count_formula(mod,qs),(mod,qs,minima,count_formula(mod,qs))
        pairs=product(sections,repeat=2) if len(sections)<=64 else (
            (rng.choice(sections),rng.choice(sections)) for _ in range(2000))
        for A,B in pairs:
            val=len(diff(A,B,mod))
            assert val>=M
            assert (val==M)==(len(diff(A,A,mod))==M and is_translate(A,B,mod))
            cross_tests+=1
        print("triangular",mod,qs,"sections",len(sections),"extremizers",minima)
    print("triangular self",self_tests,"cross",cross_tests,"PASS")
if __name__=="__main__":main()
