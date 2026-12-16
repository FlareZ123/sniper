"""Exact necessary high-axis equations in the nonzero 1:3:5 branch.

Uses QQ (or an explicitly exploratory finite field), a constant-coefficient
triangular elimination, and monic division in b.  No CAS verdict is asserted
by generation.  Default: exact seven-order Singular input.
"""
import argparse
import json
from functools import lru_cache
from sympy import QQ, GF
from sympy.polys.rings import ring

parser = argparse.ArgumentParser()
parser.add_argument('--order', type=int, default=7, choices=range(3,8))
parser.add_argument('--prime', type=int, default=0)
parser.add_argument('--algorithm', choices=('std','slimgb','liftstd'), default='std')
parser.add_argument('--format', choices=('singular','json'), default='singular')
parser.add_argument('--saturate', action='store_true')
parser.add_argument('--output', required=True)
args = parser.parse_args()
K = QQ if not args.prime else GF(args.prime)
R,w,b,a,A,c,u,t = ring('w,b,a,A,c,u,t', K, order='lex')
zero,one = R.zero,R.one
basis=[]

def q(x):
    if not isinstance(x,type(one)):
        x=R(x)
    return x.rem(basis) if basis and x else x

def mul(*args):
    x=one
    for y in args:
        x=q(x*y)
        if not x:
            break
    return x

def coeff(f,g):
    i=R.gens.index(g)
    out=R.zero
    for m,c0 in f.items():
        if m[i]==1:
            mm=list(m); mm[i]=0; out[tuple(mm)]=c0
    return out

def lin_solve(f,var,expected):
    assert f.degree(var)==1,(f.degree(var),var)
    slope=coeff(f,var)
    assert slope.is_ground and slope and slope==R(expected),(var,slope,expected)
    val=q(-f.compose(var,zero)/slope.const())
    assert q(f.compose(var,val))==0
    return val

def get(seq,i):
    return seq[i] if 0<=i<len(seq) else zero

@lru_cache(None)
def arr(k,j,sgn):
    m=k+2*j; l=k//2
    return (m*(m-1),m-k*k,1-l*l-m,sgn*k*(m-1),sgn*l*m,-k*l)

def raw(k,r,n,v,ww,sgn=1):
    if n<0:
        return zero
    ans=zero
    for j in range(n+1):
        if not get(ww,j):
            continue
        W=arr(r,j,sgn)
        for i in range(n-j+1):
            if not get(v,i):
                continue
            V=arr(k,i,1); h=n-i-j
            g=(1-2*h)*(V[0]*W[1]+V[1]*W[0]+2*V[3]*W[3])
            if h>0:
                g+=2*h*(V[0]*W[2]+V[2]*W[0]+2*V[4]*W[4])
                g+=2*h*(2*h-1)*(V[1]*W[2]+V[2]*W[1]-2*V[5]*W[5])
            if g:
                ans+=mul(get(v,i),get(ww,j),g*get(e,h))
    return q(ans)

def determinant(n):
    return q(sum((mul(2*(i+1)*(2*i+1)*get(e,i+1),2*(j+1)*get(e,j+1),
                      (1-2*(n-i-j))*get(e,n-i-j))
                  for i in range(n+1) for j in range(n-i+1)),zero))

# Actual amplitudes: a(t), b * B(t), b*v*C(t); barred middle jets are
# unnormalized, so their elimination does not divide by conjugate(b).
e=[one,one/2]; aa=[one,a]; abar=[one,A]; cc=[one,c]; bb=[one,u]; bbar=[]
v=zero; P=[]

def sub_all(var,val):
    global v
    for seq in [e,aa,abar,cc,bb,bbar]:
        for i,f in enumerate(seq):
            if f.degree(var)>0:
                seq[i]=q(f.compose(var,val))
    if v.degree(var)>0:
        v=q(v.compose(var,val))

def set_last(seq,expr,expected):
    seq[-1]=lin_solve(expr,t,expected)

slopes={3:QQ(-5120,9),4:QQ(-4480,9),5:QQ(-14336,27),
        6:QQ(-1792,3),7:QQ(-2048,3)}
