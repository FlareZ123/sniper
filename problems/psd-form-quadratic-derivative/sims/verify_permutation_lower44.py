#!/usr/bin/env python3
"""Exact replay of A44's two lower-band moment families; Python stdlib only.

Reads lower_band44_data.b64.  No optimizer or floating arithmetic is used.
With --lean-out DIR, emit self-contained Lean shards that independently check
all polynomial identities, Bernstein signs and fixed moment equalities.
"""
from fractions import Fraction as F
from pathlib import Path
from math import comb, factorial, gcd, lcm
import argparse, base64, json, zlib

HERE=Path(__file__).resolve().parent
P0=(0,); P1=(1,)
def trim(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a) if a else P0

def add(a,b):
    return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def sc(c,a):return trim(c*x for x in a)
def sub(a,b):return add(a,sc(-1,b))
def mul(a,b):
    if a==P0 or b==P0:return P0
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:r[i+j]+=x*y
    return trim(r)
def ppow(a,n):
    r=P1
    for _ in range(n):r=mul(r,a)
    return r
def psum(xs):
    r=P0
    for x in xs:r=add(r,x)
    return r
def drop(a,k):
    assert all(x==0 for x in a[:k])
    return trim(a[k:])
def exact_div(a,b):
    assert b!=P0
    if a==P0:return P0
    r=list(a);q=[0]*max(1,len(a)-len(b)+1)
    while len(r)>=len(b) and any(r):
        n=len(r)-len(b); c,rem=divmod(r[-1],b[-1]);assert rem==0
        q[n]=c
        for i,x in enumerate(b):r[n+i]-=c*x
        r=list(trim(r))
    assert not any(r)
    return trim(q)

def det(a):
    """Fraction-free Bareiss determinant over Z[v], with row pivoting."""
    a=[list(r) for r in a];n=len(a);sign=1;prev=P1
    for k in range(n-1):
        pivot=next((i for i in range(k,n) if a[i][k]!=P0),None)
        if pivot is None:return P0
        if pivot!=k:a[k],a[pivot]=a[pivot],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j]=exact_div(sub(mul(p,a[i][j]),mul(a[i][k],a[k][j])),prev)
            a[i][k]=P0
        prev=p
    return sc(sign,a[-1][-1])

def raw7(w):
    """Seven times the raw moment target; B=v^2+w(1-v^4)/2, S=v^4/30."""
    assert w in (0,1)
    return [(210,), (1680+5040*w,0,10080,0,-5040*w), (0,0,0,10080),
      (201600+259200*w,0,518400,0,-259200*w),
      (25200+75600*w,0,151200,0,6720-75600*w),
      (0,0,0,748800),(0,0,0,504000),(114048000,),
      (24624000,0,0,0,1728000),(0,0,0,0,1036800),(5670000,0,0,0,1512000)]

def transform(a,w):
    a=list(map(trim,a))
    if w==0:
        a[4]=drop(sub(sc(8,a[4]),a[3]),2)
        a[6]=drop(sub(sc(12,a[6]),sc(5,a[5])),3)
    else:a[6]=drop(a[6],2)
    for i,k in ((2,2),(5,2),(9,4)):a[i]=drop(a[i],k)
    return a

def poly_basis(z,y):
    t,p3,p4,p5,p6=[psum(ppow(x,k) for x in y) for k in range(2,7)]
    return [ppow(z,6),mul(ppow(z,4),t),mul(ppow(z,3),p3),
      mul(ppow(z,2),ppow(t,2)),mul(ppow(z,2),p4),mul(mul(z,t),p3),
      mul(z,p5),ppow(t,3),mul(t,p4),ppow(p3,2),p6]

def moving_col(point,w):
    z0,z1,a,b,d=point
    assert len(a)==len(b)==len(d)==8 and sum(a)==sum(b)==sum(d)==0
    z=trim((z0,z1));y=[trim((8*x,j,k)) for x,j,k in zip(a,b,d)]
    return transform(poly_basis(z,y),w)

def bern_int_small(p):
    # positive common denominator 16^n*n! times Bernstein coefficient on [0,1/16]
    n=len(p)-1
    return [sum(p[k]*16**(n-k)*comb(i,k)*factorial(k)*factorial(n-k) for k in range(i+1)) for i in range(n+1)]

