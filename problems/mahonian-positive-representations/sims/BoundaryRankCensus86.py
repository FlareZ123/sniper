#!/usr/bin/env python3
"""Exact broad-boundary rank intersection, census and sequentiality.
Depends only on the companion TwoSidedPivot86.py and Python stdlib.
"""
from TwoSidedPivot86 import *


def rank(w):
    z={x:i+1 for i,x in enumerate(sorted(w))};return tuple(z[x] for x in w)
TR = list(permutations((1,2,3)));TI={t:i for i,t in enumerate(TR)}


def features(w):
    a,b=w[:2];c,d=w[-2:];f=[0]*62;n=len(w)
    def add(i,t):f[6*i+TI[rank(t)]]+=1
    add(0,w[:3]);add(1,w[-3:]);
    for i in range(1,n-3):add(2,w[i:i+3])
    for j in range(1,n-1):add(3,(a,w[j],d))
    for j in range(2,n):add(4,(a,b,w[j]))
    for j in range(2,n):add(5,(a,w[j-1],w[j]))
    for j in range(n-2):add(6,(w[j],c,d))
    for j in range(n-2):add(7,(w[j],w[j+1],d))
    add(8,(a,b,d));add(9,(a,c,d));f[60+(a>d)]=1
    return tuple(f)


def mak(w):
    return sum(1+sum(y<w[i] for y in w[i+2:])+sum(y<w[i+1] for y in w[:i])
               for i in range(len(w)-1) if w[i]>w[i+1])


def row_rank(rows):
    B={}
    for row in rows:
        q=list(map(F,row))
        for k,r in B.items():
            v=q[k]
            if v:q=[a-v*b for a,b in zip(q,r)]
        k=next((k for k,v in enumerate(q) if v),None)
        if k is None:continue
        v=q[k];B[k]=[x/v for x in q]
    return len(B)


def defect(w):
    w0=rank(w[:2]+w[-2:]);v=features(w0)
    a=[x+(len(w)-5)*y for x,y in zip(features(w),v)]
    for y in w[2:-2]:
        g=features(rank(w[:2]+(y,)+w[-2:]))
        a=[x-z for x,z in zip(a,g)]
    return a


def rank_certificate():
    W=[w for n in range(4,7) for w in permutations(range(1,n+1))]
    f=[features(w) for w in W]
    E=[*range(18,30),*range(36,42),*range(48,62)]
    assert row_rank(f)==40
    assert row_rank([[v[i] for i in E] for v in f])==24
    d6=[defect(w) for w in W if len(w)==6]
    assert row_rank(d6)==15
    d7=defect((1,2,4,5,3,6,7))
    assert row_rank(d6+[d7])==16
    assert all(v[i]==0 for v in d6+[d7] for i in E)
    print('PASS broad rank 40; boundary-affine defect rank 16; explicit rank 24')


C=chambers(2); CI={o:i for i,o in enumerate(C)}


def broad_ok2(tL,tR,e,cLR,cRL):
    assert tL==ZERO or pure_left(tL)
    assert tR==ZERO or pure_right(tR)
    def A(t,endpoint,pivot,y):
        x,X=t[:2] if pure_left(t) else t[2:4]
        r=(pivot>endpoint)+(pivot>y)
        return (0,x,x-X)[r] if endpoint<y else (0,-x,X-x)[r]
    rows={}
    for labels,cs in [('12',cLR),('21',cRL)]:
        for order,C in zip(chambers(2),cs):
            a=order.index('a');c=order.index('c');b1=order.index(labels[0]);b2=order.index(labels[1])
            v=C-A(tL,a,b1,b2)-A(tR,c,b2,b1)
            key=(a<c,(b1>a)+(b1>c),(b2>a)+(b2>c))
            if key in rows and rows[key]!=v:return False
            rows[key]=v
    assert len(rows)==18
    return all(rows[s,i,j]+rows[s,0,0]==rows[s,i,0]+rows[s,0,j]
               for s in (False,True) for i in range(3) for j in range(3))


def evaluate(law,w):
    tL,tR,e,csLR,csRL=law;a,b=w[:2];d,c=w[-2:];low,high=sorted((b,d));x={a:'a',c:'c',low:'1',high:'2'}
    o=tuple(x[v] for v in sorted(x));i=CI[o];p=csLR[i] if b<d else csRL[i]
    P,Q=table(tL),table(tR)
    for y in w[2:-2]:
        oo=tuple(z for _,z in sorted(((a,'a'),(c,'c'),(y,'y'))));j=INDEX[oo]
        p+=e[j]+P[j][sum(b>z for z in (a,c,y))]+Q[j][sum(d>z for z in (a,c,y))]
    return p


