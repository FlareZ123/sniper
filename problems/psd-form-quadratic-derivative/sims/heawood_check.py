#!/usr/bin/env python3
"""Exact Heawood cycle-space Laplacian certificate; Python standard library only.
Usage: python3 heawood_check.py [heawood_certificate.json]
The certificate lists directions, not weights. Every weight is reconstructed
by exact elimination, checked positive, and checked against every equation.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations, combinations_with_replacement
from math import comb, prod, lcm
from pathlib import Path
import json, sys

pts=tuple(range(1,8))
E=[(p,l) for p in pts for l in pts if (p&l).bit_count()%2==0]
B=[[-1,0,1,1,0,0,0,0],[1,0,-1,-1,1,0,0,1],[0,0,0,0,-1,0,0,-1],
   [1,1,0,0,1,1,0,0],[-1,-1,1,0,-1,-1,1,0],[0,0,-1,0,0,0,-1,0],
   [0,-1,0,0,0,0,1,1],[0,1,0,1,0,1,-1,-1],[0,0,0,-1,0,-1,0,0],
   [-1,-1,0,0,0,0,0,0],[1,0,0,0,0,0,0,0],[0,1,0,0,0,0,0,0],
   [0,0,-1,-1,0,0,0,0],[0,0,1,0,0,0,0,0],[0,0,0,1,0,0,0,0],
   [0,0,0,0,-1,-1,0,0],[0,0,0,0,1,0,0,0],[0,0,0,0,0,1,0,0],
   [0,0,0,0,0,0,-1,-1],[0,0,0,0,0,0,1,0],[0,0,0,0,0,0,0,1]]
free=[10,11,13,14,16,17,19,20]
QMS=[(3,12,13,15),(10,12,19,19)]
FMS=[(2,12,16,16,18,20),(2,4,6,14,14,20),(4,8,8,8,20,20),(1,4,8,10,13,18),
     (0,1,8,9,16,16),(8,8,8,9,9,15),(0,1,4,4,9,14),(1,2,6,7,12,14),
     (2,3,4,8,15,19),(0,2,2,9,9,18),(10,11,12,14,14,18)]
CMS=[(0,0,0),(0,3,6)]
samples=[[0,-2,1,2,-2,1,1,1],[2,-1,2,1,1,-2,1,1],[-2,0,1,-1,2,1,-2,-2]]
Hcoef=[((0,0),1),((0,1),-1),((0,4),2),((0,5),1),((0,6),2),((0,7),3),((1,1),-1),((1,4),-1),((1,5),-1),((1,6),1),((1,7),1),((2,2),-1),((2,3),-3),((2,4),1),((2,5),-2),((2,6),-1),((2,7),1),((3,3),-1),((3,4),1),((3,5),-1),((3,6),-2),((3,7),1)]
involution=(0,1,2,5,4,3,8,7,6,13,12,14,10,9,11,19,20,18,17,15,16)
T=[[72,0,0],[-Q(20,21),-Q(4,21),-Q(44,21)],[Q(1,3),-Q(1,21),1],
   [Q(6,7),Q(22,7),Q(2,7)],[Q(5,63),-Q(17,63),Q(5,21)],[Q(10,63),Q(2,63),Q(2,21)],
   [Q(64,21),-Q(40,21),Q(24,7)],[-Q(10,63),-Q(2,63),-Q(4,7)],
   [Q(4,63),-Q(10,63),Q(2,3)],[Q(1,7),Q(1,7),Q(11,21)],
   [-Q(8,21),-Q(4,21),-Q(2,7)],[Q(32,21),Q(16,21),Q(62,21)]]

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def matvec(M,x):return [dot(r,x) for r in M]
def trans(M):return list(zip(*M))
def mm(A,B):return [[dot(a,b) for b in trans(B)] for a in A]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def solve(cols,b):
    n=len(cols);m=len(b);a=[]
    for i in range(m):
        r=[Q(c[i]) for c in cols]+[Q(b[i])];D=lcm(*(x.denominator for x in r));a.append([int(x*D) for x in r])
    p=1
    for j in range(n):
        k=next((k for k in range(j,m) if a[k][j]),None)
        assert k is not None,('rank',j,n)
        a[j],a[k]=a[k],a[j];v=a[j][j]
        for k in range(j+1,m):
            c=a[k][j]
            for i in range(j+1,n+1):
                x,r=divmod(a[k][i]*v-c*a[j][i],p);assert r==0;a[k][i]=x
            a[k][j]=0
        p=v
    assert all(not a[k][-1] for k in range(n,m)), 'inconsistent'
    x=[Q(0)]*n
    for j in reversed(range(n)):x[j]=(Q(a[j][-1])-sum(a[j][i]*x[i] for i in range(j+1,n)))/a[j][j]
    assert all(sum(xi*c[j] for xi,c in zip(x,cols))==bj for j,bj in enumerate(b))
    return x

def groups():
    G=[];VG=[]
    for a in permutations(pts,3):
        if a[0]^a[1]==a[2]:continue
        pp={p: (a[0] if p&1 else 0)^(a[1] if p&2 else 0)^(a[2] if p&4 else 0) for p in pts}
        assert len(set(pp.values()))==7
        ll={l:next(k for k in pts if all((p&l).bit_count()%2==(pp[p]&k).bit_count()%2 for p in pts)) for l in pts}
        G.append(tuple(E.index((pp[p],ll[l])) for p,l in E));VG.append(tuple([pp[p]-1 for p in pts]+[6+ll[l] for l in pts]))
    H=G+[tuple(E.index((ll,p)) for p,ll in [E[i] for i in g]) for g in G]
    VH=VG+[tuple((v+7)%14 for v in g) for g in VG]
    assert len(set(G))==168 and len(set(H))==336
    return G,H,VG,VH
G,H,VG,VH=groups()
def dims(group,vertices):
    accum=[0]*7;norm=0
    for g,v in zip(group,vertices):
        eg=list(range(21));vg=list(range(14));chi=[0];sign=1 if v[0]<7 else -1
        for k in range(1,7):
            eg=[g[i] for i in eg];vg=[v[i] for i in vg]
            chi.append(sum(i==j for i,j in enumerate(eg))-sum(i==j for i,j in enumerate(vg))+sign**k)
        norm+=chi[1]**2;h=[1]
        for k in range(1,7):
            z=sum(chi[i]*h[k-i] for i in range(1,k+1));assert z%k==0;h.append(z//k)
        accum=[a+b for a,b in zip(accum,h)]
    assert all(a%len(group)==0 for a in accum)
    return [a//len(group) for a in accum],Q(norm,len(group))

def orbit(x,group=H):return [[x[i] for i in g] for g in group]
def orbval(O,m):return sum(prod(y[i] for i in m) for y in O)
def vals(x,ms,degree):
    O=orbit(x);return [dot(x,x)**(degree//2)]+[orbval(O,m) for m in ms]
def gram_projector():
    M=mm(trans(B),B);inv=trans([solve(trans(M),e) for e in eye(8)])
    P=mm(mm(B,inv),trans(B));assert mm(P,P)==P and P==[list(r) for r in trans(P)] and sum(P[i][i] for i in range(21))==8
    return P

def check_geometry():
    # unsigned vertex incidence rank 13: connected bipartite graph. B contains 8 independent flows.
    assert [B[i] for i in free]==eye(8)
    for j in range(8):
        for p in pts:
            assert sum(B[i][j] for i,(a,b) in enumerate(E) if a==p)==0
            assert sum(B[i][j] for i,(a,b) in enumerate(E) if b==p)==0
    for p in pts:
        for q in pts:
            assert sum((p,l) in E and (q,l) in E for l in pts)==(3 if p==q else 1)
    d,n=dims(G,VG);assert d==[1,0,1,2,3,5,15] and n==1
    d,n=dims(H,VH);assert d==[1,0,1,2,3,5,12] and n==1
    P=gram_projector();qcols=[]
    for u in samples:
        x=matvec(B,u);O=orbit(x);R=dot(x,x);q=vals(x,QMS,4);qcols.append(q)
        X,Y=Q(q[1],2),Q(q[2],2);Z=R**2
        r=[sum(x[i]**2 for i,(a,b) in enumerate(E) if a==p) for p in pts]
        s=[sum(x[i]**2 for i,(a,b) in enumerate(E) if b==p) for p in pts]
        a=dot(r,r);c=sum(r[p-1]*s[l-1] for p,l in E)
        assert a==dot(s,s)==Q(2,3)*Z-Q(4,3)*X+2*Y
        assert c==Z-2*X+2*Y
        h2=Q(sum(sum(co*y[free[i]]*y[free[j]] for (i,j),co in Hcoef)**2 for y in O),len(H))
        assert h2==Q(12*c-20*a-Z,28)
        grads=[]
        for m in CMS:
            gg=[0]*21
            for g,y in zip(H,O):
                for j,e in enumerate(m):gg[g[e]]+=prod(y[i] for i in m[:j]+m[j+1:])
            grads.append(gg)
        a1,a2=grads
        assert dot(a1,matvec(P,a1))==-(1536*X+2304*Y)/7
        assert dot(a1,matvec(P,a2))==-(288*X+1440*Y)/7-48*Z
        assert dot(a2,matvec(P,a2))==(2592*X+864*Y)/7+24*Z
        dval=[72*Z]+[sum(2*P[m[i]][m[j]]*orbval(O,tuple(e for k,e in enumerate(m) if k not in (i,j))) for i,j in combinations(range(6),2)) for m in FMS]
        assert dval==matvec(T,q)
    solve(qcols,[0,0,0]) # rank 3
    assert involution in G and tuple(involution[i] for i in involution)==tuple(range(21))
    print('group dimensions, rank, projector, quartic cuts, cubic Gram, derivative interpolation PASS')

def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def powp(a,n):
    b=[Q(1)]
    for _ in range(n):b=mul(b,a)
    return b

def add(a,b):return [x+y for x,y in zip(a,b)]
def scale(a,c):return [c*x for x in a]
def bern(a,n):return [sum(a[i]*Q(comb(j,i),comb(n,i)) for i in range(min(j+1,len(a)))) for j in range(n+1)]
def radialcoeff(U,V):
    assert dot(U,V)==0
    return [comb(3,j)*dot(U,U)**(3-j)*dot(V,V)**j for j in range(4)]

def family(U,V,n,d):
    assert [U[i] for i in involution]==U and [V[i] for i in involution]==[-v for v in V]
    coeff=[radialcoeff(U,V)]
    for m in FMS:
        c=[Q(0)]*7
        for g in H:c=add(c,prod_poly([[U[g[i]],V[g[i]]] for i in m]))
        assert all(c[j]==0 for j in (1,3,5))
        coeff.append(c[::2])
    basis=[mul(powp(d,3-j),powp(n,j)) for j in range(4)]
    return [[sum(c[j]*basis[j][i] for j in range(4)) for i in range(4)] for c in coeff]
def prod_poly(seq):
    a=[Q(1)]
    for b in seq:a=mul(a,b)
    return a

def check_arc(a,b,K,records,details=False):
    a,b=Q(a),Q(b);N=K+3;cols=[]
    w=[a,b-a];w2=mul(w,w)
    q=[[1,0,0],scale(w2,Q(1,4)),add([Q(a-1,3),Q(b-a,3),0],scale(w2,-Q(1,4)))]
    target=[v for r in T for v in bern([sum(r[j]*q[j][i] for j in range(3))/72 for i in range(3)],N)]
    for rec in records:
        k,u=rec[:2];U=matvec(B,u);assert 0<=k<=K
        if len(rec)==2:F=[[v,0,0,0] for v in vals(U,FMS,6)]
        else:
            v,n0,n1,d0,d1=rec[2:];V=matvec(B,v)
            n=[n0+n1*a,n1*(b-a)];d=[d0+d1*a,d1*(b-a)]
            assert min(n[0],sum(n),d[0],sum(d))>=0
            F=family(U,V,n,d)
        col=[]
        for f in F:
            z=[Q(0)]*(N+1)
            for j,c in enumerate(bern(f,3)):z[k+j]=c*Q(comb(K,k)*comb(3,j),comb(N,k+j))
            col.extend(z)
        cols.append(col)
    weights=solve(cols,target);assert min(weights)>0
    print('arc',a,b,'degree',K,'positive exact weights',len(weights),'all',len(target),'equations PASS')
    return (weights,cols,target) if details else weights

def check_corner(records,details=False):
    cols=[vals(matvec(B,u),FMS,6) for u in records]
    target=[v/72 for v in matvec(T,[Q(1),Q(1,7),-Q(3,7)])]
    w=solve(cols,target);assert min(w)>0
    print('corner, 12 independent sextic evaluations, 12 positive exact weights PASS')
    return (w,cols,target) if details else w

def main(path):
    data=json.loads(Path(path).read_text());check_geometry();check_corner(data['corner'])
    assert [r[:3] for r in data['arcs']]==[['-21/100','1/7',2],['1','7/6',1]]
    for rec in data['arcs']:check_arc(*rec)
    print('ALL EXACT CHECKS PASS')
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('heawood_certificate.json'))
