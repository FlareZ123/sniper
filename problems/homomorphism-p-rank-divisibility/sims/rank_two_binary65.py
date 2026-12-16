#!/usr/bin/env python3
"""Literal multiplication-table tests for rank-two binary spectra.
All all-target exclusions in the accompanying manuscript are analytic.
Uses the pinned free_class2_spectrum65.py construction helpers.
"""
from random import Random
from free_class2_spectrum65 import table, gaussian, cyclic, cyclic_index_two, direct


def valuation(n):
    return (n & -n).bit_length()-1


def power(T, x, k):
    y=0
    while k:
        if k&1: y=T[y][x]
        x=T[x][x]; k//=2
    return y


def invs(T):
    return [row.index(0) for row in T]


def involutions(T):
    return [x for x in range(len(T)) if T[x][x]==0]


def qcount(T):
    sq=[T[x][x] for x in range(len(T))]
    return sum(sq[x]==sq[y]==sq[T[x][y]]
               for x in range(len(T)) for y in range(len(T)))


def dcount(T,s):
    I=involutions(T)
    eligible=[power(T,x,2**s)==0 for x in range(len(T))]
    return sum(eligible[T[x][y]] for x in I for y in I)


def quotient(T,z):
    reps=sorted({min(x,T[x][z]) for x in range(len(T))})
    idx={x:i for i,x in enumerate(reps)}
    return table(len(reps),lambda x,y:idx[min(T[reps[x]][reps[y]],T[T[reps[x]][reps[y]]][z])])


def subgroup(T,K):
    ids={x:i for i,x in enumerate(K)}
    return table(len(K),lambda x,y:ids[T[K[x]][K[y]]])


def central_product(A,B,za,zb):
    n,m=len(A),len(B)
    def mul(g,h):
        x,y=divmod(g,m); r,s=divmod(h,m)
        return A[x][r]*m+B[y][s]
    z=za*m+zb
    reps=sorted({min(x,mul(x,z)) for x in range(n*m)})
    idx={x:i for i,x in enumerate(reps)}
    return table(len(reps),lambda x,y:idx[min(mul(reps[x],reps[y]),mul(mul(reps[x],reps[y]),z))])


def inv_swap():
    # C4 x C2^2 with C2 acting by inversion and swapping the last bits.
    def mul(g,h):
        k,u=divmod(g,16); l,v=divmod(h,16)
        a,b=divmod(u,4); c,d=divmod(v,4)
        if k: c,d=-c,((d&1)<<1)|(d>>1)
        return ((k+l)%2)*16+((a+c)%4)*4+(b^d)
    return table(32,mul)


def normal_noncentral_klein(T):
    n=len(T); I=involutions(T)[1:]; inv=invs(T)
    Z={x for x in I if all(T[x][y]==T[y][x] for y in range(n))}
    for z in Z:
        for w in I:
            if w in Z: continue
            E={0,z,w,T[z][w]}
            if all(T[T[x][w]][inv[x]] in E for x in range(n)):
                return z,w
    return None


def exceptional(T):
    n=len(T)
    if n==1: return 'trivial'
    for a in range(n):
        if power(T,a,n//2)!=0: return 'cyclic'
    if n<8: return 'other'
    inv=invs(T)
    for a in range(n):
        if power(T,a,n//4)==0: continue
        A=[power(T,a,k) for k in range(n//2)]
        x=next(x for x in range(n) if x not in A)
        r=A.index(T[T[x][a]][inv[x]])
        if r%4==3: return 'maximal'
    return 'other'


def ut_subgroups(seed=6513):
    rng=Random(seed)
    for n in (4,5):
        edges=[(i,j) for i in range(n) for j in range(i+1,n)]
        index={e:k for k,e in enumerate(edges)}
        terms=[(index[i,j],index[i,k],index[k,j]) for i,j in edges for k in range(i+1,j)]
        def mul(x,y):
            v=x^y
            for a,b,c in terms:
                if (x>>b)&(y>>c)&1: v^=1<<a
            return v
        for _ in range(40):
            gens=[rng.randrange(1,1<<len(edges)) for _ in range(rng.randrange(1,5))]
            seen={0}; queue=[0]
            for x in queue:
                for g in gens:
                    y=mul(x,g)
                    if y not in seen: seen.add(y); queue.append(y)
                if len(queue)>256: break
            if len(queue)>256: continue
            ids={x:i for i,x in enumerate(queue)}
            yield table(len(queue),lambda a,b:ids[mul(queue[a],queue[b])])


def run():
    D16=cyclic_index_two(3,'D'); Q8=cyclic_index_two(2,'Q')
    H=central_product(D16,Q8,4,2)
    assert len(H)==64 and len(involutions(H))==16
    assert dcount(H,2)==224 and valuation(dcount(H,2))==5
    assert qcount(inv_swap())==160 and valuation(qcount(inv_swap()))==5
    Ts=[H,inv_swap()]+[cyclic(2**a) for a in range(0,8)]
    for a in range(2,7):
        for k in ('D','Q','SD','M'):
            if k=='SD' and a<3: continue
            T=cyclic_index_two(a,k); Ts.append(T)
            if len(T)<=128: Ts.append(direct(T,cyclic(2)))
        Ts.append(gaussian(a))
    for a in range(2,5):
        for b in range(2,5):
            if a+b+1>8: continue
            for x in ('D','Q'):
                for y in ('D','Q'):
                    Ts.append(central_product(cyclic_index_two(a,x),cyclic_index_two(b,y),2**(a-1),2**(b-1)))
    Ts.extend(ut_subgroups())
    rec=0
    for T in Ts:
        c=qcount(T); typ=exceptional(T)
        want=1 if typ=='trivial' else 4 if typ=='cyclic' else (12 if len(T)==8 else 4) if typ=='maximal' else 0
        assert c%16==want,(len(T),typ,c,want)
        i=len(involutions(T))
        for s in (2,3,4): assert (i*i-dcount(T,s))%2**(2*s+1)==0
        E=normal_noncentral_klein(T)
        if E is None: continue
        z,w=E
        Q=quotient(T,z)
        K=[x for x in range(len(T)) if T[x][w]==T[w][x]]
        C=subgroup(T,K); L=quotient(C,K.index(z))
        assert len(K)*2==len(T)
        assert c-qcount(C)==qcount(Q)-qcount(L)
        if len(T)>8:
            assert exceptional(Q)=='other' and exceptional(L)=='other'
        rec+=1
    print('Literal group congruence cases:',len(Ts))
    print('Noncentral Klein exact recurrences:',rec)
    print('Dihedral congruences:',3*len(Ts))
    print('PASS')


if __name__=='__main__': run()
