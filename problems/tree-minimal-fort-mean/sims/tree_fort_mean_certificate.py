#!/usr/bin/env python3
"""Exact rational certificate for the exponential growth rate of mean minimal forts.
No external dependencies. Rooted types are retained with multiplicity even when states agree.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q

N=16
P=Q(13248,10000)
SCALE=10**22
K=24

def floorq(x): return x.numerator//x.denominator
def ceilq(x): return -floorq(-x)

def add_bounds(total,xlo,xhi):
    total[0]+=floorq(SCALE*xlo)
    total[1]+=ceilq(SCALE*xhi)

def bound_pair(total):return Q(total[0],SCALE),Q(total[1],SCALE)

def exp_bounds(x):
    assert 0<=x<=2
    term=Q(1);s=term
    for k in range(1,33):
        term*=x/k;s+=term
    rem=term*x/33/(1-x/34)
    return s,s+rem

def logtail(v):
    assert 0<=v<1
    term=v*v;s=Q(0)
    for k in range(2,K+1):
        s+=term/k;term*=v
    return s,s+term/((K+1)*(1-v))

def enumerate_rooted():
    trees=[(1,1,1,0,0)]
    by_n={1:trees.copy()}
    for n in range(2,N+1):
        arr=[]
        def rec(rem,i,B,S,C,P,D):
            if rem==0:
                arr.append((n,B+S,B,C,D+P));return
            for j in range(i,len(trees)):
                sz,a,b,c,d=trees[j]
                if sz>rem:break
                rec(rem-sz,j,B*c,S*c+B*b,C+a,P+C*a,D+d)
        rec(n-1,0,1,0,0,0,0)
        trees.extend(arr);by_n[n]=arr
    stats={}
    for n,arr in by_n.items():
        counts=Counter(c for _,a,b,c,d in arr)
        b_by_c=defaultdict(int)
        for _,a,b,c,d in arr:b_by_c[c]+=b
        stats[n]=(len(arr),sum(a for _,a,b,c,d in arr),counts,b_by_c)
    return stats

def t_tail(z,stats,alpha=3):
    total=[0,0]
    for n,(t,_,_,_) in stats.items():
        lo,hi=logtail(z**n);add_bounds(total,t*lo,t*hi)
    lo,hi=bound_pair(total)
    q=alpha*z*z
    assert q<1
    hi+=q**(N+1)/(2*(1-q)*(1-z**(N+1)))
    return lo,hi

def tail_bounds(z,stats):
    Es=[0,0];Fs=[0,0];As=[0,0]
    for n,(_,a_total,c_count,b_by_c) in stats.items():
        zn=z**n
        for c,m in c_count.items():
            if c==0:continue
            v=c*zn
            l,h=logtail(v);add_bounds(Es,m*l,m*h)
            term=b_by_c[c]*zn*v/(1-v);add_bounds(Fs,term,term)
        term=a_total*zn**2/(1-zn);add_bounds(As,term,term)
    E0,E1=bound_pair(Es);F0,F1=bound_pair(Fs);A0,A1=bound_pair(As)
    q=3*P**2*z*z;qa=3*P*z*z
    assert q<1 and qa<1
    rem=q**(N+1)/((1-q)*(1-(P*z)**(N+1)))
    E1+=rem/2;F1+=rem
    A1+=qa**(N+1)/((1-qa)*(1-z**(N+1)))
    return (E0,E1),(F0,F1),(A0,A1)

def bisect_root(z,t):
    assert z*exp_bounds(1+t)[1]<1
    lo,hi=Q(0),Q(1)
    for _ in range(40):
        m=(lo+hi)/2
        el,eh=exp_bounds(m+t)
        if m<z*el:lo=m
        elif m>z*eh:hi=m
        else:break
    return lo,hi

def R_bounds(z,stats):
    lo,hi=t_tail(z,stats)
    return bisect_root(z,lo)[0],bisect_root(z,hi)[1]

def critical_y(R,q):
    lo,hi=Q(0),Q(2)
    assert R*hi*(q+2*hi)>1
    for _ in range(40):
        y=(lo+hi)/2
        if R*y*(q+2*y)<1:lo=y
        else:hi=y
    return lo,hi

def main():
    stats=enumerate_rooted()
    print('rooted counts', [stats[n][0] for n in range(1,N+1)],flush=True)
    z=Q(1,3);Tlo,Thi=t_tail(z,stats,alpha=4)
    assert z*exp_bounds(1+Thi)[1]<1
    rho0,rho1=Q(3383,10000),Q(3384,10000)
    assert rho0*exp_bounds(1+t_tail(rho0,stats)[1])[1]<1
    assert rho1*exp_bounds(1+t_tail(rho1,stats)[0])[0]>1
    r0,r1=Q(3089,10000),Q(3091,10000)
    for z,lower in [(r0,True),(r1,False)]:
        R0,R1=R_bounds(z,stats)
        (E0,E1),(F0,F1),(A0,A1)=tail_bounds(z,stats)
        G0,G1=E0+R0*A0,E1+R1*A1
        q0,q1=1+F0,1+F1
        y0,y1=critical_y(R1,q1)[0],critical_y(R0,q0)[1]
        if lower:
            y=(y0+y1)/2
            expo=G1+R1*(q1*y+y*y)
            assert z*exp_bounds(expo)[1]<y
        else:
            expo=G0+R0*(q0*y0+y0*y0)
            assert z*exp_bounds(expo)[0]>y1
        print('certified',float(z),'R in',float(R0),float(R1),'E in',float(E0),float(E1),'F in',float(F0),float(F1),'A_tail in',float(A0),float(A1),'yc in',float(y0),float(y1),flush=True)
    lo,hi=rho0/r1,rho1/r0
    assert Q(1094,1000)<lo<hi<Q(1096,1000)
    print('PASS rho in (0.3383,0.3384), r in (0.3089,0.3091), base in',float(lo),float(hi))

if __name__=='__main__':main()
