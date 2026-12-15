#!/usr/bin/env python3
"""Integer log gates and small literal repeated-slot comparison."""
from fractions import Fraction as F
from math import isqrt, ceil, factorial
from itertools import product, permutations
from collections import Counter
S=10**14
D=10**8
TERMS=16
def cd(a,b):
    return (a+b-1)//b
assert 9*S < 4*(2*TERMS+1)*3**(2*TERMS+1)
def series(num,den):
    assert 0<=num*3<=den
    tl=num*S//den; tu=cd(num*S,den)
    pl,pu=tl,tu; lo=hi=0
    for j in range(TERMS):
        odd=2*j+1
        lo+=2*(pl//odd);hi+=2*cd(pu,odd)
        pl=pl*tl*tl//(S*S);pu=cd(pu*tu*tu,S*S)
    return lo,hi+1
LOG2=series(1,3)
def log_bounds(a,b):
    assert a>0 and b>0
    if a<b:
        l,u=log_bounds(b,a)
        return -u,-l
    e=a.bit_length()-b.bit_length()
    if a<b<<e:e-=1
    assert e>=0 and b<<e<=a<(b<<(e+1))
    y=b<<e
    l,u=series(a-y,a+y)
    return l+e*LOG2[0],u+e*LOG2[1]
def lower_mass(L,G,M,d,qlo,qhi):
    ell=int(L*G);U=ell//2;u0=U-d;k=G-1
    assert 1<G<=u0 and 0<qlo<qhi<D and 0<=d<U and M>0
    mean_u=mean_l=0
    for i in range(1,u0):
        a=ell+1-2*i
        assert a>0
        mean_u+=cd(S*a*qlo,i*D+a*qlo)
        mean_l+=S*a*qhi//(i*D+a*qhi)
    assert mean_u<k*S<mean_l
    root=isqrt(k);root+=root*root<k
    z=log_bounds((d+1)*(d+1+ell-2*U),U)[0]
    z-=log_bounds(3*(1+2*root),1)[1]
    z+=k*log_bounds(D,qhi)[0]
    z-=cd(S*U*(U-1),M)
    for i in range(1,u0):
        a=ell+1-2*i
        z+=log_bounds(i*D+a*qlo,i*D)[0]
    return F(z,S*G),ell,U,u0
LAM=F(8,5);BETA=F(739,5000);S0=F(31781,10000);H=(1+LAM)/2
assert F(log_bounds(24,1)[1],S)<S0
assert F(log_bounds(5000,4313)[0],S)>BETA
assert F(LOG2[1],S)<F(347,500)
specs=[
 ('12.4',2,512,3000000,265,4437280,4437305,'4.551',6000000,3000000000),
 ('19.1',3,1024,10000000,666,2213330,2213350,'5.169',10000000,4000000000),
 ('12.29',2,16384,10000000000,1495,4497080,4497110,'4.563',10000000000,40000000000000),
 ('18.96',3,16384,10000000000,2657,2236870,2236895,'5.178',10000000000,30000000000000),
]
def gate(spec):
    ls,J,G,M,d,ql,qh,as_,Nw,Np=spec;L=F(ls);a=F(as_)
    low,ell,U,u0=lower_mass(L,G,M,d,ql,qh)
    assert low>a
    assert M>=2*L and J*LAM+S0-a>0
    delta=BETA-(J*LAM+S0-a)/L;assert delta>0
    drop=max(0,ceil(F(M)/L-2))
    for N,burn in [(Nw,0),(Np,drop)]:
        C=a*(G+burn+1)+3*LAM-S0
        assert C>=H and N>=M
        assert delta*N>C+H*(N-1).bit_length()*F(347,500)
    print(ls,'J',J,'G',G,'ell',ell,'U',U,'u0',u0,'log mass per credit >',float(low),'alpha',a,'delta',float(delta),'warm',Nw,'plain',Np,flush=True)
def existence(L,J,ql,qh):
    L=F(L);ql=F(ql,D);qh=F(qh,D)
    def mean(q):
        c=2*q
        l,u=log_bounds(c.denominator,c.numerator)
        return c*(F(l,S)-1+c)/(1-c)**2,c*(F(u,S)-1+c)/(1-c)**2
    assert mean(ql)[1]<2/L<mean(qh)[0]
    c=2*ql
    lo=L/2*c/(1-c)*F(log_bounds(c.denominator,c.numerator)[0],S)
    lo+=F(log_bounds(qh.denominator,qh.numerator)[0],S)
    delta=BETA-(J*LAM+S0-lo)/L
    assert delta>0
    print('existence',L,J,'certified margin',float(delta),flush=True)
def primitive(u):
    def rec(a,b,s):
        if a==b==u:
            yield s;return
        if a<u:yield from rec(a+1,b,s+(1,))
        if b<a and (b+1<a or a==u==b+1):
            yield from rec(a,b+1,s+(-1,))
    yield from rec(0,0,())
def literal(word,labels,m,last):
    # 0: marked zero with label; 1: right high; 2: low high with
    # (coarse label, arrival); 3: cleared low high.
    w=[(0,j,-1) for j in range(m)]+[(1,-1,-1)]*m
    j=downs=0;luck=[];old=[]
    for step,sgn in enumerate(word):
        if sgn==1:
            lab=labels[j];g=w.index((0,lab,-1));new=(2,lab,j)
            j+=1
        else:
            z=w.index((0,m-1,-1))
            assert all(x[0]==1 for x in w[z+1:])
            assert len(w)-z==m+2*downs+1
            g=len(w) if last else z+1
            new=(1,-1,-1);downs+=1
        h=next(i for i,x in enumerate(w) if x[0] in (1,2))
        lucky=g<=h
        if sgn==1:luck.append(lucky)
        else:assert not lucky
        w[g:g]=[new,new]
        h=next(i for i,x in enumerate(w) if x[0] in (1,2))
        assert w[h][0]==2
        w[h]=(3,-1,-1)
        low=[(x[1],x[2]) for x in w if x[0]==2]
        assert low==sorted(low)
        old.append(Counter(a for a,b in low))
        first=next(i for i,x in enumerate(w) if x[0] in (1,2))
        mountain=all(x[0] in (1,2) for x in w[first:])
        assert mountain==(step==len(word)-1)
    return luck,old
def virtual(word,labels,order):
    ranks={x:i for i,x in enumerate(order)}
    q=[];j=0;luck=[];old=[]
    for sgn in word:
        if sgn==1:
            q.extend([j,j]);luck.append(min(q,key=ranks.get)==j);j+=1
        q.remove(min(q,key=ranks.get))
        old.append(Counter(labels[i] for i in q))
    return luck,old
def literal_check():
    tests=0
    for u in range(1,6):
        for m in range(1,4):
            rankmass=Counter()
            for word in primitive(u):
                for labels in product(range(m),repeat=u):
                    l,states=literal(word,labels,m,False)
                    assert literal(word,labels,m,True)==(l,states)
                    denom=1
                    for count in Counter(labels).values():denom*=factorial(count)
                    for order in permutations(range(u)):
                        if any(labels[a]>labels[b] for a,b in zip(order,order[1:])):continue
                        v,s=virtual(word,labels,order)
                        assert s==states and all(not a or b for a,b in zip(l,v))
                        rankmass[order]+=F(1,denom);tests+=1
            expected=F(m**u,len(list(permutations(range(u)))))*len(list(primitive(u)))
            assert len(rankmass)==factorial(u) and all(v==expected for v in rankmass.values())
    print('literal compatible label/tie cases',tests,'PASS',flush=True)
if __name__=='__main__':
    literal_check()
    for spec in specs:gate(spec)
    existence('12.2795',2,4503397,4503401)
    existence('18.9435',3,2239774,2239779)
