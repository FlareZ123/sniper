#!/usr/bin/env python3
"""Exact partial S5 all-strict-weight cover proof. See associated manuscript.
The companion C++ GMP executable is built in a temporary directory.
Usage: python3 lascoux-s5-partial-agent119.py [min_residual_degree max_residual_degree]
"""
import itertools as it
import math,time,sys,runpy,subprocess,tempfile
from pathlib import Path
from sympy import QQ
HERE=Path(__file__).resolve().parent
_data=runpy.run_path(str(HERE/'lascoux-uniform-threshold-agent119.py'))
N,R,G,dimensions,left_edges=(_data[k] for k in ('N','R','G','dimensions','left_edges'))
def deg(p):return max(map(sum,p),default=-1)

def scaled_shift(p,k,shift):
    # p(k*(A+a), ...), exact binomial expansion
    out=R.zero
    for mon,c in p.items():
        c=c*k**sum(mon)
        if not c:continue
        for m in it.product(*(range(e+1) for e in mon)):
            v=c
            for e,j,s in zip(mon,m,shift):v*=math.comb(e,j)*s**(e-j)
            if v:out[m]=out.get(m,QQ(0))+v
    out.strip_zero();return out

def T(p,shift=(1,1,1,1)):
    vals=[scaled_shift(p,j,shift) for j in range(deg(p)+1)]
    return [sum(((-1)**(j-i)*math.comb(j,i)*vals[i] for i in range(j+1)),R.zero) for j in range(len(vals))]

def W(p,shift=(1,1,1,1)):
    vals=[scaled_shift(p,j,shift) for j in range(deg(p)+1)]
    return [sum(((-1)**j*math.comb(len(vals),j)*vals[m-j] for j in range(m+1)),R.zero) for m in range(len(vals))]

def nonnegative(p):return all(v>=0 for v in p.values())

def bez(f,g):
    d=len(g)-1;M=[[R.zero for j in range(d)] for i in range(d)];ff=f+[R.zero]*(len(g)-len(f))
    for i in range(d+1):
        for j in range(i):
            z=g[i]*ff[j]-g[j]*ff[i]
            for r in range(i-j):M[i-1-r][j+r]+=z
    return M

def leading(M):
    d=len(M);out=[];A=[r[:] for r in M];prev=R.one
    for k in range(d):
        pivot=A[k][k];out.append(pivot)
        if not pivot:return out
        for i in range(k+1,d):
            for j in range(i,d):
                A[i][j]=(pivot*A[i][j]-A[i][k]*A[k][j]).exquo(prev)
                A[j][i]=A[i][j]
        prev=pivot
    return out

def determinant(M):
    d=len(M);out=R.zero
    for p in it.permutations(range(d)):
        sign=(-1)**sum(p[i]>p[j] for i in range(d) for j in range(i+1,d));v=R.one
        for i,j in enumerate(p):v*=M[i][j]
        out+=sign*v
    return out

def fmt(w):return ''.join(str(i+1) for i in w)
def rev(w):return tuple(N-1-i for i in w[::-1])

def certify_edge(p,q,detail=False):
    common=p.gcd(q);u,v=p.exquo(common),q.exquo(common)
    f,g=T(u),T(v);assert len(g)==len(f)+1
    assert f[-1].get((0,)*4,0)>0 and g[-1].get((0,)*4,0)>0
    M=bez(f,g);D=leading(M)
    flags=[bool(z) and nonnegative(z) for z in D]
    return common,flags,[len(z) for z in D]

def check_factors(common):
    assert common.get((0,)*4,0)>0
    for q,m in common.factor_list()[1]:
        d=deg(q);h=W(q)
        if not all(nonnegative(z) for z in h) or h[0].get((0,)*4,0)<=0:return False
        if d==2 and not nonnegative(h[1]**2-4*h[0]*h[2]):return False
        if d>2:return False
    return True


def evalp(p,point):
 return sum((c*math.prod(x**a for x,a in zip(point,m)) for m,c in p.items()),QQ(0))

def pd_at(M,point):
 d=len(M);a=[[evalp(p,point) for p in row] for row in M]
 prev=QQ(1)
 for k in range(d):
  pivot=a[k][k]
  if pivot<=0:return False
  for i in range(k+1,d):
   for j in range(i,d):a[i][j]=a[j][i]=(pivot*a[i][j]-a[i][k]*a[k][j])/prev
  prev=pivot
 return True

