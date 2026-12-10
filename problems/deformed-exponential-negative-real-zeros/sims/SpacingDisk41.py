from fractions import Fraction as Q
from itertools import product

# Exact certificate. Domain x=1/a,y=1/b; a,b>=1 integers, a+b>=3.
R=Q(7,25)
C=Q(39,100)
K=100
L=4

def upper_tail(r):
    l=L+1
    B=3*l**3+(2*l+1)*3**(l+1)
    return r**(l*(l+1)//2)*B/(1-4*r**(l+1))
TAIL=upper_tail(R)

def coeffs(x,y):
    p=m=Q(1)
    out=[]
    for h in range(1,L+1):
        p*=max(Q(0),1-h*y)/(1+h*x)
        m*=max(Q(0),1-h*x)/(1+h*y)
        out.append((p,m))
    return out

def bound(x0,x1,y0,y1):
    emin=C*(x0+y0); emax=C*(x1+y1)
    assert emax<=Q(3,5)
    p0=coeffs(x0,y0); p1=coeffs(x1,y1)
    s=TAIL
    for l,((p,m),(pl,ml)) in enumerate(zip(p0,p1),1):
        if x0>=y1:
            diff=(p-ml)/emin if emin else None
        elif y0>=x1:
            diff=(m-pl)/emin if emin else None
        elif emin:
            diff=max(p-ml,m-pl)/emin
        else:
            diff=None
        paired=max(x1-y0,y1-x0)*sum(h*h for h in range(1,l+1))/C
        diff=paired if diff is None else min(diff,paired)
        s+=R**(l*(l+1)//2)*(diff+(l+1)*p*(1+emax)**l+l*m/(1-emax)**(l+1))
    return s

def main():
    max_bound=Q(0); loc=None; count=0; splits=0
    def record(b,where):
        nonlocal max_bound,loc,count
        count+=1
        if b>max_bound: max_bound,loc=b,where
        assert b<1,(where,float(b))
    for a,b in product(range(1,K+1),repeat=2):
        if a==b==1: continue
        x,y=Q(1,a),Q(1,b)
        record(bound(x,x,y,y),(a,b))
    record(bound(Q(0),Q(1,K),Q(0),Q(1,K)),('both-tail',))
    for a in range(1,K+1):
        x=Q(1,a)
        for transpose in (False,True):
            pending=[(Q(0),Q(1,K),0)]
            while pending:
                lo,hi,d=pending.pop()
                if transpose: b=bound(lo,hi,x,x)
                else: b=bound(x,x,lo,hi)
                if b<1:
                    record(b,(a,transpose,lo,hi))
                else:
                    assert d<20,(a,transpose,lo,hi,float(b))
                    mid=(lo+hi)/2
                    pending.extend(((lo,mid,d+1),(mid,hi,d+1)))
                    splits+=1
    print('radius',R,'disk constant',C,'cutoff',K,'terms',L)
    print('tail upper bound',float(TAIL))
    print('certified leaves',count,'subdivisions',splits)
    print('max bound (approx)',float(max_bound),'location',loc)
    print('all strict rational inequalities verified')
if __name__=='__main__':main()
