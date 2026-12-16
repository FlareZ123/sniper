#!/usr/bin/env python3
"""Exact integer realization of one-sided cyclotomic numerators (A77)."""
import sys
from itertools import accumulate

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return c

def invgeom(a,n,cap=None):
    c=[]
    for i in range(n):
        c.append((1 if cap is None else min(i+1,cap))-sum(a[j]*c[i-j] for j in range(1,min(i,len(a)-1)+1)))
    return c

def verify_base():
    q=[1,1,0,-1,-2,-1,0,0,1,1,1,1,1,1,0,-2,-3,-2,0,1,1,1,1,1,1,0,0,-1,-2,-1,0,1,1]
    m=504; k=invgeom(q,m)
    assert q==q[::-1] and max(q)==1 and min(q)==-3
    assert k[472:]==[0]*32 and mul(q,k[:472])==[1]*m
    u=list(accumulate(k)); assert min(u)==1 and max(u)==504 and max(map(abs,k))==16 and u[-1]==504
    return q,k

def sparse_dilate(a,s):
    b=[0]*(s*(len(a)-1)+1)
    b[::s]=a
    return b

def verify_r_w(r,A,verbose=True):
    L=len(r);P=len(A)
    assert r==r[::-1] and r[0]==r[1]==r[-1]==1 and min(r)>0
    assert all(x<=2*y and y<=2*x for x,y in zip(r,r[1:]))
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert c[0]==1 and c[-1]==2 and min(c)>=0
    assert max(A)==1 and A==A[::-1]
    ra=[0]*(L+P-1)
    for j,aj in enumerate(A):
        if aj:
            for i,ri in enumerate(r): ra[i+j]+=ri*aj
    assert ra==[min(i+1,L,P,L+P-1-i) for i in range(L+P-1)]
    if verbose: print('L',L,'P',P,'max gap',1-min(A),'r max',max(r),'c max',max(c),'identity length',len(ra))

def construction(q,k,s=16):
    a=mul([1,1],sparse_dilate(q,2*s)); p=len(a); m=2*s*len(k); L=2*m
    qA=[0]*m
    for i,v in enumerate(k):
        for h in range(s): qA[2*(s*i+h)]=v
    u=list(accumulate(qA)); assert u[0]==u[1]==1 and min(u)>0
    r=u+u[::-1];assert len(r)==L
    A=a+[0]*(m-p)+a;P=len(A); assert P==p+m and min(A)==-3
    verify_r_w(r,A)

def exact_div(a,b):
    a=a[:];q=[0]*(len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        assert a[i+len(b)-1]%b[-1]==0
        q[i]=a[i+len(b)-1]//b[-1]
        for j,y in enumerate(b):a[i+j]-=q[i]*y
    assert not any(a)
    return q

def cyclo(n,cache={}):
    if n not in cache:
        a=[-1]+[0]*(n-1)+[1]
        for d in range(1,n):
            if n%d==0:a=exact_div(a,cyclo(d,cache))
        cache[n]=a
    return cache[n]

def lean(q,k):
    print("import Std\nset_option linter.unusedVariables false")
    for t in range(0,504,12):
        a=[]
        for n in range(t,min(t+12,504)):
            terms=[f"({v}) * ({k[n-j]})" for j,v in enumerate(q) if v and 0<=n-j<472]
            a.append("("+" + ".join(terms)+")")
        print(f'theorem coeff_{t} : ([{", ".join(a)}] : List Int) = List.replicate {len(a)} 1 := by decide')
    u=list(accumulate(k))
    for t in range(0,504,28):
        kv=k[t:t+28]; base=u[t-1] if t else 0
        expressions=["("+" + ".join(f"({v})" for v in [base]+kv[:i+1])+")" for i in range(len(kv))]
        print(f'theorem cum_{t} : ([{", ".join(expressions)}] : List Int).all (· > 0) = true ∧ ([{", ".join(map(str,kv))}] : List Int).all (fun x => -16 ≤ x && x ≤ 16) = true := by decide')
    print("""
theorem additive_ratio (a b t : Int) (ha : 0 < a) (hb : 0 < b) (ht : 0 ≤ t) (h1 : a ≤ 2*b) (h2 : b ≤ 2*a) :
  0 < a+t ∧ 0 < b+t ∧ a+t ≤ 2*(b+t) ∧ b+t ≤ 2*(a+t) := by omega
theorem interpolation_ratio (a x y : Int) (ha : 1 ≤ a) (hx : a ≤ x) (hy : a ≤ y) (hxy : x-y ≤ a) (hyx : y-x ≤ a) :
  0 < x ∧ 0 < y ∧ x ≤ 2*y ∧ y ≤ 2*x := by omega
theorem admissible_coeff (a b : Int) (ha : 1 ≤ a) (hb : 1 ≤ b) (h : b ≤ 2*a) : 0 ≤ 2*a-b := by omega
#print axioms coeff_0
#print axioms coeff_492
#print axioms cum_0
#print axioms cum_476
#print axioms additive_ratio
#print axioms interpolation_ratio
#print axioms admissible_coeff
""")

if __name__=='__main__':
    q,k=verify_base()
    assert q==mul(mul(cyclo(24),cyclo(36)),cyclo(42))
    if '--lean' in sys.argv: lean(q,k)
    else:
        construction(q,k)
        for A,L in [(mul([1,1],cyclo(18)),18),(cyclo(105),105)]:
            verify_r_w(invgeom(A,L,len(A)),A)
