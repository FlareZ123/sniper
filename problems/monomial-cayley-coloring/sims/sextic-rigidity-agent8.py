#!/usr/bin/env python3
"""Exact certificate for the sextic prefix spectrum and optimal-coloring rigidity."""
from itertools import product
from collections import Counter
from fractions import Fraction
from pathlib import Path
import json
F = (1,0,-1,-1,-1,0,1)
T = {
  1: (1,5,[(1,)]),
  3: (1,3,[(1,-1),(1,0,1)]),
  7: (2,5,[(1,-1,0,1),(1,-1,-1,0,-1),(1,-1,1,-1,1),(1,0,1,0,1)]),
  9: (5,12,[(1,-1,0,1),(1,-1,1,0,1,0,1),(1,0,1,1,-1,-1,0,-1),(0,1,-3,1,-2,-1,2,0,2)]),
 10: (3,7,[(1,-1,1,0,1,0,1),(1,-1,0,1),(1,0,1,1,-1,-1,0,-1),(1,0,1,-1,0,0,-1,1,0,1)])}
R = [(1,-1,1),(1,0,0,1,1,0,1),(1,0,-1,1,0,0,-1),(1,-1,1,-1,1,0,0,1),(1,0,0,0,1,-1,-1,0,-1),(1,0,1,1,0,1),(1,-1,1,-1,1,-1,1,-1),(1,-1,0,0,0,-1,1)]
UP = [(5,1,5,[1,1,-1,-1,-1,-1,1,1]),(3,1,3,[1,-1,1,-1,-1,-1,1,1,1,-1,1,-1]),(5,2,5,[0,2,-2,-2,1,0,2,2,0,1,-2,-2,2,0]),(12,5,12,[1,5,-5,-4,3,-1,5,5,0,1,-5,-5,3,-2,5])]
U = (5,5,3,4,2,2,4,3)
AUTHOR = ('+-+-+-+000','0+00+-+-+-','0+-+0+0+-+','00+-00+-0+','000+-0+000','+-+0+0+-+0','+00+-+-+-0','00+0+00+00','0+000+00+0','0+0++--0-0','+0++--0-00','00+0++--0-','+0+-00-+0+')
LAMS = [tuple({'+':1,'-':-1,'0':0}[c] for c in w) for w in AUTHOR]

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)
def l1(a): return sum(map(abs,a))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def forms(m,templates):
    return sorted({(0,)*i+b+(0,)*(m-len(b)-i) for a in templates for b in (a,a[::-1]) for i in range(m-len(b)+1)})
def words(m): return product((-1,1),repeat=m)

def arithmetic():
    for m,(n,d,templates) in T.items():
        forms_and_norms=[(a,l1(mul(a,F))) for a in forms(m,templates)]
        assert all(any(d*abs(dot(a,s))>=n*B for a,B in forms_and_norms) for s in words(m))
        print('prefix lower',m+6, str(Fraction(2*d,d-n)),len(forms_and_norms),'forms')
    for D,n,d,v in UP:
        assert all(d*abs(x)<=n*D for x in v)
        assert all(abs(dot(F,v[i:i+7]))==D for i in range(len(v)-6))
        print('prefix upper',len(v),str(Fraction(2*d,d-n)))
    forms_and_norms=[(a,l1(mul(a,F))) for a in forms(10,R)]
    survive={s for s in words(10) if all(7*abs(dot(a,s))<=3*B for a,B in forms_and_norms)}
    phases={tuple(1 if (i+p)%8<4 else -1 for i in range(10)) for p in range(8)}
    assert survive==phases
    assert all(2<=x<=5 for x in U)
    assert all(sum(F[j]*U[(i+j)%8] for j in range(7))%7==0 for i in range(8))
    tight=(1,0,1,1,-1,-1,0,-1)
    assert mul(tight,F)==(1,0,0,0,-3,-3,0,0,3,3,0,0,0,-1)
    assert dot(tight,[1]*4+[-1]*4)==6
    print('rigidity:',len(survive),'phases; tight relation verified')
    left={(1,)+w for w in words(9)}; counts=[]
    for a in LAMS:
        B=l1(mul(a,F)); before=len(left)
        left={s for s in left if 7*abs(dot(a,s))<3*B};counts.append(before-len(left))
    assert not left and counts==[232,128,60,37,23,12,7,5,3,2,1,1,1]
    print('author certificate:',counts)

