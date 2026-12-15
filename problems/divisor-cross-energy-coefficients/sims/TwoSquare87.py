#!/usr/bin/env python3
"""Finite-phase exact certificate for the unrestricted bivariate all-square cap.
All leaf exclusions are rational. SciPy only proposes nonnegative dual weights.
Usage: python TwoSquare87.py generate cert.jsonl [--seconds 20]; repeat to resume.
       python TwoSquare87.py verify cert.jsonl (stdlib only).
"""
from fractions import Fraction as F
from math import isqrt
import argparse, json, os, time, hashlib

if not __debug__:
    raise RuntimeError("Run without -O: assertions are the proof checker.")

# Rational facet normals, scaled by 10^6; K=1+3/10^6 is an outward bound.
LINT=[[-433013,0,-200000,0],[-216506,-375000,100000,-173205],[-216506,375000,100000,173205],[-96225,0,-200000,-269430],[-96225,0,-200000,269430],[-48113,-83333,-133333,-307920],[-48113,-83333,333333,-38490],[-48113,83333,-133333,307920],[-48113,83333,333333,38490],[48113,-83333,-133333,307920],[48113,-83333,333333,38490],[48113,83333,-133333,-307920],[48113,83333,333333,-38490],[96225,0,-200000,-269430],[96225,0,-200000,269430],[216506,-375000,100000,173205],[216506,375000,100000,-173205],[433013,0,-200000,0]]
K=F(1000003,1000000); L=[tuple(F(x,1000000) for x in l) for l in LINT]
SQLO=F(1732050807568,10**12); SQHI=SQLO+F(1,10**12)
S=2**24; RS=2**20; YS=2**24
PHASES=[(F(1),F(0)),(F(-1),F(0)),(F(0),F(1)),(F(119,169),F(120,169)),(F(-119,169),F(120,169)),(F(12,13),F(5,13)),(F(5,13),F(12,13)),(F(-5,13),F(12,13)),(F(-12,13),F(5,13))]
ROOT=((F(0),F(2)),(F(0),F(1)),(F(0),F(2)),(F(0),F(1)))
TAIL=((F(0),F(8)),(F(0),F(4)),(F(0),F(4)),(F(0),F(5)))

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scl(a,k):return(a[0]*k,a[1]*k)
def conj(a):return(a[0],-a[1])
def sq(a):return a[0]*a[0]+a[1]*a[1]
def su(q):
    n=(q.numerator*S*S+q.denominator-1)//q.denominator;k=isqrt(n)
    return F(k+(k*k<n),S)
def ab(a):return su(sq(a))
def power(a,k):
    if k<0:return power(conj(a),-k) # only used for unit a
    z=(F(1),F(0))
    for _ in range(k):z=mul(z,a)
    return z

def check_constants():
    assert SQLO*SQLO<3<SQHI*SQHI
    # Vertices in Q(sqrt(3)): each component is (rational part, sqrt3 coefficient).
    verts=[]
    for a,b in [([(0,2),(2,0)],[(F(5,2),0),(0,F(5,2))]), ([(0,0),(4,0)],[(-5,0),(0,0)]), ([(0,-2),(2,0)],[(F(5,2),0),(0,F(-5,2))])]:
        for sg in (-1,1):verts.append([(sg*x,sg*y) for x,y in a]+b)
    verts += [[(0,0),(0,0),(3,0),(0,0)],[(0,0),(0,0),(F(-3,2),0),(0,F(3,2))],[(0,0),(0,0),(F(-3,2),0),(0,F(-3,2))]]
    for l in L:
        for v in verts:
            a=sum(c*x for c,(x,y) in zip(l,v));b=sum(c*y for c,(x,y) in zip(l,v))
            assert a+b*(SQHI if b>=0 else SQLO)<=K
    assert all(sq(w)==1 for w in PHASES)
    # The stronger exact special-phase facet used in the analytic local proof:
    # Re b + sqrt(3)/12 Re a + 1/4 Im a - sqrt(3)/15 Im b <= 3.
    for v in verts:
        ar,ai,br,bi=v
        p=br[0]+F(3,12)*ar[1]+F(1,4)*ai[0]-F(3,15)*bi[1]
        q=br[1]+F(1,12)*ar[0]+F(1,4)*ai[1]-F(1,15)*bi[0]
        assert p+q*(SQHI if q>=0 else SQLO)<=3
        # Re b +/- Re a/7 <= 3
        for sg in (-1,1):
            p=br[0]+sg*F(1,7)*ar[0];q=br[1]+sg*F(1,7)*ar[1]
            assert p+q*(SQHI if q>=0 else SQLO)<=3

