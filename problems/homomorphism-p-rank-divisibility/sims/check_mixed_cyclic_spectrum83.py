#!/usr/bin/env python3
"""Exact finite diagnostics for mixed cyclic spectrum (A83).

No numerical character evaluation. Induced-character fixed dimensions are
counted by double-coset orbits and exact kernel membership. Then the
incidence columns are tested against conjugate containment. A separate
literal base-group calculation checks the odd-neutralization cancellation.
"""
import itertools as it
import math
from collections import defaultdict, Counter

def factors(n):
    return [p for p in range(2,n+1) if n%p==0 and
            all(p%d for d in range(2,math.isqrt(p)+1))]

def phi(n):
    return sum(math.gcd(i,n)==1 for i in range(1,n+1))

class Group:
    def __init__(self, elems, one, mul):
        self.E=list(elems); self.one=one; self.mul=mul
        self.inv={g:next(h for h in self.E if mul(g,h)==one) for g in self.E}
        self.subs={}
        for g in self.E:
            a=[one]; x=g
            while x!=one:
                a.append(x); x=mul(x,g)
            self.subs.setdefault(frozenset(a),(g,a))
        self.classes=[]; seen=set()
        for D in sorted(self.subs,key=lambda s:len(s)):
            if D in seen: continue
            cls={frozenset(self.conj(g,d) for d in D) for g in self.E}
            seen.update(cls); self.classes.append((D,cls))
    def conj(self,g,d):
        return self.mul(self.mul(g,d),self.inv[g])
    def cosets(self,D):
        reps=[]; lookup={}
        for g in self.E:
            if g in lookup: continue
            i=len(reps); reps.append(g)
            for d in D: lookup[self.mul(g,d)]=i
        return reps,lookup
    def codim(self,C,D,S):
        """Ind_D^A of character with order product(S)."""
        reps,lookup=self.cosets(D)
        dgen,pows=self.subs[D]; image=math.prod(S)
        ker=frozenset(pows[::image])
        cgen,_=self.subs[C]; seen=set(); bad=0
        for i,g in enumerate(reps):
            if i in seen: continue
            x=i
            while x not in seen:
                seen.add(x); x=lookup[self.mul(cgen,reps[x])]
            assert x==i
            if any(self.conj(self.inv[g],c) in D and
                   self.conj(self.inv[g],c) not in ker for c in C):
                bad+=1
        # dimension - fixed dimension: number of bad orbits plus
        # sum of (orbit length - 1), which is even.
        return bad%2

def make_group(q,r,eta,z):
    # C_q ⋊ C_r × C_z, with eta of order dividing r.
    return Group(it.product(range(q),range(r),range(z)),(0,0,0),
        lambda a,b: ((a[0]+pow(eta,a[1],q)*b[0])%q,
                     (a[1]+b[1])%r,(a[2]+b[2])%z))

def parity_test(G):
    cols=[]; checks=0
    for D,_ in G.classes[1:]:
        qs=factors(len(D))
        Ss=[s for k in range(1,len(qs)+1) for s in it.combinations(qs,k)]
        col=[]
        for C,_ in G.classes[1:]:
            p=sum(G.codim(C,D,S) for S in Ss)%2
            mark=int(any(all(G.conj(g,d) in C for d in D) for g in G.E))
            assert p==mark
            col.append(p); checks+=1
        cols.append(col)
    n=len(cols)
    # Matrix row/column index uses increasing order of cyclic subgroup.
    for i in range(n):
        assert cols[i][i]==1
        assert all(cols[i][j]==0 for j in range(i))
    # Solve every sign assignment when small, otherwise deterministic basis
    # and pseudo-random masks; reconstruct signs exactly.
    targets=(range(1<<n) if n<=12 else [0,(1<<n)-1]+[1<<i for i in range(n)]+
             [((i+1)*0x9e3779b97f4a7c15)% (1<<n) for i in range(128)])
    count=0
    for x in targets:
        acc=[0]*n
        for i in range(n):
            if acc[i]!=(x>>i)&1:
                acc=[a^b for a,b in zip(acc,cols[i])]
        assert all(a==(x>>i)&1 for i,a in enumerate(acc)); count+=1
    return checks,count,n

