#!/usr/bin/env python3
"""Exact degree-three infeasibility certificates for fixed ternary Walsh families.

Pure standard library. Generate the 60 necessary equations from G2--G4,
prove the cross parametrization by Z[1/6]-unit elimination, then find two
integer polynomial identities and verify every coefficient. No field census.
"""
from fractions import Fraction as Q
from itertools import product, combinations_with_replacement
from math import gcd, lcm
import argparse

H=range(4); I=range(3)
E=[tuple(int(i==j) for i in I) for j in I]
A=[*E,(0,0,0)]; B=C=[(1,1,1),*E]

def chi(i,t):return -1 if (i&t).bit_count()%2 else 1

def physical(X):return [tuple(sum(chi(i,t)*X[t][j] for t in H) for j in I) for i in H]

def outer(x,y,z):return [x[i]*y[j]*z[k] for i,j,k in product(I,repeat=3)]

def unit(x):
    n=abs(x.numerator);d=x.denominator
    if not n:return False
    for p in (2,3):
        while n%p==0:n//=p
        while d%p==0:d//=p
    return n==d==1

def cross():
    R=[]
    for i,j in product(H,repeat=2):R.append(list(map(Q,outer(A[i],B[j],C[i^j])))+[Q(1,2) if i==j==0 else Q(0)])
    for j,k in product(H,repeat=2):
        rows=[outer(A[i],B[i^j],C[i^k]) for i in H]
        R.append([Q(sum(t)) for t in zip(*rows)]+[Q(j==k==0)])
    r=0;piv=[];used=[]
    for j in range(27):
        avail=[i for i in range(r,len(R)) if R[i][j]]
        if not avail:continue
        i=next((i for i in avail if unit(R[i][j])),None)
        assert i is not None,('no unit pivot',j)
        R[i],R[r]=R[r],R[i];v=R[r][j];used.append(v);R[r]=[x/v for x in R[r]]
        for i in range(len(R)):
            if i==r:continue
            v=R[i][j]
            if v:R[i]=[x-v*y for x,y in zip(R[i],R[r])]
        piv.append(j);r+=1
    assert all(not any(row[:27]) for row in R[r:])
    bad=[row[27] for row in R[r:] if row[27]]
    if bad:
        assert any(unit(v) for v in bad)
        print("INCONSISTENT cross rank",r,"unit pivots",sorted(set(used)),"nonzero RHS",bad)
        return None
    free=[j for j in range(27) if j not in piv]
    F=[{} for _ in range(27)]
    for i,j in enumerate(free):F[j]={(i+1,):Q(1)}
    for i,j in enumerate(piv):
        F[j]={():R[i][27]}
        F[j].update({(k+1,):-R[i][j0] for k,j0 in enumerate(free) if R[i][j0]})
    den=lcm(*(c.denominator for P in F for c in P.values()))
    print('cross rank',r,'free',free,'unit pivots',sorted(set(used)),'den',den)
    return [{t:int(c*den) for t,c in P.items() if c} for P in F],den,len(free)

# Sparse polynomials: monomial = sorted tuple of positive variable indices.
def add(*ps):
    r={}
    for P in ps:
        for t,c in P.items():r[t]=r.get(t,0)+c
    return {t:c for t,c in r.items() if c}

def sc(P,s):return {t:s*c for t,c in P.items() if s*c}
def mul(P,Q):
    r={}
    for t,c in P.items():
        for u,d in Q.items():
            v=tuple(sorted(t+u));r[v]=r.get(v,0)+c*d
    return {t:c for t,c in r.items() if c}

def con(x):return {():x} if x else {}
def matvec(M,x):return [add(*(sc(M[i][j],x[j]) for j in I)) for i in I]
def matmul(M,N):return [[add(*(mul(M[i][k],N[k][j]) for k in I)) for j in I] for i in I]
def trans(M):return list(zip(*M))
def ell(d,k):return int(k!=0 and k!=d)
def ix(d,s):return next(i for i in H if ell(d,i)==s)