# One integral annihilator of all narrow columns. A parity obstruction on H.
LITERAL=[('34152',1),('1342',-1),('1243',1),('2341',1),('3142',-1),('2134',1),('1234',-1),('12354',-1),('12345',2),('12435',-1),('12453',1),('13425',1),('23145',-1),('23451',-1),('31425',1),('21345',-1),('23415',-1)]
TEST=[(tuple(map(int,w)),c) for w,c in LITERAL]


def narrow_certificate(laws):
    co=[sum(c*features(w)[i] for w,c in TEST) for i in range(62)]
    assert co[:48]==[0]*48 and co[54:]==[0]*8 and co[48:54]==[0,-1,1,1,-1,0]
    delta=sum(c*(mak(w[1:-1])-mak(w)) for w,c in TEST)
    assert delta==-1
    image={sum(c*evaluate(law,w) for w,c in TEST) for law in laws}
    assert image=={-2,0,2}
    print('PASS narrow annihilator Delta=-1, H image {-2,0,2}; no survivors')


def lower_splits(c,ss,j):
    s=list(ss);d=s[j]-s[j+1]
    if abs(d)!=1:return None
    s[j:j+2]=[min(s[j],s[j+1])]
    return (c,*s)


def concatenation(L, require0=False):
    n=len(L);order=sorted(range(n),key=lambda j:L[j][0]);V=L[order[0]]
    if require0 and any(V):return None
    for a,b in zip(order,order[1:]):
        if L[b][0]!=L[a][0]+1:return None
        if any(L[b][j+1]!=L[a][j+1]+(j==a) for j in range(n)):return None
    return V


def sequential_order(ts,e,cs,x):
    p=len(ts);b=''.join(str(i+1) for i in range(p));y='c' if x=='a' else 'a';C=chambers(p);_,full=groups(ts,e)
    D={o:(c,tuple(s for S in g for s in S)) for o,c,g in zip(C,cs,full)}
    first=[]
    for i in range(p+1):
        o=b[:i]+x+b[i:];L=[]
        for j in range(p+2):
            c,s=D[tuple(o[:j]+y+o[j:])];l=lower_splits(c,s,j)
            if l is None:return False
            L.append(l)
        V=concatenation(L)
        if V is None:return False
        l=lower_splits(V[0],V[1:],i)
        if l is None:return False
        first.append(l)
    return concatenation(first,require0=True) is not None


def sequential(law,x):
    t,u,e,csLR,csRL=law
    return sequential_order((t,u),e,csLR,x) and sequential_order((u,t),e,csRL,x)


def census():
    S=Solver();L=[];R=[];T=[(ZERO,ZERO,e) for e in e_solutions([])]
    for t in product(range(-2,3),repeat=5):
        if pure_left(t) and max(width(table(t)))<=2:L.append(t)
        if pure_right(t) and max(width(table(t)))<=2:R.append(t)
    assert len(L)==len(R)==18
    for t in L:
        T.extend((t,ZERO,e) for e in e_solutions([table(t)]) if moment2(groups((t,),e)[0],(F(1,3),F(2,3)))==F(7,6))
    for t in R:
        T.extend((ZERO,t,e) for e in e_solutions([table(t)]) if moment2(groups((t,),e)[0],(F(1,3),F(2,3)))==F(7,6))
    for t,u in product(L,R):
        T.extend((t,u,e) for e in e_solutions([table(t),table(u)]))
    assert len(T)==186
    counts=Counter();before=Counter();laws=[]
    for t,u,e in T:
        k=(t!=ZERO,u!=ZERO);ll=S.solve((t,u),e);rr=S.solve((u,t),e)
        before[k]+=len(ll)*len(rr)
        for x,y in product(ll,rr):
            if broad_ok2(t,u,e,x,y):counts[k]+=1;laws.append((t,u,e,x,y))
    assert before=={(False,False):25434,(True,True):1736,(True,False):1250,(False,True):1250}
    assert counts=={(False,False):210,(True,False):90,(False,True):90,(True,True):72}
    assert len(set(laws))==len(laws)==462
    print('PASS broad census 210 inactive, 90 left, 90 right, 72 both')
    return sorted(laws)


def main():
    rank_certificate();laws=census();narrow_certificate(laws)
    C=Counter((l[0]!=ZERO,l[1]!=ZERO,sequential(l,'a'),sequential(l,'c')) for l in laws)
    assert C=={(False,False,False,False):180,(False,False,False,True):14,
      (False,False,True,False):14,(False,False,True,True):2,
      (False,True,False,False):30,(False,True,False,True):48,(False,True,True,False):12,
      (True,False,False,False):30,(True,False,False,True):12,(True,False,True,False):48,
      (True,True,False,True):36,(True,True,True,False):36}
    print('PASS sequential census: neither 240, each only 110, both 2; 72 both-active exactly one')

if __name__=='__main__':main()
