"""Exact replay of two unbounded-order q=4 bipartite dependency theorems.
Python standard library; compile the small exact integer checker with C++17.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import chain, combinations, permutations, product
from math import comb
from pathlib import Path
import subprocess, tempfile

p=Q(1,4); s=1-p; u=Q(11,25); R=1000; D=24
F=lambda n: 1-s**n-n*p*s**(n-1)
def ceil(x): return (x.numerator+x.denominator-1)//x.denominator

def profiles(cap):
    out={}
    for h in range(1,cap+1):
        rows=set()
        for d in range(max(3,h+1),D+1):
            tau=min(1,u/F(d-1)); n=d-1-h
            # d=D represents every d>=D: each conditional probability <=tau(D).
            q=tuple(ceil(R*tau*(1 if d==D or j>=2 else 1-s**n if j==1 else F(n))) for j in range(h+1))
            rows.add(q)
        # The events are coordinatewise increasing, so dominated rows may be omitted.
        out[h]=sorted(q for q in rows if not any(z!=q and all(b>=a for a,b in zip(q,z)) for z in rows))
    return out

@lru_cache(None)
def canonical(r,pat):
    edges=tuple(tuple(i for i in range(r) if e>>i&1) for e in pat)
    def colors(sig):
        d={s:k for k,s in enumerate(sorted(set(sig)))}
        return [d[x] for x in sig]
    # Isomorphism-invariant color refinement; only permute tied classes.
    col=colors([tuple(sum(i in e and len(e)==k for e in edges) for k in range(2,r+1)) for i in range(r)])
    while True:
        sig=[(col[i],tuple(sorted(tuple(sorted(col[j] for j in e if j!=i)) for e in edges if i in e))) for i in range(r)]
        c=colors(sig)
        if len(set(c))==len(set(col)): break
        col=c
    groups=[[i for i in range(r) if c[i]==k] for k in range(max(c)+1)]
    ans=None
    for g in product(*(permutations(G) for G in groups)):
        perm=[0]*r
        for k,i in enumerate(chain.from_iterable(g)): perm[i]=k
        x=tuple(sorted(sum(1<<perm[i] for i in e) for e in edges))
        if ans is None or x<ans: ans=x
    return ans

@lru_cache(None)
def allpats(r,cap,support):
    """All multihypergraphs up to relabeling, including disconnected ones."""
    if r==1:return ((),)
    out=set();v=1<<(r-1)
    for pat in allpats(r-1,cap,support):
        deg=[sum(e>>i&1 for e in pat) for i in range(r-1)]
        spare=[i for i in range(r-1) for _ in range(cap-deg[i])]
        pairs=[set(combinations(spare,k)) for k in range(cap+1)]
        groups=list(Counter(pat).items())
        def go(k,left,acc):
            if k==len(groups):
                for z in range(left+1):
                    for pair in pairs[z]:
                        x=tuple(sorted(acc+tuple(v|(1<<i) for i in pair)))
                        out.add(canonical(r,x))
                return
            e,m=groups[k]; top=min(m,left) if e.bit_count()<support else 0
            for z in range(top+1): go(k+1,left-z,acc+(e,)*(m-z)+(e|v,)*z)
        go(0,cap,())
    return tuple(sorted(out))

def connected(r,p):
    a=1
    while True:
        b=a
        for e in p:
            if a&e: b|=e
        if a==b:return a==(1<<r)-1
        a=b

L2={1:(u,Q(1)),2:(Q('.247'),Q('.694')),3:(Q('.163'),Q('.424')),4:(Q('.118'),Q('.298')),5:(Q('.090'),Q('.228')),6:(Q('.077'),Q('.180'))}
L3={1:(u,Q(1)),2:(Q('.275'),Q('.694')),3:(Q('.202'),Q('.429')),4:(Q('.172'),Q('.321')),5:(Q('.086'),Q('.229')),6:(Q('.053'),Q('.157'))}

def input_data(cap,support,limits,counts):
    rows=[f'{p.numerator} {p.denominator} {R} {cap} 6']
    P=profiles(cap)
    for h,qs in P.items():
        rows.append(str(len(qs)))
        rows.extend(f'{q[0]} {q[1]} {q[-1]}' for q in qs)
    for r in range(2,7):
        pats=[x for x in allpats(r,cap,support) if connected(r,x)]
        assert len(pats)==counts[r-2]
        a,b=limits[r]; assert (R*a).denominator==(R*b).denominator==1
        rows.append(f'{len(pats)} {int(R*a)} {int(R*b)}')
        rows.extend(f'{len(x)} '+ ' '.join(map(str,x)) for x in pats)
    return '\n'.join(rows)+'\n'

def convolution(limits,n):
    A=[Q(1)]; B=[Q(1)]
    for c in range(1,n+1):
        A.append(max(A[c-r]*a for r,(a,b) in limits.items() if r<=c))
        B.append(max(A[c-r]*(b-a)+B[c-r]*a for r,(a,b) in limits.items() if r<=c))
    return A,B

def gain(c):return min(F(c),u*F(c)/F(c-1))
def charge(c,B):return s*(Q(c,c-1)*u-B)
assert s*u*Q(10,9)==Q(11,30)

# Read-three certificate (no bound on component sizes).
P={h:[tuple(Q(q,R) for q in v) for v in x] for h,x in profiles(2).items()};P[0]=[(u,)]
def K(z):
    return max(sum(comb(h,j)*p**j*s**(h-j)*(1+(z-1)*q[j])**3 for j in range(h+1)) for h,qs in P.items() for q in qs)
zs={7:Q('4.3'),8:Q('4.9'),9:Q('5.4'),10:Q(6),11:Q('6.5'),12:Q(7),13:Q('7.6'),14:Q('8.1')}
bs={7:Q('.158'),8:Q('.098'),9:Q('.060'),10:Q('.036'),11:Q('.022'),12:Q('.013'),13:Q('.008'),14:Q('.0045')}
for c,z in zs.items():assert K(z)**c<=(bs[c]*z**(c-1))**3
assert K(zs[14])<zs[14]**3
_,B=convolution(L2,6)
w={3:Q('.427'),4:Q('.212'),5:Q('.054'),6:Q('-.081'),7:Q('-.155'),8:Q('-.178')};tail=Q('-.186')
for c in range(3,14):
    b=B[c] if c<=6 else bs[c]
    assert p+s*b-gain(c)<=w.get(c,tail)
    if c<=9:assert charge(c,b)<=Q(11,30)
assert p-u+s*bs[14]<=tail and F(13)>=u
assert sum(w.values())+2*tail==Q(-93,1000)
assert sum(w.values())+2*tail+Q(1,4)*Q(11,30)==Q(-1,750)

# Six-neighbor component certificate, shared incidence <=3, support <=4.
_,B=convolution(L3,60)
w={3:Q('.439'),4:Q('.230'),5:Q('.061'),6:Q('-.095')};tail=Q('-.188')
for c in range(3,61):
    assert p+s*B[c]-gain(c)<=w.get(c,tail)
    if c<=9:assert charge(c,B[c])<=Q(11,30)
assert F(60)>=u and p-u+s*(u**11+11*(1-u)*u**10)<=tail
assert sum(w.values())+4*tail==Q(-117,1000)
assert sum(w.values())+4*tail+Q(31,100)*Q(11,30)==Q(-1,300)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'exact')
        subprocess.run(['g++','-O2','-std=c++17',str(Path(__file__).with_name('dependency_read122.cpp')),'-o',exe],check=True)
        for cap,support,lim,counts in [(2,3,L2,[2,5,7,15,32]),(3,4,L3,[3,12,71,457,4240])]:
            subprocess.run([exe],input=input_data(cap,support,lim,counts),text=True,check=True)
    print('Read-three histogram -93/1000; 4J<=M leaves -1/750.')
    print('Six-component histogram -117/1000; 100J<=31M leaves -1/300.')
