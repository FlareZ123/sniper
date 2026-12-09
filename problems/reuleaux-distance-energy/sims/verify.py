from math import isqrt
from itertools import permutations
from pathlib import Path
import json, sys,time,base64,zlib,struct,hashlib
from itertools import accumulate
T=10**18;W=10**12;S=10**40;P=tuple(permutations(range(3)))
if not __debug__: raise RuntimeError('Run without -O')
def ceil(a,b):
    assert b>0
    return -((-a)//b)
def sqroot(x): assert x>=0;return isqrt(x*S)
def sqrt_up(x):
    z=sqroot(x);return z+(z*z<x*S)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b];return (min(v)//S,ceil(max(v),S))
def square(a):
    l,h=a;return ((0 if l<=0<=h else min(l*l,h*h))//S,ceil(max(l*l,h*h),S))
def times(a,k):return (k*a[0],k*a[1]) if k>=0 else (k*a[1],k*a[0])
def div(a,b):
    assert b[0]>0
    return (min(x*S//y for x in a for y in b),max(ceil(x*S,y) for x in a for y in b))
def isum(x):
    out=(0,0)
    for a in x:out=add(out,a)
    return out
def num(k):return (k*S,k*S)
def norm2(v):return div(isum(map(square,v)),num(2))
def precompute(nodes,weights):
    root3=(isqrt(3*S*S),isqrt(3*S*S)+1)
    inv3=div(num(1),root3)
    allrows=[];other=[]
    for t,w in zip(nodes,weights):
        if w==0:continue
        x=(t*(S//T),)*2
        x2=square(x);denom=add(num(1),x2);q=times(mul(x,inv3),2)
        ys=(div(sub(sub(num(1),x2),q),denom),div(times(q,2),denom),div(sub(times(x2,2),q),denom))
        for p in P:
            y=tuple(ys[j] for j in p)
            A=norm2([sub(yi,num(k)) for yi,k in zip(y,(1,0,0))])
            B=times(mul(root3,y[1]),-2)
            C=norm2([sub(yi,num(k)) for yi,k in zip(y,(-1,0,2))])
            same=(p[2]==2) if t else (p[2]!=0)
            R=square(sub(num(1),norm2([sub(yi,num(k)) for yi,k in zip(y,(0,0,1))])))
            row=(*A,*B,*C,*R,w)
            allrows.append(row)
            if not same:other.append(row)
            else:assert R[0]==0
    return allrows,other
def qbounds(row,t,d):
    A0,A1,B0,B1,C0,C1,*_=row
    t2=t*t;d2=d*d
    lo=A0+B0*t//d+C0*t2//d2
    hi=A1+ceil(B1*t,d)+ceil(C1*t2,d2)
    assert hi>=0
    return max(0,lo),hi
def evalF(rows,t):
    acc=0
    for row in rows:
        w=row[-1];lo,hi=qbounds(row,t,T)
        acc+=w*(sqroot(lo) if w>=0 else sqrt_up(hi))
    return acc
def deriv_bound(rows,a,b):
    m=a+b;d=2*T;h=b-a
    k0=kp0=kp1=k2=0
    S2=S*S
    for row in rows:
        A0,A1,B0,B1,C0,C1,R0,R1,w=row
        q0,q1=qbounds(row,m,d)
        p0=B0+2*C0*m//d;p1=B1+ceil(2*C1*m,d)
        pmax=max(abs(p0),abs(p1))
        qmin=q0-ceil(pmax*h,d)
        if qmin<=0:return None
        sd0=sqroot(q0);sd1=sqrt_up(q1);sdmin=sqroot(qmin)
        if not sdmin:return None
        z0=R0*S2//(q1*sd1);z1=ceil(R1*S2,q0*sd0)
        k0+=w*(z1 if w>=0 else z0)
        n0=min(R0*p0,R0*p1,R1*p0,R1*p1)
        n1=max(R0*p0,R0*p1,R1*p0,R1*p1)
        den0=2*q0*q0*sd0;den1=2*q1*q1*sd1
        l=min((-3*n1*S2)//den0,(-3*n1*S2)//den1)
        u=max(ceil(-3*n0*S2,den0),ceil(-3*n0*S2,den1))
        kp0+=w*(l if w>=0 else u);kp1+=w*(u if w>=0 else l)
        pp=pmax+ceil(2*C1*h,d)
        den=qmin*qmin*sdmin
        k2+=abs(w)*(ceil(3*R1*C1*S2,den)+ceil(15*R1*pp*pp*S2,4*den*qmin))
    return max(0,k0+ceil(max(abs(kp0),abs(kp1))*h,d)+ceil(k2*h*h,2*d*d))
def verify(nodes,weights,verbose=True):
    assert len(nodes)==len(weights) and len(nodes)>1
    assert all(type(z) is int for z in nodes+weights)
    assert nodes[0]==0 and all(a<b for a,b in zip(nodes,nodes[1:]))
    assert nodes[-1]==2*T-isqrt(3*T*T)-1
    assert sum(weights)==0 and any(weights)
    rows,other=precompute(nodes,weights)
    start=time.monotonic();cache={};leaves=0;deep=0;gap=None;minval=None
    def F(t):
        if t not in cache:cache[t]=evalF(rows,t)
        return cache[t]
    stack=[(a,b,0) for a,b in zip(nodes[:-1],nodes[1:])]
    while stack:
        a,b,dep=stack.pop();deep=max(deep,dep)
        fa,fb=F(a),F(b);m=min(fa,fb)
        assert m>0,(a,b,fa,fb)
        upper=deriv_bound(other,a,b)
        if upper is not None and 8*T*T*m>upper*(b-a)**2:
            leaves+=1
            residual=8*T*T*m-upper*(b-a)**2
            gap=residual if gap is None else min(gap,residual)
            minval=m if minval is None else min(minval,m)
        else:
            mid=(a+b)//2
            assert a<mid<b and dep<30,(a,b,dep)
            stack.extend(((a,mid,dep+1),(mid,b,dep+1)))
        if verbose and leaves and leaves%100==0:print('checked',leaves,'remaining',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
    tv=sum(map(abs,weights))
    assert tv < 242000*W
    # The certificate has F >= 2e-8 and sqrt(1+t*t) < 2.
    assert gap*10**8 >= 96*W*S*T*T
    # Tail: U(last) >= F(last)/2 and arc displacement <= 2/T.
    assert (F(nodes[-1])*T-24*S*tv)*10**8 >= 12*W*S*T
    print('PASS',{'nodes':len(nodes),'intervals':leaves,'max_depth':deep,'min_endpoint_F':minval/(6*W*S),'uniform_F_lower':gap/(48*W*S*T*T),'last_F':F(nodes[-1])/(6*W*S),'TV':sum(map(abs,weights))/W,'elapsed':time.monotonic()-start},flush=True)
    return leaves,gap
def load_certificate(folder):
    raw=zlib.decompress(base64.b64decode(''.join((folder/f'witness-{j}.b64').read_text() for j in range(6)),validate=True))
    assert hashlib.sha256(raw).hexdigest()=='44e1d70c29ba19e6a8b073ca244ae4825c1157db634e613e458d91fcf03cf767'
    a=struct.unpack('<2696q',raw)
    return list(accumulate(a[:1348])),list(a[1348:])
if __name__=='__main__':
    if len(sys.argv)>1:
        data=json.loads(Path(sys.argv[1]).read_text());verify(data['nodes'],data['weights'])
    else:verify(*load_certificate(Path(__file__).parent))
