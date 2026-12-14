#!/usr/bin/env python3
"""All-prime generic local quotient certificates in exponents (7,3).

Arithmetic is in Z[z,z^-1,(z-e)^-1][t]/t^L, e in {+1,-1}.
SymPy rational functions are merely the exact representation; a pivot is
accepted only if its leading coefficient is a unit of that stated ring.
"""
import json
from pathlib import Path
from time import perf_counter
from sympy.polys.fields import field
from sympy.polys.domains import QQ

from low_cube_quotients15 import Q,as_monomial,hom_lift_system,inverse_and_determinant
from gap4_local_socles import BASE,load_pairs

FIELD,Z = field('z',QQ)
ZERO=FIELD(0)
ONE=FIELD(1)


class S:
    __slots__=('c','L')
    def __init__(self,values,L):
        self.L=L
        if isinstance(values,S): values=values.c
        elif isinstance(values,int): values=(values,)
        self.c=tuple(FIELD(v) for v in (tuple(values)+(0,)*L)[:L])
    def __bool__(self): return any(self.c)
    def __add__(self,other):
        return S([a+b for a,b in zip(self.c,other.c)],self.L)
    def __neg__(self): return S([-x for x in self.c],self.L)
    def __sub__(self,other): return self+-other
    def __mul__(self,other):
        return S([sum((self.c[i]*other.c[j-i] for i in range(j+1)),ZERO)
                  for j in range(self.L)],self.L)
    def valuation(self): return next((i for i,x in enumerate(self.c) if x),self.L)
    def divide_power(self,d):
        assert not any(self.c[:d])
        return S(self.c[d:],self.L)
    def inverse(self,is_unit):
        assert is_unit(self.c[0]),str(self.c[0])
        u=ONE/self.c[0]
        out=[u]
        for n in range(1,self.L):
            out.append(-u*sum((self.c[i]*out[n-i] for i in range(1,n+1)),ZERO))
        answer=S(out,self.L)
        assert (answer*self).c==S(1,self.L).c
        return answer


def unit_checker(exception):
    allowed=[Z.numer,(Z-exception).numer]
    cache={}
    def is_unit(value):
        key=str(value)
        if key in cache:return cache[key]
        if not value:
            cache[key]=False;return False
        for polynomial in (value.numer,value.denom):
            coefficient,factors=polynomial.factor_list()
            if coefficient not in (1,-1) or any(factor not in allowed for factor,power in factors):
                cache[key]=False;return False
        cache[key]=True;return True
    return is_unit


def kernel_log(rows,nvars,L,exception):
    a=[[S(x,L) for x in row] for row in rows]
    is_unit=unit_checker(exception)
    valuations=[];k=0
    while k<min(len(a),nvars):
        d=min((a[i][j].valuation() for i in range(k,len(a)) for j in range(k,nvars)),default=L)
        if d==L:break
        pivot=next(((i,j) for i in range(k,len(a)) for j in range(k,nvars)
                    if a[i][j].valuation()==d and is_unit(a[i][j].c[d])),None)
        if pivot is None:
            raise ValueError(('nonunit residual',d,[[str(x.c[d]) for x in row[k:]] for row in a[k:]]))
        i,j=pivot;a[k],a[i]=a[i],a[k]
        for row in a:row[k],row[j]=row[j],row[k]
        inverse=a[k][k].divide_power(d).inverse(is_unit)
        a[k]=[x*inverse for x in a[k]]
        assert a[k][k].c==S([0]*d+[1],L).c
        for i in range(k+1,len(a)):
            if a[i][k]:
                factor=a[i][k].divide_power(d)
                a[i]=[x-factor*y for x,y in zip(a[i],a[k])]
        for j in range(k+1,nvars):
            if a[k][j]:
                a[k][j].divide_power(d)
                a[k][j]=S(0,L)
        valuations.append(d);k+=1
    assert all(not a[i][j] for i in range(len(a)) for j in range(nvars)
               if i!=j or i>=k)
    return L*nvars-sum(L-d for d in valuations),valuations


def quotient_hom(source,target,a,b,marked,exception):
    rows,L,nvars,redundancy,ns,ks=hom_lift_system(source,target,[a,b])
    data=[[list(as_monomial(x).series(L)) for x in row] for row in rows]
    base=nvars-ns-ks
    for i in range(ns):
        row=b*(ns+ks)+i
        data[row][base+i][-1]=data[row][base+i][-1]*Z
    for k in range(ks):
        row=b*(ns+ks)+ns+k
        data[row][base+ns+k][-1]=data[row][base+ns+k][-1]*Z
    value,pivots=kernel_log(data,nvars,L,exception)
    return value-redundancy-ns-int(marked)*ks,pivots


if __name__=='__main__':
    start=perf_counter()
    ps=load_pairs(Q)
    data=json.loads((BASE/'low_cube_gap4_hom15.json').read_text())
    assert data['primitive_names']==[x['name'] for x in ps]
    inverse,det=inverse_and_determinant(data['hom_logs']);assert det==1
    cases=[('S3_6_36',0,1,True,-1),('S3_6_42',1,2,False,1),
           ('S3_6_48',1,2,True,1),('S3_6_49',2,3,False,-1),
           ('S3_6_51',0,1,True,-1)]
    outputs=[]
    for name,a,b,marked,exception in cases:
        target=next(x for x in ps if x['name']==name)
        logs=[];certs=[]
        for source in ps:
            value,pivots=quotient_hom(source,target,a,b,marked,exception)
            logs.append(value);certs.append(pivots)
        multiplicities=[sum(x*y for x,y in zip(row,logs)) for row in inverse]
        assert all(m.denominator==1 and m>=0 for m in multiplicities)
        mults=[int(x) for x in multiplicities]
        output=dict(name=name,support=[a,b],excluded_parameters=[0,exception],
                    hom_logs=logs,pivot_valuations=certs,quotient_multiplicities=mults,
                    quotient={x['name']:m for x,m in zip(ps,mults) if m})
        outputs.append(output)
        print(name,output['quotient'],'seconds',round(perf_counter()-start,3),flush=True)
    (BASE/'gap4_generic_certificate.json').write_text(json.dumps(
        dict(result='ALL_PRIME_LOCALIZED_UNIT_PIVOTS_PASS',systems=55*len(cases),
             cases=outputs,seconds=round(perf_counter()-start,3)),indent=2)+'\n')
