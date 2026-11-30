#!/usr/bin/env python3
"""Exact corroboration of the composite intermediate-tail arithmetic model."""
from math import gcd,isqrt,factorial

def phi_sieve(R):
    phi=list(range(R+1))
    for k in range(2,R+1):
        if phi[k]==k:
            for j in range(k,R+1,k):
                phi[j]-=phi[j]//k
    return phi

def ideal_tail(p,U):
    phi=phi_sieve(U)
    total=0
    for x in range(1,U):
        d=gcd(x,p);q=x//d;P=p//d
        if q==1:
            val=2*((U-1)//x)*phi[x]
        else:
            c=(-pow(P,-1,q))%q
            den=q*x
            count=0
            for u in range(1,q):
                if gcd(u,q)!=1:
                    continue
                K=(c*u*u)%q
                lo=(-(q-K)*U-u*x)//den+1
                hi=(K*U-(q+u)*x-1)//den
                count+=max(0,hi-lo+1)
            assert phi[x]%phi[q]==0
            val=count*(phi[x]//phi[q])
        total+=val
    return total

def scan_tail_table(p,Rs):
    counts=[0]*len(Rs)
    for r in range(p):
        j=(r*r-r-1)%p
        i=0
        while j>i:
            i+=1
            j=(j-r)%p
        for k,R in enumerate(Rs):
            counts[k]+=i*R>p
    return counts

def lattice_lifts_check(p):
    B=isqrt((p-1)//2)
    phi=phi_sieve(max(1,B))
    seen=set()
    for x in range(1,B+1):
        d=gcd(x,p);q=x//d;P=p//d
        for s in range(-(B//d),B//d+1):
            if gcd(s,q)!=1:
                continue
            r0=(s*pow(q,-1,P))%P if P>1 else 0
            good=[]
            for l in range(d):
                r=r0+P*l
                assert (q*r-s)%P==0
                k=(q*r-s)//P
                if gcd(k,d)==1:
                    good.append(r)
            assert len(good)==phi[x]//phi[q]
            for r in good:
                assert r not in seen
                seen.add(r)
    brute={r for r in range(p) if any(abs(((r*x+p//2)%p)-p//2)<=B for x in range(1,B+1))}
    assert seen==brute,(p,B,len(seen),len(brute))
    return len(seen)

def smooth_count(p,R):
    B=4*R
    seen=set()
    hits=0
    for d in range(1,B+1):
        assert p%d==0
        P=p//d
        for s in range(-(B//d),B//d+1):
            E=s*s-s-1
            if s>=0:
                m=s+1;y=P+E
                lo=(y+m-1)//m;sign=-1
            else:
                m=-s;y=E-P
                lo=(-y+m-1)//m;sign=1
            for k in range(d):
                if gcd(k,d)!=1:
                    continue
                inv=pow(k,-1,d) if d>1 else 0
                a=(2*s-1+P*k+sign*inv)%d
                i=lo+(a-lo)%d
                j=y-s*i
                r=(s+P*k)%p
                assert r not in seen
                seen.add(r)
                assert 0<=j<=i<p and (r*i+j-r*r+r+1)%p==0
                hits+=i*R>p
    return hits

def smooth_formula(R):
    correction=0
    for d in range(1,R+1):
        if R%d:
            continue
        m=R//d
        units={v%d for v in range(m+1,2*m+2) if gcd(v,d)==1}
        correction+=(m<=2)+len(units)
    return R*(R+1)-correction

def main():
    total=sum(lattice_lifts_check(p) for p in range(3,201))
    print("exact short-lattice coverage: 198 moduli,",total,"residues")
    for R in range(2,41):
        p=factorial(4*R)**2
        assert smooth_count(p,R)==smooth_formula(R),R
    print("smooth exact formula: 39 factorial-square moduli")
    for p in (30030,65536,59049,83160,99991,100000):
        Rs=[10,20,40]
        print(p,list(zip(Rs,scan_tail_table(p,Rs),[ideal_tail(p,R) for R in Rs])))

if __name__=="__main__":
    main()
