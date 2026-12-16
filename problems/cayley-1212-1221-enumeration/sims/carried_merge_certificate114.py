#!/usr/bin/env python3
"""Exact certificate for two coarsenings with carried overlap degree.
All profile data are rational integer proportions. No floating comparisons.
"""
from fractions import Fraction as Q
from pathlib import Path
import json
from coarsening_certificate114 import iv,plus,neg,sub,prod,div,total,log_iv,xlog,phi,logmean

def read_plan(path):
    z=json.loads(Path(path).read_text());D=z['D'];q=z['q']
    def prob(xs):
        assert min(xs)>0 and sum(xs)==D
        return [Q(v,D) for v in xs]
    L=prob(z['lengths']);p=prob(z['p']);assert len(p)==q+2
    assert len(L)==len(z['epochs']) and len(L)>=1
    return z,L,p,prob

def certificate(path=Path(__file__).with_name('carried_merge_profile114.json')):
    z,L,p,prob=read_plan(path);q=z['q'];E=len(L);d=[Q(0)]*(q-E+3);over={};A=iv(0)
    for e,(length,plan) in enumerate(zip(L,z['epochs'])):
        qcur=q-E+1+e;rows=[prob(row) for row in plan['rows']];K=len(rows)
        assert all(len(row)==qcur for row in rows)
        masses=[[v*length/K for v in row] for row in rows]
        inc=[[sum(row[max(0,i-2):min(i+1,qcur)]) for i in range(qcur+2)] for row in masses]
        if e:
            j=plan['split'];assert 1<=j<qcur and len(d)==qcur+1
            a,b,c=[v*d[j] for v in prob(plan['alloc'])]
            d=d[:j]+[a,b]+d[j+1:]
            over={i+int(i>=j):v for i,v in over.items()};assert j not in over;over[j]=c
            assert sorted(over)==[x['index'] for x in plan['transfer']]
            for T in plan['transfer']:
                i=T['index'];assert 1<=i<qcur
                alloc=prob(T['plan']);assert len(alloc)==2*K+int(e<E-1)
                for k,row in enumerate(masses):
                    x,y=alloc[2*k]*over[i],alloc[2*k+1]*over[i]
                    inc[k][i]+=x;inc[k][i+1]+=y
                    A=plus(A,plus(phi(row[i],x),phi(row[i-1],y)))
                over[i]=alloc[-1]*over[i] if e<E-1 else Q(0)
        assert len(d)==qcur+2
        for row,delta in zip(masses,inc):
            for h,v in enumerate(row):
                A=plus(A,sub(prod(iv(v),logmean(d[h+1],delta[h+1])),xlog(v)))
            A=plus(A,xlog(sum(row)));d=[a+b for a,b in zip(d,delta)]
        assert sum(d)+sum(over.values())==3*sum(L[:e+1])
    assert sum(over.values())==0 and sum(d)==3 and min(d)>0
    Lcap=plus(iv(1),A)
    assert Lcap[0]>log_iv(iv(Q(42594,10000)))[1]
    assert Lcap[1]<log_iv(iv(Q(42595,10000)))[0]
    print('Exact certificate: 4.2594 < selected K9 growth < 4.2595')
    H=neg(total(xlog(v) for v in p))
    kl=total(prod(iv(v),log_iv(iv(v/(3*w)))) for v,w in zip(d,p))
    logC=sub(plus(iv(1),A),kl);logG=sub(logC,prod(iv(2),log_iv(H)))
    assert logG[0]>log_iv(iv(Q(15116,10000)))[1]
    assert logG[1]<log_iv(iv(Q(15117,10000)))[0]
    print('Exact certificate: 1.5116 < G < 1.5117')
    print('Width(log G):',float(logG[1]-logG[0]))
    print('H(p):',float(H[0]),'log C:',float(logC[0]))

if __name__=='__main__':certificate()
