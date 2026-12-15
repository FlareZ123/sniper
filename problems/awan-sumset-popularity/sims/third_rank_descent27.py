"""Exact certificate and independent local-class regression for A27 third descent."""
from fractions import Fraction
from math import comb, gcd, isqrt, prod
from third_quotient27 import factor, valuation

D_BIG=691030122964708125352544575
A_BIG=11336904
B_BIG=2849532
FACTORS=[{29:8,16576553595843541:1},
         {1433:1,70501231:1,2626547825844432209:1},
         {2:1,3:1,11:1,41:1,101:1,127:1,157:1,373:1,2791:1,46774267598411:1}]
CERT={
    2:(1,{}),
    3:(2,{2:1}),
    5:(2,{2:2}),
    7:(3,{2:1,3:1}),
    11:(2,{2:1,5:1}),
    13:(2,{2:2,3:1}),
    19:(2,{2:1,3:2}),
    23:(5,{2:1,11:1}),
    29:(2,{2:2,7:1}),
    31:(3,{2:1,3:1,5:1}),
    37:(2,{2:2,3:2}),
    41:(6,{2:3,5:1}),
    53:(2,{2:2,13:1}),
    59:(2,{2:1,29:1}),
    61:(2,{2:2,3:1,5:1}),
    89:(3,{2:3,11:1}),
    97:(5,{2:5,3:1}),
    101:(2,{2:2,5:2}),
    107:(2,{2:1,53:1}),
    127:(3,{2:1,3:2,7:1}),
    139:(2,{2:1,3:1,23:1}),
    157:(5,{2:2,3:1,13:1}),
    179:(2,{2:1,89:1}),
    181:(2,{2:2,3:2,5:1}),
    223:(3,{2:1,3:1,37:1}),
    277:(5,{2:2,3:1,23:1}),
    373:(2,{2:2,3:1,31:1}),
    911:(17,{2:1,5:1,7:1,13:1}),
    1093:(5,{2:2,3:1,7:1,13:1}),
    1433:(3,{2:3,179:1}),
    1811:(6,{2:1,5:1,181:1}),
    2269:(2,{2:2,3:4,7:1}),
    2791:(6,{2:1,3:2,5:1,31:1}),
    6491:(2,{2:1,5:1,11:1,59:1}),
    7321:(7,{2:3,3:1,5:1,61:1}),
    17489:(3,{2:4,1093:1}),
    29153:(3,{2:5,911:1}),
    51929:(3,{2:3,6491:1}),
    54331:(2,{2:1,3:1,5:1,1811:1}),
    55291:(11,{2:1,3:1,5:1,19:1,97:1}),
    5971429:(6,{2:2,3:3,55291:1}),
    7477777:(7,{2:4,3:2,51929:1}),
    14585827:(2,{2:1,3:1,139:1,17489:1}),
    70501231:(3,{2:1,3:2,5:1,107:1,7321:1}),
    7083997263181:(2,{2:2,3:2,5:1,19:1,277:1,7477777:1}),
    46774267598411:(2,{2:1,5:1,11:1,29153:1,14585827:1}),
    16576553595843541:(2,{2:2,3:2,5:1,13:1,7083997263181:1}),
    2626547825844432209:(3,{2:4,223:1,2269:1,54331:1,5971429:1})
}

