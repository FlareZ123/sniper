#!/usr/bin/env python3
"""Exact GF(16) normal-mass obstruction to a four-vertical, order-four shear lift.
Standard library only.  No SAT solver, cutoff, floating point or unproved search premise.
"""
from collections import Counter
from itertools import combinations_with_replacement, product

q=16; m=8

def mul(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1;a<<=1
        if a&q:a^=19
    return r
M=[[mul(a,b) for b in range(q)] for a in range(q)]
sq=[M[a][a] for a in range(q)]
inv=[0]+[next(b for b in range(1,q) if M[a][b]==1) for a in range(1,q)]
T=[a^sq[a]^sq[sq[a]]^sq[sq[sq[a]]] for a in range(q)]
assert set(T)=={0,1} and {a for a in range(q) if not T[a]}==set(range(8))
K={a for a in range(q) if sq[sq[a]]==a};assert K=={0,1,6,7}
# All directions, ordered in slope rows, plus the vertical direction.
V=[(1,a,c) for a in range(q) for c in range(q)]+[(0,1,c) for c in range(q)]+[(0,0,1)]
n=len(V);allmask=(1<<n)-1
P=[[1]*q for a in range(q)]
for a in range(q):
    for i in range(1,q):P[a][i]=M[P[a][i-1]][a]
# Degree-q-1 homogeneous moment equations over F, expanded into binary equations.
mom=[]
for i in range(q):
    for j in range(q-i):
        k=q-1-i-j
        co=[M[M[P[x][i]][P[y][j]]][P[z][k]] for x,y,z in V]
        h=0
        for x in range(q):
            for z in range(q):
                if not T[z]:h^=M[M[P[x][i]][P[sq[x]][j]]][P[z][k]]
        for bit in range(4):
            mom.append((sum(((v>>bit)&1)<<l for l,v in enumerate(co)),h>>bit&1))

def solve(eq):
    """Return particular solution and basis of every binary solution, or None."""
    piv={}
    for v,b in eq:
        x=v|(b<<n)
        while x&allmask:
            j=(x&allmask).bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
        else:
            if x:return None
    free=[j for j in range(n) if j not in piv];out=[]
    for f in [-1]+free:
        x=1<<f if f>=0 else 0
        for j,v in sorted(piv.items()):
            b=(v&x).bit_count()%2
            if f<0:b^=v>>n&1
            if b:x^=1<<j
        out.append(x)
    assert all((v&out[0]).bit_count()%2==b for v,b in eq)
    assert all(all((v&x).bit_count()%2==0 for v,b in eq) for x in out[1:])
    return out[0],out[1:]

def profile(L):
    B={(x,sq[x]^1) for x in L};rho={0:1,q:1}
    for a in range(1,q):rho[a]=1+int(a in L)-T[inv[a]]
    W={};O={}
    for a in range(q+1):
        cnt=Counter(x if a==q else y^M[a][x] for x,y in B)
        for b in range(q):
            w=rho[a]+(0 if a in (0,q) else T[M[b][sq[inv[a]]]])
            if cnt[b]:assert cnt[b]==w;continue
            if w:W[a,b]=w
        O[a]=sum(w%2 for (aa,b),w in W.items() if aa==a)
    assert sum(W.values())==q*q-m-4 and O[0]==O[q]==12
    assert all(O[a]==4 for a in range(1,q) if a not in L)
    return rho,W,O

def parities(L,C,rho,W,O):
    eq=mom+[(1<<(n-1),0)];ts=sorted(L-{0})
    for a in range(q+1):
        eq.append((((1<<q)-1)<<(q*a),O[a]%2))
        if a not in (0,q) and rho[a]%2:
            for c in range(q):
                if T[M[a][c]]:eq.append((1<<(q*a+c),0))
        for t in ts:
            delta=sq[inv[t]] if a==q else inv[t]^M[a][sq[inv[t]]]
            if delta:
                for c in range(q):eq.append(((1<<(q*a+c))^(1<<(q*a+(c^delta))),0))
    # At slope a=t, the involution stabilizes the projected bundle.
    # Odd weight forces each line fixed; hence c=b/a^3+C[a]/a.
    for a in ts:
        cs={M[inv[a]][M[b][sq[inv[a]]]^C[a]] for (aa,b),w in W.items() if aa==a and w%2}
        assert len(cs)==O[a]
        for c in range(q):eq.append((1<<(q*a+c),int(c in cs)))
    sol=solve(eq);assert sol
    p,bs=sol;out=[]
    for i in range(1<<len(bs)):
        x=p
        for j,b in enumerate(bs):
            if i>>j&1:x^=b
        f=tuple(tuple((x>>(q*a+c))&1 for c in range(q)) for a in range(q+1))
        if any(sum(f[a])!=O[a] for a in range(1,q)):continue
        if sum(f[0]) not in (4,12) or sum(f[q]) not in (4,12):continue
        out.append(f)
    assert len(out)==8
    return len(bs),out

def tangents(f,shift):
    S={i for i in range(q) if f[i]};orbs={frozenset(i^j for j in shift) for i in range(q)}
    assert len(orbs)==4
    if len(S)==12:return [tuple(f)]
    assert len(S)==4 and S in orbs
    return [tuple(3*int(i in S) for i in range(q))]+[
        tuple(int(i in S)+2*int(i in Q) for i in range(q)) for Q in sorted(orbs,key=lambda x:sorted(x)) if Q!=S]

norms=[(A,D) for A in range(q) for D in range(q)]
full=[int(D==sq[A]) for A,D in norms]
lines={(a,c):tuple((c^M[a][D])*q+D for D in range(q)) for a in range(1,q) for c in range(q)}

def check(L,C):
    rho,W,O=profile(L);dim,fs=parities(L,C,rho,W,O)
    S={0}|{inv[t] for t in L if t};SS={sq[t] for t in S}
    orbs=sorted({tuple(sorted((A^t)*q+(D^sq[t]) for t in S)) for A,D in norms})
    assert len(orbs)==64 and all(len(Q)==4 for Q in orbs)
    r={a:sum(w==2 for (aa,b),w in W.items() if aa==a) for a in range(1,q)}
    R=sum(r.values());slacks=Counter();tested=0;good=0
    # Orbit additions to each inverse Radon sum.
    keys=list(lines);basecnt=[tuple(len(set(Q)&set(lines[key]))*m for key in keys) for Q in orbs]
    for f in fs:
        bo=[sum((3 if rho[a]==2 else 1)*f[a][A^M[a][D]] for a in range(1,q)) for A,D in norms]
        for n0,ni in product(tangents(f[0],S),tangents(f[q],SS)):
            b=[bo[i]+n0[A]+ni[D] for i,(A,D) in enumerate(norms)]
            assert all(x%2==0 for x in b)
            ell=[((m*full[i]-x)//2)%m for i,x in enumerate(b)]
            assert all(len({ell[i] for i in Q})==1 for Q in orbs)
            slack=q*R-sum(ell);slacks[slack]+=1
            if slack<0:continue
            assert slack%(m*len(S))==0
            depth=slack//(m*len(S))
            # In this exact census depth is 0 or 2, checked rather than assumed.
            assert depth<=2
            u=[sum(ell[i] for i in lines[a,c])-R+r[a] for a,c in keys]
            for js in combinations_with_replacement(range(len(orbs)),depth):
                tested+=1;valid=True
                for j,(a,c) in enumerate(keys):
                    v=u[j]+sum(basecnt[k][j] for k in js)
                    if v<0 or v%q or v//q>r[a] or (rho[a]==2 and T[M[a][c]] and v):
                        valid=False;break
                good+=valid
    assert good==0
    print('L',sorted(L),'C',C,'dimension',dim,'parities',len(fs),'slacks',dict(sorted(slacks.items())),'inverse tests',tested,'survivors',good,flush=True)
    return tested

if __name__=='__main__':
    # All scalar GF4 subspaces modulo Frobenius.
    spaces={frozenset(M[a][t] for t in K) for a in range(1,q)}
    reps=[]
    while spaces:
        L=min(spaces,key=lambda x:sorted(x));reps.append(set(L));Q=L
        for _ in range(4):spaces.discard(Q);Q=frozenset(sq[t] for t in Q)
    assert reps==[{0,1,6,7},{0,2,12,14}]
    total=0
    for L in reps:
        t,s,u=sorted(L-{0});assert t^s==u
        left=set(product(range(8),repeat=2));offsets=[]
        while left:
            c=min(left);offsets.append(c)
            orb={(c[0]^M[A][t]^sq[M[A][t]],c[1]^M[A][s]^sq[M[A][s]]) for A in range(q)}
            assert len(orb)==q;left-=orb
        assert offsets==[(0,0),(0,2),(0,4),(0,6)]
        for v,w in offsets:total+=check(L,{t:v,s:w,u:v^w^1})
    assert total==33424 # 4*(4*2080 + 36), all other cases have negative slack
    print('PASS: all eight normalized cases,',total,'exact inverse tests, no survivors')
