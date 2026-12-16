#!/usr/bin/env python3
"""Exact coefficient proof and literal test for fixed-k affine families.

No numerical optimization or search is used in verification. The integer
coefficient conditions imply the construction for every t>=0.
"""
import itertools,json,pathlib

def verify(r):
    n,M,S,q,tab,c,choices=(r[x] for x in ('n','M','S','q','table','c','choices'))
    assert len(tab)==len(c)==n-1 and all(type(x)==int and x>=0 for x in c)
    d=sum(c);assert d==r['d']>0
    tags=[(0,'E',n,d),(M,'M',2,0),(S,'S',1,0)]
    for i,((f,v),g) in enumerate(zip(tab,c)):
        tags += [(f,('F',i),1,g),(v,('V',i),2,2*g)]
    p=z=0;starts={}
    for start,name,length,growth in sorted(tags,key=lambda x:x[0]):
        assert start==p and length>0 and growth>=0
        starts[name]=(start,z);p+=length;z+=growth
    assert (p,z)==(4*n,4*d)
    m0,m1=starts['M'];s0,s1=starts['S']
    assert n+s0==m0 and d+s1==m1
    R0=R1=0
    for i,g in enumerate(c):
        f0,f1=starts['F',i];v0,v1=starts['V',i]
        assert R0+f0+v0+2==2*m0+1
        assert R1+f1+v1+2*g==2*m1
        R0+=1;R1+=g
    assert (R0,R1)==(n-1,d)
    V0,V1=starts['V',0];V1+=2*c[0]
    A0=4*m0+3-2*n-2*q*(V0-1)
    assert 4*m1-2*d-2*q*V1==0
    for k,s,A in choices:
        assert k>=max(3,q) and A==A0 and 6*s==k*(A-k)+4
        assert q*(q+1)//2 <= s <= q*(2*k-q+1)//2
    return starts

def witness(r,t,k,s):
    starts=verify(r);q=r['q'];n=r['n']+r['d']*t
    def value(x):a,b=starts[x];return a+b*t
    M=value('M');S=value('S');F=[];V=[]
    for i,g in enumerate(r['c']):
        L=1+g*t;f=value(('F',i));v=value(('V',i))
        F.extend(f+j for j in range(L));V.extend(v+2*(L-1-j) for j in range(L))
    assert len(F)==len(V)==n-1
    swapset=next(I for I in itertools.combinations(range(1,k+1),q) if sum(I)==s)
    O=(2*M+1)*k+4;H=(2*M+2)*k+3;h=n*k+1
    labels=[h];hub=h
    for i in range(1,k+1):
        e=[];v=[]
        for r0 in range(n-1):
            e.extend([(r0+1)*k+1-i,(F[r0]+1)*k+2-i])
            v.extend([V[r0]*k+2*i+1,V[r0]*k+2*i])
        e.extend([n*k+1-i,M*k+2*i+1])
        v.extend([(S+1)*k+2-i,M*k+2*(k+1-i)])
        if i in swapset:e[0],v[0]=v[0],e[0]
        hub+=e[0];labels+=e+v
        for j in range(2*n):
            assert v[j]+e[j]+(e[j+1] if j+1<2*n else 0)==(O if j%2==0 else H)
    assert H!=O and hub==H and sorted(labels)==list(range(1,4*n*k+2))

if __name__=='__main__':
    tables=json.loads(pathlib.Path(__file__).with_name('fixed-tables.json').read_text())
    count=0
    for r in tables:
        verify(r)
        for k,s,_ in r['choices']:
            for t in (0,1,2,5):witness(r,t,k,s);count+=1
    print('PASS:',len(tables),'unbounded affine coefficient certificates,',count,'literal diagnostic labelings')
