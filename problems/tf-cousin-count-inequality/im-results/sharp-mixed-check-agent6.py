#!/usr/bin/env python3
"""Finite checks of the mixed-exponent classification (no dependencies)."""
from itertools import product, combinations
from collections import Counter


def parity(x):
    return x.bit_count() & 1


def diagonal_check(fs, elementary):
    """Exhaust normalized L-actions on H=2K for small high exponents."""
    n = len(fs)
    d = n + elementary
    h = 1 << d
    ms = tuple(1 << f for f in fs)
    zero = (0,) * n
    def add(a,b):
        return tuple((a[i]+b[i])%ms[i] for i in range(n))
    def sub(a,b):
        return tuple((a[i]-b[i])%ms[i] for i in range(n))
    def dbl(a):
        return tuple(2*a[i]%ms[i] for i in range(n))
    def matvec(A,v):
        return tuple(sum(A[i*n+j]*v[j] for j in range(n))%ms[i]
                     for i in range(n))
    def comp(A,B):
        return tuple(sum(A[i*n+k]*B[k*n+j] for k in range(n))%ms[i]
                     for i in range(n) for j in range(n))
    def madd(A,B):
        return tuple((A[i]+B[i])%ms[i//n] for i in range(n*n))
    def msub(A,B):
        return tuple((A[i]-B[i])%ms[i//n] for i in range(n*n))
    def mdbl(A):
        return tuple(2*A[i]%ms[i//n] for i in range(n*n))
    O = (0,)*(n*n)
    I = tuple(int(i==j) for i in range(n) for j in range(n))
    # L_q mod2 is diagonal multiplication by the high coordinates of q.
    candidates=[]
    for t in range(d):
        vals=[]
        for i in range(n):
            for j in range(n):
                b=int(i==j==t)
                step=1<<max(0,fs[i]-fs[j])
                vals.append(tuple(x for x in range(ms[i])
                                  if x%step==0 and x%2==b))
        mats=[]
        for A in product(*vals):
            if mdbl(msub(comp(A,A),A))==O:
                mats.append(A)
        candidates.append(mats)
    checks=Counter(); count=0
    for gens in product(*candidates):
        if any(mdbl(msub(comp(A,B),comp(B,A)))!=O for A,B in combinations(gens,2)):
            continue
        L=[O]
        for A in gens:
            L += [msub(madd(B,A),mdbl(comp(B,A))) for B in L]
        assert len(L)==h
        # All maps obey the normalized action law by construction.
        assert all(L[q^r]==msub(madd(L[q],L[r]),mdbl(comp(L[q],L[r])))
                   for q in range(h) for r in range(h))
        count += 1
        accepted=[]
        for ell in range(1,h):
            good=True
            for q in range(h):
                if not parity(ell&q): continue
                E=L[q]
                if comp(E,E)!=E:
                    good=False; break
                if any(comp(msub(I,E),comp(A,E))!=O for A in L):
                    good=False; break
            if good:
                accepted.append(ell); checks[ell]+=1
        if accepted:
            # Independently find simultaneous primitive eigenvectors of correct orders.
            for i in range(n):
                vset=product(*(range(int(j==i),ms[j],2) for j in range(n)))
                assert any(all((v[j]*(1<<fs[i]))%ms[j]==0 for j in range(n)) and
                           all(matvec(A,v)==(v if q>>i&1 else zero)
                               for q,A in enumerate(L)) for v in vset), (fs,elementary,gens,i,accepted)
    # Count distinct accepted representations, not just groups; each is diagonalizable.
    print('H exponents',fs,'elementary quotient coords',elementary,
          'action candidates',count,'accepted per ell',dict(checks),flush=True)


def good_delta(delta,ell,u):
    h=len(delta)
    W=[r for r in range(h) if not parity(ell&r)]
    for q in range(h):
        if not parity(ell&q): continue
        if parity(u&q):
            if delta[q]:return False
        elif any(delta[q^r]^delta[q]^delta[r] != (parity(u&r)&delta[q]) for r in W):
            return False
    return True


def group_test(es,ell,ds=None,cs=None,expected=True):
    d=len(es); h=1<<d
    ms=tuple(1<<(e+1) for e in es); tops=tuple(1<<e for e in es)
    zero=(0,)*d; ident=(0,zero)
    pairs=list(combinations(range(d),2))
    ds=ds or zero; cs=cs or (0,)*len(pairs)
    tau=[]
    for q in range(h):
        row=[]
        for r in range(h):
            z=0
            for i in range(d):
                if q>>i&r>>i&1:z^=ds[i]
            for (i,j),v in zip(pairs,cs):
                if q>>j&r>>i&1:z^=v
            row.append(z)
        tau.append(row)
    signs=[tuple(-1 if parity(ell&q)^(q>>i&1) else 1 for i in range(d)) for q in range(h)]
    def mul(g,z):
        q,a=g; r,b=z; c=tau[q][r]
        return q^r,tuple((a[i]+signs[q][i]*b[i]+(tops[i] if c>>i&1 else 0))%ms[i] for i in range(d))
    def sig(g):return g[0],tuple(-v%m for v,m in zip(g[1],ms))
    def inv(g):
        q,a=g; c=tau[q][q]
        return q,tuple(-signs[q][i]*(a[i]+(tops[i] if c>>i&1 else 0))%ms[i] for i in range(d))
    def sec(q):return q,tuple(((-1 if signs[q][i]==-1 else 1)%ms[i]) if q>>i&1 else 0 for i in range(d))
    gens=[(0,tuple(2 if i==j else 0 for i in range(d))) for j in range(d)]+[sec(1<<j) for j in range(d)]
    conjs=[(inv(sig(g)),g) for g in gens]
    allg=[(q,tuple((q>>i&1)+2*a[i] for i in range(d))) for q in range(h) for a in product(*(range(v) for v in tops))]
    assert sum(sig(g)==g for g in allg)==h
    Y={g for g in allg if mul(sig(g),g)==ident}
    seen=set(); count=Counter()
    for g in Y:
        if g in seen:continue
        count[g[0]]+=1; stack=[g];seen.add(g)
        while stack:
            y=stack.pop()
            for a,b in conjs:
                z=mul(mul(a,y),b)
                assert z in Y
                if z not in seen:seen.add(z);stack.append(z)
    eq=sum(count.values())==1+h*h//4
    assert sum(count.values())<=1+h*h//4
    assert eq==expected,(es,ell,ds,cs,count,expected)
    return len(allg)


def group_checks():
    cases=states=sharp=0
    for es in ((1,2),(1,3),(2,3),(2,4),(3,4)):
        d=len(es); h=1<<d; pairs=list(combinations(range(d),2))
        for ell in range(1,h):
            for coeffs in product(range(h),repeat=d+len(pairs)):
                ds,cs=coeffs[:d],coeffs[d:]
                delta=[]
                for q in range(h):
                    v=0
                    for i in range(d):
                        if q>>i&1:v^=ds[i]
                    for (i,j),c in zip(pairs,cs):
                        if q>>i&q>>j&1:v^=c
                    delta.append(v)
                expected=all((not any(v>>i&1 for v in delta)) if es[i]==1 else
                             good_delta(tuple(v>>i&1 for v in delta),ell,1<<i)
                             for i in range(d))
                states+=group_test(es,ell,ds,cs,expected)
                cases+=1;sharp+=expected
    print('all rank-2 mixed central twists',cases,'elements',states,'sharp',sharp,flush=True)
    cases=states=0
    for es in ((1,1,2),(1,2,2),(1,2,3),(2,2,3),(2,3,4),(1,1,2,3),(1,2,2,3),(2,2,3,3)):
        for ell in range(1,1<<len(es)):
            states+=group_test(es,ell);cases+=1
    print('higher rank mixed standard configs',cases,'elements',states,flush=True)


if __name__=='__main__':
    for fs,e in (((1,2),0),((1,3),0),((2,3),0),((1,2),1),((1,1,2),0)):
        diagonal_check(fs,e)
    group_checks()
