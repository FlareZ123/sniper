"""Exact recurrence and unscaled integer certificates for arbitrary four-run ribbons.
The quadratic long-arm theorem is analytic; numerical tests are diagnostics only.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
from FourOffset3 import digits, polyword, rising, part as old_four_part


def normalized_part(r,s,c):
    n=r+s
    # U = sum_j v_j F_j, with F_j=L_j/j!.
    U=[F(0)]*(c+1);v=F(s,s+c)
    for j in range(c,-1,-1):
        for k,a in enumerate(polyword(range(j))):U[k]+=v*a/factorial(j)
        if j:v*=F(j,s+j-1)
    # Polynomial part of V_0 is s/n. Iterate exact rational V recurrence.
    V=[F(s,n)]+[F(0)]*c
    for i in range(c):
        a=F(r+i,n+i+1)
        V=[a*x for x in V]
        b=F(s,rising(r+1,i+1)*(n+i+1))
        for k,x in enumerate(polyword([-1]+list(range(r,r+i)))):V[k]+=b*x
    return [u-v for u,v in zip(U,V)]


def coeffs(r,s,c):
    C=rising(r+s+1,c)*comb(r+s,s)
    a=[C*x for x in normalized_part(r,s,c)]
    assert all(x.denominator==1 for x in a),(r,s,c,a)
    return C,[x.numerator for x in a]


def residues(r,s,c):
    H=rising(r+1,c-1)*r*s
    for k in range(min(r,s)):
        yield k,H
        if k+1<min(r,s):
            H,rem=divmod(H*(r-1-k)*(s-1-k),(k+1)**2);assert rem==0


def quotient(a,k):
    w=polyword(a);g=len(a)-1;q=[0]*(g+1);q[g]=w[g+1]
    for i in range(g,0,-1):q[i-1]=w[i]-k*q[i]
    return q,w[0]-k*q[0]


def construct(r,s,c,check_margins=False):
    R,S=max(r,s),min(r,s);K=max(R,c+1)-1+int(r==s and r>=c+1 and c%2==0)
    C,p=coeffs(r,s,c);orig=p.copy();res=[];tail=[]
    for k,H in residues(r,s,c):
        if not k: bases=[K]*(c+1);sg=[1]*(c+1)
        elif c%2:bases=[k]*(c+1);sg=[-1]*(c+1)
        else:bases=[k]*c+[K-k];sg=[-1]*c+[1]
        assert min(bases)>=1
        vtotal=0
        for off,m in digits(H,bases):
            a=tuple(k+sign*x for sign,x in zip(sg,off))
            assert all(0<=x<=K for x in a) and m>=1 and len(a)==c+1
            q,v=quotient(a,k);vtotal+=m*v
            for i,x in enumerate(q):p[i]-=m*x
            res.append((k,a,m))
        assert vtotal==H
    if check_margins:
        core=[F(x,factorial(c)) for x in polyword(range(c))]
        assert 0<p[0]<=2*C,(r,s,c,'constant')
        assert all(C*core[j]/2<=p[j]<=2*C*core[j] for j in range(1,c+1)),(r,s,c,'margin')
    before=p.copy()
    for j in range(c+1):
        if p[j]<0:return False,(j,before,p)
        for a,m in digits(p[j],[K]*(c-j)):
            a=(0,)*j+a;assert len(a)==c and all(0<=x<=K for x in a) and m>=1
            for i,x in enumerate(polyword(a)):p[i]-=m*x
            tail.append((a,m))
    assert p==[0]*(c+1)
    # Reassemble the full quotient independently from all word certificates.
    rec=[0]*(c+1);rr={k:0 for k,_ in residues(r,s,c)}
    for k,a,m in res:
        q,v=quotient(a,k);rr[k]+=m*v
        for i,x in enumerate(q):rec[i]+=m*x
    for a,m in tail:
        for i,x in enumerate(polyword(a)):rec[i]+=m*x
    assert rec==orig and rr==dict(residues(r,s,c))
    return True,(len(res),len(tail))


def literal(r,s,c,t):
    A=[comb(j+r-1,r) if j else 0 for j in range(t+1)]
    B=[comb(j+s-1,s) if j else 0 for j in range(t+1)]
    if c==1:return sum((A[t]-A[j])*(B[t]-B[j]) for j in range(t))
    return sum(comb(l-j+c-2,c-2)*(A[t]-A[j])*(B[t]-B[l]) for j in range(t) for l in range(j,t))


def val(r,s,c,t):
    C,p=coeffs(r,s,c);q=sum(x*t**j for j,x in enumerate(p))
    q+=sum(F(H,t+k) for k,H in residues(r,s,c))
    return q*rising(t,r)*rising(t,s)


def inverse_moments(r,s,a):
    n=r+s;B=comb(n,s)
    return sum(F(comb(r,l)*comb(s,l),rising(l+1,a)) for l in range(min(r,s)+1))/B==F(rising(n+1,a),rising(r+1,a)*rising(s+1,a))


def test():
    n=0
    for r in range(1,6):
      for s in range(1,6):
       for c in range(1,9):
        for t in range(1,r+s+c+3):
            assert val(r,s,c,t)==factorial(r+s+c)*literal(r,s,c,t),(r,s,c,t)
            n+=1
    print('PASS literal evaluations',n,flush=True)
    for r in range(1,10):
      for s in range(1,10):assert coeffs(r,s,4)[1]==old_four_part(r,s)
    print('PASS 81 independent c=4 coefficient comparisons',flush=True)
    n=0
    for r in range(1,14):
     for s in range(1,14):
      for a in range(9):assert inverse_moments(r,s,a);n+=1
    print('PASS inverse moment identities',n,flush=True)
    n=0
    for c in range(1,21):
        S=4*(c+2)**2
        for r,s in [(S,S),(S,S+1),(S+1,S),(2*S,S),(S,2*S)]:
            ok,info=construct(r,s,c,True);assert ok,(r,s,c,info);n+=1
        print('moderate diagnostics through c=',c,'certificates',n,flush=True)
    n=0
    for c in range(1,5):
        S=64*(c+2)**2
        for r,s in [(S,S),(S,S+3),(S+3,S)]:
            ok,info=construct(r,s,c,True);assert ok,(r,s,c,info);n+=1
        print('theorem threshold through c=',c,'certificates',n,flush=True)
    print('PASS all diagnostic certificates',flush=True)

if __name__=='__main__':test()
