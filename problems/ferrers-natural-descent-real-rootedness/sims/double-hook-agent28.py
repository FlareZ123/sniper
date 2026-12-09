#!/usr/bin/env python3
"""Exact replay of signed-transform double-hook theorem (no dependencies)."""
from fractions import Fraction as Q
from math import comb, factorial, prod

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p

def add(a,b):
    return trim([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])

def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

def scale(a,c): return trim([c*x for x in a])
def ev(a,x):
    y=0
    for c in reversed(a): y=y*x+c
    return y

def rising(x,k): return prod(range(x,x+k))
def p_rising(start,k):
    ans=[1]
    for i in range(start,start+k): ans=mul(ans,[i,1])
    return ans

def deriv(a): return trim([i*a[i] for i in range(1,len(a))])
def divrem(a,b):
    a=trim([Q(x) for x in a]); b=trim([Q(x) for x in b]); q=[Q(0)]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        d=len(a)-len(b); c=a[-1]/b[-1]; q[d]=c
        for i,x in enumerate(b): a[d+i]-=c*x
        a=trim(a)
    return trim(q),a

def gcd_poly(a,b):
    while b: a,b=b,divrem(a,b)[1]
    return scale(a,1/a[-1]) if a else []

def roots_closed(p,left,right):
    """Count distinct roots in [left,right] via square-free Sturm."""
    if len(p)<=1: return 0
    p,rem=divrem(p,gcd_poly(p,deriv(p))); assert not rem
    endpoints=0
    for x in (left,right):
        if ev(p,x)==0:
            p,rem=divrem(p,[-x,1]); assert not rem; endpoints+=1
    if len(p)<=1: return endpoints
    seq=[p,deriv(p)]
    while True:
        rem=divrem(seq[-2],seq[-1])[1]
        if not rem: break
        seq.append(scale(rem,-1))
    def var(x):
        signs=[1 if y>0 else -1 for s in seq if (y:=ev(s,x))]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    return endpoints+var(left)-var(right)

def all_roots_closed(p,left,right):
    """Count with multiplicity, by iterated gcd; no approximate roots."""
    expected=len(p)-1; n=0
    while len(p)>1:
        n+=roots_closed(p,left,right)
        p=gcd_poly(p,deriv(p))
    return n==expected

def signed_polynomial(p,r,q,eta):
    L=min(p,q); S=comb(p+q,p); Sr=comb(r+q,r); ans=[]
    for k in range(L+1):
        weight=Q(C(p,k)*C(q,k),S)-eta*k*Q(C(r,k)*C(q,k),Sr)
        basis=mul(p_rising(0,k),p_rising(k+1,L-k))
        ans=add(ans,scale(basis,weight))
    return ans

def determinant(M):
    A=[row[:] for row in M]; n=len(A); prev=1; sign=1
    for i in range(n-1):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None:return 0
        if j!=i:A[i],A[j]=A[j],A[i];sign=-sign
        pivot=A[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                num=pivot*A[j][k]-A[j][i]*A[i][k];assert num%prev==0
                A[j][k]=num//prev
            A[j][i]=0
        prev=pivot
    return sign*A[-1][-1]

def order_count(shape,m):
    # Kreweras-MacMahon determinant, independent of the flagged determinant.
    l=len(shape)
    return determinant([[C(m+s-1,s-i+j) for j in range(l)] for i,s in enumerate(shape)])

def row_word_poly(shape):
    # Independent DP over row prefix lengths and last row.
    L=len(shape); empty=(0,)*L; dp={(empty,-1):[1]}
    for _ in range(sum(shape)):
        nxt={}
        for (u,last),f in dp.items():
            for i in range(L):
                if u[i]==shape[i] or (i and u[i]==u[i-1]): continue
                v=u[:i]+(u[i]+1,)+u[i+1:]
                g=[0]+f if 0<=i<last else f
                key=(v,i);nxt[key]=add(nxt.get(key,[]),g)
        dp=nxt
    ans=[]
    for f in dp.values(): ans=add(ans,f)
    return ans

def order_eval(a,b,l,m):
    p,r,q=a-1,b-1,l-1; h=max(a,l)
    E=signed_polynomial(p,r,q,Q(p+q+1,(p+1)*q))
    factor=Q(comb(p+q,p),factorial(p+q+1)*factorial(r))
    return rising(m,h)*rising(m+1,r)*factor*ev(E,m)

def main():
    roots=0;det_checks=0;dp_checks=0;general_checks=0
    for a in range(3,18):
        for b in range(2,a):
            for l in range(2,20):
                p,r,q=a-1,b-1,l-1;eta=Q(p+q+1,(p+1)*q)
                E=signed_polynomial(p,r,q,eta)
                assert len(E)-1==min(p,q) and E[-1]>0
                assert all_roots_closed(E,-max(p,q),0),(a,b,l,E)
                roots+=1
                if a<=9 and l<=9:
                    shape=(a,b)+(1,)*(l-2)
                    for m in range(1,6):
                        assert order_eval(a,b,l,m)==order_count(shape,m),(a,b,l,m)
                        det_checks+=1
                    n=sum(shape);h=max(a,l);d=n-h
                    coeff=[]
                    for k in range(d+1):
                        coeff.append(sum((-1)**i*C(n+1,i)*order_eval(a,b,l,k-i+1) for i in range(k+1)))
                    assert coeff==row_word_poly(shape),(a,b,l,coeff)
                    dp_checks+=1
    for p,r,q in ((p,r,q) for p in range(2,10) for r in range(p) for q in range(1,12)):
        # Includes r=0 and the limiting eta=1/d_p. Arbitrary rational samples.
        for frac in [Q(0),Q(1,4),Q(1,2),Q(3,4),Q(9,10),Q(1)]:
            eta=frac*Q(p+q,p*q)
            E=signed_polynomial(p,r,q,eta)
            assert len(E)-1==min(p,q)
            assert all_roots_closed(E,-max(p,q),0),(p,r,q,eta)
            general_checks+=1
    print(f'{roots} exact residual root counts; {det_checks} independent determinant counts; {dp_checks} tableau DP comparisons; {general_checks} general signed-transform root counts: PASS')

if __name__=='__main__': main()