def divisors(n): return [d for d in range(1,n+1) if n%d==0]
def multiply(x,y,N,M):
    out={d:0 for d in divisors(N)}
    for i,a in x.items():
        for j,b in y.items():
            l=math.lcm(i,j)
            out[l]=(out[l]+a*b*phi(math.gcd(i,j)))%M
    return out

def neutralization_test(q,r,eta,N,k,L,t):
    """Literal G×(C_N)^t cyclic subgroups, quotient B×(C_N)^t.

    In these metabelian Frobenius groups K=C_q, B=C_r.  The padding
    is binary-neutral. Weighted cyclic counts use exactly the weights
    of the guaranteed auxiliary-field representation (we do not
    enumerate that astronomically large module).
    """
    assert math.gcd(q*r*N,2*L)==1
    P=list(it.product(range(N),repeat=t)); zero=(0,)*t
    def paddmul(x,y): return tuple((a+b)%N for a,b in zip(x,y))
    def mul(x,y):
        return ((x[0]+pow(eta,x[1],q)*y[0])%q,
                (x[1]+y[1])%r,paddmul(x[2],y[2]))
    one=(0,0,zero)
    counts=Counter(); lift_by_C=defaultdict(Counter); all_c=set()
    # Enumerate subgroups by canonical frozenset of elements.
    E=it.product(range(q),range(r),P)
    for x in E:
        if x in all_c: continue
        a=[one]; y=x
        while y!=one:
            a.append(y); y=mul(y,x)
        # Mark generators, not every element (which would omit subgroups).
        d=len(a)
        for j in range(d):
            if math.gcd(j,d)==1: all_c.add(a[j])
        if N%d: continue
        C=frozenset((b,u) for _,b,u in a)
        counts[d]+=1
        lift_by_C[C][d]+=1
    by_fiber=defaultdict(list)
    for C,lifts in lift_by_C.items():
        # Include all cyclic subgroups of A with order dividing N;
        # quotient order divides lift order, so the recorded fiber
        # supports every subgroup relevant to this test.
        bset=frozenset(b for b,_ in C)
        by_fiber[(bset,len(C))].append(C)
    # Include any quotient subgroups with zero lift count: for our
    # split example every C has a lift of the same order.
    signed=Counter(); nclasses=0
    for (bset,d), Cs in by_fiber.items():
        if d==1:
            signed.update(lift_by_C[Cs[0]])
            continue
        assert all(lift_by_C[c]==lift_by_C[Cs[0]] for c in Cs)
        # Choose the negative count, which is attainable since |Cs|≥t.
        # All cyclic conjugacy classes in A are singletons (abelian).
        assert len(Cs)>=t>=L-1
        j=next(j for j in range(t+1) if (len(Cs)-2*j)%L==0)
        for i,C in enumerate(Cs):
            for d2,v in lift_by_C[C].items():
                signed[d2]+=(-1 if i<j else 1)*v
        nclasses+=len(Cs)
    kernel={d:int(q%d==0) for d in divisors(N)}
    assert all((signed[d]-kernel[d])%L==0 for d in kernel)
    assert all((signed[d]-counts[d])%2==0 for d in kernel)
    G=make_group(q,r,eta,1)
    orig={d:sum(len(C)==d for C in G.subs) for d in divisors(N)}
    assert all((counts[d]-orig[d])%2**k==0 for d in kernel)
    return sum(counts.values()),nclasses,len(by_fiber)

def main():
    allchecks=allmasks=0
    for args in [(7,3,2,1),(7,3,2,5),(9,3,1,1),(3,3,1,5),(13,3,3,1)]:
        # q=9 is also allowed for the abelian cyclic factor test.
        G=make_group(*args)
        c,m,n=parity_test(G); allchecks+=c; allmasks+=m
        print("parity",args,"order",len(G.E),"classes",n+1,"marks",c,"masks",m)
    # L=5, t=4: c(C3^4)=1+40 e3, neutral mod 4.
    print("neutralization",neutralization_test(7,3,2,3,2,5,4))
    # L=3, observed N=7, base C7 ⋊ C5 with trivial action (abelian)
    # P'-coprimality is respected; c(C7^2)=1+8 e7, neutral mod 8.
    print("neutralization",neutralization_test(7,5,1,7,3,3,2))
    print("TOTAL marks",allchecks,"sign assignments",allmasks,"PASS")

if __name__=="__main__": main()
