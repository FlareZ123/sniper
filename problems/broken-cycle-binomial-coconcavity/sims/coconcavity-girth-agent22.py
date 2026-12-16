"""Independent integer replay, smaller witness, and exact entropy constants."""
from fractions import Fraction as F
from math import comb, factorial


def mul(a,b,J):
    out=[0]*min(len(a)+len(b)-1,J+1)
    for i,x in enumerate(a[:J+1]):
        for j,y in enumerate(b[:J+1-i]):
            out[i+j]+=x*y
    return out


def cycle_powers(s,a,J,edge_glue=False):
    # ((1+y)^s-1)^a/y^a, multiplied by (1+y)^a for full cycles.
    return [sum((-1)**(a-h)*comb(a,h)*comb(s*h+(0 if edge_glue else a),j+a)
                for h in range(a+1)) for j in range(J+1)]


def sign(coeff,q,norm,N,j):
    v=q.denominator; w=q.numerator; u=v-w
    M=[coeff[h]*v**N+comb(N,h)*u**(N-h)*w**h*norm for h in range(j-1,j+2)]
    det=M[0]*M[2]-M[1]**2
    assert det>0
    return det.bit_length()


def original():
    l,k,m,j=77,14,50,164
    s=l-1; J=j+1; N=m*(s+k-1)
    co=cycle_powers(s,m,J)
    for h in range(1,k):
        co=mul(co,[comb(m,i)*h**(m-i) for i in range(min(m,J)+1)],J)
    mu_c=F(s*2**(s-1),2**s-1)-F(1,2)
    q=(mu_c+sum(F(1,h+1) for h in range(1,k)))/(s+k-1)
    assert 1-q==F(89395868380469581694092409791,161552988515471547818095632360)
    bits=sign(co,q,((2**l-2)*factorial(k))**m,N,j)
    assert bits==869190
    print('original witness: vertices',N+1,'deficiency',j,'positive determinant bits',bits)


def smaller():
    s,H,a,b,j=41,208,47,152,58
    J=j+1;N=H-1+a*(s-1)+b
    co=cycle_powers(s,a,J,True)
    for h in range(1,H): co=mul(co,[h,1],J)
    co=mul(co,[comb(b,i)*H**(b-i) for i in range(min(b,J)+1)],J)
    mu=sum(F(1,h+1) for h in range(1,H))+a*(F(s*2**(s-1),2**s-1)-1)+F(b,H+1)
    q=mu/N
    norm=factorial(H)*(2**s-1)**a*(H+1)**b
    bits=sign(co,q,norm,N,j)
    assert N+1==2240 and bits==1557096
    print('smaller witness: vertices',N+1,'deficiency',j,'positive determinant bits',bits)


def constants():
    f={0:1}; S=F(); counts=[]
    for t in range(1,21):
        g={}
        for h,v in f.items():
            g[h+1]=g.get(h+1,0)+v*(3 if h==0 else 2)
            if h:g[h-1]=g.get(h-1,0)+v
        f=g
        if t%2==0:
            counts.append(f[0]); S+=F(f[0],3**t*t)
    assert counts==[3,15,87,543,3543,23823,163719,1143999,8099511,57959535]
    assert S==F(56198559883,216955473840)>F(259,1000)
    # Elementary logarithm/exponential bounds used by the manuscript.
    assert sum(F(11,10)**i/factorial(i) for i in range(6))>3
    assert 2*(F(1,3)+F(1,81))>F(69,100)
    assert sum(F(2)**i/factorial(i) for i in range(5))==7
    assert 7**15>10**12
    assert sum(F(1,i) for i in range(1,11))<3
    # Finite girth threshold, using n0>=10^8, E <= 10^-12(n0+2).
    a=F(1,200); b=F(1,10**6); n=10**8
    err=(F(3,2)+F(2,n))*(a/4+b/a+b/2)+(2/a+1)*F(1,10**12)*(1+F(2,n))
    assert F(4,1000)-err-F(10,n)>F(17,10000)
    print('tree-return sum',S,'finite entropy slack > 0.0017 per original vertex')


if __name__=='__main__': original();smaller();constants()