ZERO=(0,)*6
def reduce(poly):
    a=list(poly)+[0]*max(0,6-len(poly))
    for i in range(len(a)-1,5,-1):
        c=a[i]
        for j,fj in enumerate(F): a[i-6+j]-=c*fj
    return tuple(a[:6])
P=[reduce([0]*i+[1]) for i in range(18)]
def det(a):
    a=[list(map(Fraction,r)) for r in a]; z=Fraction(1)
    for i in range(len(a)):
        j=next((j for j in range(i,len(a)) if a[j][i]),None)
        if j is None:return 0
        if i!=j:a[i],a[j]=a[j],a[i];z=-z
        q=a[i][i];z*=q
        for k in range(i+1,len(a)):
            h=a[k][i]/q
            for l in range(i,len(a)):a[k][l]-=h*a[i][l]
    return z

def path(w,base=ZERO):
    out=[base]
    for k in w:
        p=P[abs(k)-1]; sign=1 if k>0 else -1
        out.append(tuple(x+sign*y for x,y in zip(out[-1],p)))
    assert out[-1]==base
    return out
def rel(i): return [(i+j+1)*v for j,v in enumerate(F) if v]
def reverse(w): return [-x for x in w[::-1]]
def graph_builder():
    V=set(); E=set()
    def record(w,base=ZERO):
        p=path(w,base)
        V.update(p)
        for x,y in zip(p,p[1:]):
            assert x!=y
            E.add(tuple(sorted((x,y))))
        return p
    return V,E,record

def upper_graph(V,E):
    def color(v):return dot(v,U[:6])%7
    assert all((color(x)-color(y))%7 in (2,3,4,5) for x,y in E)

def author_witness():
    V,E,record=graph_builder();S=C=0
    for i in range(10):record(rel(i))
    for lam in LAMS:
        w=sum((rel(i) if v>0 else reverse(rel(i)) for i,v in enumerate(lam) if v),[])
        record(w)
        for i in range(len(w)):
            j=i
            while j and abs(w[j])<abs(w[j-1]):
                w[j],w[j-1]=w[j-1],w[j];j-=1;S+=1;record(w)
        while True:
            i=next((i for i in range(len(w)-1) if w[i]==-w[i+1]),None)
            if i is None:break
            del w[i:i+2];C+=1;record(w)
        assert len(w)==l1(mul(lam,F))
    assert (len(V),len(E),S,C)==(324,783,908,123)
    upper_graph(V,E);print('author graph:',len(V),len(E),S,C)

def smaller_witness(data):
    V,E,record=graph_builder();S=C=0;W=data['W']
    for i,w in enumerate(W):
        assert sorted(w)==sorted(rel(i));record(w)
    assert sorted(d[0] for d in data['details'])==list(range(len(LAMS)))
    for idx,order,moves in data['details']:
        lam=LAMS[idx];assert sorted(order)==[i for i,x in enumerate(lam) if x]
        w=sum((W[i] if lam[i]>0 else reverse(W[i]) for i in order),[]);base=ZERO;record(w,base)
        for shift,i,j,d in moves:
            assert 0<=shift<len(w)
            if shift:
                base=path(w,base)[shift];w=w[shift:]+w[:shift];record(w,base)
            assert 0<=i<j<len(w) and w[i]==-w[j] and d in (0,1)
            for k in (range(i,j-1) if d==0 else range(j-1,i,-1)):
                w[k],w[k+1]=w[k+1],w[k];S+=1;record(w,base)
            k=j-1 if d==0 else i
            assert w[k]==-w[k+1]
            del w[k:k+2];C+=1;record(w,base)
        target=mul(lam,F)
        assert len(w)==l1(target)
        cnt=Counter()
        for k in w:cnt[abs(k)-1]+=1 if k>0 else -1
        assert all(cnt[i]==x for i,x in enumerate(target))
    assert (len(V),len(E))==(data['vertices'],data['edges'])
    upper_graph(V,E);print('compressed graph:',len(V),len(E),S,C)

if __name__=='__main__':
    arithmetic()
    assert det(list(zip(*(P[i] for i in (0,1,4,5,8,9)))))==-1
    print('saturated generators determinant -1')
    author_witness()
    import sys
    data=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('sextic-compressed-agent8.json')
    smaller_witness(json.loads(data.read_text()))
