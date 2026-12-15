#!/usr/bin/env python3
"""Exact all-m cap classifications at d=6 and d=8..12; d=7 upper cap m+1.
All interval arithmetic uses directed integer rounding, never floats.
Run alongside NearRectangle126.py. The infinite cap-m+2 obstruction
for d>=8,m>=8*d*d is proved in dense-four-row-asymptotic-agent126.md.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb, factorial, prod
from NearRectangle126 import symbolic, pmul, linmul, parity, PERMS

BITS=1536
S=1<<BITS
G=1<<64
KMAX=180

def ceildiv(a,b):return -((-a)//b)

def mus(d,j,m=None):
    return 2 if j<=d else 3 if j<=2*d else 4 if m is None or j<=m-3 else 3 if j==m-2 else 2

@lru_cache(None)
def data(d,c=0):
    H,D=symbolic(d);E=D-1
    # Homogeneous substitution: H_c(m,w)=(A/m)^E H_0(m,(c+m*w)/A).
    # The Laurent powers cancel because H is an integral polynomial.
    a=[defaultdict(int) for _ in range(E+1)]
    if c==0:
        for (i,j),v in H.items():a[j][i]+=v
    else:
        by=[defaultdict(int) for _ in range(E+1)]
        for (i,j),v in H.items():by[j][i]+=v
        for j,p in enumerate(by):
            b=defaultdict(int)
            for i,v in p.items():
                for r in range(E-j+1):b[i+r]+=v*comb(E-j,r)*c**(E-j-r)
            for k in range(j+1):
                z=comb(j,k)*c**(j-k)
                for i,v in b.items():a[k][i+k-E]+=z*v
    out=[{i:v for i,v in p.items() if v} for p in a]
    assert all(p and min(p)>=0 for p in out)
    return out

def shift(p,M):
    a=[0]*(max(p)+1)
    for i,v in p.items():
        for j in range(i+1):a[j]+=v*comb(i,j)*M**(i-j)
    return a

@lru_cache(None)
def denominator_powers(d):
    q=[2*d,d,d,0];ks=[[q[i]-q[j]-i+j for i,j in enumerate(p)] for p in PERMS]
    out=[max(sum(k>=z for k in row) for row in ks) for z in range(1,2*d+4)]
    assert sum(out)==3*d+6
    return out

def evaluated(d,c,m):return [sum(v*m**i for i,v in p.items()) for p in data(d,c)]

def finite_data_cap(m,d,c,root):
    A=m+c;q=[2*d,d,d,0];terms=[]
    for p in PERMS:
        ks=[m+q[i]-q[j]-i+j for i,j in enumerate(p)]
        if min(ks)<0:continue
        hs=Counter(h for i,j in enumerate(p) for h in range(i-j,m+q[i]-q[j]))
        terms.append((parity(p),ks,hs))
    C=Counter({h:min(a[2][h] for a in terms) for h in range(-3,m+2*d)})
    assert all(0<=h<m for h,n in C.items() if n)
    B=[0]*(4*m-sum(C.values())+1);N=factorial(4*m)
    for sign,ks,hs in terms:
        den=prod(factorial(k) for k in ks);assert N%den==0
        a=[sign*(N//den)]
        for h,n in (hs-C).items():
            for _ in range(n):a=linmul(a,A-h,h)
        assert len(a)==len(B)
        B=[x+y for x,y in zip(B,a)]
    if not root:
        b=[0]*(len(B)-1)
        for j in range(len(b)-1,-1,-1):
            b[j],rem=divmod(B[j+1],m);assert rem==0
            B[j]-=c*b[j]
        assert B[0]==0;B=b
    return B,[m-h for h in sorted(C,reverse=True) if h for _ in range(C[h])]

def exact_case(d,c,m,root=False):
    if m>=2*d+3:
        N=factorial(4*m);L=factorial(m)**4*prod((m+z)**a for z,a in enumerate(denominator_powers(d),1))
        b=evaluated(d,c,m)
        if root:b=linmul(b,c,m)
        js=[j for j in range(1,m) for _ in range(mus(d,j,m))]
    else:
        b,js=finite_data_cap(m,d,c,root);L=N=1
    A=m+c
    for n,j in enumerate(js+[None]):
        E=len(b)-1
        if b[-1]>=0 and min(b[:-1],default=1)*N>=L*E*(A-1)*A**E:return n
        if j is None:return None
        b=linmul(b,c+j,m-j)

def upper_symbolic(d,c,selected,M=120):
    P={(i,j):v for j,p in enumerate(data(d,c)) for i,v in p.items()};D=3*d+6
    B=max(2*d+3,max(selected,default=0)+3)
    for j in selected:P=pmul(P,{(0,0):c+j,(1,1):1,(0,1):-j})
    E=D-1+len(selected);a=[defaultdict(int) for _ in range(E+1)]
    for (i,j),v in P.items():a[j][i]+=v
    assert all(all(v>=0 for v in shift(p,B)) and sum(v*B**i for i,v in p.items())>=1 for p in a)
    # L <= (m!)^4 (2m)^D, A <= 2m. Monotone factorial reserve.
    assert M>=B and 256**M >= (4*M+1)**3*(2*M)**(D+E)*E*(M+c-1)
    assert 256*M**(D+E+5)>=(M+1)**(D+E+5)
    for m in range(d+4,M):assert exact_case(d,c,m) is not None,(d,c,m)
    print('UPPER all m',d,c,'symbolic base',B,'tail',M,flush=True)

def reserve_all(d,c,M):
    # Any selected subset of the common word (all nonzero shifts) has
    # min(B_0,B_N)/A^N >= ((m-1)!/A^(m-1))^4.  Hence a cleared coefficient
    # >= min(B_0,B_N) suffices by the signed-carry lemma and these bounds.
    D=3*d+6;E=D-1;p=D+E+2;assert c in (0,1)
    assert 16**(4*M)>=11**(4*M)*324*2**(D+E)*M**p
    assert 16**4*M**p>=11**4*(M+1)**p

@lru_cache(None)
def raw(d,c):
    co=data(d,c);K=max(i-j for j,p in enumerate(co) for i in p);h=3*d-5
    pos=[all(v>=0 for v in shift(p,2*d+3)) and sum(v*(2*d+3)**i for i,v in p.items())>0 for p in co]
    p=1+max(j for j,v in enumerate(pos) if not v)
    assert all(pos[j] for j in range(p,len(co))) and p<=h
    y=[]
    for j,a in enumerate(co[:h+1]):
        L=K+j;y.append([a.get(L-r,0) for r in range(L+1)])
    return y,p,h,K,len(co)-1

def rawlo(d,c,M,U):
    polys,p,h,K,E=raw(d,c);lo=[]
    for a in polys:
        L=len(a)-1;powers=[1]
        for _ in range(L):powers.append(powers[-1]*M)
        b=[v*powers[L-j] for j,v in enumerate(a)]
        if U is None:val=G*(b[0]+sum(v for v in b[1:] if v<0))//powers[L]
        elif U==M:val=G*sum(b)//powers[L]
        else:
            # theta=1-M/m in [0,(U-M)/U]. Expand the complete polynomial
            # at theta=0 and retain all negative corrections at the endpoint.
            t=[sum(b[j]*comb(j,k) for j in range(k,L+1))*(-1 if k&1 else 1) for k in range(L+1)]
            den=U**L;diff=U-M
            num=t[0]*den+sum(v*diff**k*U**(L-k) for k,v in enumerate(t[1:],1) if v<0)
            val=G*num//(powers[L]*den)
        lo.append(val)
    return lo

class Prefix:
    def __init__(self,d,c,maxk=KMAX):
        self.d=d;self.c=c;self.K=maxk;self.J=0;self.lo=[0]*(maxk+1);self.hi=self.lo[:]
    def advance(self,J):
        assert J>=self.J
        for j in range(self.J+1,J+1):
            mult=mus(self.d,j);den=1
            for r in range(self.K+1):
                z,rem=divmod(S,den)
                self.lo[r]+=mult*z;self.hi[r]+=mult*(z+bool(rem));den*=self.c+j
                if z==0:
                    for rr in range(r+1,self.K+1):self.hi[rr]+=mult
                    break
        self.J=J
    def eval(self,m,maxk):
        if m is None:return self.lo[:maxk+1],self.hi[:maxk+1]
        # a_j=(1+c/m)/(c+j)-1/m; exact binomial power-sum identity.
        a=[1];b=[1]
        for _ in range(maxk):a.append(a[-1]*(m+self.c));b.append(b[-1]*m)
        pl=[self.lo[0]];ph=[self.hi[0]]
        for l in range(1,maxk+1):
            lsum=hsum=0
            for r in range(l+1):
                x=comb(l,r)*a[r]
                if (l-r)&1:lsum-=x*self.hi[r];hsum-=x*self.lo[r]
                else:lsum+=x*self.lo[r];hsum+=x*self.hi[r]
            pl.append(max(0,lsum//b[l]));ph.append(max(0,ceildiv(hsum,b[l])))
        return pl,ph

def newton_es(pl,ph):
    K=len(pl)-1;lo=[S];hi=[S]
    for k in range(1,K+1):
        ls=hs=0
        for l in range(1,k+1):
            if l&1:ls+=pl[l]*lo[k-l];hs+=ph[l]*hi[k-l]
            else:ls-=ph[l]*hi[k-l];hs-=pl[l]*lo[k-l]
        lo.append(max(0,ls//(k*S)));hi.append(max(0,ceildiv(hs,k*S)))
        assert lo[-1]<=hi[-1]
    return lo,hi

def add_last(pl,ph,d,c,m,K):
    # The full product excludes t, and the final two distances have
    # multiplicities 3 and 2 rather than 4.
    for j in (m-2,m-1):
        mult=mus(d,j,m);num=den=1
        for l in range(1,K+1):
            num*=m-j;den*=m*(c+j);pl[l]+=mult*(S*num//den);ph[l]+=mult*ceildiv(S*num,den)
    return pl,ph

def tailK(g,p,h,Hhi):
    assert g[p]>0 and all(v>=0 for v in g[p:])
    for r in range(4,81):
        z=sum(v*r**i*4**(h-i) for i,v in enumerate(g) if i>=p or v<0)
        if z>=G*r**p*4**(h-p):return max(h,ceildiv(r*Hhi,4*S)+h-2)
    raise AssertionError('tail bound failed')

def lowtest(g,eM,eU,K):
    ml,mh=eM;ul,uh=eU
    for k in range(K+1):
        if ml[k]<=0 or uh[k]<=0:return False
        pos=sum(v*ul[k-i] for i,v in enumerate(g[:k+1]) if v>=0)
        neg=sum(v*mh[k-i] for i,v in enumerate(g[:k+1]) if v<0)
        # e_(k-i)/e_k decreases in every weight. Use U for positive,
        # M for negative terms, and exact rational comparison with 1.
        if pos*ml[k]+neg*uh[k]<G*ml[k]*uh[k]:return False
    return True

def interval(d,c,M,U,J,pre):
    assert pre.J==J and J<=M-3
    g=rawlo(d,c,M,U);_,p,h,K0,E=raw(d,c)
    if any(v<0 for v in g[p:]) or g[p]<=0:return False
    K=tailK(g,p,h,pre.eval(U,1)[1][1])
    if K>pre.K or K>=sum(mus(d,j) for j in range(1,J+1)):return False
    eM=newton_es(*pre.eval(M,K));eU=eM if M==U else newton_es(*pre.eval(U,K))
    return lowtest(g,eM,eU,K)

def negative_from_bounds(d,c,m,el,eh,K):
    a=evaluated(d,c,m)
    # For c=0 the height root is m*w, merely shifting all coefficients.
    # At c>0 it MUST be restored before testing nonmembership.
    if c:a=linmul(a,c,m)
    E=len(a)-1;b=[v*m**(E-i) for i,v in enumerate(a)]
    for k in range(K+1):
        if sum(v*(eh[k-i] if v>=0 else el[k-i]) for i,v in enumerate(b[:k+1]))<0:return k
    return None

def fastpoint(d,c,m,pre):
    pre.advance(m-3);g=rawlo(d,c,m,m);_,p,h,K0,E=raw(d,c)
    pl,ph=add_last(*pre.eval(m,1),d,c,m,1)
    K=tailK(g,p,h,ph[1]);assert K<=KMAX and K<4*m-3*d-7
    el,eh=newton_es(*add_last(*pre.eval(m,K),d,c,m,K))
    if lowtest(g,(el,eh),(el,eh),K):return 1
    assert negative_from_bounds(d,c,m,el,eh,K) is not None,('unresolved',d,c,m)
    return -1

def negative(d,c,m,pre,K):
    pre.advance(m-3);el,eh=newton_es(*add_last(*pre.eval(m,K),d,c,m,K))
    return negative_from_bounds(d,c,m,el,eh,K)

def d6():
    upper_symbolic(6,1,[1,1,2,2]);reserve_all(6,0,199)
    for m in range(10,199):assert exact_case(6,0,m) is not None,m
    pre=Prefix(6,0);bad=[]
    for m in range(199,1000):
        if fastpoint(6,0,m,pre)<0:bad.append(m)
    assert bad==list(range(200,221))+list(range(234,561))+list(range(570,665))
    print('D6 finite',len(bad),'negative row lengths',flush=True)
    pre=Prefix(6,0);M=1000;step=1;count=0
    while True:
        J=min(M-3,3000);pre.advance(J)
        if M>=200000 and interval(6,0,M,None,J,pre):
            print('D6 infinite tail begins',M,'covered intervals',count+1,flush=True);break
        U=M+step
        if not interval(6,0,M,U,J,pre):
            assert step>0,('single point failed',M);step//=2;continue
        count+=1;M=U+1;step=max(step+1,step*5//4)
        assert M<1000000 and count<2000
    assert M==326467 and count+1==567

def d7():
    reserve_all(7,1,250)
    for m in range(11,250):assert exact_case(7,1,m) is not None,m
    pre=Prefix(7,1)
    for M,U,J in [(250,500,247),(501,1002,300),(1003,2000,300),(2001,None,300)]:
        pre.advance(J);assert interval(7,1,M,U,J,pre),(M,U,J)
    pre=Prefix(7,0,50)
    for m in (100,1000,10000):assert negative(7,0,m,pre,50) is not None,m
    print('D7 all m upper m+1; sharp examples 100,1000,10000',flush=True)

THRESH={8:(47,226),9:(42,139),10:(42,109),11:(42,95),12:(43,87)}
def larger(d):
    upper_symbolic(d,2,[]);m0,m1=THRESH[d];p0=Prefix(d,0,20);p1=Prefix(d,1,5)
    for m in range(d+4,m0):assert exact_case(d,0,m) is not None,('positive0',d,m)
    for m in range(m0,m1):
        assert negative(d,0,m,p0,20) is not None,('negative0',d,m)
        z=exact_case(d,1,m)
        if z is None:z=exact_case(d,1,m,True)
        assert z is not None,('positive1',d,m)
    for m in range(m1,8*d*d):assert negative(d,1,m,p1,5) is not None,('negative1',d,m)
    print('D',d,'exact thresholds',m0,m1,'analytic obstruction from',8*d*d,flush=True)

if __name__=='__main__':
    import sys
    for d in map(int,sys.argv[1:] or range(6,13)):
        if d==6:d6()
        elif d==7:d7()
        else:larger(d)
    print('PASS requested complete finite classifications',flush=True)
