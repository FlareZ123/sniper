"""Exact lower certificate for the finite-memory staggered cascade.
No external libraries. See the accompanying manuscript for the realization
and concavity (trapezoid lower) lemmas. All acceptance is rational/integer.
Usage: python3 staggered_capacity99.py staggered_capacity99_data.json
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt
import json,sys

def icbrt(n):
    assert n>=0
    if n==0:return 0
    x=1<<((n.bit_length()+2)//3)
    while True:
        y=(2*x+n//(x*x))//3
        if y>=x:
            assert x**3<=n<(x+1)**3
            return x
        x=y

def log_upper(x,n=80):
    assert x>=1
    # range reduction also handles very small rational probabilities
    k=0
    while x>2:x/=2;k+=1
    def series(v):
        z=(v-1)/(v+1)
        return 2*sum(z**(2*j+1)/F(2*j+1) for j in range(n))+2*z**(2*n+1)/((2*n+1)*(1-z*z))
    return series(x)+k*series(F(2))

def check(data,rectangles=512):
    m=data['m'];B=data['B'];D=data['D'];N=2**m;cap=m+2;mask=N-1
    assert m>=1 and B>=1 and D>0
    states=list(product(range(N),range(2),range(1,cap+1)));n=len(states);ids={s:i for i,s in enumerate(states)}
    assert len(data['f'])==N and len(data['O'])==len(data['Y'])==len(data['splitPhase'])==n
    assert len(data['C'])==len(data['Z'])==2*n
    assert all(len(row)==B for row in data['C']+data['Z'])
    assert all(0<=p<B for p in data['splitPhase'])
    f=[(F(x,D),1-F(x,D)) for x in data['f']];assert all(min(x)>0 for x in f)
    def shift(h,a):return ((h<<1)|a)&mask
    def hist(b,s,k):
        h=shift(b,s)
        if k:h=shift(h,1)
        for _ in range(k-1):h=shift(h,0)
        return h
    h=[hist(*s) for s in states];ph=[hist(b,s,k-1) for b,s,k in states]
    child=[(ids[b,s,min(k+1,cap)],ids[ph[i],h[i]&1,1]) for i,(b,s,k) in enumerate(states)]
    old=[ids[b,1-s,k] for b,s,k in states]
    def ratio(b,s,k):
        r=f[b][1-s]/f[b][s];hs=shift(b,s);hn=shift(b,1-s)
        for bit in [1]+[0]*(k-1):
            r*=f[hn][bit]/f[hs][bit];hs=shift(hs,bit);hn=shift(hn,bit)
        return r
    ro=[ratio(*s) for s in states]
    for i,(b,s,k) in enumerate(states):
        assert ro[i]*ro[old[i]]==1
        assert all(h[child[i][a]]==shift(h[i],a) and ph[child[i][a]]==h[i] for a in range(2))
        if k==cap:
            assert hist(b,s,k+1)==h[i] and hist(b,s,k)==ph[i]
            assert ratio(b,s,k+1)==ro[i]
    reset=[]
    for i in range(n):
        j=i
        for _ in range(m+2):j=child[j][1]
        reset.append(j)
    assert len(set(reset))==1
    T=[[F(0)]*n for _ in range(n)]
    for i,a in product(range(n),range(2)):T[i][child[i][a]]+=f[h[i]][a]
    A=[[T[j][i]-(i==j) for j in range(n)]+[F(0)] for i in range(n)]
    A[-1]=[F(1)]*(n+1)
    for i in range(n):
        k=next(k for k in range(i,n) if A[k][i]);A[i],A[k]=A[k],A[i]
        x=A[i][i];A[i]=[v/x for v in A[i]]
        for k in range(n):
            if k!=i:
                x=A[k][i];A[k]=[u-x*v for u,v in zip(A[k],A[i])]
    mu=[row[-1] for row in A]
    assert min(mu)>0 and sum(mu)==1
    assert all(sum(mu[j]*T[j][i] for j in range(n))==mu[i] for i in range(n))
    O=[F(x,D) for x in data['O']];Y=[F(x,D) for x in data['Y']];d=[1-O[i]-Y[i] for i in range(n)]
    assert min(O+Y+d)>=0
    split=data['splitPhase'];C=[];Z=[];M=[];start=[];inc=[];pstart=[];pinc=[]
    for P,a in product(range(n),range(2)):
        S=child[P][a];row=2*P+a
        total=(O[P] if a==0 else Y[P])/f[h[P]][a]-O[S]
        assert total>=0 and min(data['C'][row])>=0 and sum(data['C'][row])==D
        c=[total*F(z,D) for z in data['C'][row]];z=[F(x,D) for x in data['Z'][row]]
        assert min(z)>=0 and all(x==0 for x in z[:split[P]])
        # M is virtual phase-zero child marker, possibly negative. At birth
        # all earlier inherited drains have already entered the parent.
        marker=d[S]-sum(c)-sum(z)
        assert marker+sum(c[:split[P]])>=0
        C.append(c);Z.append(z);M.append(marker)
        st=[];ic=[]
        for j in range(B):
            st.append(marker);ic.append(c[j]+z[j]);marker+=ic[-1]
            if j>=split[P]:assert st[-1]>=0
        assert marker==d[S]
        start.append(st);inc.append(ic)
    for P in range(n):
        # at actual split, inherited transfers already received by parent
        received=sum(f[h[P]][a]*sum(C[2*P+a][:split[P]]) for a in range(2))
        assert sum(f[h[P]][a]*(M[2*P+a]+sum(C[2*P+a][:split[P]])+Y[child[P][a]]+sum(Z[2*P+a])) for a in range(2))==d[P]+received
        st=[];ic=[];marker=d[P]
        for j in range(B):
            st.append(marker);ic.append(sum(f[h[P]][a]*C[2*P+a][j] for a in range(2)));marker+=ic[-1]
        pstart.append(st);pinc.append(ic)
    terms=[[] for _ in range(B)]
    for G,t in product(range(n),range(2)):
        P=child[G][t];N0=old[P];N1=child[G][1-t]
        w=mu[G]*f[h[G]][t];ryparent=f[h[G]][1-t]/f[h[G]][t]
        for j in range(split[P]):
            fac=ro[P]*f[h[N0]][0]*C[2*N0][j]*ryparent*f[h[N1]][1]*C[2*N1+1][j]
            terms[j].append((w,pstart[P][j],pinc[P][j],fac))
        for a,Np in enumerate((N0,N1)):
            S=child[P][a];i=2*P+a
            assert old[S]==child[Np][a]
            rparent=ro[P] if a==0 else ryparent
            assert ro[S]==rparent*f[h[Np]][a]/f[h[P]][a]
            ry=f[h[P]][1-a]/f[h[P]][a]
            for j in range(split[P],B):
                fac=ro[S]*C[2*Np+a][j]*ry*Z[2*P+1-a][j]
                terms[j].append((w*f[h[P]][a],start[i][j],inc[i][j],fac))
    assert all(sum(row[0] for row in phase)==1 for phase in terms)
    Q=10**14
    def down(x):assert x>=0;return x.numerator*Q//x.denominator
    # Concavity gives an exact trapezoid lower. Every constituent root,
    # product and probability is rounded downward before summation.
    acc=0
    for phase in terms:
        rows=[tuple(map(down,row)) for row in phase if row[3]>0]
        for j in range(rectangles+1):
            total=sum(w*icbrt((d+inc*j//rectangles)*fac*Q)//Q for w,d,inc,fac in rows)
            v=isqrt(total**3//Q)
            acc+=(1 if j in (0,rectangles) else 2)*v
    capacity=F(acc,2*rectangles*Q)
    entropy=sum(mu[i]*sum(p*log_upper(1/p) for p in f[h[i]]) for i in range(n));ent=F((entropy.numerator*Q+entropy.denominator-1)//entropy.denominator,Q)
    assert ent>=entropy>0
    G=27*(capacity/ent)**2
    assert G>F(2044,1000)
    print('PASS: exact finite-memory staggered cascade')
    print('states',n,'phases',B,'subintervals per phase',rectangles,'positive terms',sum(sum(x[3]>0 for x in row) for row in terms))
    print('minimum birth marker',min(M[2*P+a]+sum(C[2*P+a][:split[P]]) for P,a in product(range(n),range(2))))
    print('capacity >=',capacity,'entropy <=',ent)
    print('Gamma > 511/250 = 2.044; diagnostic',float(G))
    return G

if __name__=='__main__':check(json.load(open(sys.argv[1])),int(sys.argv[2]) if len(sys.argv)>2 else 512)
