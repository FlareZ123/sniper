"""Exact replay of positive mixed endpoint orientations and integer rounding."""
from fractions import Fraction as F
from math import comb, factorial
from UniformMiddle3 import coeffs, residues, quotient, polyword
from bernstein_four_run70 import radix, bernstein

def split(c,k,K,H):
    d=K-k
    us=list(range(2,c+2,2))
    if not d:
        assert c%2==1
        return [(c+1,F(H,k**(c+1)),k**(c+1))]
    T=[F(0)]*(c+2)
    T[0]=F(-H,k)
    T[1]=F(H,k)*(c+1+F(d,k))
    for j in range(3,c+1,2):
        T[j]=F(H,k)*comb(c+1,j)
    if c%2==0:
        T[c]=F(H,d)
    V=[k*T[j]+(d*T[j-1] if j else 0)+(-1)**j*H*comb(c+1,j)
       for j in range(c+2)]
    assert V[0]==0 and all(V[j]==0 for j in range(1,c+2,2))
    assert all(V[u]>=0 for u in us)
    out=[(u,V[u]/K**(c+1),k**u*d**(c+1-u)) for u in us]
    assert sum(m*a for u,m,a in out)==H
    return out

def divpoly(w,k):
    c=len(w)-2
    q=[0]*(c+1);q[c]=w[c+1]
    for j in range(c,0,-1):
        q[j-1]=w[j]-k*q[j]
    return q,w[0]-k*q[0]

def construct(r,s,c):
    S,R=min(r,s),max(r,s)
    assert c>=10 and S>=2*(c+2)
    K=R-1+int(r==s and c%2==0)
    C,orig=coeffs(r,s,c)
    p=orig[:];rec=[0]*(c+1);types=0
    endpoints={u:polyword([0]*u+[K]*(c+1-u)) for u in range(0,c+2,2)}
    for k,H in residues(r,s,c):
        d=K-k
        rem=H;h=0
        if k:
            mix=split(c,k,K,H)
            for u,m,a in mix:
                mm=m.numerator//m.denominator
                if mm:
                    q,v=divpoly(endpoints[u],k)
                    assert v==a
                    rem-=mm*a;h+=mm*a
                    p=[v-mm*w for v,w in zip(p,q)]
                    rec=[v+mm*w for v,w in zip(rec,q)]
                    types+=1
            u,_,mx=max(mix,key=lambda z:z[2])
            assert 0<=rem<len(mix)*mx
        else:
            u=0
        v=c+1-u
        for m,offs in radix(rem,[k]*u+[d]*v):
            a=[k-x if j<u else k+x for j,x in enumerate(offs)]
            assert all(0<=x<=K for x in a)
            q,v=quotient(a,k);h+=m*v
            p=[z-m*w for z,w in zip(p,q)]
            rec=[z+m*w for z,w in zip(rec,q)]
            types+=1
        assert h==H
    B=comb(r+s,S);X=comb(s+c,c)
    assert p[0]>0
    assert p[0]*B*X>=C*(B-(c+1)*(S+2)*X)
    b=bernstein(p,K);core=bernstein(polyword(range(c)),K)
    assert all(32*factorial(c)*b[j]>=C*core[j] for j in range(1,c+1)),(r,s,c,"margin")
    assert all(2*b[j]>c*(c+1)*K**c for j in range(1,c+1))
    for i in range(c+1):
        assert p[i]>=0 and not any(p[:i]),(r,s,c,i)
        for m,off in radix(p[i],[K]*(c-i)):
            a=[0]*i+list(off)
            q=polyword(a)
            p=[z-m*w for z,w in zip(p,q)]
            rec=[z+m*w for z,w in zip(rec,q)]
            types+=1
        assert p[i]==0
    assert not any(p) and rec==orig
    return types

def main():
    count=words=0
    for c in list(range(10,25))+[32,48,64]:
        S=2*(c+2)
        pairs=[(S,S),(S,S+1),(S+1,S),(2*S,S),(S,3*S)] if c<=24 else [(S,S),(S,2*S)]
        for r,s in pairs:
            words+=construct(r,s,c);count+=1
        print("PASS c=",c,"instances=",count,"word types=",words,flush=True)
    print("ALL PASS",count,"mixed constructions;",words,"word types",flush=True)
if __name__=="__main__":
    main()
