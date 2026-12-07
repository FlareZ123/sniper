"""Exact edge and small-rank certificates; standard-library only."""
from fractions import Fraction as F
from math import comb

def poly(q,E,D):
    p0=[1];p1=[1,E-1,1]
    if D==0:return p0
    for j in range(2,D+1):
        p=[0]*(2*j+1)
        for i,v in enumerate(p1):
            p[i]+=v;p[i+1]+=(E-1)*q**(j-1)*v;p[i+2]+=v
        for i,v in enumerate(p0):p[i+2]+=(q**(j-1)-1)*(1+E*q**(j-2))*v
        p0,p1=p1,p
    return p1

def edge(q,E,D,r):
    p=poly(q,E,D)+[0]*(r+1)
    h=[1]
    for i in range(1,r+1):
        h.append(sum((-1)**(j-1)*p[j]*h[i-j] for j in range(1,i+1)))
    return h[r]

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def interpolate(q,E,r,V):
    # h_r is a polynomial of degree <=r in v=[D-1]_q, proved in manuscript.
    # Interpolate in w=v-V. Points D=1,...,r+1 are distinct.
    x=[F((q**d-1)//(q-1)-V) for d in range(r+1)]
    y=[F(edge(q,E,d+1,r)) for d in range(r+1)]
    out=[F(0)]*(r+1)
    for j in range(r+1):
        p=[y[j]]
        for k in range(r+1):
            if k!=j:p=mul(p,[-x[k]/(x[j]-x[k]),1/(x[j]-x[k])])
        for k,c in enumerate(p):out[k]+=c
    return out

def all_strict_solid(q,E,D,R):
    p=poly(q,E,D);a=[1]*len(p);b=p
    mins=[]
    for r in range(2,R+1):
        c=[1]*len(p)
        for i in range(1,len(p)-1):
            z=b[i]**2-b[i-1]*b[i+1]
            assert a[i]>0 and z%a[i]==0
            c[i]=z//a[i]
        assert min(c)>0,(q,E,D,r,c)
        mins.append(min(c[1:-1]));a,b=b,c
    return mins

def main():
    for q,E,r,V in [(2,2,4,1),(3,2,4,1),(4,2,4,1),(5,2,4,1),(6,2,5,1),(2,3,5,1),(3,3,6,1),(2,4,6,15)]:
        p=interpolate(q,E,r,V)
        assert p[0]<0 and all(c<=0 for c in p),(q,E,r,V,p)
        print('negative shift',q,E,r,V,'constant',p[0], 'all coefficients nonpositive')
    for q,E,D,r in [(2,2,1,3),(7,2,2,4),(7,2,3,5),(8,2,2,5),(9,2,2,5),(2,4,2,8),(2,4,3,7),(2,4,4,7)]:
        h=edge(q,E,D,r);assert h<0;print('negative finite',q,E,D,r,h)
    for q,E,D,R in [(2,4,2,7),(2,4,3,6),(2,4,4,6)]:
        print('positive finite',q,E,D,R,all_strict_solid(q,E,D,R))
    print('PASS 8 unbounded sign identities, 8 finite negative, 3 finite positive cases')

if __name__=='__main__':main()
