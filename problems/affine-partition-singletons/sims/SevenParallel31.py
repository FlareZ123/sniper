#!/usr/bin/env python3
"""Exact conic/rational-profile census for a 7+5 parallel-class pencil, F17."""
from TwoDirection31 import reps, root_poly, mul, P
from LargeParallel31 import evaluate
from itertools import combinations, product
from collections import Counter, defaultdict


def deg(c):
    return max((i for i,v in enumerate(c) if v),default=-1)


def null_basis(M,n):
    M=[list(r) for r in M]
    piv=[];k=0
    for i in range(n):
        p=next((j for j in range(k,len(M)) if M[j][i]),None)
        if p is None:continue
        M[k],M[p]=M[p],M[k]
        v=pow(M[k][i],-1,P);M[k]=[v*x%P for x in M[k]]
        for j in range(len(M)):
            if j==k:continue
            v=M[j][i]
            if v:M[j]=[(a-v*b)%P for a,b in zip(M[j],M[k])]
        piv.append(i);k+=1
        if k==len(M):break
    out=[]
    for i in range(n):
        if i in piv:continue
        v=[0]*n;v[i]=1
        for k,j in enumerate(piv):v[j]=-M[k][i]%P
        out.append(tuple(v))
    return out


def multiplicities(D,A):
    """Return root multiset when D is monic split with all roots in A."""
    D=list(D[:deg(D)+1]); roots=[]
    for x in A:
        while len(D)>1 and evaluate(D,x)==0:
            q=[0]*(len(D)-1);q[-1]=D[-1]
            for i in range(len(q)-2,-1,-1):q[i]=(D[i+1]+x*q[i+1])%P
            assert (D[0]+x*q[0])%P==0
            D=q;roots.append(x)
    return tuple(roots) if len(D)==1 else None


def census(A):
    S=tuple(x for x in range(P) if x not in A)
    PA=root_poly(A); W=[evaluate(PA,x) for x in S]
    squares={x*x%P for x in range(P)}
    qs=[('constant',(1,))]+[('split',(t*t%P,-2*t%P,1)) for t in A]
    qs += [('nonsquare',(3*a*b%P,-3*(a+b)%P,3)) for a,b in combinations(S,2)
           if all(evaluate((3*a*b%P,-3*(a+b)%P,3),x) in squares for x in S)]
    prof=[];tested=0;dimensions=Counter()
    for kind,q in qs:
        roots=[tuple(z for z in range(P) if z*z%P==evaluate(q,x)) for x in S]
        # Modulo a common sign, fix the first nonzero value.
        first=next(i for i,r in enumerate(roots) if len(r)==2)
        roots[first]=roots[first][:1]
        for delta in product(*roots):
            # Affine graph forbidden. For square q, each component needs 5
            # points by degree-3 isolation, but direct affine check suffices.
            k=(delta[1]-delta[0])*pow(S[1]-S[0],-1,P)%P
            if all((v-delta[0]-k*(x-S[0]))%P==0 for x,v in zip(S,delta)):continue
            tested+=1
            moments=[sum(w*v*pow(x,i,P) for x,w,v in zip(S,W,delta))%P for i in range(8)]
            basis=null_basis([moments[i:i+5] for i in range(4)],5)
            dimensions[len(basis)]+=1
            if len(basis)!=1:continue
            D=basis[0];lead=D[deg(D)];D=tuple(v*pow(lead,-1,P)%P for v in D)
            R=multiplicities(D,A)
            if R is None:continue
            prof.append((kind,q,delta,R))
    return S,prof,tested,dimensions


def cross(l,m):
    if l[0]==m[0]:return -1
    return (m[1]-l[1])*pow(l[0]-m[0],-1,P)%P


def arrangements(A,prof):
    """Normalize a chosen nonparallel pair to 0,x-t; enumerate all other lines."""
    allowed={R for k,q,d,R in prof}|{(t,)*4 for t in A}
    # parallel-only D=1 cannot occur in a nonparallel arrangement.
    allowed.discard(())
    # For each line, partial star must extend to some permitted multiset.
    prefixes=set()
    for R in allowed:
        for k in range(len(R)+1):
            for T in combinations(R,k):prefixes.add(T)
    AS=set(A);L=[(a,b) for a,b in product(range(P),repeat=2)]
    rows=set()
    for t in A:
        fixed=((0,0),(1,-t%P))
        cand=[l for l in L if l not in fixed and all(cross(l,m) in AS or cross(l,m)==-1 for m in fixed)]
        # compute pair table for this normalized family
        C={l:{m:cross(l,m) for m in cand+list(fixed) if l!=m} for l in cand+list(fixed)}
        def search(chosen,start,stars):
            if len(chosen)==5:
                if all(star in allowed for star in stars):rows.add(tuple(sorted(chosen)))
                return
            for i in range(start,len(cand)):
                l=cand[i];rr=[C[l][m] for m in chosen]
                if any(r!=-1 and r not in AS for r in rr):continue
                st=[tuple(sorted(s+(r,))) if r!=-1 else s for s,r in zip(stars,rr)]
                st.append(tuple(sorted(r for r in rr if r!=-1)))
                if all(s in prefixes for s in st):search(chosen+(l,),i+1,st)
        search(fixed,0,[(t,),(t,)])
    return rows