for n in range(2,args.order+1):
    if n>=3:
        bbar.append(w)
        j=n-1; abar.append(t)
        f=raw(2,2,j,abar,abar)+2*raw(6,2,j-2,bbar,aa,-1)
        if j==6:
            # Conjugate AB at order 2, slope -720 in conjugate(z).
            assert len(bbar)>=3
            Z0=q(raw(2,6,2,abar,bbar)/720)
            f+=2*mul(Z0,b,raw(10,6,j-6,[one],bb,-1))
        set_last(abar,q(f),-16*j*(j-1))
    e.append(t)
    f=raw(2,2,n-1,aa,abar,-1)+mul(b,raw(6,6,n-5,bb,bbar,-1))+16*determinant(n-1)
    set_last(e,q(f),64*n*n)
    aa.append(t)
    f=raw(2,2,n,aa,aa)+2*mul(b,raw(6,2,n-2,bb,abar,-1))+2*mul(b,v,raw(10,6,n-6,cc,bbar,-1))
    set_last(aa,q(f),-16*n*(n-1))
    cc.append(t); set_last(cc,raw(10,10,n,cc,cc),-720*n*(n-1))
    bb.append(t); set_last(bb,raw(6,10,n,bb,cc),-360*n*(n-1))
    if n==2:
        v=lin_solve(raw(2,6,n,aa,bb)+t*raw(10,2,n-2,cc,abar,-1),t,-720)
        # Explicit first-order gauge and shape identities, independently readable.
        assert e[2]==(3*A+3*a+1)/16
        assert aa[2]==(9*a*a-4*a-60*b)/4
        assert cc[2]==(210*A+210*a+121*c*c-124*c+70)/180
        assert bb[2]==(330*A+330*a-121*c*c+462*c*u-68*c-264*u+110)/540
        assert v==(480*A-18225*a*a+5670*a*u+5340*a+121500*b+121*c*c-462*c*u+68*c-816*u+160)/24300
    else:
        f=q(raw(2,6,n,aa,bb)+mul(v,raw(10,2,n-2,cc,abar,-1)))
        val=lin_solve(f,w,K(int(slopes[n].numerator))/K(int(slopes[n].denominator)))
        sub_all(w,val)
    f=q(mul(b,raw(6,6,n,bb,bb))+2*mul(v,raw(2,10,n,aa,cc)))
    if n==2:
        assert f.LM==(0,2,0,0,0,0,0) and f.LC==K(108000)
        basis=[f.monic()]
        for seq in [e,aa,abar,cc,bb,bbar]:
            for i,g in enumerate(seq):
                seq[i]=q(g)
        v=q(v)
    f=f.monic()
    assert all(m[0]==m[-1]==0 for m in f)
    P.append(f)
    degree=max(sum(m)+m[1] for m in f)
    print('order',n,'terms',len(f),'weighted_degree',degree,flush=True)

if not args.prime and args.order==7:
    assert [len(f) for f in P]==[46,116,328,711,1371,2384]
if args.saturate:
    # Any actual solution has b*v=z!=0; add a witness to this inequation.
    P.append(q(t*b*v-1))
if args.format=='json':
    with open(args.output,'w') as f:
        json.dump({'variables':['b','a','A','c','u','t'],
                   'polynomials':[str(p.as_expr()) for p in P]},f)
else:
    def sing(p):
        return str(p.as_expr()).replace('**','^')
    with open(args.output,'w') as f:
        if args.saturate:
            f.write('ring r=%d,(b,a,A,c,u,t),wp(2,1,1,1,1,1);\n'%args.prime)
        else:
            f.write('ring r=%d,(b,a,A,c,u),wp(2,1,1,1,1);\n'%args.prime)
        f.write('ideal I='+',\n'.join(sing(p) for p in P)+';\n')
        f.write('option(redSB);\n')
        if args.algorithm=='liftstd':
            f.write('matrix T; ideal G=liftstd(I,T); print("BASIS_SIZE"); size(G); '
                    'if (size(G)==1 && G[1]==1 && I*T==G) { print("UNIT_IDENTITY"); } '
                    'else { print("NO_UNIT_IDENTITY"); };\n')
        else:
            f.write('ideal G='+args.algorithm+'(I); print("BASIS_SIZE"); size(G); '
                    'if (size(G)==1 && G[1]==1) { print("UNIT_BASIS"); } '
                    'else { print("NO_UNIT_BASIS"); };\n')
        f.write('quit;\n')
