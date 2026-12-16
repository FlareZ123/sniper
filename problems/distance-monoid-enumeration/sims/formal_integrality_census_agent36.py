"""Exact certificates for formal integrality or nonintegrality of finite ordered monoids.
SciPy generates rational candidates; acceptance uses integer arithmetic only.
"""
from collections import Counter
from fractions import Fraction
from math import lcm
from itertools import combinations_with_replacement
import sys, time, numpy as np
from scipy.optimize import linprog


def unpack(line,n):
    a=[[max(i,j) for j in range(n+1)] for i in range(n+1)]
    for (i,j),v in zip(combinations_with_replacement(range(1,n+1),2),map(int,line)):
        a[i][j]=a[j][i]=v
    return a

def basis(g,i):return tuple(int(k==i) for k in range(g))
def diff(a,b):return tuple(x-y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def intify(v):
    q=[Fraction(float(x)).limit_denominator(10000000) for x in v]
    L=lcm(*(x.denominator for x in q));return tuple(int(x*L) for x in q)

def constraints(a):
    n=len(a)-1
    G=[r for r in range(1,n+1) if not any(a[i][j]==r for i in range(1,r) for j in range(i,r))]
    g=len(G);E=[basis(g,i) for i in range(g)];zero=(0,)*g
    F=[[] for _ in range(n+1)]
    def go(r,u,start,removed):
        F[r].append(u)
        for k in range(start,g):
            v=G[k];s=a[r][v]
            if s==r:continue
            nr={i:a[t][v] for i,t in removed.items()}
            nr[k]=r
            if s in nr.values():continue
            w=list(u);w[k]+=1
            go(s,tuple(w),k,nr)
    go(0,zero,0,{})
    assert all(F)
    D={e:set() for e in E}
    for r in range(n):
        J={k for k,v in enumerate(G) if a[r][v]==r}
        for u in F[r]:
            for v in F[r+1]:
                d=diff(v,u)
                assert any(d)
                D.setdefault(d,set()).update(J)
    return G,D,F

def formal(a):
    G,D,F=constraints(a);g=len(G);A=list(D);rows=[]
    while A:
        J=set().union(*(D[v] for v in A))
        # A sum of coordinate functionals can settle many order levels
        # without calling a numerical solver. All rows are checked exactly.
        w=tuple(int(k not in J and all(v[k]>=0 for v in A) and any(v[k]>0 for v in A)) for k in range(g))
        if not any(w):
            V=np.array(A,dtype=np.int64)
            s=V.sum(axis=0)
            z=linprog(-s,A_ub=-V,b_ub=np.zeros(len(A)),bounds=[(0,0) if k in J else (-1,1) for k in range(g)],method='highs')
            assert z.success,(z.status,z.message)
            if z.fun >= -1e-8:
                # Exact failure certificate: positive integer combination of
                # every unresolved vector lies in the span of forced basis.
                K=[k for k in range(g) if k not in J]
                if K:
                    q=linprog(np.zeros(len(A)),A_eq=V[:,K].T,b_eq=-s[K],bounds=(0,None),method='highs')
                    assert q.success,(q.status,q.message)
                    qs=[Fraction(float(x)).limit_denominator(10000000) for x in q.x]
                else:qs=[Fraction(0)]*len(A)
                L=lcm(*(x.denominator for x in qs));c=tuple(int((1+x)*L) for x in qs)
                assert min(c)>0
                b=tuple(sum(c[i]*A[i][k] for i in range(len(A))) for k in range(g))
                assert all(b[k]==0 for k in K)
                return None,(G,D,A,J,c,b)
            w=intify(z.x)
        assert all(w[k]==0 for k in J)
        assert all(dot(v,w)>=0 for v in A) and any(dot(v,w)>0 for v in A),(A,w)
        rows.append(w)
        A=[v for v in A if dot(v,w)==0]
    for d,J in D.items():
        h=next(i for i,w in enumerate(rows) if dot(d,w)!=0)
        assert dot(d,rows[h])>0
        for k in J:assert all(w[k]==0 for w in rows[:h+1])
    return rows,(G,D,F)

def integral_vectors(a):
    n=len(a)-1;E=[(0,)*n]+[basis(n,i) for i in range(n)]
    D={diff(E[i],E[i-1]) for i in range(1,n+1)}
    for i in range(1,n+1):
        for j in range(i,n+1):
            s=tuple(x+y for x,y in zip(E[i],E[j]));r=a[i][j]
            D.add(diff(s,E[r]))
            if r<n:D.add(diff(E[r+1],s))
    return sorted(D)

def integral(a):
    D=integral_vectors(a);V=np.array(D,dtype=np.int64);n=V.shape[1]
    z=linprog(np.zeros(n),A_ub=-V,b_ub=-np.ones(len(D)),bounds=[(None,None)]*n,method='highs')
    if z.success:
        w=intify(z.x);assert all(dot(v,w)>0 for v in D)
        return w,None
    assert z.status==2,(z.status,z.message)
    q=linprog(np.zeros(len(D)),A_eq=np.vstack((V.T,np.ones(len(D)))),b_eq=np.array([0]*n+[1]),bounds=(0,None),method='highs')
    assert q.success,(q.status,q.message)
    c=intify(q.x);assert min(c)>=0 and max(c)>0
    assert all(sum(c[i]*D[i][j] for i in range(len(D)))==0 for j in range(n))
    return None,[(d,k) for d,k in zip(D,c) if k]

def run(n,path,start=0,stop=10**9):
    stats=Counter();t0=time.time();bad=[];maxrows=0
    for ix,line in enumerate(open(path),1):
        if ix<=start:continue
        if ix>stop:break
        line=line.strip();a=unpack(line,n)
        fw,info=formal(a)
        if fw is not None:
            stats['formal']+=1;maxrows=max(maxrows,len(fw));stats['formal_depth_'+str(len(fw))]+=1
        else:
            iw,cert=integral(a)
            if iw is None:stats['nonintegral']+=1
            else:
                stats['integral_not_formal']+=1;bad.append((ix,line,iw));print('COUNTEREXAMPLE',ix,line,iw,flush=True)
        if ix%1000==0:print(ix,dict(stats),round(time.time()-t0,2),flush=True)
    print('FINAL',n,start,stop,dict(stats),'maxrows',maxrows,'seconds',round(time.time()-t0,2),'counterexamples',bad,flush=True)

if __name__=='__main__':run(int(sys.argv[1]),sys.argv[2],*map(int,sys.argv[3:]))
