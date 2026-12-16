#!/usr/bin/env python3
"""Independent exact record-law and left-cusp checks. Standard library only."""
from bisect import bisect_right
from fractions import Fraction as Q
from dataclasses import dataclass
from math import log
from random import Random

F=[0,1]
for _ in range(60): F.append(F[-1]+F[-2])
R=[f-1 for f in F]
TARGETS=set(F[3:])


def fold(n, weights=None):
    """Two weighted folds, indexed by actual target sums, not source code."""
    w={} if weights is None else dict(weights)
    one=next(iter(w.values()))**0 if w else Q(1)
    scalar=one
    while n>=4:
        s=bisect_right(F,2*n)-1
        f,g,h,i,e=F[s],F[s-1],F[s-2],F[s-3],F[s-4]
        wf,wg,wh=w.get(f,one),w.get(g,one),w.get(h,one)
        w[i]=w.get(i,one)+wg**2/wf
        if n>=g:
            t=f-n-1
            scalar*=wf**(n-t)
        else:
            t=n-h
            w[e]=w.get(e,one)+wh**2/wg
            scalar*=wg**(g-2*t-1)*wf**(2*t-i+1)
        assert 0<=t<n
        n=t
    if n==1: return scalar*w.get(2,one)
    if n==2: return scalar*w.get(3,one)**2
    if n==3: return scalar*w.get(2,one)*w.get(5,one)**2
    return scalar


def eliminate(n, weights=None):
    """Independent generic sparse degree-one/two permanent elimination.
    A degree-two row (a,b) is contracted by replacing its two columns by
    a*second_column+b*first_column, with that row removed. No Fibonacci folds.
    All positive operations, works for both rationals and tropical leads.
    """
    weights={} if weights is None else weights
    one=next(iter(weights.values()))**0 if weights else Q(1)
    rows={i:{f-i:weights.get(f,one) for f in TARGETS if 1<=f-i<=n} for i in range(1,n+1)}
    cols={j:{} for j in range(1,n+1)}
    for i,rs in rows.items():
        for j,a in rs.items(): cols[j][i]=a
    scalar=one
    while rows:
        i=min(rows,key=lambda i:len(rows[i]));d=len(rows[i])
        if d>2:
            j=min(cols,key=lambda j:len(cols[j]));d=len(cols[j])
            if d>2: raise AssertionError(('non-reducible core',n,len(rows),d))
            rows,cols=cols,rows;i=j
        assert d in (1,2),('empty row',n)
        if d==1:
            j,a=next(iter(rows.pop(i).items()));scalar*=a
            for k in cols.pop(j):
                if k!=i: del rows[k][j]
        else:
            (j,a),(k,b)=rows.pop(i).items()
            cj=cols.pop(j);ck=cols.pop(k)
            cj.pop(i);ck.pop(i)
            new={}
            for z,c in cj.items():
                del rows[z][j];new[z]=b*c
            for z,c in ck.items():
                del rows[z][k]
                new[z]=new[z]+a*c if z in new else a*c
            cols[j]=new
            for z,c in new.items(): rows[z][j]=c
    return scalar


def interval(x,terms=100):
    x=Q(x);z=(x-1)/(x+1);p=z;lo=Q(0)
    for k in range(terms):
        lo+=2*p/(2*k+1);p*=z*z
    return lo,lo+2*p/((2*terms+1)*(1-z*z))


def states(n):
    a=b=c=Q(1);out=[(a,b,c)]
    for _ in range(n):
        a,b,c=c,1+b*b/a,1+c*c/b;out.append((a,b,c))
    return out