def moving_cert(w,points):
    assert len(points)==11
    A=list(map(list,zip(*(moving_col(p,w) for p in points))))
    b=[sc(8**6,p) for p in transform(raw7(w),w)]
    D=det(A); Ns=[det([[x if k!=j else bi for k,x in enumerate(row)] for row,bi in zip(A,b)]) for j in range(11)]
    assert D[0]!=0
    sign=1 if D[0]>0 else -1
    g=gcd(*(c for p in [D]+Ns for c in p));assert g>0
    D=tuple(sign*c//g for c in D);Ns=[tuple(sign*c//g for c in p) for p in Ns]
    # Direct identities: determinant computation is merely a way to find the certificate.
    assert all(psum(mul(a,n) for a,n in zip(row,Ns))==mul(D,t) for row,t in zip(A,b))
    assert all(min(bern_int_small(p))>0 for p in [D]+Ns)
    return D,Ns

def evalbasis(p):
    assert len(p)==9 and sum(p[1:])==0 and any(p)
    z,*y=p;t,p3,p4,p5,p6=[sum(a**k for a in y) for k in range(2,7)]
    return [z**6,z**4*t,z**3*p3,z*z*t*t,z*z*p4,z*t*p3,z*p5,t**3,t*p4,p3*p3,p6]

def fixed_cert(points,b):
    assert len(points)==11
    mat=list(map(list,zip(*(evalbasis(p) for p in points))))
    A=[[F(v) for v in row]+[F(b[i])] for i,row in enumerate(mat)]
    for j in range(11):
        p=next(k for k in range(j,11) if A[k][j]);A[j],A[p]=A[p],A[j]
        v=A[j][j];A[j]=[x/v for x in A[j]]
        for i in range(11):
            if i!=j:
                c=A[i][j];A[i]=[x-c*y for x,y in zip(A[i],A[j])]
    x=[row[-1] for row in A];assert min(x)>0
    den=lcm(*(a.denominator for a in x));ns=[int(a*den) for a in x]
    assert all(sum(a*n for a,n in zip(row,ns))==den*t for row,t in zip(mat,b))
    return den,ns

ANG=(0,2,3,4,4,5,5,6,6,6,6)
def near_poly(w):
    C=2 if w==0 else 8
    out=[]
    for a,p in zip(ANG,raw7(w)):
        m=[0]*5
        for k,c in enumerate(p):
            if c:
                assert (a-k)%2==0 and 0<=1+(a-k)//2<=4
                m[1+(a-k)//2]+=c
        H=sum(p);assert sum(m)==H
        q=[F(sum(m[i+1:]),C) for i in range(4)]
        q[0]+=H;out.append(trim(q))
    return out

def bern(p,a,b,n,i):
    return sum(F(c)*sum(F(comb(k,j)*comb(i,j),comb(n,j))*a**(k-j)*(b-a)**j for j in range(min(i,k)+1)) for k,c in enumerate(p))
def control(w,near,a,b,i):
    n=3 if near else 4;p=near_poly(w) if near else raw7(w)
    return [bern(q,a,b,n,i) for q in p]

def lean_rat(x):
    x=F(x);return f'({x.numerator}/{x.denominator} : Rat)'
def lean_list(xs):
    if isinstance(xs,(list,tuple)):return '['+', '.join(map(lean_list,xs))+']'
    return str(xs)

def main():
    pa=argparse.ArgumentParser();pa.add_argument('--lean-out',type=Path);pa.add_argument('--data',type=Path,default=HERE/'lower_band44_data.b64');args=pa.parse_args()
    data=json.loads(zlib.decompress(base64.b64decode(args.data.read_text())))
    assert len(data['moving'])==2 and len(data['middle'])==12 and len(data['near'])==2
    declarations=[]; moving_decls=[]
    for w,points in enumerate(data['moving']):
        D,Ns=moving_cert(w,points)
        print('moving',w,'degrees',len(D)-1,[len(p)-1 for p in Ns], 'positive Bernstein signs',sum(map(len,[D]+Ns)))
        if args.lean_out:
            ps=[[[p[0],p[1]],p[2],p[3],p[4]] for p in points]
            # Split sign and polynomial-identity checks to limit kernel recursion.
            defs=(f'def pts{w} : List (List (List Int)) := {lean_list(ps)}\n'
              f'def den{w} : Poly := {lean_list(D)}\n'
              f'def nums{w} : List Poly := {lean_list(Ns)}\n')
            checks=[f'theorem points{w} : (pts{w}.all (validMoving {w})) = true := by decide +kernel\n#print axioms points{w}\n']
            for j in range(12):
                pol=f'den{w}' if j==0 else f'nums{w}[{j-1}]!'
                checks.append(f'theorem sign{w}_{j} : positiveSmall ({pol}) = true := by decide +kernel\n#print axioms sign{w}_{j}\n')
            for j in range(11):
                checks.append(f'theorem row{w}_{j} : checkMovingRow {w} pts{w} den{w} nums{w} {j} = true := by decide +kernel\n#print axioms row{w}_{j}\n')
            moving_decls.append((defs,checks))
    count=0
    for near,key in ((False,'middle'),(True,'near')):
        for w in (0,1):
            cells=[c for c in data[key] if c['w']==w];cells.sort(key=lambda c:F(c['a']))
            expected=F(1) if near else F(1,16)
            for cell in cells:
                a,b=F(cell['a']),F(cell['b']);assert a==expected and a<b;expected=b
                n=3 if near else 4;assert len(cell['points'])==n+1
                for i,points in enumerate(cell['points']):
                    tgt=control(w,near,a,b,i);den,nums=fixed_cert(points,tgt);count+=1
                    if args.lean_out:
                        declarations.append(f'theorem ctrl{count} : checkFixed (control {w} {str(near).lower()} {lean_rat(a)} {lean_rat(b)} {i}) {lean_list(points)} {lean_list(nums)} {den} = true := by decide +kernel\n#print axioms ctrl{count}\n')
            assert expected==(F(1024,961) if near else F(31,32))
    assert count==68
    print('fixed',count,'cubatures,',11*count,'exact equations; both complete covers PASS')
    if args.lean_out:
        args.lean_out.mkdir(parents=True,exist_ok=True)
        template=(HERE/'PermLower44.lean.in').read_text()
        for w,(defs,checks) in enumerate(moving_decls):
            for j in range(0,len(checks),3):
                (args.lean_out/f'Moving{w}_{j//3}.lean').write_text(template+'\n'+defs+'\n'+'\n'.join(checks[j:j+3])+'\nend PermLower44\n')
        for j in range(0,len(declarations),8):
            (args.lean_out/f'Fixed{j//8}.lean').write_text(template+'\n'+'\n'.join(declarations[j:j+8])+'\nend PermLower44\n')

if __name__=='__main__':main()
