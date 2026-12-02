#!/usr/bin/env python3
"""Exact certificates for the improved linear McKay threshold (stdlib only).
All inequality coefficients are rational. No floating point is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product, combinations
from math import factorial, comb
from random import Random

def partitions(n):
    if n==0: yield (); return
    def extend(a, top):
        if len(a)==n: yield tuple(a); return
        for x in range(top+2): yield from extend(a+[x],max(top,x))
    yield from extend([0],0)

@lru_cache(None)
def canon(es):
    ds=Counter(x for e in es for x in e)
    groups=[tuple(i for i,d in ds.items() if d==j) for j in sorted(set(ds.values()),reverse=True)]
    best=None
    for ps in product(*(permutations(g) for g in groups)):
        m={x:i for i,x in enumerate(sum(ps,()))}
        e=tuple(sorted(tuple(sorted((m[a],m[b]))) for a,b in es))
        if best is None or e<best: best=e
    return best

def normalize(es): return canon(tuple(sorted(tuple(sorted(e)) for e in es)))

def graph_counts():
    simple=Counter(); multi=Counter(); seen=0
    for a in partitions(8):
        seen+=1; es=[tuple(sorted(a[i:i+2])) for i in range(0,8,2)]
        if any(u==v for u,v in es): continue
        h=normalize(es); multi[h]+=1
        if len(set(es))==4: simple[h]+=1
    assert seen==4140 and sum(multi.values())==1657 and sum(simple.values())==873
    return simple,multi

def coeffs(counter):
    tab=defaultdict(Counter)
    for h,num in counter.items():
        v=max(max(e) for e in h)+1
        for a in partitions(v):
            es=[(a[x],a[y]) for x,y in h]
            if any(x==y for x,y in es):continue
            j=max(a)+1; mu=(-1)**(v-j)
            for k in Counter(a).values():mu*=factorial(k-1)
            tab[normalize(es)][v]+=F(num*mu,16)
    return tab

# Explicit graph types; canonical labeling as in canon. Each h bound is
# coeff*S^(a/2)*R^(b/2)*abs(L)^c. The final flag proves h>=0.
d=F(10,7); p=F(1,40); t=F(4,25); dz=F(9,40)
assert d*d>2 and t*t>p and dz*dz>2*p
raw=[
('01 01 01 01',2,4,0,0,True),
('01 01 01 02',2*d,3,1,0,False),
('01 01 02 02',2,4,0,0,True),
('01 01 02 12',2,4,0,0,False),
('01 01 01 23',4,3,0,1,False),
('01 01 02 03',1,2,2,0,True),
('01 01 02 13',2,3,1,0,False),
('01 01 02 23',1,2,2,0,False),
('01 01 23 23',4,4,0,0,True),
('01 02 03 12',2*d,3,1,0,False),
('01 02 13 23',4,4,0,0,True),
('01 01 02 34',2*d,2,1,1,False),
('01 01 23 24',2,2,2,0,True),
('01 02 03 04',1,0,4,0,True),
('01 02 03 14',d,1,3,0,False),
('01 02 12 34',4*d,3,0,1,False),
('01 02 13 24',2,2,2,0,True),
('01 01 23 45',8,2,0,2,True),
('01 02 03 45',2,0,3,1,False),
('01 02 13 45',2*d,1,2,1,False),
('02 03 14 15',1,0,4,0,True),
('01 02 34 56',4,0,2,2,True),
('01 23 45 67',16,0,0,4,True),
]
bounds={normalize([tuple(map(int,e)) for e in h.split()]):(F(k),a,b,c,pos) for h,k,a,b,c,pos in raw}
assert len(bounds)==23

def ppower2(e):
    assert e>=0 and int(e)==e
    return p**(int(e)//2)*(t if int(e)%2 else 1)

def leading_poly(tab,offset,drop_negative):
    out=Counter(); checks=0
    for h,(k,a,b,c,pos) in bounds.items():
        terms=sorted((v,z) for v,z in tab[h].items() if z)
        if not terms:continue
        for (u,y),(v,z) in zip(terms,terms[1:]):
            assert v==u+1 and y*z<0 and abs(z)*p<=abs(y)
            checks+=1
        v,z=terms[0]
        if drop_negative and z<0 and pos:continue
        out[(a,b,c)]+=abs(z)*k*ppower2(2*(v-offset-c)-b)
    return dict(out),checks

# Small exact polynomial library; homogeneous in A,B,C.
def add(*ps):
    o=Counter()
    for f in ps:
        for a,c in f.items():o[a]+=c
    return {a:c for a,c in o.items() if c}
def scale(f,c):return {a:c*b for a,b in f.items() if c*b}
def mul(f,g):
    o=Counter()
    for a,b in f.items():
        for c,d in g.items():o[tuple(x+y for x,y in zip(a,c))]+=b*d
    return {a:c for a,c in o.items() if c}
def power(f,n):
    o={(0,0,0):F(1)}
    for _ in range(n):o=mul(o,f)
    return o
def term(c,a,b,e):return {(a,b,e):F(c)}
A=term(1,1,0,0); B=term(1,0,1,0); C=term(1,0,0,1)
W=add(power(A,2),power(B,2),power(C,2)); sumvars=add(A,B,C)
def prod(*fs):
    o={(0,0,0):F(1)}
    for f in fs:o=mul(o,f)
    return o

def polya_positive(f,limit=120):
    """Prove positivity in nonnegative orthant by multiplying by (A+B+C)^r."""
    for r in range(limit+1):
        if min(f.values())>=0:return r,len(f)
        f=mul(f,sumvars)
    raise AssertionError('No positive coefficient certificate within limit')

def conditional_poly():
    Bz=add(B,scale(A,dz)); Cz=add(C,scale(B,dz))
    a2=power(A,2); a3=power(A,3); b2=power(B,2); b3=power(B,3)
    T0=add(scale(b3,2*d),scale(prod(a2,B),6*d*p+3*d),scale(a3,4*d*p*t+3*d*t))
    T1=scale(add(scale(a3,2*d*t),scale(prod(A,B,Bz),4*t),scale(prod(a2,Bz),4*p),scale(prod(b2,Cz),2*t),scale(prod(a2,Cz),2*p*t),prod(a2,Bz),scale(prod(a2,Cz),t)),3)
    ca=add(scale(prod(A,power(Bz,2)),d*t),scale(prod(a2,Bz),4*p),scale(a3,6*p*t))
    cd=add(scale(prod(A,Bz,Cz),2*d*p),scale(prod(A,power(Bz,2)),2*d*p*t),scale(prod(a2,Bz),4*p*p),scale(a3,4*p*p*t))
    la=add(scale(prod(B,power(Bz,2)),d*p),scale(prod(B,a2),2*d*p*p))
    ld=add(scale(prod(B,power(Cz,2)),d*p),scale(prod(B,power(Bz,2)),d*p*p),scale(prod(B,a2),d*p**3))
    T2=scale(add(ca,cd,la,ld),3)
    return add(T0,T1,T2)

def eval_h(h,x,n):
    v=max(max(e) for e in h)+1
    out=0
    for a in product(range(n),repeat=v):
        val=1
        for i,j in h:
            if a[i]==a[j]:val=0;break
            val*=x[tuple(sorted((a[i],a[j])))]
            if val==0:break
        out+=val
    return out

def verify_expansions(J,Q):
    rng=Random(50604440); count=0
    for n in range(4,7):
        es=list(combinations(range(n),2))
        for _ in range(2):
            x={e:rng.randrange(-2,3) for e in es}
            vals={h:eval_h(h,x,n) for h in bounds}
            for k in range(2,n+1):
                j=q=0
                for B0 in combinations(range(n),k):
                    vv=[x[e] for e in combinations(B0,2)]
                    q+=sum(vv)**4
                    for t0 in combinations(vv,4):
                        j+=24*t0[0]*t0[1]*t0[2]*t0[3]
                inc=lambda v: F(comb(n-v,k-v),comb(n,k)) if v<=k else F(0)
                for tab,expected in [(J,j),(Q,q)]:
                    rhs=sum(vals[h]*sum(z*inc(v) for v,z in tab[h].items()) for h in bounds)
                    assert rhs==F(expected,comb(n,k))
                    count+=1
    return count

def verify_conditioned():
    rng=Random(50604441); count=0
    for n in range(4,9):
        es=list(combinations(range(n),2)); rem=tuple(range(2,n)); out=list(combinations(rem,2))
        for _ in range(3):
            y={e:rng.randrange(-3,4) for e in es}; y[0,1]=0
            c={i:y[0,i]+y[1,i] for i in rem}; de={i:y[0,i]*y[1,i] for i in rem}
            rz={i:sum(y[e] for e in out if i in e) for i in rem}; dz0={i:sum(y[e]**2 for e in out if i in e) for i in rem}
            Lc=sum(c.values()); Sc=sum(v*v for v in c.values()); P3=sum(v**3 for v in c.values()); Lz=sum(y[e] for e in out); Sz=sum(y[e]**2 for e in out); Rz=sum(v*v for v in rz.values())
            Pz=sum(y[i,j]*c[i]*c[j] for i,j in out); Az=sum(rz[i]*c[i] for i in rem); Bz=sum(rz[i]*c[i]**2 for i in rem)
            czr=sum(c[i]*y[tuple(sorted((i,j)))]*rz[j] for i in rem for j in rem if i!=j)
            ca=sum(c[i]*rz[i]**2 for i in rem)+2*czr-3*sum(c[i]*dz0[i] for i in rem)
            cd=2*Lz*Az-2*sum(c[i]*rz[i]**2 for i in rem)-2*czr+2*sum(c[i]*dz0[i] for i in rem)
            for K in range(len(rem)+1):
                count+=1; N0=comb(len(rem),K)
                inc=lambda v: F(comb(len(rem)-v,K-v),N0) if v<=K else F(0)
                q2,q3,q4,q5=(inc(i) for i in [2,3,4,5])
                t0=q3*(Lc**3-3*Lc*Sc+2*P3)+6*q2*(sum(de.values())*Lc-sum(de[i]*c[i] for i in rem))
                t1=3*(2*(q2-2*q3+q4)*Pz+2*(q3-q4)*(Lc*Az-Bz)+q4*(Lc*Lc-Sc)*Lz+2*(q2-q3)*sum(rz[i]*de[i] for i in rem)+2*q3*sum(de.values())*Lz)
                t2=3*((q3-q4)*ca+(q4-q5)*cd+q4*Lc*(Rz-2*Sz)+q5*Lc*(Lz*Lz+Sz-Rz))
                rr=[0,0,0]
                for Z in combinations(rem,K):
                    ep=[y[h,i] for i in Z for h in [0,1]]; zz=[y[e] for e in combinations(Z,2)]
                    rr[0]+=6*sum(x*a*b for x,a,b in combinations(ep,3))
                    rr[1]+=6*sum(x*a*b for x,a in combinations(ep,2) for b in zz)
                    rr[2]+=6*sum(x*a*b for x in ep for a,b in combinations(zz,2))
                assert [t0,t1,t2]==[F(x,N0) for x in rr]
    return count

def main():
    s,m=graph_counts(); J=coeffs(s); Q=coeffs(m)
    assert set(J)==set(Q)==set(bounds)
    pj,jchecks=leading_poly(J,3,True); pq,qchecks=leading_poly(Q,2,False)
    w2=power(W,2)
    cj=polya_positive(add(scale(w2,4),scale(pj,-1)))
    cq=polya_positive(add(scale(w2,2),scale(pq,-1)))
    T=conditional_poly(); ct=polya_positive(add(scale(power(W,3),49),scale(power(T,2),-1)))
    assert t*(d*(1+dz)**3+3*(1+dz)+2)<2
    assert (d+t*(1+dz))**2<F(8,3)
    d0=F(17,40); u0=F(31,20); v0=F(14,15)
    assert 1-23*p==d0 and 2-18*p==u0 and F(4,3)-16*p==v0
    assert 2*(1+3*p)**2/d0+F(9,4)<8
    assert (1+3*p)**2/(2*d0)+F(9,4)+18*p/u0+9*p*p/v0<4
    assert max(1/(2*d0),1/u0,1/v0)<F(6,5)
    assert F(11,5)**2>4*F(6,5)
    assert 32*p<1 and (16+36*t*F(11,5))*p<1
    print('4140 endpoint partitions; 23 types; alternating checks',jchecks,qchecks)
    print('Polya certificates J,Q,T:',cj,cq,ct)
    print('exact expansion checks:',verify_expansions(J,Q),'conditional identities:',verify_conditioned())
    print('threshold n>=40(k-2)+2; strict gap PASS')
    # three vertex asymptotic witness at p=7/57
    pp=F(7,57); f=[F(1,82)-F(j,10)+comb(j,2) for j in range(4)]
    m2=sum(comb(3,j)*pp**j*(1-pp)**(3-j)*f[j]**2 for j in range(4)); m4=sum(comb(3,j)*pp**j*(1-pp)**(3-j)*f[j]**4 for j in range(4))
    assert pp**2*m4>m2*m2
    print('three-vertex witness p=7/57; exact positive normalized gap:',pp**2*m4/m2**2-1)

if __name__=='__main__':main()