def kronecker(M,exe,filename,timeout=300):
 d=len(M);ng=R.ngens;ps=list(it.permutations(range(d)))
 bounds=[]
 for k in range(ng):
  arr=[[max((m[k] for m in M[i][j]),default=-999999) for j in range(d)] for i in range(d)]
  bounds.append(max(sum(arr[i][j] for i,j in enumerate(p)) for p in ps))
 if any(b<0 for b in bounds):return 'ZERO_DEGREE_BOUND'
 # A common positive denominator clears every entry, preserving determinant sign.
 D=math.lcm(*(int(x.denominator) for row in M for p in row for x in p.values()))
 mat=[[{m:int(c*D) for m,c in p.items()} for p in row] for row in M]
 norm=[[sum(abs(c) for c in p.values()) for p in row] for row in mat]
 # Leibniz L1 bound, exact (sharper than d! * maxnorm^d).
 bound=sum(math.prod(norm[i][j] for i,j in enumerate(p)) for p in ps)
 if bound==0:return 'ZERO_NORM'
 # Include each entry's norm, for safe coefficient packing even if sparse zero rows.
 bound=max(bound,max(max(row) for row in norm))
 b=(bound.bit_length()+1+7)//8;mult=[1]
 for k in range(ng-1):mult.append(mult[-1]*(bounds[k]+1))
 slots=math.prod(x+1 for x in bounds)
 # The final determinant degree bound need not bound arbitrary unused entries.
 # In this symmetric Bezout setting all entries fit; assert before packing.
 with open(filename,'w') as f:
  print(d,b,slots,file=f)
  for i in range(d):
   for j in range(i,d):
    p=mat[i][j];print(len(p),file=f)
    for m,c in p.items():
     assert all(x<=y for x,y in zip(m,bounds))
     print(sum(x*y for x,y in zip(m,mult)),c,file=f)
 print('packed bounds',bounds,'bytes',b,'MB',round(b*slots/1e6,1),flush=True)
 with open(filename,'r') as f:
  r=subprocess.run([str(exe)],stdin=f,capture_output=True,text=True,timeout=timeout)
 if r.returncode:raise RuntimeError((r.returncode,r.stdout,r.stderr))
 return r.stdout.strip()



# Exactly eight additional degree-five symmetry representatives passed the
# unshifted (all strict gaps >=1) determinant test in this checkpoint.
EXTRA={('24513','25413'),('24513','34512'),('25341','25431'),('25341','35241'),
       ('34251','35241'),('34251','43251'),('34512','43512'),('34521','43521')}
EXCEPTION={('25143','35142'),('43251','53241')}

def psd_numeric(M):
    n=len(M);a=[r[:] for r in M]
    for k in range(n):
        pivot=a[k][k]
        if pivot<0:return False
        if pivot==0:
            if any(a[k][j] for j in range(k+1,n)):return False
            continue
        for i in range(k+1,n):
            for j in range(i,n):a[i][j]=a[j][i]=a[i][j]-a[i][k]*a[k][j]/pivot
    return True

def staircase(P):
    h={}
    for w,p in P.items():
        f=[z.get((0,)*4,QQ(0)) for z in W(p)]
        while len(f)>1 and f[-1]==0:f.pop()
        assert f[0]==1 and all(z>=0 for z in f)
        h[w]=[R.from_dict({(0,)*4:z}) if z else R.zero for z in f]
    for w,v in left_edges(P):
        f,g=h[w],h[v];assert len(g) in (len(f),len(f)+1)
        M=bez(f,g);assert psd_numeric([[z.get((0,)*4,QQ(0)) for z in row] for row in M]),(w,v)
    print('staircase: all 240 exact PSD cover checks PASS',flush=True)

def verify(P,lo=1,hi=5):
    assert len(P)==120 and len(list(left_edges(P)))==240
    # Nonnegative full H coefficients ensure interval-rootedness of T once
    # its real-rootedness is certified, even if a reduced factor is outside.
    assert all(all(nonnegative(z) for z in W(p)) for p in P.values())
    staircase(P)
    count=0;seen_extra=set();seen_exception=set()
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'det';inputpath=Path(tmp)/'input.txt'
        subprocess.run(['g++','-O3','-std=c++17',str(HERE/'lascoux-kronecker-det-agent119.cpp'),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
        for w,v in left_edges(P):
            if (w,v)>(rev(w),rev(v)):continue
            assert (w,v)!=(rev(w),rev(v))
            c=P[w].gcd(P[v]);p,q=P[w].exquo(c),P[v].exquo(c);d=deg(q);pair=(fmt(w),fmt(v))
            if not lo<=d<=hi or (d>4 and pair not in EXTRA):continue
            assert d==deg(p)+1 and check_factors(c)
            if pair in EXTRA:seen_extra.add(pair)
            if pair in EXCEPTION:
                seen_exception.add(pair)
                shifts=[tuple(2 if i==j else 1 for i in range(4)) for j in range(4)]
            else:shifts=[(1,)*4]
            for sh in shifts:
                f,g=T(p,sh),T(q,sh)
                assert f[-1].get((0,)*4,0)>0 and g[-1].get((0,)*4,0)>0
                assert nonnegative(f[-1]) and nonnegative(g[-1])
                M=bez(f,g)
                if d<=3:
                    D=leading(M);assert len(D)==d and all(z and nonnegative(z) for z in D),(pair,sh)
                else:
                    assert pd_at(M,(1,)*4)
                    result=kronecker(M,exe,inputpath)
                    assert result.startswith('POSITIVE_CERTIFICATE'),(pair,sh,result)
            count+=1
            print('PASS',d,*pair,flush=True)
    if lo<=4<=hi:assert seen_exception==EXCEPTION
    if lo<=5<=hi:assert seen_extra==EXTRA
    expected=sum(n for d,n in [(1,18),(2,21),(3,28),(4,26),(5,8)] if lo<=d<=hi)
    assert count==expected,(count,expected)
    print('PASS',2*count,'all-strict-weight left covers, counting reversal symmetry',flush=True)

if __name__=='__main__':
    lo,hi=(map(int,sys.argv[1:3]) if len(sys.argv)>1 else (1,5))
    verify(dimensions(10),lo,hi)
