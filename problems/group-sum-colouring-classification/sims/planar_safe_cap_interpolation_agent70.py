"""Polynomial pre-cancellation for the planar version of the cap theorem.
All final recipes expand into planar physical caps of order <=25.
"""
from simple_cap_interpolation_agent70 import *
from itertools import combinations_with_replacement
from math import gcd

BAD=(-14,-10,-7,-5,5,7,10)
PIVOTS=((0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(3,3))
OTHERS=((2,2),(2,3))

def smooth(j):
    if not isinstance(j,int)or j==0:return True
    j=abs(j)
    for p in (2,3):
        while j%p==0:j//=p
    return j==1

def lincomb(cs,vs):
    out={}
    for c,v in zip(cs,vs):
        for k,p in v.items():out[k]=add(out.get(k,()),mul(c,p))
    return {k:p for k,p in out.items()if p}

def div_exact(a,b):
    assert b
    if not a:return ()
    a=list(a);q=[0]*max(0,len(a)-len(b)+1)
    while a and len(a)>=len(b):
        i=len(a)-len(b);c,r=divmod(a[-1],b[-1]);assert not r
        q[i]=c
        for j,x in enumerate(b):a[i+j]-=c*x
        while a and not a[-1]:a.pop()
    assert not a
    return tuple(q)

def det_poly(M):
    A=[row[:]for row in M];d=(1,);sign=1;n=len(A)
    for i in range(n-1):
        k=next((j for j in range(i,n)if A[j][i]),None)
        if k is None:return ()
        if k!=i:A[k],A[i]=A[i],A[k];sign=-sign
        p=A[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):A[j][k]=div_exact(add(mul(p,A[j][k]),neg(mul(A[j][i],A[i][k]))),d)
            A[j][i]=()
        d=p
    return A[-1][-1] if sign==1 else neg(A[-1][-1])

ROTATIONS=(
 ((2,4,3),(2,3,4),(0,1,4),(1,0),(1,0,2)),
 ((3,4),(3,4,2),(5,6,1),(0,1,6),(1,0,5),(4,6,2),(2,5,3)),
 ((1,6,5),(0,2,6),(1,3,4),(2,4),(3,5,2),(4,0,6),(5,0,1)),
 ((1,5,3),(0,2,5),(1,3,6),(2,0,6),(6,5),(4,0,1),(3,4,2)),
)

def check_planarity():
    for (edges,root),rot in zip(CAPS,ROTATIONS):
        n=len(rot);m=len(edges)
        for v,r in enumerate(rot):
            nbr={b if a==v else a for a,b in edges if v in (a,b)}
            assert len(r)==len(nbr) and set(r)==nbr
        darts={(v,w)for v,r in enumerate(rot)for w in r};faces=0
        while darts:
            v,w=next(iter(darts));start=(v,w);faces+=1
            while True:
                darts.remove((v,w));r=rot[w];v,w=w,r[(r.index(v)+1)%len(r)]
                if(v,w)==start:break
        assert n-m+faces==2
    print('four planar rotation systems certified')

def build_planar():
    check_planarity();unit(2)
    b=[base_k(profile(e,r))for e,r in CAPS[:4]]
    assert all(smooth(x)for x in units)
    assert all(smooth(j)for v in b for j in v)
    pairs={(i,j):join(b[i],b[j])for i,j in combinations_with_replacement(range(4),2)}
    C=pairs[0,0];assert all(smooth(j)for j in C)
    assert set().union(*(set(j for j in v if not smooth(j))for v in pairs.values()))==set(BAD)
    V=[pairs[k]for k in PIVOTS];M=[[v.get(r,())for v in V]for r in BAD]
    d=det_poly(M);assert d
    # adjugate, cofactor transposition
    adj=[[det_poly([[M[k][l]for l in range(7)if l!=i]for k in range(7)if k!=j])for j in range(7)]for i in range(7)]
    adj=[[neg(x)if(i+j)%2 else x for j,x in enumerate(row)]for i,row in enumerate(adj)]
    for i in range(7):
        for j in range(7):assert add(*(mul(M[i][k],adj[k][j])for k in range(7)))==(d if i==j else ())
    def correct(v):
        assert set(k for k in v if not smooth(k))<=set(BAD)
        w=[v.get(r,())for r in BAD]
        c=[add(*(mul(a,x)for a,x in zip(row,w)))for row in adj]
        T=lincomb([d]+[neg(x)for x in c],[v]+V)
        assert all(smooth(j)for j in T)
        return T
    Qs=[correct(pairs[k])for k in OTHERS]
    triples=[join(v,C)for v in b]
    Ts=[correct(v)for v in triples]
    columns=b+list(pairs.values())+triples
    labels=list(range(4))+list(pairs)+[(i,'C')for i in range(4)]
    columns += [join(v,w)for v in b for w in Qs]+[join(C,C)]
    labels += [(i,f'Q{j}')for i in range(4)for j in range(2)]+[('C','C')]
    columns += [join(b[0],w)for w in Ts]+[join(b[1],Ts[0])]
    labels += [(0,f'T{j}')for j in range(4)]+[(1,'T0')]
    coords=sorted(set().union(*(v.keys()for v in columns)),key=str)
    assert len(d)==14
    print('bad correction degree',len(d)-1,'columns',len(columns),'coords',len(coords),'coords list',coords,flush=True)
    return columns,labels,coords,d

def all_planar_orders(M):
    n=len(M)
    degree=min(sum(max(len(p)-1 for p in row)for row in M),sum(max(len(M[i][j])-1 for i in range(n))for j in range(n)))
    def d(h):return det_integer([[value(p,h)for p in row]for row in M])
    a=[]
    for h in range(16,16+degree+1):
        a.append(d(h))
        if len(a)%50==0:print('det evaluations',len(a),'/',degree+1,flush=True)
    diff=[]
    while a:
        diff.append(a[0]);a=[y-x for x,y in zip(a,a[1:])]
    actual=max(i for i,x in enumerate(diff)if x);print('degree bound',degree,'actual',actual,flush=True)
    diff=diff[:actual+1];sign=1 if diff[-1]>0 else -1;diff=[sign*x for x in diff]
    shift=16
    while min(diff)<0 or not diff[0]>0:
        diff=[x+y for x,y in zip(diff,diff[1:]+[0])];shift+=1
        assert shift<1000
    exc=[h for h in range(2,shift)if gcd(h,6)==1 and not d(h)]
    print('sign',sign,'Newton shift',shift,'positive',sum(x>0 for x in diff),'zero',sum(x==0 for x in diff),'exceptional orders',exc,flush=True)
    print('small coprime values signs:',[(h,(d(h)>0)-(d(h)<0))for h in range(2,shift)if gcd(h,6)==1],flush=True)
    assert not exc
    assert (degree,actual,sign,shift)==(1002,458,1,16)
    assert len(diff)==459 and min(diff)>0
    print('PASS every h>=2 coprime to 6',flush=True)

if __name__=='__main__':
    cols,labels,coords,d=build_planar()
    M=[[v.get(r,())for v in cols]for r in coords]
    assert len(M)==len(cols)==32
    residue=determinant([[value(x,SAMPLE,PRIME)for x in row]for row in M],PRIME)
    print('determinant residue',residue,flush=True);assert residue==312472440
    all_planar_orders(M)

