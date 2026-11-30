from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
K={ 'theta':(2,[(0,1)]*3), 'four':(2,[(0,1)]*4), 'tri':(3,[(0,1),(0,2),(0,2),(1,2),(1,2)]), 'K4':(4,list(combinations(range(4),2))), 'square':(4,[(0,1),(0,1),(2,3),(2,3),(1,2),(0,3)]) }
def comp(n,m):
    if m==1:
        if n>=1:yield(n,)
        return
    for x in range(1,n-m+2):
        for tail in comp(n-x,m-1):yield(x,)+tail
def evens(k,edges):
    out=[]
    for F in range(1<<len(edges)):
        parity=0; p=list(range(k))
        def root(v):
            while p[v]!=v:v=p[v]
            return v
        for i,(u,v) in enumerate(edges):
            if F>>i&1:parity^=(1<<u)|(1<<v);p[root(v)]=root(u)
        if not parity:out.append(([i for i in range(len(edges)) if not F>>i&1],2*(len({root(v) for v in range(k)})-1)))
    return out
def simple(edges,l):
    ds=[e for e,x in zip(edges,l) if x==1]
    return len(ds)==len(set(ds))
def hk(name,l):
    L=sum(l);D=sum(x==1 for x in l)
    if name in ['theta','four']:return Q(L-D)
    if name=='tri':
        a=l[0]==1;p=1 in l[1:3];q=1 in l[3:5]
        return Q(L-D+int(a and (p or q)))
    if name=='square':return Q(L-int(1 in l[:2])-int(1 in l[2:4]))
    if name=='K4':
        ds=[e for e,x in zip(K[name][1],l) if x==1]
        if any(not set(e)&set(f) for e,f in combinations(ds,2)):return Q(L-2)
        if D==0:return Q(L)
        if D<=2:return Q(L-1)
        if len(set.intersection(*(set(e) for e in ds))):return Q(L-1)
        return Q(L)-Q(3,2)
def expected(n):
    return max(Q(1),1+Q(max(0,(n-5)//3),n+1),1+Q(2*((n-7)//3)+1,2*n+1) if n>=7 else Q(1))
if __name__=='__main__':
    total=0
    for n in range(4,24):
        best=Q(1);winners=Counter();count=0
        for name,(k,edges) in K.items():
            E=evens(k,edges);r=len(edges)-k+1;L=n+r-1
            for l in comp(L,len(edges)):
                if not simple(edges,l):continue
                count+=1
                t=L+min(sum(l[i]-2 for i in J)+c for J,c in E)
                h=hk(name,l);assert n<=h<=t,(name,l,h,t)
                rat=t/h
                if rat>best:best=rat;winners.clear()
                if rat==best:winners[name]+=1
        assert best==expected(n),(n,best,expected(n))
        print(n,count,best,dict(winners));total+=count
    assert total==399574
    print('TOTAL',total)