GA=[(l[0],-l[1]) for l in L];GB=[(l[2],-l[3]) for l in L]
NA=[ab(x) for x in GA];NB=[ab(x) for x in GB]

def idx(o):return ((2,3),(0,4,5),(1,6,7)) if o==0 else ((0,1),(2,4,6),(3,5,7))
def auto(box):
    if box[0][0]>1+box[1][1] or box[2][0]>1+box[3][1] or box[2][0]>box[0][1]:return 'F'
    if 3*box[0][1]+box[1][1]<=1 and 3*box[2][1]+box[3][1]<=1:return 'L'
    return None

def split(box):
    i=max(range(4),key=lambda j:box[j][1]-box[j][0]);a,b=box[i];m=(a+b)/2
    l=list(box);r=list(box);l[i]=(a,m);r[i]=(m,b);return tuple(l),tuple(r)

def geometry(box,o,j,seeds):
    ai,bi,ci=idx(o);w=PHASES[j];w2=power(w,2);s0,s1=box[ai[0]];t0,t1=box[ai[1]]
    A=lambda s,t:add((F(1),F(0)),add(scl(w,s),scl(w2,t)))
    U=max(ab(A(s,t)) for s in (s0,s1) for t in (t0,t1))
    if seeds is None:return (U,None,None,None,None)
    ta,rr=seeds;h=F(ta,RS);rho=F(rr,RS);assert rho>0
    r=((1-h*h)/(1+h*h),2*h/(1+h*h));assert sq(r)==1
    a0=A((s0+s1)/2,(t0+t1)/2);r3=power(r,3)
    d=(s1-s0+t1-t0)/2+ab(sub(a0,scl(r3,rho)))
    assert d<rho
    delta=F(11,21)*d/rho
    err=d*d/(2*(rho-d))
    return (U,r,delta,conj(r3),err)


def row_exact(box,key,seeds,cache):
    # key = (orientation, phase index, kind, facet/projection index)
    o,j,kind,k=key;row=[F(0)]*8
    assert type(o) is int and o in (0,1) and type(j) is int and 0<=j<len(PHASES)
    assert type(k) is int and kind in ('f','r','a','c','l')
    assert (0<=k<4 if kind=='f' else 0<=k<8 if kind=='a' else 0<=k<len(L))
    if kind in ('f','r','a'):assert seeds is None
    else:assert seeds is not None and len(seeds)==2 and all(type(v) is int for v in seeds)
    if kind=='f':
        if k==0:row[0]=1;row[1]=-1;return row,F(1)
        if k==1:row[2]=1;row[3]=-1;return row,F(1)
        if k==2:row[2]=1;row[0]=-1;return row,F(0)
        # unconditional special-phase aggregate: 4(c-3)+u+s <= 4(v+t)
        assert k==3;row[0]=row[2]=1;row[1]=row[3]=-4;row[7]=4;return row,F(12)
    ai,bi,ci=idx(o);w=PHASES[j]
    if kind=='r':
        assert j in (0,1)
        row[ai[0]]=-K*w[0];row[ai[1]]=-K
        for a,i in enumerate(bi):row[i]+=mul(GA[k],power(w,a-1))[0]
        for a,i in enumerate(ci):row[i]+=mul(GB[k],power(w,a-2))[0]
        return row,K
    # compute exact geometry only for active rows in the dual.
    ck=(o,j,seeds if kind!='a' else None)
    if ck not in cache:cache[ck]=geometry(box,o,j,ck[2])
    U,r,delta,q,err=cache[ck]
    if kind=='a':
        assert 0<=k<8
        ids=bi if k<4 else ci;cap=4 if k<4 else 5
        g=[(F(1),F(0)),(F(-1),F(0)),(F(0),F(1)),(F(0),F(-1))][k%4]
        for a,i in enumerate(ids):row[i]=mul(g,power(w,a))[0]
        return row,cap*U
    assert kind in ('c','l') and r is not None
    for a,i in enumerate(bi):row[i]+=mul(mul(GA[k],power(w,a-1)),power(conj(r),2))[0]-2*NA[k]*delta
    for a,i in enumerate(ci):row[i]+=mul(mul(GB[k],power(w,a-2)),conj(r))[0]-NB[k]*delta
    if kind=='c':return row,K*U
    row[ai[0]]-=K*mul(q,w)[0];row[ai[1]]-=K*mul(q,power(w,2))[0]
    return row,K*(q[0]+err)


