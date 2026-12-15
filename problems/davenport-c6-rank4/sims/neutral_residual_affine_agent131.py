"""Affine missing-slice certificates, with exact characteristic transfer.
Uses only Python's standard library. All duals are checked in the actual field.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations
from mass_p1_two_actual_exceptions_agent131 import ES, profiles, dot, K, exact_dual, mod_inconsistent

@lru_cache(None)
def grid(E,ns,ts,degree,parity,hit=None):
    counts=list(product(*(range(n+1) for n in ns)))
    rows=[x for x in counts if x<=tuple(n-i for n,i in zip(ns,x))]
    assert rows[0]==(0,)*len(ns)
    assert any(n%2 for n in ns)
    cols=[j for j in counts if sum(j)%2==parity]
    ws=[w for w in range(16) if hit is None or dot(w,hit)]
    dist=[tuple(sum(n-i if dot(w,t) else i
                    for n,t,i in zip(ns,ts,j)) for w in ws) for j in cols]
    def weight(x,j):
        out=1
        for n,a,b in zip(ns,x,j):out*=K(n,a,b)
        return out
    M=[tuple(weight(x,j) for x in rows) for j in cols]
    mats=[]
    for Q,G in profiles(E):
        A=tuple(M[i] for i,d in enumerate(dist)
                if all(G[w]+v>degree for w,v in zip(ws,d)))
        if A:mats.append((Q,A))
    return rows,mats

def mod_dual(M,p):
    piv={}
    for i,row in enumerate(M):
        v=[x%p for x in row];z=1;cert={i:1}
        for j in range(len(v)):
            if not v[j]:continue
            if j not in piv:
                a=pow(v[j],-1,p)
                piv[j]=([x*a%p for x in v],z*a%p,
                         {k:x*a%p for k,x in cert.items()})
                break
            a=v[j];w,b,c=piv[j]
            v=[(x-a*y)%p for x,y in zip(v,w)];z=(z-a*b)%p
            for k,x in c.items():cert[k]=(cert.get(k,0)-a*x)%p
        else:
            if z:
                cert={k:x for k,x in cert.items() if x}
                assert all(sum(x*M[k][j] for k,x in cert.items())%p==0
                           for j in range(len(row)))
                assert sum(cert.values())%p==z
                return z,cert
    return None

def prime_factors(n):
    n=abs(n);assert n
    d=2
    while d*d<=n:
        if n%d==0:
            yield d
            while n%d==0:n//=d
        d+=1 if d==2 else 2
    if n>1:yield n

def mod_forms(forms,p):
    return tuple(tuple(x.numerator*pow(x.denominator,-1,p)%p for x in f) for f in forms)

def fix(forms,eq,p):
    k=next(i for i in range(1,len(eq)) if eq[i])
    if p:
        inv=pow(eq[k],-1,p)
        return tuple(tuple((a[j]-a[k]*eq[j]*inv)%p
                           for j in range(len(a)) if j!=k) for a in forms)
    return tuple(tuple(a[j]-a[k]*eq[j]/eq[k]
                       for j in range(len(a)) if j!=k) for a in forms)

def solve(initial,forbid,specs,p=0):
    """spec=(count rows, forbidden matrices, missing residues).
    Forms have constant then free-coordinate coefficients. Every rational
    node records every prime required for specialization of its proof tree.
    """
    memo={};stats=Counter();primes=set();leaves=[]
    def record(x):
        if not p:
            x=F(x)
            assert x
            primes.update(q for n in (x.numerator,x.denominator)
                          for q in prime_factors(n) if q>=11)
    def canon(eq):
        k=next(i for i in range(1,len(eq)) if eq[i])
        if p:return tuple(x*pow(eq[k],-1,p)%p for x in eq)
        record(eq[k])
        return tuple(x/eq[k] for x in eq)
    def go(forms):
        if forms in memo:return memo[forms]
        stats["nodes"]+=1
        if not p:
            for a in forms:
                for x in a:record(x.denominator)
        if any(forms[i][0]==v and not any(forms[i][1:]) for i,v in forbid):
            stats["forbidden"]+=1;memo[forms]=True;return True
        d=len(forms[0])
        best=None
        for rows,mats,targets in specs:
            L=[tuple(sum(x*a[j] for x,a in zip(row,forms))
                     for j in range(d)) for row in rows]
            if p:L=[tuple(x%p for x in a) for a in L]
            eqs=[tuple(tuple((a[0]-h)%p if p else a[0]-h
                             for _ in range(1))+a[1:] for h in targets) for a in L]
            missing=[i for i,es in enumerate(eqs) if any(not any(e) for e in es)]
            assert 0 not in missing
            miss=set(missing)
            # Each selected dual involves equations from one profile only.
            local=None
            for Q,A in mats:
                M=[tuple(row[i] for i in missing) for row in A]
                if not mod_inconsistent(M,p or 65537):continue
                ans=mod_dual(M,p) if p else exact_dual(M)
                if ans is None:continue
                rhs,cert=ans
                alpha=[sum(v*A[j][i] for j,v in cert.items()) for i in range(len(rows))]
                if p:alpha=[v%p for v in alpha]
                assert alpha[0]==rhs and all(alpha[i]==0 for i in missing)
                branches={};required=[rhs]
                for i,a in enumerate(alpha):
                    if i==0 or not a:continue
                    assert i not in miss
                    for eq in eqs[i]:
                        if not any(eq[1:]):
                            assert eq[0]
                            required.append(eq[0])
                        else:
                            k=next(j for j in range(1,d) if eq[j])
                            key=tuple(x*pow(eq[k],-1,p)%p for x in eq) if p else tuple(x/eq[k] for x in eq)
                            required.append(eq[k])
                            branches[key]=eq
                score=(len(branches),len(cert))
                if local is None or score<local[0]:
                    local=(score,branches,required)
                if score[0]==0:break
            if local is not None:
                best=local
                break
        if best is None:
            stats["unresolved"]+=1;leaves.append(forms);memo[forms]=False;return False
        _,branches,required=best
        for x in required:record(x)
        stats["duals"]+=1;stats["branches"]+=len(branches)
        # A nonzero combination of forbidden-frequency equations forces at
        # least one used nonorigin count row to be missing. Exhaust all such
        # affine equalities, never assuming any other constraints.
        ok=True
        for eq in branches.values():
            if not go(fix(forms,eq,p)):ok=False
        memo[forms]=ok;return ok
    ok=go(mod_forms(initial,p) if p else initial)
    return ok,stats,primes,leaves

def pure_forms(ms,c,k=0):
    B=[i for i,m in enumerate(ms) if m<0]
    N=[i for i,m in enumerate(ms) if m>=0]
    last=N[-1];D=2*ms[last]+1;dim=len(N)-1
    forms=[]
    for i,m in enumerate(ms):
        if m<0:forms.append((F(1),)+(F(0),)*dim)
        elif i==last:forms.append(tuple([F(2*c-2*k-len(B),D)]+[F(-(2*ms[j]+1),D) for j in N[:-1]]))
        else:forms.append((F(0),)+tuple(F(i==j) for j in N[:-1]))
    forbid=[(i,1) for i in N]+[(i,0) for i in N if ms[i]>0]
    return tuple(forms),forbid

def pair_spec(E,ns,C,degree=2,parity=0):
    rows,mats=grid(E,ns,E,degree,parity)
    return rows,mats,tuple(2*h for h in range(1,C))

def residual_cases(E):
    # At residual c=0,1 the mass cap forces >=2 active common types.
    # c=2 with >=2 common scalar types was already covered by the B4 proof.
    for ms in product(range(-1,3),repeat=4):
        c=sum(max(0,m) for m in ms);B=[i for i,m in enumerate(ms) if m<0]
        if not 1<=len(B)<=3 or c>2:continue
        if c<2 and len(B)<2:continue
        if c==2 and len(B)>1:continue
        forms,forbid=pure_forms(ms,c)
        if c==0:
            for g in B:
                ns=tuple(1+4*(i==g) if m<0 else 2*m+1 for i,m in enumerate(ms))
                yield ms,(g,),forms,forbid,[pair_spec(E,ns,2)]
        elif c==1:
            for gh in combinations(B,2):
                ns=tuple(1+2*(i in gh) if m<0 else 2*m+1 for i,m in enumerate(ms))
                yield ms,gh,forms,forbid,[pair_spec(E,ns,3)]
        else:
            g=B[0];specs=[]
            ns=tuple(1 if m<0 else 2*m+1 for m in ms)
            specs.append(pair_spec(E,ns,2))
            # All 2p-3 common actual positions are pooled. The difference
            # of even and odd count averages has odd endpoint parity and
            # uses only binary modes hitting the common type.
            ns=tuple(0 if i==g else 2*m+1 for i,m in enumerate(ms))
            rows,mats=grid(E,ns,E,2,1,E[g])
            specs.append((rows,mats,(1,2)))
            for s in range(1,5):
                ns=tuple(1+2*s if i==g else 2*m+1 for i,m in enumerate(ms))
                specs.append(pair_spec(E,ns,2+s))
            yield ms,(g,),forms,forbid,specs

def main():
    stats=Counter();count=0;primes=set()
    for E in ES:
        for ms,gh,forms,forbid,specs in residual_cases(E):
            ok,s,exc,leaves=solve(forms,forbid,specs)
            assert ok,(E,ms,gh,"rational",leaves[:2])
            stats.update(s);primes.update(exc);count+=1
            for p in sorted(exc):
                ok,s,_,leaves=solve(forms,forbid,specs,p)
                assert ok,(E,ms,gh,p,leaves[:2])
                stats.update(s)
        print("PASS shape",E,"cumulative patterns",count,"stats",dict(stats),flush=True)
    assert count==240, count
    print("ALL PURE RESIDUAL PATTERNS PASS; exceptional primes",sorted(primes))
if __name__=="__main__":main()
