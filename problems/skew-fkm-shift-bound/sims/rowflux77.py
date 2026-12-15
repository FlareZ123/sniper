""""Exact endpoint certificate for r=b, 1<=s<=b (no float or solver)."""
from fractions import Fraction as Q
from math import comb, factorial

def mul1(p,a,b):
    out=[0]*(len(p)+1)
    for i,x in enumerate(p):
        out[i]+=a*x; out[i+1]+=b*x
    return out

def div1(p,a,b):
    if a==0:
        assert p[0]==0
        return [Q(x,b) for x in p[1:]]
    q=[]; prev=0
    for x in p[:-1]:
        prev=Q(x-b*prev,a);q.append(prev)
    assert p[-1]==b*prev
    return q

def add(out,p,scale=1):
    for i,x in enumerate(p):out[i]+=scale*x

def evalp(p,z):
    v=0
    for x in reversed(p):v=v*z+x
    return v

def certificate(b,s):
    assert 1<=s<=b
    q=b+s;D=comb(q,b);C=comb(2*b+s,b-1);W=C*D
    alpha=Q(s*(q+b+1),b*q*(b+1))
    gamma=Q(s,b+1)-Q(b*s,q)+Q((q+1)*b*s,q*(q-1))
    c0=Q(s*(s-1),b*q*(b+1))
    p=[comb(b,k)*comb(s-1,k) for k in range(s)]
    a=[(b-k)*(s-1-k) for k in range(s)]
    assert sum(p)==comb(q-1,s-1)
    for k in range(s):
        assert a[k]+k*k<=b*b
        if k<s-1:assert p[k]*a[k]==p[k+1]*(k+1)**2
        assert b*s-(q+1)*k==a[k]-k*k+b-2*k
    P=[1]
    for k in range(s):P=mul1(P,k,b-k)
    Pk=[div1(P,k,b-k) for k in range(s)]
    direct=[Q(0)]*(s+1);add(direct,P,W*alpha)
    original=[Q(0)]*(s+2);add(original,mul1(P,gamma,alpha*b-gamma),W)
    for k in range(s):
        eta=Q((b*s-(q+1)*k)*comb(b-1,k)*comb(s-1,k),D)
        add(direct,mul1(Pk[k],1,-1),W*eta/(b-k))
        add(original,mul1(mul1(Pk[k],1,-1),1,-1),W*eta)
    assert original==[b*x for x in direct]+[0]
    positive=[Q(0)]*(s+1);add(positive,P,W*c0)
    for k in range(s):
        left=Q(b*b-a[k]-k*k,b*b)
        add(positive,mul1(Pk[k],b,b),W*Q(p[k],b*D)*left)
        if k<s-1:
            bracket=[1+Q(2*k+1,b),0,3-Q(2*k+1,b)]
            quotient=div1(Pk[k],k+1,b-k-1)
            for i,v in enumerate(quotient):
                for j,u in enumerate(bracket):
                    positive[i+j]+=W*Q(p[k]*a[k],b*D)*v*u
    assert positive==direct and min(direct)>=0
    assert all(x.denominator==1 for x in direct)
    assert direct[0]==C*factorial(s)
    if b>=33 and s>=33:
        assert min(direct)>=s*(b-1)*b**s
    def H(j,t):
        return comb(t+j-1,j) if t else int(j==0)
    for t in (1,2,3,5):
        z=Q(t,t+b);F=evalp(direct,z)/(1-z)**s
        L=factorial(t+b-1)//factorial(t-1)
        omega=sum((H(s,t)-H(s,u))*(H(b,t)*H(b-1,u+1)-H(b-1,t+1)*H(b,u))
                  for u in range(t))
        assert F*L*L*Q(t+b,t)==factorial(2*b+s)*omega
    return len(direct)

def main():
    cases=[]
    for b in [33,34,40,47,64,75,97,128,200,300]:
        for s in sorted({33,min(b,34),max(33,b//2),max(33,b-1),b}):
            if s<=b:cases.append((b,s))
    n=sum(certificate(b,s) for b,s in cases)
    print(f'PASS {len(cases)} new parameter pairs; {n} exact endpoint coefficients, flux identity and integer reserve; 160 conditional-count evaluations.')

if __name__=='__main__':main()