def dual_bound(box,cert):
    cache={};coeff=[F(0)]*7+[F(1)];out=F(0)
    for key,seed,y in cert:
        assert type(y) is int and y>0
        a,b=row_exact(box,key,tuple(seed) if seed is not None else None,cache);y=F(y,YS)
        out+=y*b
        for i in range(8):coeff[i]-=y*a[i]
    for a,(lo,hi) in zip(coeff,box+TAIL):out+=a*(hi if a>=0 else lo)
    return out


def replay_prefix(path,allow_partial):
    stack=[ROOT];nodes=leaves=dual=0;worst=F(0);h=hashlib.sha256()
    if not os.path.exists(path):return stack,nodes,leaves,dual,worst,h
    with open(path,'rb') as f:
        for line in f:
            assert stack,'extra certificate nodes'
            h.update(line);rec=json.loads(line);box=stack.pop();nodes+=1
            assert isinstance(rec,list) and len(rec)==(2 if rec[0]=='C' else 1)
            if rec[0]=='B':l,r=split(box);stack.extend([r,l]);continue
            leaves+=1
            if rec[0] in ('F','L'):assert rec[0]==auto(box)
            else:
                assert rec[0]=='C';bound=dual_bound(box,rec[1]);assert bound<3;worst=max(worst,bound);dual+=1
    if not allow_partial:assert not stack,'unfinished coverage'
    return stack,nodes,leaves,dual,worst,h