def verify_primes():
    seen={2}
    for p,(w,f) in sorted(CERT.items()):
        if p==2:continue
        assert all(q in seen and e>0 for q,e in f.items())
        assert prod(q**e for q,e in f.items())==p-1
        assert pow(w,p-1,p)==1
        assert all(gcd(pow(w,(p-1)//q,p)-1,p)==1 for q in f)
        seen.add(p)
    assert all(p in seen for f in FACTORS for p in f)
    return len(seen)

def bit(a,p):
    t=pow(a%p,(p-1)//2,p)
    assert t in (1,p-1)
    return int(t!=1)

def rank(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv:r^=piv[h]
            else:piv[h]=r;break
    return len(piv)

def matrix(D,factors=None):
    M=12*D+1;L=32*M-25;E=L-25;g=5 if M%5==0 else 1
    assert M%g**2==L%g**2==E%g**2==0
    ns=[M//g**2,L//g**2,E//g**2]
    if factors is None:factors=[factor(n) for n in ns]
    assert all(prod(p**e for p,e in f.items())==n for f,n in zip(factors,ns))
    support=[]
    for group,f in enumerate(factors):
        for p,e in sorted(f.items()):
            if p==2:continue
            nonsplit=bit(2 if group==1 else -1,p)
            if not nonsplit or e%2:support.append((group,p,e,nonsplit))
    assert len({p for _,p,_,_ in support})==len(support)
    rows=[]
    for j,(group,p,e,ns) in enumerate(support):
        r=(ns<<(j+2))
        if group!=0:r|=bit(-1,p)|(bit(2,p)<<1)
        for k,(g2,q,_,_) in enumerate(support):
            if group!=g2:r|=bit(q,p)<<(k+2)
        rows.append(r)
    rows.append(1|sum(bit(-1,q)<<(k+2) for k,(g,q,_,_) in enumerate(support) if g!=1))
    rows.append(sum(bit(2,q)<<(k+2) for k,(g,q,_,_) in enumerate(support) if g!=0))
    return len(support)-rank(rows),support,rows

def square(z):
    return z>=0 and isqrt(z.numerator)**2==z.numerator and isqrt(z.denominator)**2==z.denominator

def kummer(P,A,B):
    if P is None:return (Fraction(1),)*3
    x,y=P; roots=(0,A,B)
    assert y*y==x*(x-A)*(x-B)
    return tuple(x-r if x!=r else prod(Fraction(r-s) for s in roots if s!=r) for r in roots)

def v(z,p):return valuation(z.numerator,p)-valuation(z.denominator,p)

def check_class(P,A,B,support,rows):
    c=kummer(P,A,B);assert c[2]>0 and (c[0]<0)==(c[1]<0)
    code=int(c[0]<0)|(v(c[0],2)%2<<1)
    ds=[(-1 if c[0]<0 else 1)*2**(v(c[0],2)%2)]*2+[1]
    shared=((0,1),(1,2),(0,2))
    for j,(g,p,e,ns) in enumerate(support):
        i,k=shared[g];b=v(c[i],p)%2
        assert v(c[k],p)%2==b
        code|=b<<(j+2)
        if b:ds[i]*=p;ds[k]*=p
    assert all(square(z/d) for z,d in zip(c,ds)),(c,ds)
    assert all((code&r).bit_count()%2==0 for r in rows),(P,A,B,c,code,rows)

def add(P,Q,A,B):
    if P is None:return Q
    if Q is None:return P
    x,y=P;u,w=Q
    if x==u and y==-w:return None
    if x==u:m=(3*x*x-2*(A+B)*x+A*B)/(2*y)
    else:m=(w-y)/(u-x)
    z=m*m+(A+B)-x-u
    return z,m*(x-z)-y

def sample_classes():
    count=0
    for a in range(13):
        for b in range(a+1):
            D=comb(a+4,4)+comb(b+4,4);M=12*D+1;L=32*M-25;E=L-25
            U,support,rows=matrix(D);assert U>=int(a!=b)
            x,y=2*a+5,2*b+5;S=x*x+y*y;T=x*x-y*y;P=x*y;C=E+5*S
            A=64*M;B=-2*E;Q=(Fraction(C*C,P*P),Fraction(L*C*T*S,P**3));R=None
            tors=[None]+[(Fraction(z),Fraction(0)) for z in (0,A,B)]
            for k in range(5):
                for T0 in tors:
                    check_class(add(R,T0,A,B),A,B,support,rows);count+=1
                R=add(R,Q,A,B)
    return count

def main():
    print('Lucas recursive prime nodes:',verify_primes())
    D=D_BIG;M=12*D+1;L=32*M-25;E=L-25
    assert D==comb(A_BIG+4,4)+comb(B_BIG+4,4)
    assert comb(11348199+4,4)<D<comb(11348200+4,4)
    assert isqrt(M)**2!=M
    U,support,rows=matrix(D,FACTORS)
    assert rows==[8112,0,53380,57733,63616,215,263,4,6,2149,86,98,16465,32851,51585,46464]
    assert len(support)==14 and rank(rows)==13 and U==1
    ker=[v for v in range(1<<16) if all((v&r).bit_count()%2==0 for r in rows)]
    assert ker==[0,8,112,120,65409,65417,65521,65529]
    x,y=2*A_BIG+5,2*B_BIG+5;s=(x*x+y*y-10)//8;t=(x*x-y*y)//8
    assert s*s+t*t==M and valuation(s,29)==valuation(t,29)==4
    assert FACTORS[0][29]==8 and len(FACTORS[0])==2 and all(p%4==1 for p in FACTORS[0])
    print('Exact large certificate: D',D,'rank upper',U,'central exponent 8, rank matrix nullity 3, 8 kernel words')
    print('Exact small-level rational group Kummer class checks:',sample_classes())
    print('PASS: new isolated R(D)=2 theorem hypotheses; arithmetic only, see mathematical proof')

if __name__=='__main__':main()