def equations():
    result=cross()
    if result is None:return None
    ft,den,n=result
    M=[[{(n+1+3*i+j,):1} for j in I] for i in I]
    N=[[{(n+10+3*i+j,):1} for j in I] for i in I]
    def F(x,y,z):return add(*(mul(mul(mul(ft[9*i+3*j+k],x[i]),y[j]),z[k]) for i,j,k in product(I,repeat=3)))
    a,b,c=map(physical,(A,B,C));aP,bP,cP=([list(map(con,v)) for v in x] for x in (a,b,c))
    rows=[]
    for k in I:
        L=[[ft[9*i+3*j+k] for j in I] for i in I]
        X=matmul(trans(M),L);Y=matmul(L,N)
        for Z in (X,Y):rows.extend(add(Z[i][j],sc(Z[j][i],-1)) for i in I for j in I if i<j)
    for d,s,k in product(range(1,4),range(2),H):
        i=ix(d,s);j=ix(d,1^s^ell(d,k))
        rows.append(add(F(aP[i],matvec(N,a[i^d]),cP[k]),F(matvec(M,b[j]),bP[j^d],cP[k^d]),con(-den)))
    for X in (matmul(M,N),matmul(N,M)):
        rows.extend(add(X[i][j],con(-int(i==j))) for i,j in product(I,repeat=2))
    # Primitive normalization uses only units in characteristic !=2,3.
    eq=[];contents=set()
    for P in rows:
        if not P:continue
        g=gcd(*P.values());assert unit(Q(g));contents.add(g)
        eq.append({t:c//g for t,c in P.items()})
    assert len(eq)==60
    print('equations',len(eq),'variables',n+18,'primitive contents',sorted(contents))
    return n+18,eq

def certificate(n,eq,reverse=False):
    D=3;mons=[list(combinations_with_replacement(range(1,n+1),d)) for d in range(D+1)]
    ids={k:i for i,k in enumerate(k for d in range(D,-1,-1) for k in mons[d])}
    constant=ids[()];piv={};history=[];num=0
    def sub(a,b,s):
        for i,v in b.items():
            z=a.get(i,0)-s*v
            if z:a[i]=z
            else:a.pop(i,None)
    for d in range(D+1):
        for e in (reversed(range(len(eq))) if reverse else range(len(eq))):
            P=eq[e]
            if max(map(len,P))+d>D:continue
            for k in mons[d]:
                r={ids[tuple(sorted(t+k))]:Q(c) for t,c in P.items()};hist={num:Q(1)};history.append((e,k));num+=1
                while r:
                    i=min(r);c=r[i]
                    if i not in piv:
                        if c!=1:r={j:v/c for j,v in r.items()};hist={j:v/c for j,v in hist.items()}
                        if i==constant:
                            den=lcm(*(v.denominator for v in hist.values()))
                            cert=[(history[j][0],history[j][1],int(v*den)) for j,v in sorted(hist.items())]
                            out=add(*(mul({k:c},eq[e]) for e,k,c in cert))
                            assert out=={():den},out
                            print('certificate',reverse,'rows',num,'rank',len(piv),'support',len(cert),'constant',den)
                            return den,cert
                        piv[i]=(r,hist);break
                    R,H=piv[i];sub(r,R,c);sub(hist,H,c)
    raise AssertionError('no certificate')

def lean_output(path,eq,certs):
    # Each polynomial term is (monomial index list, integer coefficient).
    # Verification is entirely integer arithmetic; generated source is deterministic.
    def mon(t):return '['+','.join(map(str,t))+']'
    def poly(P):return '['+','.join('('+mon(t)+','+str(c)+')' for t,c in sorted(P.items()))+']'
    with open(path,'w') as f:
        f.write('import Lean\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n')
        f.write('abbrev Poly := List (List Nat × Int)\n')
        f.write('def eqs : Array Poly := #['+',\n'.join(poly(P) for P in eq)+']\n')
        # Degree <=3 monomial indices in base 25 (sorted digits 1..24).
        f.write('def key (xs : List Nat) : Nat := xs.foldl (fun a b => 25*a+b) 0\n')
        f.write('def accum (cert : List (Nat × List Nat × Int)) : Array Int := Id.run do\n')
        f.write('  let mut a := Array.replicate 15625 (0 : Int)\n')
        f.write('  for (e,m,c) in cert do\n    for (t,v) in eqs[e]! do\n      let i := key ((t ++ m).mergeSort (· ≤ ·))\n      a := a.set! i (a[i]! + c*v)\n  return a\n')
        for j,(den,cert) in enumerate(certs):
            f.write('def cert'+str(j)+' : List (Nat × List Nat × Int) := [\n'+',\n'.join('('+str(e)+','+mon(k)+','+str(c)+')' for e,k,c in cert)+']\n')
            f.write('theorem checked'+str(j)+' : accum cert'+str(j)+' = (Array.replicate 15625 (0 : Int)).set! 0 '+str(den)+' := by decide\n')
            f.write('#print axioms checked'+str(j)+'\n')

def main():
    global A,B,C
    parser=argparse.ArgumentParser();parser.add_argument('--lean');parser.add_argument('--family',choices=['mss','sss0','sss1'],default='mss');args=parser.parse_args()
    if args.family.startswith('sss'):
        A=B=[(1,1,1),*E]
        h=int(args.family[-1]);C=[tuple(chi(h,t) for t in (1,2,3)),*E]
    result=equations()
    if result is None:
        assert args.family=='sss0'
        return
    n,eq=result
    assert n==({'mss':24,'sss1':22}[args.family])
    a=certificate(n,eq);b=certificate(n,eq,True)
    g=gcd(a[0],b[0]);assert g==({'mss':96,'sss1':24}[args.family])
    print('INTEGER IDENTITIES VERIFIED; gcd',g)
    if args.lean:lean_output(args.lean,eq,[a,b])

if __name__=='__main__':main()
