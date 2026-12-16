"""Exact connected-subtree checks; plus-divisor theorem and moment-only collisions.
Minus-divisor rows are diagnostics, not a reconstruction theorem.
"""
from math import gcd
from random import Random

def pref(a):
    p=[0]
    for x in a:p.append(p[-1]+x)
    return p

def coefficients(k,l):
    K=k+1;r=(l+1)%K;s=pow(r,-1,K);h=min(s,K-s)
    q=[0]*K
    for j in range(K):q[j*r%K]=1 if j==0 or j>K-h else -1 if j<=h else 0
    b=[-q[i]-(0 if i==1 else (-1)**i) for i in range(1,K)]
    c=[q[i%K]-(i==l) for i in range(1,l+1)]
    assert all(abs(x)<=1 for x in b+c)
    B,C=pref(b),pref(c);N=k+l+2
    rows=[[0]*(N+1) for _ in range(N+1)];first=[0]*(N+1)
    def add(s,d,intervals):
        first[s]+=d
        for i,j in intervals:rows[s][i]+=d;rows[s][j]-=d
    add(1,1,[(1,2)])
    for off,D in [(2,B),(k+2,C)]:
        for i in range(len(D)-1):
            for j in range(i+1,len(D)):add(j-i,D[j]-D[i],[(off+i,off+j)])
    for a in range(2):
        for p in range(k+1):
            for q in range(l+1):add(1+a+p+q,a+B[p]+C[q],[(0,1+a),(2,2+p),(k+2,k+2+q)])
    assert not any(first)
    return b,c,B,C,[pref(row)[1:-1] for row in rows]

