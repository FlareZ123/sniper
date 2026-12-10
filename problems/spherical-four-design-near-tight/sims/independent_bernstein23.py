"""Independent exact continuous certificate replay for A107 d=7.
Uses polynomial Bernstein positivity and the squared Gram determinant, not
A107's derivative interval lower bound or square-root phase range check.
All interval endpoints and polynomial computations are integers or Fractions.
"""
from fractions import Fraction as F
from math import comb, isqrt, lcm
from pathlib import Path
import hashlib, json, time

D0=1<<28
D=1<<60
KEYS=[(-1,1),(-1,2),(-1,3),(1,6),(1,7),(1,8)]
PAIRS=[(0,0),(0,1),(0,2),(1,1),(0,3),(1,2),(0,4),(1,3),(2,2)]

def check(x,msg):
    if not x: raise RuntimeError(msg)

def ceildiv(n,d):return -((-n)//d)
def floor_scaled(x,d=D):return x.numerator*d//x.denominator
def ceil_scaled(x,d=D):return ceildiv(x.numerator*d,x.denominator)
def outward(a,b):return floor_scaled(F(a)),ceil_scaled(F(b))
def mul(x,y):
    v=[a*b for a in x for b in y]
    return min(v)//D,ceildiv(max(v),D)
def sq(x):
    a,b=x; aa=a*a; bb=b*b
    return (0 if a<=0<=b else min(aa,bb)//D),ceildiv(max(aa,bb),D)
def minus(x,y):return x[0]-y[1],x[1]-y[0]
def overlap(x,y):return max(x[0],y[0])<=min(x[1],y[1])

def ybox(s,l,h):
    low=F(70-36*h,63); high=F(70-36*l,63)
    a=isqrt(floor_scaled(low,D0*D0)); b=isqrt(floor_scaled(high,D0*D0))
    if F(b*b,D0*D0)<high:b+=1
    check(F(a*a,D0*D0)<=low<=high<=F(b*b,D0*D0),'sqrt enclosure')
    a*=D//D0;b*=D//D0
    return (a,b) if s==1 else (-b,-a)

def phase_iv(y):
    l,h=sq(y)
    return max(-D,(70*D-63*h)//36),min(D,ceildiv(70*D-63*l,36))

def phase_possible(h,y,z):
    if h==(-D,D):return True
    u,v=phase_iv(y),phase_iv(z)
    if u[0]>u[1] or v[0]>v[1]:return False
    lhs=sq(minus(h,mul(u,v)))
    rhs=mul(minus((D,D),sq(u)),minus((D,D),sq(v)))
    # det Gram=0 iff (h-uv)^2=(1-u^2)(1-v^2).
    return overlap(lhs,rhs)

def q(s,c):return c-(2 if s==-1 else 7)
def coefficients(w,s,t,c,d):
    P=[[0]*5 for _ in range(5)]
    for (i,j),v in zip(PAIRS,w):
        P[i][j]=v;P[j][i]=v
    P[0][0]+=w[9]*(s+t)+w[10]*(s==t==-1)
    if w[11]: P[0][0]+=w[11]*(q(s,c)+q(t,d))
    return P

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def powers(x):
    # Bernstein coeffs of X^i on [l/D,h/D], elevated to degree 4,
    # scaled by the common positive denominator 12*D^4.
    l,h=x; L=[l**i for i in range(5)];H=[h**i for i in range(5)]
    return [[12//C(4,i)*D**(4-i)*sum(C(j,k)*C(4-j,i-k)*L[i-k]*H[k] for k in range(i+1)) for j in range(5)] for i in range(5)]

def bern2(P,x,y):
    U,V=powers(x),powers(y)
    T=[[sum(P[i][l]*U[i][j] for i in range(5)) for l in range(5)] for j in range(5)]
    return tuple(tuple(sum(T[j][l]*V[l][k] for l in range(5)) for k in range(5)) for j in range(5))

def bern1(P,x):
    U=powers(x)
    return tuple(sum(P[i]*U[i][j] for i in range(5)) for j in range(5))

def split1(b):
    # de Casteljau midpoint, scale both child nets by 2^4.
    l=[b[0]*16];r=[b[-1]*16];v=b
    for k in range(1,5):
        v=[a+b for a,b in zip(v,v[1:])]
        l.append(v[0]*(1<<(4-k)));r.append(v[-1]*(1<<(4-k)))
    return tuple(l),tuple(r[::-1])

def split2(B,axis):
    if axis==0:
        l,r=split2(tuple(zip(*B)),1)
        return tuple(zip(*l)),tuple(zip(*r))
    lr=[split1(row) for row in B]
    return tuple(x[0] for x in lr),tuple(x[1] for x in lr)

def half(x):
    a,b=x;check((a+b)%2==0,'nonexact midpoint')
    m=(a+b)//2;return (a,m),(m,b)

def verify_domain(w,h,allowed,maxboxes=2000000):
    count=pos=impossible=0;deep=0
    # Merge same-sign phase intervals when no count-dependent term remains.
    if w[11]==0:
        v=[]
        for s in (-1,1):
            for l,r in sorted((l,r) for t,c,l,r in allowed if t==s):
                if v and v[-1][0]==s and l<=v[-1][3]:
                    a,b,c,d=v[-1];v[-1]=(a,b,c,max(d,r))
                else:v.append((s,0,l,r))
        allowed=v
    for k,(s,c,l,r) in enumerate(allowed):
        x=ybox(s,l,r)
        for t,d,L,R in allowed[k:]:
            y=ybox(t,L,R)
            b=bern2(coefficients(w,s,t,c,d),x,y)
            stack=[(x,y,b,0)]
            while stack:
                x1,y1,b,depth=stack.pop();count+=1;deep=max(deep,depth)
                check(count<=maxboxes,('domain budget',count))
                if all(v>=0 for row in b for v in row):pos+=1;continue
                if not phase_possible(h,x1,y1):impossible+=1;continue
                dx=x1[1]-x1[0];dy=y1[1]-y1[0]
                check(depth<60 and max(dx,dy)>D//(1<<28),('unresolved',s,c,t,d,x1,y1,h))
                if dx>=dy:
                    xl,xr=half(x1);bl,br=split2(b,0)
                    stack.extend([(xl,y1,bl,depth+1),(xr,y1,br,depth+1)])
                else:
                    yl,yr=half(y1);bl,br=split2(b,1)
                    stack.extend([(x1,yl,bl,depth+1),(x1,yr,br,depth+1)])
    return count,pos,impossible,deep

# Direct moments of U=3<x_i,X>+1/3,V=3<x_j,X>+1/3,
# in variable t=<x_i,x_j>. Coefficients in t ascending.
EXPECT=[(F(1),),(F(1,3),),(F(88,63),),(F(1,9),F(9,7)),
        (F(9,7)+F(1,27),),(F(3,7)+F(1,27),F(6,7)),
        (F(33,7)+F(1,81),),(F(3,7)+F(1,81),F(30,7)),
        (F(11,7)+F(1,81),F(4,7),F(18,7))]

def target(w,s,c):
    # Transform t=x/3-1/9, with x=y_ij, subtract k=i,j.
    out=[F(0)]*5
    for (i,j),v,E in zip(PAIRS,w,EXPECT):
        fac=v*(1+(i!=j))
        for k,coef in enumerate(E):
            for m in range(k+1):
                out[m]+=37*fac*coef*C(k,m)*F(1,3)**m*F(-1,9)**(k-m)
        out[j]-=fac*F(10,3)**i;out[i]-=fac*F(10,3)**j
    out[0]+=2*w[9]*(8-s)+w[10]*c-2*w[11]*q(s,c)
    den=lcm(*(x.denominator for x in out))
    return [int(x*den) for x in out]

def verify_target(w,s,c,l,r):
    b=bern1(target(w,s,c),ybox(s,l,r))
    stack=[(b,0)];n=0
    while stack:
        b,d=stack.pop();n+=1
        if max(b)<0:continue
        check(d<32 and min(b)<0,('target unresolved',s,c,l,r,b))
        L,R=split1(b);stack.extend([(L,d+1),(R,d+1)])
    return n

def edge(i):return F(i-50,50)
def runs(bins):
    out=[]
    for i in sorted(bins):
        if out and i==out[-1][1]:out[-1]=(out[-1][0],i+1)
        else:out.append((i,i+1))
    return out

def verify(path):
    raw=Path(path).read_bytes(); blob=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    check(blob=='26aa41ff5d4e089c147692d29352f3a6722b2d4d',('unexpected data blob',blob))
    data=json.loads(raw);state={k:set(range(100)) for k in KEYS}
    check([(s,c,d) for s,c,d,_ in data['initial']]==[(-1,0,1),(-1,4,-1),(1,5,1),(1,9,-1)],'initial')
    nb=nt=pos=impossible=deep=0;start=time.monotonic()
    for s,c,d,w in data['initial']:
        check(len(w)==12 and all(type(x)==int for x in w),'coefficients')
        check(w[10]==d*10**8 and w[11]==0,'monotonicity')
        nt+=verify_target(w,s,c,F(-1),F(1))
        n,p,i,m=verify_domain(w,(-D,D),[(-1,0,F(-1),F(1)),(1,0,F(-1),F(1))]);nb+=n;pos+=p;impossible+=i;deep=max(deep,m)
    print('initial pass',nb,nt,flush=True)
    for idx,(s,c,l,r,w) in enumerate(data['elimination'],1):
        check((s,c) in state and type(l)==type(r)==int and 0<=l<r<=100,'state key')
        check(len(w)==12 and all(type(x)==int for x in w),'coefficients')
        check(set(range(l,r))<=state[s,c],'repeated bin')
        allowed=[(a,b,edge(x),edge(y)) for (a,b),bs in state.items() for x,y in runs(bs)]
        nt+=verify_target(w,s,c,edge(l),edge(r))
        n,p,i,m=verify_domain(w,outward(edge(l),edge(r)),allowed);nb+=n;pos+=p;impossible+=i;deep=max(deep,m)
        state[s,c].difference_update(range(l,r))
        print(idx,n,m,[len(state[k]) for k in KEYS],round(time.monotonic()-start,2),flush=True)
    check(not any(state.values()),'remaining states')
    print('PASS',blob,'boxes',nb,'positive leaves',pos,'impossible leaves',impossible,'target intervals',nt,'max depth',deep,'seconds',time.monotonic()-start)
if __name__=='__main__':
    verify(Path(__file__).with_name('phase-certificates-agent107.json'))
