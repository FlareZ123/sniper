"""Exact fixed-point interval verifier; integer endpoints at scale 10**12."""
from math import isqrt
S=10**12
H=(36*S//7,(36*S+6)//7)
ONE=(S,S); ZERO=(0,0)
def I(x):return (x*S,x*S)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    z=[a[i]*b[j] for i in (0,1) for j in (0,1)]
    return min(z)//S,-((-max(z))//S)
def sq(a):
    l,h=a;lo=0 if l<=0<=h else min(l*l,h*h);hi=max(l*l,h*h)
    return lo//S,-((-hi)//S)
def times(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def root(a):
    assert a[0]>=0
    return isqrt(a[0]*S),isqrt(a[1]*S)+1
def div_int(a,k):return a[0]//k,-((-a[1])//k)
def rat(n,d):return n*S//d,-((-n*S)//d)
def trig(a,b):
    # cos(2 arctan p) decreases, sin increases on [0,1].
    def c(p):return ((S*S-p*p)*S,S*S+p*p)
    def s(p):return (2*S*S*p,S*S+p*p)
    n,d=c(b); lo=n//d;n,d=c(a);hi=-((-n)//d)
    n,d=s(a);ls=n//d;n,d=s(b);hs=-((-n)//d)
    return (lo,hi),(ls,hs)
def lin(coefs,terms):
    z=ZERO
    for k,t in zip(coefs,terms):z=add(z,mul((k,k),t))
    return z

def box_upper(P,T,reflect,x,y,l):
    s,h=P;u,v=T
    if reflect:u=neg(u)
    su=mul(s,u);hv=mul(h,v)
    a=add(su,hv);b=sub(su,hv)
    if not (allowed(a,x) and allowed(b,y)):return None
    a=(max(-S,a[0]),min(S,a[1]));b=(max(-S,b[0]),min(S,b[1]))
    X=times(root(sub(I(10),mul(H,a))),1-2*x)
    Y=times(root(sub(I(10),mul(H,b))),1-2*y)
    # Factor the feature linear combination to reduce interval dependency.
    z=lin(l[:4],[ONE,I(x+y),u,sq(u)])
    ax=lin(l[4:7],[ONE,a,b]);ay=lin(l[4:7],[ONE,b,a])
    z=add(z,add(mul(X,ax),mul(Y,ay)))
    z=add(z,mul(mul(X,Y),lin(l[7:],[ONE,u])))
    return z[1]

def rhs_lower(pa,pb,e,l):
    s,h=trig(pa,pb);c=sub(times(sq(s),2),ONE)
    P=times(root(sub(I(10),mul(H,c))),1-2*e)
    rhs=[I(35),I(28-2*e),times(s,-2),sub(rat(37,2),times(sq(s),2)),sub(I(54),times(P,2)),sub(I(-20),times(mul(c,P),2)),sub(times(c,-20),times(P,2)),sub(mul(rat(193,7),P),rat(74,7)),times(mul(s,P),-20)]
    return lin(l,rhs)[0]

def check(pa,pb,e,D,threshold,l,depth=16):
    assert 0<=pa<=pb<=S and D in (1,-1) and len(l)==9
    if rhs_lower(pa,pb,e,l)<=threshold*S:return None
    P=trig(pa,pb); leaves=0
    for refl in (0,1):
      for x in (0,1):
       for y in (0,1):
        todo=[(0,S,0)]
        while todo:
          a,b,k=todo.pop();u=box_upper(P,trig(a,b),refl,x,y,l)
          if u is None or u<=D*x*y*S:leaves+=1;continue
          if k>=depth:return None
          m=(a+b)//2;todo.append((a,m,k+1));todo.append((m,b,k+1))
    return leaves

# Stage manifest verification: no gaps are assumed before they are proved in a
# previous stage, except the two initial exact gaps of the Critic theorem.
import json,sys,base64,lzma,hashlib
from pathlib import Path
INITIAL=[ [(-7822,-2800)], [(-7262,-2312)] ]
GAPS=[list(g) for g in INITIAL]
def allowed(x,e):
    return not any(x[0]>=a*(S//10000) and x[1]<=b*(S//10000) for a,b in GAPS[e])
def merge(gs,interval):
    r=[]
    for x,y in sorted(gs+[interval]):
        if r and x<=r[-1][1]:r[-1]=(r[-1][0],max(y,r[-1][1]))
        else:r.append((x,y))
    return r
def cn(p):
    return 2*(S*S-p*p)**2-(S*S+p*p)**2,(S*S+p*p)**2

def verify(stages):
    global GAPS
    GAPS=[list(g) for g in INITIAL]
    nr=nl=0; classifications=[]
    for si,stage in enumerate(stages):
        assert stage
        for a,b,e,lo,hi,rows in stage:
            assert all(type(x) is int for x in (a,b,e,lo,hi)) and -10000<=a<b<=10000 and e in (0,1) and hi in (lo+1,lo+2)
            for D,thr in ((1,lo),(-1,-hi)):
                group=sorted((r for r in rows if r[3]==D),key=lambda r:r[0]);assert group
                n,d=cn(group[0][0]);assert n*10000>=b*d
                n,d=cn(group[-1][1]);assert n*10000<=a*d
                prev=group[0][0]
                for pa,pb,ee,DD,tt,l in group:
                    assert all(type(x) is int for x in (pa,pb,ee,DD,tt,*l))
                    assert ee==e and DD==D and tt==thr and pa==prev and pa<pb and 0<=pa<pb<=S
                    leaves=check(pa,pb,e,D,thr,l,depth=20);assert leaves is not None, (si,a,b,e,D,pa,pb)
                    nr+=1;nl+=leaves;prev=pb
            assert all(r[3] in (-1,1) for r in rows)
            if hi==lo+2:classifications.append((a,b,e,lo+1))
        for a,b,e,lo,hi,rows in stage:
            if hi==lo+1:GAPS[e]=merge(GAPS[e],(a,b))
        print('stage',si+1,'rows',nr,'leaves',nl,flush=True)
    assert GAPS==[[(-9100,-2400),(1600,9100)],[(-8800,-1300),(3100,8300),(8900,9100)]]
    assert set(classifications)=={(9100,10000,0,6),(8300,8900,1,3),(9100,10000,1,3),(-2400,1600,0,7),(-1300,3100,1,2)}
    print('PASS',nr,'dual rows',nl,'continuous interval leaves; final gaps',GAPS)

if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('d7_parity_certificate.xz.b64')
    raw=path.read_bytes()
    if path.suffix=='.b64':raw=lzma.decompress(base64.b64decode(raw))
    print('certificate SHA256',hashlib.sha256(raw).hexdigest())
    verify(json.loads(raw))
