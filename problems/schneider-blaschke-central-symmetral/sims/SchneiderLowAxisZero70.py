"""Exact low-axis b_0=0 exclusion for the collinear 1:3:5 branch.

Uses only arithmetic in Q(sqrt(154))[z,Z,c,C,w]. The other root of the
initial quadratic is handled by the field automorphism sqrt(154)->-sqrt(154).
No numerical roots or modular inference are used.
"""
from functools import lru_cache
from sympy import QQ, sqrt
from sympy.polys.rings import ring

K = QQ.algebraic_field(sqrt(154))
R, z, Z, c, C, w = ring('z,Z,c,C,w', K, order='lex')
zero, one = R.zero, R.one
h = R(K.from_sympy((12 + sqrt(154))/10))
assert 10*h*h - 24*h - 1 == 0
assert 4*h - 1 and 10*h + 25
q = (10*h + 25)/(4*h - 1)
e = [one, one/2, (h*h-h)/2]
a, A = [one,h], [one,h]
b, B = [zero,q], [zero,q]  # divide actual middle by z,Z
f, F = [one,c], [one,C]    # divide actual highest by z,Z
assert 2*h*h - 16*h + 16*e[2] - 1 == 0

def get(seq, j):
    return seq[j] if 0 <= j < len(seq) else zero

@lru_cache(None)
def arr(k, j, sgn):
    m, l = k+2*j, 2*k  # opposite axis: transverse k, longitudinal 2k
    return (m*(m-1), m-k*k, 1-l*l-m, sgn*k*(m-1), sgn*l*m, -k*l)

def raw(k, r, n, V, W, sgn=1):
    if n < 0:
        return zero
    ans = zero
    for j in range(n+1):
        if not get(W,j):
            continue
        for i in range(n-j+1):
            if not get(V,i):
                continue
            h0=n-i-j
            v,u=arr(k,i,1),arr(r,j,sgn)
            g=(1-2*h0)*(v[0]*u[1]+v[1]*u[0]+2*v[3]*u[3])
            g+=2*h0*(v[0]*u[2]+v[2]*u[0]+2*v[4]*u[4])
            g+=2*h0*(2*h0-1)*(v[1]*u[2]+v[2]*u[1]-2*v[5]*u[5])
            if g:
                ans += g*e[h0]*get(V,i)*get(W,j)
    return ans

def det(n):
    if n < 0:
        return zero
    return sum((2*(i+1)*(2*i+1)*get(e,i+1)*2*(j+1)*get(e,j+1)
                *(1-2*(n-i-j))*get(e,n-i-j)
                for i in range(n+1) for j in range(n-i+1)),zero)

def solve(p, slope):
    assert p.degree(w)==1 and p.diff(w)==R(K(slope)), (p.degree(w),p.diff(w),slope)
    val=-p.compose(w,zero)/K(slope)
    assert p.compose(w,val)==0
    return val

def step(n):
    if n>=3:
        e.append(w)
        e[-1]=solve(raw(1,1,n,a,A,-1)+z*Z*raw(3,3,n-2,b,B,-1)
                    +z*Z*raw(5,5,n-4,f,F,-1)+16*det(n-1),32*n*n)
    for high in (f,F):
        high.append(w)
        high[-1]=solve(raw(5,5,n,high,high),-160*n*(n-1))
    for mid,high in ((b,f),(B,F)):
        mid.append(w)
        mid[-1]=solve(raw(3,5,n,mid,high),-80*n*(n-1))
    for low,mid,high,top in ((a,b,f,z),(A,B,F,Z)):
        low.append(w)
        low[-1]=solve(top*raw(3,3,n,mid,mid)+2*raw(1,5,n,low,high),-160*n*(n-1))
    return [raw(1,3,n,a,b)+raw(5,1,n-1,f,A,-1),
            raw(1,3,n,A,B)+raw(5,1,n-1,F,a,-1),
            raw(1,1,n,a,a)+2*z*raw(3,1,n-1,b,A,-1)+2*z*Z*raw(5,3,n-3,f,B,-1),
            raw(1,1,n,A,A)+2*Z*raw(3,1,n-1,B,a,-1)+2*z*Z*raw(5,3,n-3,F,b,-1)]

def solve2(p, q0, x, y):
    a11,a12,a21,a22=p.diff(x),p.diff(y),q0.diff(x),q0.diff(y)
    assert all(v.is_ground for v in (a11,a12,a21,a22))
    D=a11*a22-a12*a21
    assert D.is_ground and D
    r1=-p.compose([(x,zero),(y,zero)])
    r2=-q0.compose([(x,zero),(y,zero)])
    X=(a22*r1-a12*r2)/D.const()
    Y=(a11*r2-a21*r1)/D.const()
    assert p.compose([(x,X),(y,Y)])==q0.compose([(x,X),(y,Y)])==0
    return X,Y,D

if __name__=='__main__':
    assert all(p==0 for p in step(2))
    P3=step(3)
    assert [len(p) for p in P3]==[5,5,5,5]
    cc,CC,D1=solve2(P3[2],P3[3],c,C)
    assert D1==R(K.from_sympy((174309504+13873152*sqrt(154))/3125))
    print('first determinant',D1.as_expr())
    sub=[(c,cc),(C,CC)]
    p,q0=[p.compose(sub) for p in P3[:2]]
    for seq in (e,a,A,b,B,f,F):
        for i,v in enumerate(seq):
            seq[i]=v.compose(sub)
    zz,ZZ,D2=solve2(p,q0,z,Z)
    assert D2==R(K.from_sympy((665753760972956633600000-53641872724743923200000*sqrt(154))/1214143858269))
    assert zz.is_ground and ZZ.is_ground and zz==ZZ and zz
    print('second determinant',D2.as_expr())
    print('forced z=Z',zz.as_expr())
    pn=step(4)
    val=pn[2].compose([(z,zz),(Z,ZZ)])
    assert val.is_ground and val
    expected=56751115675902612961679*sqrt(154)/49006155206361937500 + QQ(2156848571620288042906039,147018465619085812500)
    assert val==R(K.from_sympy(expected))
    print('nonzero order-four frequency-two residual',val.as_expr())
    print('EXACT_OPPOSITE_AXIS_ZERO_EXCLUSION')