def concurrent(L):
    return len({l[0] for l in L})==5 and len({cross(a,b) for a,b in combinations(L,2)})==1


def global_check(A,S,prof,L,ct):
    PA=root_poly(A); W=[evaluate(PA,x) for x in S]
    stars=[tuple(sorted(cross(l,m) for m in L if l!=m and l[0]!=m[0])) for l in L]
    ds=[[d for k,q,d,R in prof if R==star] for star in stars]
    assert all(ds)
    ss=[[evaluate([l[1],l[0]],x) for x in S] for l in L]
    ct['nonconcurrent']+=1
    for dd in product(*ds):
        ct['profile tuples']+=1
        M=[[sum(w*v*pow(x,u,P)*pow(y,k,P) for x,w,v,y in zip(S,W,d,s))%P
            for d,s in zip(dd,ss)] for k in range(8) for u in range(8-k)]
        B=null_basis(M,5)
        if not B:continue
        assert len(B)==1
        if not all(B[0]):continue
        ct['first-moment survivors']+=1
        scale=[v*pow(B[0][0],-1,P)%P for v in B[0]]
        dz=[[k*v%P for v in d] for k,d in zip(scale,dd)]
        # Even terms of z_i^2 have degree <=2; only the odd term 2 L_i delta_i matters.
        M=[]
        for k in range(7):
            for u in range(7-k):
                row=[]
                for v,s in zip(dz,ss):
                    row.extend(sum(w*z*pow(x,u+i,P)*pow(y,k,P) for x,w,z,y in zip(S,W,v,s))%P for i in range(2))
                M.append(row)
        # Global shear z -> z+alpha+beta*x+gamma*s sets L_0=0
        # and a nonzero component of another line's affine part to zero.
        assert L[0]==(0,0)
        second=next(i for i,l in enumerate(L) if l!=(0,0))
        fixed=[0,1,2*second+(0 if L[second][1] else 1)]
        M.extend([int(i==t) for i in range(10)] for t in fixed)
        assert not null_basis(M,10)
        ct['second-moment normalized zero']+=1
        # All affine parts are now zero. Check all remaining moments directly.
        assert any(sum(w*pow(x,u,P)*pow(y,k,P)*pow(z,j,P)
                       for v,s in zip(dz,ss) for x,w,y,z in zip(S,W,s,v))%P
                   for j in range(3,9) for k in range(9-j) for u in range(9-j-k))


def hyperbola_check():
    fourth_count=0;tested=0
    for A in reps(5):
        W=[pow(evaluate(root_poly([b for b in A if b!=a]),a),-1,P) for a in A]
        fourth=[w*pow(W[0],-1,P)%P for w in W]
        C=[[c for c in range(1,P) if pow(c,4,P)==v] for v in fourth]
        if not all(C):continue
        fourth_count+=1
        for c in product([1],*C[1:]):
            tested+=1
            assert any(sum(pow(a,k,P)*pow(v,j,P) for a,v in zip(A,c))%P
                       for j in range(1,4) for k in range(j))
    assert fourth_count==1 and tested==256
    print('hyperbola: 25 slope orbits, 1 fourth-power-compatible, 256 coefficient tuples, none survive')


def quadratic_shape_check():
    squares={x*x%P for x in range(P)}
    for q in product(range(P),repeat=3):
        values=[evaluate(q,x) for x in range(P)]
        if sum(v in squares for v in values)<10:continue
        if any(tuple(mul([a,b],[a,b]))==q for a,b in product(range(P),repeat=2)):continue
        assert q[2] not in squares and values.count(0)==2


def main():
    quadratic_shape_check();ct=Counter();total=0;special=[];hasprof=0;profcount=0
    for A in reps(7):
        S,prof,tested,dim=census(A);total+=tested;hasprof+=bool(prof);profcount+=len(prof)
        for kind,q,d,R in prof:
            if len(R)==4 and len(set(R))==1:
                assert evaluate(q,R[0])!=0
                special.append((A,R[0]))
        arr=arrangements(A,prof)
        for L in sorted(arr):
            if concurrent(L):ct['concurrent']+=1;continue
            global_check(A,S,prof,L,ct)
    assert total==306728 and hasprof==55
    assert len(special)==7 and len(set(special))==7
    assert {A for A,t in special}=={(0,1,2,3,5,11,13)}
    assert ct=={'concurrent':238875,'nonconcurrent':110,'profile tuples':440,
               'first-moment survivors':110,'second-moment normalized zero':110}
    print('local',total,'sign profiles,',hasprof,'of 75 x-orbits,',profcount,'accepted; 7 concurrent profiles')
    print(ct)
    hyperbola_check()
    print('PASS')

if __name__=='__main__':main()
