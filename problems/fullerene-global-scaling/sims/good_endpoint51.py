"""Exact endpoint graph counts without enumerating cap residues for gcd(g,30)=1.
All polynomial/real-form coefficients are derived by cap_polynomial51.py,
cap_level_good51.py and cap_anti_good51.py. Inputs beta=(c,d), level n.
"""
from math import gcd,prod
from functools import lru_cache
from sympy import factorint, divisors, mobius
G=155520
# (dimension, determinant square class, coefficient), divided by G.
ANTI=(
 ((0,1,74520),(1,1,-25920),(1,2,-38880),(1,3,-25920),(1,6,-38880),
  (2,1,38880),(2,2,38880),(3,1,-12960),(3,3,-12960),(4,1,3240)),
 ((0,1,126360),(1,1,-155520),(1,2,-116640),(1,6,-38880),
  (2,1,194400),(2,2,116640),(3,1,-116640),(3,3,-38880),(4,1,29160)))

def chi(d):return 0 if d%3==0 else (1 if d%3==1 else -1)
def ramanujan(d,n):return sum(int(e)*int(mobius(d//e)) for e in divisors(gcd(d,n)))
def R(x,v):return x**4-40*x**3+510*x*x-(2200+320*v)*x+1729+2240*v

def leg(a,p):
    z=pow(a%p,(p-1)//2,p)
    return -1 if z==p-1 else z

def modp_count(r,D,p,a):
    if r==0:return int(a%p==0)
    if r%2==0:
        eps=leg((-1)**(r//2)*D,p)
        return p**(r-1)+eps*(p-1 if a%p==0 else -1)*p**((r-2)//2)
    return p**(r-1)+leg((-1)**((r-1)//2)*D*a,p)*p**((r-1)//2)

@lru_cache(None)
def pp_count(r,D,p,k,a):
    if k==0:return 1
    if r==0:return int(a%(p**k)==0)
    a%=p**k;b=modp_count(r,D,p,a)
    if k==1:return b
    # Nonzero vectors have nonzero derivative. Zero vectors x=p y.
    count=(b-int(a%p==0))*p**((k-1)*(r-1))
    if a%p**2==0:count+=p**r*pp_count(r,D,p,k-2,a//p**2)
    return count

def count(r,D,g,a):
    return prod(pp_count(r,D,int(p),int(k),a%(int(p)**int(k))) for p,k in factorint(g).items())

def diag_and_ordered(beta,n):
    c,d=beta;g=gcd(c,d);assert g>0 and gcd(g,30)==1
    N=c*c+c*d+d*d;v=int(N%3==0);ordered=diag=0
    for e in divisors(g):
        e=int(e);F=R(N//e*chi(e),v);C=ramanujan(e,n);ordered+=C*F*F;diag+=C*F
    assert ordered%(G*G*g)==0 and diag%(G*g)==0
    return ordered//(G*G*g),diag//(G*g)

def cap_q_hist(beta):
    c,d=beta;g=gcd(c,d);N=c*c+c*d+d*d;v=int(N%3==0);assert gcd(g,30)==1
    out=[]
    for a in range(g):
        z=sum(ramanujan(int(e),a)*R(N//int(e)*chi(int(e)),v) for e in divisors(g));assert z%(G*g)==0
        out.append(z//(G*g))
    return out

def fixed_cap_hist(g,v):
    out=[]
    for a in range(g):
        z=sum(k*count(r,D,g,a) for r,D,k in ANTI[v]);assert z%G==0 and z>=0
        out.append(z//G)
    return out

def good_graph(beta,n):
    c,d=beta;g=gcd(c,d);N=c*c+c*d+d*d;assert gcd(g,30)==1
    ordered,diag=diag_and_ordered(beta,n);assert (ordered+diag)%2==0
    O=g*(ordered+diag)//2
    self_reflected=c==0 or d==0 or c==d or c==-d or c==-2*d or d==-2*c
    if not self_reflected:return O,None,O
    v=int(N%3==0);T=ANTI[v]
    fixed_ordered=sum(k*l*count(r+s,D*E,g,-n) for r,D,k in T for s,E,l in T)
    assert fixed_ordered%G**2==0;fixed_ordered//=G**2
    assert (fixed_ordered+diag)%2==0
    A=(fixed_ordered+diag)//2;assert (O+A)%2==0
    return O,A,(O+A)//2

if __name__=='__main__':
    import sys,json
    if len(sys.argv)>1:
        c,d,n=map(int,sys.argv[1:]);print(good_graph((c,d),n))
    else:
        for f in ['widths51.log','widths51_9_10.log']:
            data=json.loads([line[5:] for line in open(f) if line.startswith('JSON ')][0]);k=0
            for row in data:
                if gcd(row['g'],30)!=1:continue
                for n in range(row['period']):
                    O,A,U=good_graph(tuple(row['beta']),n);assert O==row['oriented'][n] and U==row['unoriented'][n] and (A is None or A==row['achiral'][n]),row
                k+=1
            print(f,'good-content cases',k,'all counts agree')
        for beta in [(7,0),(7,7),(14,7),(11,0),(11,11),(22,11),(49,0),(77,77)]:
            g=gcd(*beta);print(beta,'cap hist sum',sum(cap_q_hist(beta)),'graph counts sample',[good_graph(beta,n) for n in range(min(g,4))])
