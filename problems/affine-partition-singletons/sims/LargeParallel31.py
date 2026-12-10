#!/usr/bin/env python3
"""Exact local exclusive-graph and virtual-transversal census over F17.
Completes the two-direction r11/r12 obstruction, also all r11 size8/9 classes.
"""
from TwoDirection31 import P, mul, root_poly, reps
from itertools import combinations_with_replacement
from collections import Counter
from math import comb


def evaluate(c,s):
    z=0
    for a in reversed(c): z=(z*s+a)%P
    return z


def mod_poly(f,R):
    f=list(f)
    m=len(R)-1
    for i in range(len(f)-1,m-1,-1):
        c=f[i]%P
        if c:
            for k in range(m):f[i-m+k]=(f[i-m+k]-c*R[k])%P
    return f[:m]


def candidate_polys(B,d):
    """Monic degree>=2, constant and linear coeff zero; necessary j2 conditions.
    Other affine degrees are represented separately by zero.
    The coefficient of X^(n+i) in z^2 has its unique dependence 2*z_i
    for i<n; if h+1<n+i<m, reducing higher degrees mod R cannot depend
    on lower unknown coefficients. This gives exact triangular elimination.
    """
    S=tuple(s for s in range(P) if s not in B); m=len(S); h=m-d-1
    R=root_poly(S)
    for n in range(2,h+1):
        if h+1<2*n<m:continue
        c=[0]*n+[1]
        def search(i):
            if i<2:
                yield tuple(c)
                return
            if h+1<n+i<m:
                c[i]=0
                q=mod_poly(mul(c,c),R)
                c[i]=(-9*q[n+i])%P
                yield from search(i-1)
            else:
                for a in range(P):
                    c[i]=a
                    yield from search(i-1)
            c[i]=0
        yield from search(n-1)


def local_profiles(B,d):
    S=tuple(s for s in range(P) if s not in B)
    D=[evaluate(root_poly(B),s) for s in S]
    M=[[v*pow(s,k,P)%P for s,v in zip(S,D)] for k in range(d)]
    out=[(0,)]; tested=0; passing2=0
    for z in candidate_polys(B,d):
        tested+=1
        Z=[evaluate(z,s) for s in S]
        power=Z[:]
        ok=True
        for j in range(2,d+1):
            power=[a*b%P for a,b in zip(power,Z)]
            if any(sum(a*b for a,b in zip(row,power))%P for row in M[:d-j+1]):
                ok=False;break
            if j==2:passing2+=1
        if ok:out.append(z)
    return out,tested,passing2


def crossing_options(B,d,z):
    """All (negative H, positive pair) compatible with virtual moments."""
    S=tuple(s for s in range(P) if s not in B)
    Z=[evaluate(z,s) for s in S]
    power=[[pow(a,j,P) for a in Z] for j in range(1,d+2)]
    V=[tuple(pow(a,j,P) for j in range(1,d+2)) for a in range(P)]
    positives={}
    for a,b in combinations_with_replacement(range(P),2):
        key=tuple((u+v)%P for u,v in zip(V[a],V[b]))
        assert key not in positives
        positives[key]=(a,b)
    options=[]
    for t in B:
        Q=root_poly(tuple(s for s in B if s!=t)); inv=pow(evaluate(Q,t),-1,P)
        L=[(-inv*evaluate(Q,s))%P for s in S]
        E=tuple(sum(a*b for a,b in zip(L,p))%P for p in power)
        possible=[]
        for H in range(P):
            ab=positives.get(tuple((u+v)%P for u,v in zip(V[H],E)))
            if ab is not None:possible.append((H,ab))
        options.append(possible)
    return options


def status(options):
    return ''.join('X' if not possible else 'N' if any(H not in ab for H,ab in possible) else 'R'
                   for possible in options)


def high(signed,offset=0):
    return tuple(-sum(c*pow(a,j,P)*pow(s,8-j+offset,P) for s,a,c in signed)%P
                 for j in range(1,8))


def centered(q):
    assert q[0]==1
    a=-9*q[1]%P
    return tuple(sum(comb(j,i)*a**(j-i)*q[i-1] for i in range(1,j+1))%P for j in range(1,8))


def orbitkey(q):
    return min(tuple(v*pow(k,j,P)%P for j,v in enumerate(centered(q))) for k in range(1,P))


