"""Exact piecewise-linear path certificates for paired four-term commonness.
Python 3 standard library only. Integer weights are in compressed companion data.
"""
from fractions import Fraction as Q
from math import floor,ceil,lcm
from functools import lru_cache
from pathlib import Path
import json,sys,zlib,base64,hashlib

def vertices(N,K,n,l,r):
    if n==K+1:low=(0,0);up=(1-4*K,K)
    else:low=(1-4*K,K);up=(4,-1)
    def f(p,t):return p[0]+p[1]*t
    ll,lr=f(low,l),f(low,r);ul,ur=f(up,l),f(up,r)
    assert ll<=ul and lr<=ur
    ps={low,up}
    ts=(l,l,r,r);ys=(ll,ul,lr,ur)
    def add(vals,make):
        a,b=min(vals),max(vals)
        for i in range(max(0,ceil(a*N)),min(N,floor(b*N))+1):ps.add(make(Q(i,N)))
        if a<=Q(1,2)<=b:ps.add(make(Q(1,2)))
    for j in range(n):
        ss=[y+j*(4-t) for t,y in zip(ts,ys)]
        add(ss,lambda x:(x-4*j,j))
        for k in range(4 if j<n-1 else 3):
            add([(s+k)/t for s,t in zip(ss,ts)],lambda x:(-k-4*j,x+j))
    for k in range(3):
        add([(y+t-3+k)/t for t,y in zip(ts,ys)],lambda x:(3-k,x-1))
    D=2*N
    assert all((a*D).denominator==1 and (b*D).denominator==1 for a,b in ps)
    ps=[(int(a*D),int(b*D)) for a,b in ps];assert len(set(ps))==len(ps)
    def at(p,t):return p[0]*t.denominator+p[1]*t.numerator
    A=sorted(ps,key=lambda p:(at(p,l),at(p,r)))
    R=sorted(ps,key=lambda p:(at(p,r),at(p,l)))
    ranks={p:i for i,p in enumerate(R)}
    seq=[ranks[p] for p in A]
    vs=set()
    for t,lo,hi in [(l,ll,ul),(r,lr,ur)]:
        vs.update((t,y) for p in ps if lo<=(y:=Q(at(p,t),D*t.denominator))<=hi)
    count=0
    def cross(i,j):
        nonlocal count
        a,b=A[i];c,d=A[j];t=Q(c-a,b-d)
        assert l<t<r
        y=Q(a+b*t,D)
        if f(low,t)<=y<=f(up,t):vs.add((t,y));count+=1
    def merge(ids):
        if len(ids)<2:return ids
        m=len(ids)//2;left=merge(ids[:m]);right=merge(ids[m:]);i=j=0;z=[]
        while i<len(left) and j<len(right):
            if seq[left[i]]<=seq[right[j]]:z.append(left[i]);i+=1
            else:
                for k in left[i:]:cross(k,right[j])
                z.append(right[j]);j+=1
        return z+left[i:]+right[j:]
    merge(list(range(len(A))))
    print('region',K,n,'lines',len(A),'inside crossings',count,'vertices',len(vs),flush=True)
    return sorted(vs)

def cert(N,W,l,r,vertices):
    scale=100000;S=10**9
    err=(r-l)/l*(max(W)-min(W))
    def lam(num,den):
        assert 0<=num<=den
        j,rem=divmod(min(num,den-num)*N,den)
        return W[j]*den+(W[min(j+1,len(W)-1)]-W[j])*rem
    den=scale*l.numerator**3;ln=l.denominator**3
    def det(d):
        a,b=1,d[0];assert b>0
        for c in d[1:]:a,b=b,c*b-den**2*a;assert b>0
        return b
    @lru_cache(maxsize=200000)
    def inv0(w):
        ds=[2*den+(2*scale-z)*ln for z in w];v=det(ds);ell=len(ds)
        def up(a,b):return -((-a)//b)
        return up(4*S*den*det(ds[1:]),v)+1,up(4*S*den**ell,v),up(4*S*den*det(ds[:-1]),v)+1
    def inv(p,qD,v,D,ell):
        C=p*qD
        return inv0(tuple((lam(v+k*D,C)+C-1)//C for k in range(ell)))
    C=8*(r*r+6*r-1)/(r-2)**2
    mn=None;minmu=None
    for t,y,n in vertices:
        p,q=t.numerator,t.denominator;D=lcm(q,y.denominator);Y=y.numerator*(D//y.denominator);qD=D//q;E=(4*q-p)*qD
        ss=[Y+j*E for j in range(n)]
        d=[((lam(v,D)*err.denominator-err.numerator*D)*S)//(scale*D*err.denominator) for v in ss];b=[0]*n;z=floor(n*C*S);off=[]
        for j,s in enumerate(ss[:-1]):
            a,c,f=inv(p,qD,s,D,4);d[j]-=a;d[j+1]-=f;off.append(-c);b[j]-=a-c;b[j+1]-=c-f;z-=a-2*c+f
        a,c,f=inv(p,qD,ss[-1],D,3);v=a+c;d[-1]-=v;b[-1]-=v;z-=v
        a,c,f=inv(p,qD,Y+D-E,D,3);v=f+c;d[0]-=v;b[0]+=v;z-=v
        for j in range(n):
            p=d[j];assert p>0,(t,y,n,j,p/S)
            if j+1<n:
                d[j+1]-=(off[j]**2+p-1)//p+1
                b[j+1]-=-((-off[j]*b[j])//p)
                z-=1
            z-=(b[j]**2+p-1)//p
            mn=p if mn is None else min(mn,p)
        assert z>0,(t,y,n,'mean',z/S)
        minmu=Q(z,n) if minmu is None else min(minmu,Q(z,n))
    print('PASS',l,r,'vertices',len(vertices),'min pivot lower',mn,'min mean normalized lower',minmu,'scale',S,flush=True)
    return mn,minmu

if __name__=='__main__':
    raw=zlib.decompress(base64.b64decode(Path(__file__).with_name('polygon-path-weights-agent34.b64').read_text()))
    assert hashlib.sha256(raw).hexdigest()=='3227ff8b3c7b56b6c8c875a4152ca8fb957dd6889e417f79e01c2d099caa3e65'
    cases,weights=json.loads(raw)
    expected=[6073,6928,6684,4781,5249,9425,12834,12706,21614,12631,10914]
    ids=list(range(len(cases))) if len(sys.argv)==1 else [int(i) for i in sys.argv[1:]]
    assert len(cases)==11 and Q(cases[0][0])==Q(3957,1000) and Q(cases[-1][1])==Q(1981,500)
    assert all(cases[i][1]==cases[i+1][0] for i in range(10))
    total=0
    for i in ids:
        a,b,N,j=cases[i];l,r=Q(a),Q(b);W=weights[j]
        assert len(W)==N//2+(2 if N%2 else 1) and min(W)>2*100000
        K=int(1/(4-(l+r)/2));assert K<=1/(4-l)<=1/(4-r)<=K+1
        vs=[]
        for n in (K,K+1):vs.extend((t,y,n) for t,y in vertices(N,K,n,l,r))
        assert len(vs)==expected[i]
        p,z=cert(N,W,l,r,vs);assert p>0 and z>0
        total+=len(vs)
    print('PASS',len(ids),'intervals;',total,'exact bordered matrices')
