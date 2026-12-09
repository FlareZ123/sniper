"""Exact all-parameter Laurent identities and independent finite witnesses.
Requires Python 3 and SymPy 1.14.0 for the rational-function certificate.
"""
from collections import Counter
from math import gcd


def symbolic():
    from sympy.polys.fields import field
    from sympy import QQ
    F,z,Z,Q,T,t=field('z,Z,Q,T,t',QQ)
    X=Q*z
    G=(1-T)/(1-Q)
    J=(Q-t*T+(t-1)*Q*T)/(1-Q)**2
    E0=1+(Z-X)/(z*(1-Z))
    A=(z**2-Z)/(1-z**2)
    SB=(1-Q)/(1-z)
    DB=z*(1-Z/z**2)/(1-z**2)*(1-X)/(1-Z)
    WB=(Z-X)/(z*(1+Z))
    SC=(1-T*Z)/(1-z)
    E=G*E0+T
    DC=E-SC
    V=(-(z+Z/z)*(1+z)*G+2*z**3*(1-T*Z/z**2)/(1-Q*z)
       +2*(Z/z**2-T)/(1-Q/z))/((1-z)*(1-z**2))
    WC=J*SB+G*(A+(Z/z-Q)/(1-z))+T*(t*(1-Z)/(1-z)+A)+(Z-X)/(1+Z)*V
    WE=J*E0+G*(E0-1)+t*T
    HC=WE-WC

    def star(f):
        def invert(p):
            out=F.zero
            for e,c in p.items():
                out+=F(c)*z**(-e[0])*Z**(-e[1])*Q**(-e[2])*T**(-e[3])*t**e[4]
            return out
        return invert(f.numer)/invert(f.denom)

    J1=z*((1+z)*(DB*SC+SB*DC)+z*SB*SC)+z
    I1=DB*star(SB)-SB*star(DB)+DC*star(SC)-SC*star(DC)
    assert I1+J1-star(J1)==0
    J2=z*((1+z)*(DB*WC+WB*DC+SB*HC+DB*SC+SB*DC)
          +z*(WB*SC+SB*WC+SB*SC))
    I2=-DB*star(WB)-WB*star(DB)+WE*star(SC)+SC*star(WE)-E*star(WC)-WC*star(E)
    assert I2+J2+star(J2)==0
    print('PASS two exact rational-function identities over Q(z,Z,Q,T,t)')


def labels(m,r):
    assert m>=3 and m%2==1 and r>=4 and r%2==0
    h=r//2;t=r-2
    dB=[];wB=[]
    for j in range(1,m+1):
        dB += [1,-1]*(h-1);wB += [0]*t
        if j<m:
            dB += [0,0];wB += [(-1)**(j-1),(-1)**j]
    dC=[];wC=[]
    for p in range(t):
        dC += [-1]+[0]*(r-3)+[1];wC += [0]+[(-1)**i for i in range(r-3)]+[0]
        b=min(p+2,t-p-1)
        v=[-1]*b+[1,-1]*((t-2*b)//2)+[1]*b
        assert len(v)==t and sum(v)==0
        for j in range(1,m):
            dC += [-1]+[0]*t+[1];wC += [0]+[(-1)**(j-1)*a for a in v]+[0]
    dC += [-1]+[0]*t;wC += [0]+[1,-1]*(h-1)
    d=[0,1]+dB+dC;w=[1,0]+wB+wC
    k=m*r-2;l=t*(m*r-1)+r-1
    assert len(dB)==k and len(dC)==l
    assert all(abs(a)+abs(b)==1 for a,b in zip(d,w))
    u=[(1+b+a)//2 for a,b in zip(d,w)];v=[(1+b-a)//2 for a,b in zip(d,w)]
    return [(u[0],u[1],u[2:k+2],u[k+2:]),(v[0],v[1],v[2:k+2],v[k+2:])]


def pref(a):
    p=[0]
    for x in a:p.append(p[-1]+x)
    return p


def hist(U):
    o,b,B,C=U;B=pref(B);C=pref(C);H=Counter({(1,b):1})
    for D in (B,C):
        for i in range(len(D)-1):
            for j in range(i+1,len(D)):H[j-i,D[j]-D[i]]+=1
    for a in range(2):
        for p in range(len(B)):
            for q in range(len(C)):H[1+a+p+q,o+a*b+B[p]+C[q]]+=1
    return H


def near(U,d):
    _,b,B,C=U;B=pref(B[::-1]);C=pref(C[::-1]);H=Counter()
    for a in range(2):
        for p in range(len(B)):
            q=d-a-p
            if 0<=q<len(C):H[a*b+B[p]+C[q]]+=1
    return H


def finite():
    cases=coprime=0
    for r in range(4,13,2):
        for m in (3,5,7):
            u,v=labels(m,r);k=m*r-2;l=(r-2)*m*r+1;n=k+l+2
            H,J=hist(u),hist(v)
            for power in (0,1,2):
                D=[0]*(n+1)
                for (s,c),a in H.items():D[s]+=a*c**power
                for (s,c),a in J.items():D[s]-=a*c**power
                assert not any(D),(r,m,power)
            a,b=near(u,2*r+1),near(v,2*r+1)
            delta={c:a[c]-b[c] for c in a.keys()|b.keys() if a[c]!=b[c]}
            assert delta=={r-1:-1,r:3,r+1:-3,r+2:1},(r,m,delta)
            assert sum(c**3*n for c,n in delta.items())==6
            cases+=1;coprime+=gcd(k,l)==1
    for r in range(4,41,2):
        for m in (3,5,7,9):
            u,v=labels(m,r);a,b=near(u,2*r+1),near(v,2*r+1)
            assert {c:a[c]-b[c] for c in a.keys()|b.keys() if a[c]!=b[c]}=={r-1:-1,r:3,r+1:-3,r+2:1}
    print(f'PASS {cases} full independent histogram pairs ({coprime} coprime); 76 near-full separator checks')


if __name__=='__main__':
    symbolic()
    finite()