def check(k,l,r,m,plus,rng):
    K=k+1;N=k+l+2;t=(l+1)//K
    b,c,B,C,R=coefficients(k,l);D=[0,1]+b+c
    assert B==[(-int(p%2==0 and p%r!=0) if plus else int(p%2==1 and p%r!=r-1)) for p in range(k+1)]
    if plus:Y=[int((q%K in range(r,K,r) and q//K<t) or q==l) for q in range(l+1)];assert C==[-x for x in Y]
    else:Y=[int(q%K==0 or (q%K in range(r-1,K,r) and q//K<t)) for q in range(l+1)];assert C==[x-1 for x in Y]
    def checkrow(s,terms):
        expect=[0]*N
        for i,x in terms:expect[i]+=x
        assert all(R[s][i]==expect[i] for i,d in enumerate(D) if d==0),(k,l,s,[(i,R[s][i],expect[i]) for i,d in enumerate(D) if d==0 and R[s][i]!=expect[i]])
    bi=lambda i:1+i
    ci=lambda i:1+k+i
    if plus:
        for p in range(1,m+1):
            checkrow(p*r,[(0,1)]+[(bi(j*r),1) for j in range(1,p)]+[(ci(a*r+r-1),-1) for a in range(p)])
            tail=[(ci(l-h*r-j+1),-1) for h in range(p) for j in range(2,r)]
            checkrow(p*r+1,[(0,1),(bi(1),1)]+[(bi(j*r+i),1) for j in range(1,p) for i in (0,1)]+tail)
            checkrow(N-p*r,tail)
        for p in range(m):
            for j in range(2,r):checkrow(N-p*r-j,[(bi((m-h)*r),1) for h in range(p+1)]+[(ci(l-h*r-i+1),-1 if i==j else -2) for h in range(p+1) for i in range(2,j+1)])
    else:
        for p in range(1,m+1):
            checkrow(p*r,[(0,1)]+[(bi(j*r+i),1) for j in range(1,p) for i in (-1,0)]+[(ci(i),-1) for i in range(1,p*r-1)])
            checkrow(N-p*r+1,[(ci(l-a*r-i+1),-1) for a in range(p) for i in range(1,r-1)])
    checks=0
    for _ in range(3):
        w=[rng.randint(-5,5) if d==0 else 0 for d in D]
        if plus:
            e=[0]+[w[bi(j*r)] for j in range(1,m+1)];E=sum(e);o=w[0]=-E
            w[bi(1)]=-o
            for j in range(1,m):w[bi(j*r+1)]=-e[j]
            for a in range(m):
                w[ci(a*r+r-1)]=o if a==0 else e[a]
                for i in range(2,r):w[ci(l-a*r-i+1)]=(-1)**i*e[m-a]
        else:
            o=w[0];f=[0]+[w[bi(j*r-1)] for j in range(1,m)];e=[0]+[w[bi(j*r)] for j in range(1,m)]
            P=[0]+[o+sum(f[1:j])+sum(e[1:j]) for j in range(1,m+1)]
            for a in range(m):
                w[ci(a*r+2)]=P[a+1]-P[a]-sum(w[ci(a*r+i)] for i in range(1,r-1) if i!=2)
                w[ci(l-a*r)]=-sum(w[ci(l-a*r-i+1)] for i in range(2,r-1))
        assert all(x==0 for x,d in zip(w,D) if d),(k,l,plus,[(i,x,d) for i,(x,d) in enumerate(zip(w,D)) if d and x])
        W=pref(w[k+2:]);U=pref(w[k+2:][::-1]);V=U[K:]
        F=lambda s:sum(x*y for x,y in zip(w,R[s]))
        assert U[K]==0
        if plus:
            assert sum((-1)**s*F(s) for s in range(1,N+1))==0
            Z=lambda a,i:V[a*r+i]-V[a*r]
            P=lambda a,i:W[a*r+i]-W[a*r]
            for p in range(m):
                T=lambda j:sum(e[m-j+1:]) if j else 0
                for i in range(r):
                    if i==0:rhs=-E;lhs=sum(Z(a,1) for a in range(p+1))
                    elif i<=r-3:rhs=sum(P(a,i) for a in range(p+1))-E+(T(p+1) if i%2 else 0);lhs=sum(Z(a,i)+Z(a,i+1) for a in range(p+1))
                    elif i==r-2:rhs=sum(P(a,i) for a in range(p+1))+e[m-p];lhs=sum(Z(a,i)+Z(a,i+1) for a in range(p+1))
                    else:rhs=sum(P(a,i) for a in range(p+1));lhs=sum(Z(a,i) for a in range(p+1))
                    assert F(l-p*r-i)==rhs-lhs,(k,l,p,i,F(l-p*r-i),rhs,lhs)
                    checks+=1
        else:
            for p in range(m):
                assert W[(p+1)*r-2]==P[p+1]
                assert F(l-p*r-r+2)==P[m-p]-V[(p+1)*r-1],(k,l,p,'minus a',F(l-p*r-r+2),P[m-p]-V[(p+1)*r-1])
                rhs=P[p+1]+P[m]-sum(f[m-p:m])+sum(V[a*r]+V[a*r+1]-2*V[a*r+r-1] for a in range(p+1))
                assert F(l-p*r-r+1)==rhs,(k,l,p,'minus b',F(l-p*r-r+1),rhs)
                checks+=2
    return checks

def family(a):
    return (('1','1','10101001'*a+'10','011'+'00110101'*a+'011'+'01010011'*a+'010'),
            ('1','0','01100101'*a+'01','110'+'10101100'*a+'110'+'11001010'*a+'110'))

def histogram(labels):
    from collections import Counter
    o,b,M,C=labels;o,b=int(o),int(b);B=pref(map(int,M));C=pref(map(int,C));H=Counter({(1,b):1})
    for D in (B,C):
        for i in range(len(D)-1):
            for j in range(i+1,len(D)):H[j-i,D[j]-D[i]]+=1
    for a in range(2):
        for p in range(len(B)):
            for q in range(len(C)):H[1+a+p+q,o+a*b+B[p]+C[q]]+=1
    return H

def verify_family(a):
    u,v=family(a);H,J=histogram(u),histogram(v);N=24*a+13
    for power in (1,2):
        M=[0]*(N+1)
        for (s,c),n in H.items():M[s]+=n*c**power
        for (s,c),n in J.items():M[s]-=n*c**power
        assert not any(M)
    delta={i:H[13,i]-J[13,i] for i in range(14) if H[13,i]!=J[13,i]}
    assert delta=={6:1,7:-3,8:3,9:-1}

if __name__=='__main__':
    rng=Random(20261205);cases=checks=0
    for r in range(4,13,2):
        for plus in (True,False):
            for m in range(1 if plus else 2,8):
                k=m*r-(0 if plus else 2)
                for t in (2,4,6):
                    l=t*(k+1)+r-1
                    if gcd(k,l)!=1:continue
                    checks+=check(k,l,r,m,plus,rng);cases+=1
    print(f'PASS {cases} coprime divisor cases; {checks} exact high-row evaluations; all first-moment and low/near-full common coefficients checked')
    for a in range(1,21):verify_family(a)
    print("PASS 20 explicit moment-only collision families; size-13 histogram difference {6:1,7:-3,8:3,9:-1}")
