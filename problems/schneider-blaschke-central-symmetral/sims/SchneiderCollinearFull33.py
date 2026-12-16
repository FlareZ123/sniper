"""Exact complexified 1:3:5 nonzero-middle jet ideal.
Produces a Singular input script over QQ, or a JSON coefficient list.
The branch assumptions are b0 != 0 and conjugate(b0) != 0.
The polynomials are necessary only. No Groebner claim is made by this generator.
"""
import argparse,json
from sympy.polys.rings import ring
from sympy import QQ

parser=argparse.ArgumentParser()
parser.add_argument('--order',type=int,default=8,choices=range(2,9))
parser.add_argument('--format',choices=('singular','json'),default='singular')
parser.add_argument('--algorithm',choices=('std','slimgb','liftstd'),default='std')
parser.add_argument('--output',required=True)
args=parser.parse_args()
R,*x=ring('a A c C u U b B X',QQ)
a1,A1,c1,C1,u,U,b0,B0,X=x
star=(1,0,3,2,5,4,7,6,8)
def conj(p): return R.from_dict({tuple(m[j] for j in star):v for m,v in p.items()})
a=[R.one,a1]; A=[R.one,A1]; b=[b0,b0*u]; B=[B0,B0*U]; c=[R.one,c1]; C=[R.one,C1]
e=[R.one,QQ(1,2)*R.one]

def mat(k,n,v,sgn):
    m=k+2*n; l=k//2
    return (m*(m-1)*v,(m-k*k)*v,(1-l*l-m)*v,sgn*k*(m-1)*v,sgn*l*m*v,-k*l*v)
def gauge(n):
    return (2*(n+1)*(2*n+1)*e[n+1],2*(n+1)*e[n+1],(1-2*n)*e[n])
def raw(k,r,n,v,w,sign=1):
    if n<0:return R.zero
    result=R.zero
    for j in range(n+1):
        for i in range(n-j+1):
            h=n-i-j;V=mat(k,i,v[i],1);W=mat(r,j,w[j],sign)
            result+=(1-2*h)*e[h]*(V[0]*W[1]+V[1]*W[0]+2*V[3]*W[3])
            if h>0:
                G=gauge(h-1)
                result+=G[1]*(V[0]*W[2]+V[2]*W[0]+2*V[4]*W[4])
                result+=G[0]*(V[1]*W[2]+V[2]*W[1]-2*V[5]*W[5])
    return result
def det(n):
    return sum((gauge(i)[0]*gauge(j)[1]*gauge(n-i-j)[2]
                for i in range(n+1) for j in range(n+1-i)),R.zero)
def linear(p,v):
    c=p.compose(v,R.zero);l=(p-c).exquo(v)
    assert l.is_ground and l!=0,(v,l)
    return -c/l.const()
def solve(arr,fn,bar=None):
    arr.append(X);arr[-1]=linear(fn(),X)
    if bar is not None:bar.append(conj(arr[-1]))
    assert fn()==0
def primitive(p):
    return R.from_dict(p.clear_denoms()[1].primitive()[1])
res=[];z=Z=R.zero
for n in range(2,args.order+1):
    solve(e,lambda:raw(2,2,n-1,a,A,-1)+raw(6,6,n-5,b,B,-1)+z*Z*raw(10,10,n-9,c,C,-1)+16*det(n-1))
    assert conj(e[-1])==e[-1]
    solve(a,lambda:raw(2,2,n,a,a)+2*raw(6,2,n-2,b,A,-1)+2*z*raw(10,6,n-6,c,B,-1),A)
    solve(c,lambda:raw(10,10,n,c,c),C)
    solve(b,lambda:raw(6,10,n,b,c),B)
    if n==2:
        z=linear(raw(2,6,n,a,b)+X*raw(10,2,n-2,c,A,-1),X);Z=conj(z)
    else:
        q=primitive((raw(2,6,n,a,b)+z*raw(10,2,n-2,c,A,-1)).exquo(b0));res.extend([q,conj(q)])
    q=primitive((raw(6,6,n,b,b)+2*z*raw(2,10,n,a,c)).exquo(b0));res.extend([q,conj(q)])
assert all(m[-1]==0 for p in res for m in p)
assert len(res)==4*args.order-6
if args.order==8:
    assert [len(p) for p in res[::2]]==[46,30,104,70,218,154,451,327,880,655,1656,1249,2964]
with open(args.output,'w') as f:
    if args.format=='json':
        json.dump({'variables':['a','A','c','C','u','U','b','B'],
                   'polynomials':[str(p.as_expr()) for p in res]},f)
    else:
        f.write('ring r=0,(b,B,a,A,c,C,u,U),wp(2,2,1,1,1,1,1,1);\n')
        f.write('ideal I='+',\n'.join(str(p.as_expr()).replace('**','^') for p in res)+';\n')
        f.write('option(redSB);\n')
        if args.algorithm=='liftstd':
            f.write('matrix T; ideal G=liftstd(I,T); print("BASIS_SIZE"); size(G); '
                    'print("IDENTITY_CHECK"); I*T==G; '
                    'if (size(G)==1 && G[1]==1 && I*T==G) { print("EXACT_UNIT_IDENTITY"); } '
                    'else { print("NO_UNIT_IDENTITY"); };\n')
        else:
            f.write('ideal G='+args.algorithm+'(I); print("BASIS_SIZE"); size(G); '
                    'if (size(G)==1 && G[1]==1) { print("EXACT_UNIT_BASIS"); } '
                    'else { print("NO_UNIT_BASIS"); };\n')
        f.write('quit;\n')