def canonical_special(z,options):
    B=(0,1,2)
    S=tuple(s for s in range(P) if s not in B)
    assert all(len(poss)==1 and poss[0][0] not in poss[0][1] for poss in options)
    H=[poss[0][0] for poss in options]
    AB=[poss[0][1] for poss in options]
    assert (H[2]-2*H[1]+H[0])%P==0
    signed=[(s,evaluate(z,s),1) for s in S]
    signed += [(s,a,1) for s,ab in zip(B,AB) for a in ab]
    signed += [(s,a,-1) for s,a in zip(B,H)]
    # Center the AP at zero and subtract the unique negative affine height.
    signed=[((s-1)%P,(a-H[0]-(H[1]-H[0])*s)%P,c) for s,a,c in signed]
    assert all(sum(c*pow(a,j,P)*pow(s,k,P) for s,a,c in signed)%P==0
               for j in range(8) for k in range(8-j))
    return signed


def main():
    special=[]
    for b,d in ((3,5),(2,5),(3,4)):
        for B in reps(b):
            profiles,tests,p2=local_profiles(B,d)
            options=[crossing_options(B,d,z) for z in profiles]
            counts=Counter(map(status,options))
            print('b,d',b,d,'B',B,'tested',tests,'p2',p2,'profiles',len(profiles),
                  'degree',dict(sorted(Counter(len(z)-1 for z in profiles).items())),
                  'status',dict(sorted(counts.items())),flush=True)
            assert tests == {(3,5):613,(2,5):10422,(3,4):93943}[b,d]
            assert p2==tests
            if d==5:
                assert not any('N' in s for s in counts)
                assert len(profiles)==(5 if b==3 else 54)
            else:
                possible={s:n for s,n in counts.items() if 'X' not in s}
                assert possible==({'RRR':19,'NNN':16} if B==(0,1,2) else {'RRR':19})
                for z,opts in zip(profiles,options):
                    if status(opts)=='NNN':
                        assert B==(0,1,2)
                        special.append((z,canonical_special(z,opts)))
    assert len(special)==16

    full,N,p2=local_profiles((),7)
    expected={(0,), (0,0,1)}
    for t in range(P):
        expected.add(tuple([0,0]+[comb(9,i)*pow(-t,9-i,P)%P for i in range(2,10)]))
    assert set(full)==expected and N==p2==5237
    print('full singleton rows',len(full),'tested',N)

    ordinary=(1,0,1,0,1,0,1)
    Q=orbitkey(ordinary)
    groups={}
    for z,signed in special:
        q=high(signed)
        if len(z)==9:
            assert q==(0,15,0,13,0,9,0)
            continue
        assert len(z)==10 and q[0]==1
        c=centered(q); k=orbitkey(q)
        groups.setdefault(k,[]).append((z[8],c[2]))
        assert c[2]!=0
        if k==Q:
            assert z[8]==8 and q==(1,16,1,16,1,16,1)
            assert c==(1,0,13,0,16,0,4)
            assert high(signed,1)==(0,)*7
            sympoints=[(s,a) for s,a,sgn in signed if sgn==1]
        print('special p8',z[8],'high',q,'centered',c,'orbit',k,flush=True)
    assert len(groups)==8 and groups[Q]==[(8,13)]
    assert all(len(v)==2 and len({c for _,c in v})==1 for k,v in groups.items() if k!=Q)
    assert all((9-2*k)%P!=0 for k in range(10))
    # In the shared orbit, N>=5 equal special leading coefficients and
    # 9-N ordinary coefficients each +/-8 times the special coefficient.
    feasible=[]
    for N in range(5,10):
        m=9-N
        for pos in range(m+1):
            if (N+8*(2*pos-m))%P==0:feasible.append((N,pos,m-pos))
    assert feasible==[(8,0,1)]
    # Remaining candidate: all special rows have this same positive measure;
    # the lone ordinary row is z=-s/2-8*s^9, plus the 3 completed goods.
    assert sorted({(s+a)%P for s,a in sympoints})==[2,6,7,10,11,15]
    assert all((s-9*s-8*pow(s,9,P))%P!=3 for s in range(P))
    assert all(s!=3 for s in (16,0,1))
    print('unique residual leading pattern',feasible,'empty plane s+z=3; PASS')

if __name__=='__main__':main()
