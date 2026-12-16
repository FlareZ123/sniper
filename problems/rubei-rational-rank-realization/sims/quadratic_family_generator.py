#!/usr/bin/env python3
"""Generate an exact positive-width 6x6 obstruction for every integer n>=2.

No floating-point calculations or symbolic algebra package are used. The
adaptive loop terminates by the strictly positive derivative signs proved
in quadratic-field-obstructions-agent146.md. Outputs use rational endpoints.
"""
from fractions import Fraction as Q
from math import isqrt, ceil
from functools import reduce
import json
import sys


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def sub(a,b):
    return a[0]-b[1], a[1]-b[0]


def mul(a,b):
    corners = [x*y for x in a for y in b]
    return min(corners), max(corners)


def div(a,b):
    assert b[0]*b[1]>0
    return mul(a,(1/b[1],1/b[0]))


def scale(s,a):
    return mul((Q(s),Q(s)),a)


def product(xs):
    return reduce(mul,xs,(Q(1),Q(1)))


def omit(xs,j):
    return xs[:j]+xs[j+1:]


def polynomial_product(coeffs):
    out=[Q(1)]
    for c in coeffs:
        new=[Q(0)]*(len(out)+1)
        for i,x in enumerate(out):
            new[i]-=x
            new[i+1]+=c*x
        out=new
    return out


def det3(M,rows,cols):
    a,b,c=[[M[i][j] for j in cols] for i in rows]
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])


def build(n):
    assert isinstance(n,int) and n>=2
    a=Q(1,n); b=Q(-n); c=Q(-2*n,n*n+2*n-1)
    D=Q(n*n+n-1,n)
    A=[a,a,b,b,c]; B=[-x for x in A]
    signs={'d':[-1]*5,'e':[1,1,-1,-1,1],
           'v':[1,1,1,1,-1],'u':[-1,1,-1,1,1]}
    assert a*b==-1 and c*(a+b-2)==2
    cp=polynomial_product(A); cr=polynomial_product(B)
    coefficients=[y-x for x,y in zip(cp,cr)]
    assert coefficients==[0,-2*c*D*D,0,4*c*D,0,-2*c]
    assert D.numerator==n*n+n-1 and D.denominator==n
    assert n*n<D.numerator<(n+1)*(n+1)
    digits=0
    while True:
        digits+=1
        denom=10**digits
        m=isqrt(D.numerator*denom*denom//D.denominator)
        T=(Q(m,denom),Q(m+1,denom))
        eps=Q(1,denom)
        assert T[0]*T[0]<D<T[1]*T[1]
        def widen(x,s):
            return min(x,x+s*eps),max(x,x+s*eps)
        d=[widen(x,s) for x,s in zip(A,signs['d'])]
        e=[widen(x,s) for x,s in zip(B,signs['e'])]
        u=[widen(Q(1),s) for s in signs['u']]
        v=[widen(Q(1),s) for s in signs['v']]
        P=[sub(mul(T,d[i]),mul(v[i],u[i])) for i in range(5)]
        R=[sub(mul(T,e[i]),mul(v[i],u[(i+1)%5])) for i in range(5)]
        if not (T[0]>0 and all(p[1]<0 for p in P)
                and all(R[i][1]<0 for i in (0,1,4)) and all(R[i][0]>0 for i in (2,3))):
            continue
        derivatives=[]
        for i in range(5):
            derivatives.append(('d'+str(i+1),scale(-signs['d'][i],mul(T,product(omit(P,i))))))
        for i in range(5):
            derivatives.append(('e'+str(i+1),scale(signs['e'][i],mul(T,product(omit(R,i))))))
        for i in range(5):
            raw=sub(mul(u[i],product(omit(P,i))),mul(u[(i+1)%5],product(omit(R,i))))
            derivatives.append(('v'+str(i+1),scale(signs['v'][i],raw)))
        for i in range(5):
            previous=(i-1)%5
            raw=sub(mul(v[i],product(omit(P,i))),mul(v[previous],product(omit(R,previous))))
            derivatives.append(('u'+str(i+1),scale(signs['u'][i],raw)))
        if min(bound[0] for _,bound in derivatives)<=0:
            continue
        # All interval denominators stay nonzero once these factor signs pass.
        reciprocal=div((Q(1),Q(1)),T)
        S=[sub((x,x),reciprocal) for x in A]
        C=[sub((x,x),reciprocal) for x in B]
        beta=[(Q(1),Q(1))]
        for i in range(4):
            beta.append(div(mul(beta[-1],C[i]),S[i]))
        alpha=[div(S[i],beta[i]) for i in range(5)]
        interior=[[add(reciprocal,mul(alpha[i],beta[j])) for j in range(5)] for i in range(5)]
        broad=1+ceil(max(abs(z) for row in interior for entry in row for z in entry))
        box=[[(Q(-broad),Q(broad)) for _ in range(6)] for _ in range(6)]
        box[0][0]=T
        for i in range(5):
            box[0][i+1]=u[i]
            box[i+1][0]=v[i]
            box[i+1][i+1]=d[i]
            box[i+1][(i+1)%5+1]=e[i]
        assert all(lo<hi for row in box for lo,hi in row)
        q=T[0]
        ss=[x-1/q for x in A]; cc=[x-1/q for x in B]
        bb=[Q(1)]
        for i in range(4):
            bb.append(bb[-1]*cc[i]/ss[i])
        aa=[ss[i]/bb[i] for i in range(5)]
        N=[[q]+[Q(1)]*5]+[[Q(1)]+[1/q+aa[i]*bb[j] for j in range(5)] for i in range(5)]
        defect=B[4]-N[5][1]
        expected_defect=-2*c*(q*q-D)**2/((a*q+1)*(n*q-1))**2
        assert defect==expected_defect>0
        N[5][1]=B[4]
        assert all(lo<=N[i][j]<=hi for i,row in enumerate(box) for j,(lo,hi) in enumerate(row))
        minor=det3(N,(0,1,5),(0,1,2))
        assert minor==(a*q+1)*defect>0
        return {'n':n,'D':str(D),'integer_squareclass_representative':n*(n*n+n-1),
                'A':[str(x) for x in A], 't_interval':[str(x) for x in T],
                'epsilon':str(eps),'broad_bound':broad,'search_digits':digits,
                'G_base_coefficients_ascending':[str(x) for x in coefficients],
                'literal_box':[[[str(lo),str(hi)] for lo,hi in row] for row in box],
                'signed_derivative_intervals':[{'variable':name,'interval':[str(x) for x in bound]}
                                                for name,bound in derivatives],
                'minimum_derivative_lower_bound':str(min(bound[0] for _,bound in derivatives)),
                'witness_interior_enclosures':[[[str(lo),str(hi)] for lo,hi in row] for row in interior],
                'rational_rank_three_witness':[[str(x) for x in row] for row in N],
                'rational_nonzero_three_minor':str(minor),
                'checks':{'all36positivewidth':True,'all20strictpositivederivatives':True,
                          'rootstrictlyinsidepivotinterval':True,'allrealcompletionentriesenclosed':True,
                          'allrationalwitnessentriesinsidebox':True,'rationalrankthree':True}}


def fresh_prime_sequence(count):
    used_product=1
    out=[]
    p=2
    while len(out)<count:
        prime=all(p%d for d in range(2,isqrt(p)+1))
        if prime and used_product%p:
            out.append(p)
            used_product*=p*(p*p+p-1)
        p+=1
    return out


if __name__=='__main__':
    ns=[int(x) for x in sys.argv[1:]] or fresh_prime_sequence(6)
    print(json.dumps([build(n) for n in ns],indent=2))
