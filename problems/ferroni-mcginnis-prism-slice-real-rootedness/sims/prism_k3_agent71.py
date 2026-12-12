"""Exact finite complement to the analytic k=3 real-rootedness proof."""
from fractions import Fraction as Q
from math import comb
from sympy import Poly, symbols, oo
x=symbols('x')

def power_coefficients(k,n):
    p=[1]
    for _ in range(n):
        q=[0]*(len(p)+k-1)
        for i,v in enumerate(p):
            for j in range(k): q[i+j]+=v
        p=q
    return p

def k3_coeffs(n,a,b):
    p=power_coefficients(3,n)[::3]
    q=[0]+[comb(n,2*j-1) for j in range(1,(n+1)//2+1)]
    d=max(3,len(p),len(q))
    h=p+[0]*(d-len(p))
    for j,v in enumerate(q):h[j]-=a*v
    h[1]-=b
    h[2]+=comb(a,2)
    while len(h)>1 and h[-1]==0:h.pop()
    return h

def independent_counts(n,a,b):
    es=[]
    for m in range(n+1):
        z=3*m
        count=[1]+[0]*z
        for c in [1]*a+[2]*b+[3]*(n-a-b):
            new=[]
            v=0
            for i in range(z+1):
                v+=count[i]
                if i-c*m-1>=0:v-=count[i-c*m-1]
                new.append(v)
            count=new
        es.append(count[z])
    h=[sum((-1)**j*comb(n,j)*es[i-j] for j in range(min(n,i)+1)) for i in range(n+1)]
    while len(h)>1 and h[-1]==0:h.pop()
    return h

def max_power_squared(n,p2,j,den=1):
    return Q(n**(2*j),den**2)*Q(p2**p2*(n-p2)**(n-p2), n**n)

def main():
    assert max_power_squared(26,3,1)<Q(1,4)**2
    assert max_power_squared(26,6,1)<Q(3,125)**2
    assert max_power_squared(26,12,2,2)<Q(11,250)**2
    assert Q(1,4)+Q(3,125)+Q(11,250)<Q(1,3)
    checked=0; repeated=[]; degrees={}
    for n in range(2,26):
        for a in range(n+1):
            for b in range(n-a+1):
                if 3*n-2*a-b<=3:continue
                h=k3_coeffs(n,a,b)
                assert h==independent_counts(n,a,b),(n,a,b,'formula mismatch')
                p=Poly.from_list(h[::-1],x)
                assert p.TC()==1 and all(v>=0 for v in h)
                factors=p.sqf_list()[1]
                for f,mul in factors:
                    assert f.count_roots(-oo,0)==f.degree(),(n,a,b,h)
                    if mul>1:repeated.append((n,a,b,mul,f.as_expr()))
                checked+=1
                degrees[p.degree()]=degrees.get(p.degree(),0)+1
        print('n',n,'cumulative',checked,flush=True)
    assert checked==3269 and not repeated
    print('PASS',checked,'degrees',degrees,'repeated',repeated,flush=True)
if __name__=='__main__':main()