def generate(path,seconds):
    import numpy as np
    from scipy.optimize import linprog
    from math import atan2,tan
    from cmath import phase
    # Floating coefficients propose duals only. Every accepted leaf replays exact rows.
    gn=np.array([complex(float(x),float(y)) for x,y in GA]);hn=np.array([complex(float(x),float(y)) for x,y in GB]);an=np.array([float(x) for x in NA]);bn=np.array([float(x) for x in NB]);kn=float(K)
    ws=[complex(float(x),float(y)) for x,y in PHASES]
    stack,nodes,leaves,duals,worst,h=replay_prefix(path,True);start=time.time();done=0
    print('resume',nodes,leaves,'pending',len(stack),flush=True)
    def propose(box):
        M=[];B=[];keys=[];ss=[]
        for k in range(4):
            a,b=row_exact(box,(0,0,'f',k),None,{});M.append([float(x) for x in a]);B.append(float(b));keys.append((0,0,'f',k));ss.append(None)
        for o in (0,1):
            ai,bi,ci=idx(o);s0,s1=map(float,box[ai[0]]);t0,t1=map(float,box[ai[1]]);s=(s0+s1)/2;t=(t0+t1)/2;rad=(s1-s0+t1-t0)/2
            for j,w in enumerate(ws):
                if j<2:
                    A=np.zeros((len(L),8));A[:,ai[0]]=-kn*w.real;A[:,ai[1]]=-kn
                    for a,i in enumerate(bi):A[:,i]+=np.real(gn*w**(a-1))
                    for a,i in enumerate(ci):A[:,i]+=np.real(hn*w**(a-2))
                    M.extend(A);B.extend([kn]*len(L));keys.extend((o,j,'r',k) for k in range(len(L)));ss.extend([None]*len(L));continue
                U=max(abs(1+S*w+T*w*w) for S in (s0,s1) for T in (t0,t1))+1/float(SCALE)
                for k in range(8):
                    ids=bi if k<4 else ci;cap=4 if k<4 else 5;g=[1,-1,1j,-1j][k%4];a=np.zeros(8)
                    for z,i in enumerate(ids):a[i]=(g*w**z).real
                    M.append(a);B.append(cap*U);keys.append((o,j,'a',k));ss.append(None)
                a0=1+s*w+t*w*w;rho0=abs(a0)
                rr=round(rho0*RS)
                if rr<=0:continue
                ta=round(tan(phase(a0)/6)*RS);tau=ta/RS;r=complex((1-tau*tau)/(1+tau*tau),2*tau/(1+tau*tau));rho=rr/RS
                d=rad+abs(a0-rho*r**3)+1/float(SCALE)
                if d>=rho:continue
                delta=(11/21)*d/rho
                A=np.zeros((len(L),8))
                for z,i in enumerate(bi):A[:,i]+=np.real(gn*w**(z-1)*r.conjugate()**2)-2*an*delta
                for z,i in enumerate(ci):A[:,i]+=np.real(hn*w**(z-2)*r.conjugate())-bn*delta
                M.extend(A);B.extend([kn*U]*len(L));keys.extend((o,j,'c',k) for k in range(len(L)));ss.extend([(ta,rr)]*len(L))
                if d<rho*.6:
                    A=A.copy();q=r.conjugate()**3;A[:,ai[0]]-=kn*(q*w).real;A[:,ai[1]]-=kn*(q*w*w).real
                    M.extend(A);B.extend([kn*(q.real+d*d/(2*(rho-d)))]*len(L));keys.extend((o,j,'l',k) for k in range(len(L)));ss.extend([(ta,rr)]*len(L))
        R=linprog([0]*7+[-1],A_ub=np.asarray(M),b_ub=np.asarray(B),bounds=[(float(a),float(b)) for a,b in box+TAIL],method='highs')
        if not R.success or -R.fun>=3-1e-8:return None
        cert=[]
        for i,y in enumerate(-R.ineqlin.marginals):
            z=round(float(y)*YS)
            if z>0:cert.append([keys[i],ss[i],z])
        try:bound=dual_bound(box,cert)
        except AssertionError:return None
        if bound<3:return cert,bound
        return None
    with open(path,'ab') as out:
        while stack:
            box=stack.pop();nodes+=1;done+=1;flag=auto(box)
            if flag:rec=[flag];leaves+=1
            else:
                c=propose(box)
                if c is None:
                    assert max(b-a for a,b in box)>F(1,2**20),('unresolved',box)
                    l,r=split(box);stack.extend([r,l]);rec=['B']
                else:
                    cert,bound=c;rec=['C',cert];duals+=1;leaves+=1;worst=max(worst,bound)
            line=(json.dumps(rec,separators=(',',':'))+'\n').encode();out.write(line);h.update(line)
            if done%200==0:out.flush();print('nodes',nodes,'leaves',leaves,'duals',duals,'pending',len(stack),'max certified upper',float(worst),flush=True)
            if time.time()-start>=seconds:break
    print('END',nodes,leaves,duals,'pending',len(stack),'sha256',h.hexdigest(),'max upper',float(worst),flush=True)

SCALE=S
if __name__=='__main__':
    check_constants();p=argparse.ArgumentParser();p.add_argument('mode',choices=['generate','verify']);p.add_argument('path');p.add_argument('--seconds',type=int,default=10**9);a=p.parse_args()
    if a.mode=='generate':generate(a.path,a.seconds)
    else:
        st,n,l,d,w,h=replay_prefix(a.path,False);print('VERIFIED',n,l,d,'sha256',h.hexdigest(),'max upper',float(w));assert not st
