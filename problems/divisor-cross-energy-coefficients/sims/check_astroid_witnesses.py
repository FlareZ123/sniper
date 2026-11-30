#!/usr/bin/env python3
"""Exact astroid certificates, standard library only."""
from fractions import Fraction as Q
from math import comb

def clean(p): return {k:v for k,v in p.items() if v}
def add(*ps):
    r={}
    for p in ps:
        for k,v in p.items():r[k]=r.get(k,Q(0))+v
    return clean(r)
def scale(p,c):return clean({k:v*c for k,v in p.items()})
def mul(a,b):
    r={}
    for (i,j),x in a.items():
        for (k,l),y in b.items():
            t=(i+k,j+l);r[t]=r.get(t,Q(0))+x*y
    return clean(r)
def power(p,n):
    r={(0,0):Q(1)}
    for _ in range(n):r=mul(r,p)
    return r
def refl(p):return {(-i,j):v for (i,j),v in p.items()}
def astroid(A,B,N):
    aa,bb=mul(A,refl(A)),mul(B,refl(B))
    D=add(scale(power(add(bb,scale(aa,-4)),3),2),
          scale(mul(aa,power(bb,2)),27),
          scale(mul({(-N,0):Q(1)},mul(power(B,4),power(refl(A),2))),27))
    # T_i(u), stored as ordinary univariate power coefficients.
    T=[{0:Q(1)},{1:Q(1)}]
    for k in range(2,1+max(abs(i) for i,j in D)):
        r={i+1:2*v for i,v in T[-1].items()}
        for i,v in T[-2].items():r[i]=r.get(i,Q(0))-v
        T.append(clean(r))
    out={}
    for (i,j),v in D.items():
        for k,w in T[abs(i)].items():
            out[k,j]=out.get((k,j),Q(0))+v*w
    return clean(out)
def upper(p,x0,x1,y0=Q(0),y1=Q(1)):
    d=max(i for i,j in p);e=max(j for i,j in p)
    pp={}
    for (i,j),c in p.items():
        for a in range(i+1):
            for b in range(j+1):
                t=(a,b)
                pp[t]=pp.get(t,Q(0))+c*comb(i,a)*x0**(i-a)*(x1-x0)**a*comb(j,b)*y0**(j-b)*(y1-y0)**b
    return max(sum(v*Q(comb(r,i),comb(d,i))*Q(comb(s,j),comb(e,j))
                   for (i,j),v in pp.items() if i<=r and j<=s)
               for r in range(d+1) for s in range(e+1))
def main():
    A={(0,0):Q(1),(2,0):Q(1,3)}
    B={(1,1):Q(2,3),(2,0):Q(1,2)}
    p=astroid(A,B,8)
    assert max(i for i,j in p)==8 and max(j for i,j in p)==6
    assert all((i+j)%2==0 for i,j in p)
    want=[['-157/96','-4513/864','-17185/3456','-773/576'],
          ['-4261/108','-259513/5832','-4685/144','-325/18']]
    for i in range(2):
        got=[upper(p,Q(i,2),Q(i+1,2),Q(-1)+Q(j,2),Q(-1)+Q(j+1,2)) for j in range(4)]
        assert got==list(map(Q,want[i])) and max(got)<0
        print('squarefree:',*[str(v) for v in got])
    A={(0,0):Q(1),(2,0):Q(1,4)}
    B={(0,0):Q(21,40),(1,0):Q(21,40)}
    p=astroid(A,B,8)
    assert max(i for i,j in p)==12 and max(j for i,j in p)==0
    got=[upper(p,Q(-1)+Q(j,2),Q(-1)+Q(j+1,2)) for j in range(4)]
    want=['-25337439601/512000000','-2509911279/256000000','-495936821/8192000000','-191777729/1024000000']
    assert got==list(map(Q,want)) and max(got)<0
    print('mixed:',*[str(v) for v in got])
    print('all exact certificates PASS')
if __name__=='__main__':main()