def constants():
    for x,lower,upper in [(2,'.693','.694'),(Q(5,4),'.223','.224'),(Q(27,25),'.076','.077'),(Q(247,243),'.016','.0165'),(3,'1.098','1.099'),(Q(3,2),'.405','.406'),(10,'2.302','2.303')]:
        a,b=interval(x);assert Q(lower)<a<=b<Q(upper)
    ss=states(6)
    assert ss[4]==(Q(14,5),Q(247,4),Q(1067,675))
    assert ss[4][0]/ss[4][1]**2<Q('.001')
    assert ss[5][0]<2 and ss[5][1]>1000 and ss[5][2]<2
    assert Q(8,3*10**6)<Q('.00001')
    g=Q('.382');e=list(map(Q,['.694','.224','.077','.0165','.001']))
    assert (3-2*g)**2<5
    assert sum(e)+Q('.00001')<Q('1.02')
    assert sum(x*g**(i+1) for i,x in enumerate(e))+g**6*Q('.00001')<Q('.303')
    assert Q('.223')*Q(8,5)-Q('.319')==Q('.0378')
    assert Q('.0378')*(F[9]-1)>Q('1.02')
    assert Q('1.306')-Q('3.300')*g==Q('.0454')
    assert Q('.0454')*(F[10]-1)>Q('1.02')
    assert Q('.223')+Q('.390')-Q('.709')*Q(5,8)==Q('.169875')
    assert Q('.169875')*(F[10]-1)+Q('.390')>Q('1.02')
    for terms,d,margin in [(['.693','.223'],10,'.127'),(['.693','.223','.076'],4,'.279'),(['.693','.223','.076','.016'],2,'.716')]:
        m=2*sum(map(Q,terms))-Q('1.099' if len(terms)<4 else '.694')-2*Q('.303')
        assert m==Q(margin) and d*m>Q('1.02')
    assert Q('2.016')-Q(4,61)-Q('.303')>Q('1.02')
    assert interval(Q(5,3))[0]>Q('.5') and interval(Q(135,28))[0]>1
    assert (R[9]*Q('.693')+R[7]*Q('.223')+R[5]*Q('.076')+R[3]*Q('.016'))/R[11]>Q('.29')
    assert Q('.29')*7>2 and F[8]>=12 and F[6]>=2


@dataclass(frozen=True)
class Lead:
    degree:int
    coefficient:Q=Q(1)
    def __add__(self,other):
        if self.degree!=other.degree: return self if self.degree>other.degree else other
        return Lead(self.degree,self.coefficient+other.coefficient)
    def __mul__(self,other):return Lead(self.degree+other.degree,self.coefficient*other.coefficient)
    def __truediv__(self,other):return Lead(self.degree-other.degree,self.coefficient/other.coefficient)
    def __pow__(self,p):return Lead(p*self.degree,self.coefficient**p)


def left_data(j,q):
    l=j-3;m=1
    while l>=5 and 2*q<=F[l-1]:l-=2;m+=1
    assert (l<5 or F[l-1]<2*q) and 2*q<=F[l+1]
    v=F[l+1]-q
    lead=fold(v,{F[l]:Lead(2),F[l+2]:Lead(1)})
    nu=lead.degree;cnt=lead.coefficient
    assert 0<=nu<=2*R[l]+1 and cnt.denominator==1
    coeff=2*q+F[l-1]+1+2*R[l]-nu
    return l,m,v,nu,int(cnt),coeff


def main():
    constants()
    counts=[]
    for n in range(R[13]+1):
        a=eliminate(n);assert a.denominator==1 and a==fold(n),(n,a)
        counts.append(int(a))
    best=1;records=[]
    for n in range(2,len(counts)):
        if counts[n]**best>counts[best]**n:
            records.append(n);best=n
    assert records==R[5:14]
    for j in range(6,14):
        s=R[j-1]
        for n in range(s+1,R[j]):assert counts[n]**s<counts[s]**n
    print('PASS independent degree-two elimination at all n<=232; strict records',records)
    rng=Random(1705)
    for n in range(1,81):
        for rep in range(3):
            w={f:Q(rng.randrange(1,9),rng.randrange(1,9)) for f in F[3:] if f<=2*n}
            assert fold(n,w)==eliminate(n,w),(n,rep)
    print('PASS 240 independent weighted sparse elimination comparisons')
    checks=0
    for j in range(12,16):
        star=R[j]-1; astar=int(eliminate(star))
        for n in range(R[j-1]+1,star):
            an=int(eliminate(n));assert astar**n>an**star,(j,n);checks+=1
    assert int(eliminate(R[11]-2))**(R[11]-1)>int(eliminate(R[11]-1))**(R[11]-2)
    print('PASS',checks,'independent exact second-best comparisons; j=11 fails')
    for j in [17,18]:
        for q in range(1,21):
            l,m,v,nu,cnt,coeff=left_data(j,q)
            assert fold(v,{F[l]:Lead(2),F[l+2]:Lead(1)})==eliminate(v,{F[l]:Lead(2),F[l+2]:Lead(1)})
            ss=states(m);X=ss[m-1][1];A,B,C=ss[m]
            T=fold(R[l],{F[l+1]:A,F[l]:B,F[l-1]:C})
            W=fold(v,{F[l+2]:X,F[l+1]:A,F[l]:B})
            ratio=X**(F[l-1]+1)*T/W
            for k in range(1,m):ratio*=(ss[k-1][1]/ss[k][0])**(2*q)
            assert ratio==fold(R[j-1])/fold(R[j-1]+q),(j,q)
    print('PASS 40 exact left-side product identities and independent tropical counts')
    print('Fixed-offset limiting integer coefficients (j odd / j even):')
    for q in range(1,11):print(q,left_data(29,q)[-3:],left_data(30,q)[-3:])

if __name__=='__main__':main()
