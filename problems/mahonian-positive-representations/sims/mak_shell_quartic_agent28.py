"""Exact quartic cumulant and score-support gate on the residual internal fibre.

Run prepare ONCE and distribute its checked header to all shards. The gate
only rejects necessary candidates; unchanged exact histogram joins follow.
"""
import argparse
from collections import Counter
from fractions import Fraction
import hashlib
import itertools as it
import math
from pathlib import Path
import subprocess as sub
import tempfile
import numpy as np
import sympy as sp
import mak_shell_index_agent28 as index
import mak_shell_orbit_agent28 as orbit
import mak_shell_split_agent13 as base

HERE=Path(__file__).resolve().parent
PINS={'mak_shell_index_agent28.py':'dce7d86ba54e7da86f15cd683c0f0503c5e64284',
      'mak_cumulant4_agent14.cpp':'76df67395d04af66f358e8c7cfa4a01f5bc8ef19'}
OLD_FILTER=orbit.filter_src
WEIGHT=(-5,3,2,-3,-2,5)
GAUGE=(0,1,-1,1,-1,0)

def pins():
    index.pins()
    for name,sha in PINS.items():
        b=(HERE/name).read_bytes()
        assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==sha

def target(n):
    v=[1]
    for k in range(1,n+1):
        u=[0]*(len(v)+k-1)
        for i,a in enumerate(v):
            for j in range(k):u[i+j]+=a
        v=u
    return np.repeat(np.arange(len(v),dtype=np.int64),v)

def support(w,t):
    w=sorted(map(int,w));t=list(map(int,t))
    assert len(w)==len(t)
    return sum(a*b for a,b in zip(w,reversed(t))),sum(a*b for a,b in zip(w,t))

def quartic(X,H):
    # A14's tensor has the 36 unbounded raw features and MAK. Its
    # last coordinate is fixed to 1; boundary terms have no leading part.
    W=np.zeros((37,35),dtype=np.int64)
    W[:36,:34]=np.asarray(sp.Matrix.hstack(X,H)[12:48,:],dtype=np.int64)
    W[36,34]=1
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'q4'
        out=Path(d)/'q4.bin'
        sub.run(['g++','-std=c++17','-O3',str(HERE/'mak_cumulant4_agent14.cpp'),'-o',str(exe)],check=True)
        sub.run([str(exe),str(out)],check=True)
        U=np.fromfile(out,dtype=np.int64).reshape((37,)*4)
    l1=max(sum(abs(int(a)) for a in W[:,j]) for j in range(35))
    assert int(np.max(np.abs(U)))*max(1,l1)**4<2**62
    D=np.einsum('ijkl,ia,jb,kc,ld->abcd',U,W,W,W,W,optimize=True)
    for i in range(3):assert np.array_equal(D,D.swapaxes(i,i+1))
    mons=[]
    tc=[0]*6
    for v in it.combinations_with_replacement(range(35),4):
        c=int(D[v])
        if not c:continue
        mult=math.factorial(4)
        for a in Counter(v).values():mult//=math.factorial(a)
        c*=mult
        assert not any(15<=i<=25 for i in v),('bounded term',v,c)
        if any(28<=i<=33 for i in v):
            assert sum(i!=34 for i in v)==1,('T nonlinear/cross term',v,c)
            tc[v[0]-28]=c
        else:
            yy=tuple(i for i in v if i<15)
            a=v.count(26);b=v.count(27)
            assert a+b<=2,('anchored fluctuation degree',v,c)
            mons.append((c,a,b,yy))
    g=math.gcd(*(tc+[m[0] for m in mons]))
    assert g>0
    tc=[c//g for c in tc];mons=[(c//g,a,b,yy) for c,a,b,yy in mons]
    assert tc[0]==-tc[5] and tc[1]==-tc[3] and tc[2]==-tc[4]
    det=3*tc[2]-2*tc[1]
    assert det!=0,('quartic row dependent on leading variance',tc)
    print('QUARTIC NORMAL FORM divisor',g,'T row',tc,'det',det,'macro/alpha/beta monomials',len(mons),flush=True)
    return mons,tc,det

def evaluate(mons,y,al,be):
    return sum(c*al**a*be**b*math.prod(int(y[j]) for j in yy) for c,a,b,yy in mons)

def line(mons,tc,det,bvec,q,y,al,be,t0,t5):
    w=q+2*sum(int(a)*int(b) for a,b in zip(bvec,y))
    assert w%24==0
    w=-w//24+6*al-4*be
    s=w+5*t0-5*t5
    k=-evaluate(mons,y,al,be)-tc[0]*(t0-t5)
    a=s*tc[2]-2*k
    b=3*k-tc[1]*s
    if a%det or b%det:return None
    a//=det;b//=det
    l=-t0-t5-a-b
    if l%2:return None
    l//=2
    t=[t0,a,l+b,0,l,t5]
    assert sum(t)==0 and sum(a*b for a,b in zip(t,WEIGHT))==w
    assert evaluate(mons,y,al,be)+sum(a*b for a,b in zip(tc,t))==0
    return t

def projections(X,H,tc):
    from mak_moments_agent14 import features
    f4=np.array([features(w) for w in it.permutations(range(4))],dtype=object)
    f5=np.array([features(w) for w in it.permutations(range(5))],dtype=object)
    x4=f4[:,:50]@np.asarray(X,dtype=object)
    x5=f5[:,:50]@np.asarray(X,dtype=object)
    h4=f4[:,:50]@np.asarray(H,dtype=object)
    h5=f5[:,:50]@np.asarray(H,dtype=object)
    loc=sp.Matrix(h4[:,:11]);assert loc.rank()==11
    assert not np.any(h4[:,13:])
    assert np.all(h5[:,13:].sum(axis=1)==1)
    groups=[np.flatnonzero(h5[:,13+k]) for k in range(6)]
    assert all(len(g)==20 for g in groups)
    # A variety of exact left inverses. Any selected representation is
    # valid; choice by minimum support width affects efficiency only.
    rng=np.random.default_rng(281225)
    orders=[list(range(24)),list(reversed(range(24)))]
    orders.extend(list(map(int,rng.permutation(24))) for _ in range(30))
    invs=[];seen=set()
    for order in orders:
        ids=[order[i] for i in loc[order,:].T.rref()[1]]
        assert len(ids)==11
        L=sp.zeros(11,24);Li=loc[ids,:].inv()
        for j,i in enumerate(ids):L[:,i]=Li[:,j]
        assert L*loc==sp.eye(11)
        d=math.lcm(*(int(v.q) for v in L))
        A=np.asarray(d*L,dtype=object)
        key=(d,tuple(map(int,A.ravel())))
        if key not in seen:seen.add(key);invs.append((d,A))
    # Every singleton, whole interior-type group, endpoint-rank slice,
    # and selected signed combinations of groups. Duplicates removed.
    weights=set()
    def add(ids,cs=None):
        v=np.zeros(120,dtype=object)
        if cs is None:v[list(ids)]=1
        else:
            for i,c in zip(ids,cs):v[int(i)]+=int(c)
        if np.any(v):weights.add(tuple(map(int,v)))
    for i in range(120):add([i])
    words=list(it.permutations(range(5)))
    for ids in groups:
        add(ids)
        for pos in (0,4):
            for rank in range(5):add([i for i in ids if words[i][pos]==rank])
        for e in (0,1):add([i for i in ids if (words[i][0]>words[i][4])==e])
    for i,j in it.combinations(range(6),2):
        add([*groups[i],*groups[j]],[1]*20+[-1]*20)
        add([*groups[i],*groups[j]])
    for c in (WEIGHT,tc,GAUGE,(0,1,1,-1,-1,0),(0,1,-1,-1,1,0)):
        add(range(120),[sum(int(h5[i,13+k])*c[k] for k in range(6)) for i in range(120)])
    t4=target(4);t5=target(5)
    rows=set()
    for w in sorted(weights):
        w=np.asarray(w,dtype=object)
        local=w@h5[:,:11]
        candidates=[]
        for d,L in invs:
            a=local@L
            assert np.array_equal(a@h4[:,:11],d*local)
            lo4,hi4=support(a,t4)
            candidates.append((Fraction(hi4-lo4,d),d,tuple(map(int,a))))
        # Retain two distinct narrow exact representations when possible.
        for _,d,aa in sorted(set(candidates))[:2]:
            a=np.asarray(aa,dtype=object);w1=d*w
            lo4,hi4=support(a,t4);lo5,hi5=support(w1,t5)
            y=w1@x5-a@x4
            off=int(w1@f5[:,50]-a@f4[:,50])
            p=w1@h5-a@h4
            assert not np.any(p[:11])
            z=[off,*map(int,y),int(p[11]),int(p[12]),*map(int,p[13:])]
            g=math.gcd(*z)
            if not g:continue
            lo=lo5-hi4;hi=hi5-lo4
            lo=-((-lo)//g);hi=hi//g
            assert lo<=hi
            z=[a//g for a in z]
            rows.add((lo,hi,*z))
    def slope(row):return sum(a*b for a,b in zip(row[-6:],GAUGE))
    rows=sorted(rows,key=lambda a:(slope(a)!=0,Fraction(a[1]-a[0],max(1,abs(slope(a)))),a))
    assert any(slope(a) for a in rows)
    print('SCORE SUPPORT',len(rows),'rows',sum(slope(a)==0 for a in rows),'gauge-invariant',len(invs),'left inverses',flush=True)
    return rows

def check_catalog(N,Q,G,X,H,B,mons,tc,det,bvec,rows):
    cat={}
    for l in sub.check_output(['node',str(HERE/'conditional_twin_seeds67.js')],text=True).splitlines():
        label,key=l.split('|');assert key not in cat;cat[key]=label
    cat['cdbcddabdac9dddcdccbcdbbbbcdcccdab']='A67:G'
    cat['dcccccaceac9cdecccdbccbabbccdcccbc']='A67:G*'
    assert len(cat)==188
    C=sp.Matrix.hstack(B*X,B*H);assert abs(C.det())==1
    inv=C.inv()
    for key,label in cat.items():
        v=inv*sp.Matrix([int(k,36)-12 for k in key])
        assert all(a.q==1 for a in v)
        v=list(map(int,v));y=v[:15];p=v[15:]
        q=int((sp.Matrix(y).T*G*sp.Matrix(y))[0])
        al,be=p[11:13];t=p[13:]
        assert evaluate(mons,y,al,be)+sum(a*b for a,b in zip(tc,t))==0,label
        tbase=line(mons,tc,det,bvec,q,y,al,be,t[0],t[5])
        assert tbase is not None
        assert all(a==b+t[3]*k for a,b,k in zip(t,tbase,GAUGE)),label
        for row in rows:
            lo,hi,off,*z=row
            val=off+sum(a*b for a,b in zip(z,[*y,al,be,*t]))
            assert lo<=val<=hi,(label,row,val)
    print('ALL 188 PROVED CATALOGUE LAWS PASS QUARTIC LINE AND SCORE SUPPORT',flush=True)

def carray(v):return '{'+','.join(map(str,v))+'}'

def header(mons,tc,det,bvec,rows):
    # Prove conservative signed-128 bounds for the complete original q
    # cap, |y_j|<=53, |alpha|,|beta|<100000 (A7 checked support bound).
    # t0,t5 are bounded by 1e9+2e5 from the min initialization and
    # actual finite slopes; assert their bound on each proposed pair.
    maxy=53;maxab=100000;maxt=1000200000
    qmax=2184
    poly=sum(abs(c)*maxab**(a+b)*maxy**len(yy) for c,a,b,yy in mons)
    assert qmax+2*maxy*sum(abs(a) for a in bvec)<2**62
    ws=(qmax+2*maxy*sum(abs(a) for a in bvec))//24+10*maxab+10*maxt+1
    ks=poly+2*abs(tc[0])*maxt
    d1=ws*abs(tc[2])+2*ks
    d2=3*ks+abs(tc[1])*ws
    tbound=2*maxt+2*(d1+d2)+1
    assert max(poly,ws,ks,d1,d2,tbound)<2**115
    for row in rows:
        lo,hi,off,*z=row
        b=max(abs(lo),abs(hi))+abs(off)+maxy*sum(abs(a) for a in z[:15])+maxab*sum(abs(a) for a in z[15:17])+tbound*sum(abs(a) for a in z[17:])
        assert b<2**118
    allsmall=[*tc,det,*bvec]+[a for row in rows for a in row]+[m[0] for m in mons]
    assert max(map(abs,allsmall))<2**62
    s='// Generated exact leading fourth-cumulant and score projections.\n'
    s+='struct QMon{I c;int a,b,d;array<int,4> j;};\nconst QMon qmons[]={\n'
    s+=',\n'.join('{'+','.join(map(str,[c,a,b,len(yy)]))+','+carray([*yy,*([0]*(4-len(yy)))])+'}' for c,a,b,yy in mons)+'\n};\n'
    s+='const I qt[6]='+carray(tc)+';\nconst I qdet='+str(det)+';\nconst I qb[15]='+carray(bvec)+';\n'
    s+='struct QSupp{I lo,hi,off;array<I,15> y;I a,b;array<I,6> t;};\nconst QSupp qsupport[]={\n'
    s+=',\n'.join('{'+','.join(map(str,row[:3]))+','+carray(row[3:18])+','+','.join(map(str,row[18:20]))+','+carray(row[20:])+'}' for row in rows)+'\n};\n'
    s+=r'''
struct QPoly{B c[3][3]{};};
QPoly qpoly(){
 QPoly p;
 for(const auto&m:qmons){B v=m.c;for(int k=0;k<m.d;++k)v*=y[m.j[k]];p.c[m.a][m.b]+=v;}
 return p;
}
B qval(QPoly const&p,I al,I be){
 B a[3]={1,al,B(al)*al},b[3]={1,be,B(be)*be},v=0;
 for(int i=0;i<3;++i)for(int j=0;j<3;++j)if(i+j<=2)v+=p.c[i][j]*a[i]*b[j];
 return v;
}
B qfloor(B a,B d){assert(d>0);B v=a/d;if(a<0&&a%d)--v;return v;}
B qceil(B a,B d){return -qfloor(-a,d);}
map<I,array<I,3>> qstats;
int quartic_gate(I q,array<I,4>const&P,QPoly const&poly){
 I al=P[0],be=P[1],t0=P[2],t5=P[3];
 assert(abs(al)<100000&&abs(be)<100000&&abs(t0)<=1000200000&&abs(t5)<=1000200000);
 I w=q;for(int j=0;j<15;++j){assert(abs(y[j])<=53);w+=2*qb[j]*y[j];}
 assert(w%24==0);w=-w/24+6*al-4*be;
 B s=B(w)+5*B(t0)-5*B(t5);
 B k=-qval(poly,al,be)-B(qt[0])*(B(t0)-t5);
 B a=s*qt[2]-2*k,b=3*k-B(qt[1])*s;
 if(a%qdet||b%qdet)return 0;
 a/=qdet;b/=qdet;
 B l=-B(t0)-t5-a-b;if(l%2)return 0;l/=2;
 B T[6]={t0,a,l+b,0,l,t5};
 B lo=-(B(1)<<120),hi=(B(1)<<120);
 for(const auto&r:qsupport){
  B v=r.off+B(r.a)*al+B(r.b)*be;
  for(int j=0;j<15;++j)v+=B(r.y[j])*y[j];
  for(int j=0;j<6;++j)v+=B(r.t[j])*T[j];
  B h=B(r.t[1])-r.t[2]+r.t[3]-r.t[4];
  B x=B(r.lo)-v,z=B(r.hi)-v;
  if(!h){if(x>0||z<0)return 1;continue;}
  if(h<0){h=-h;B old=x;x=-z;z=-old;}
  lo=max(lo,qceil(x,h));hi=min(hi,qfloor(z,h));
  if(lo>hi)return 1;
 }
 return 2;
}
'''
    return s

def prepare(path):
    from mak_macro_bound_agent7 import build
    N,Q,G,X,H,B=base.normalization()
    _,_,_,Q0,b=build();assert Q0==Q
    pv=Q.rref()[1];bvec=list(map(int,b[list(pv),:]))
    mons,tc,det=quartic(X,H)
    rows=projections(X,H,tc)
    check_catalog(N,Q,G,X,H,B,mons,tc,det,bvec,rows)
    s=header(mons,tc,det,bvec,rows)
    path=Path(path);path.mkdir(parents=True,exist_ok=True)
    data=s.encode()
    (path/'quartic.hpp').write_bytes(data)
    h=hashlib.sha256(data).hexdigest()
    (path/'quartic.sha256').write_text(h+'\n')
    print('PREPARED EXACT QUARTIC HEADER',len(data),'SHA256',h,flush=True)

def filtered_source(path):
    path=Path(path)
    data=(path/'quartic.hpp').read_bytes()
    assert hashlib.sha256(data).hexdigest()==(path/'quartic.sha256').read_text().strip()
    s=OLD_FILTER()
    s=base.once(s,'void handle(I q){',data.decode()+'\nvoid handle(I q){')
    s=base.once(s,'if(pairs.empty())return;C.slope++;',r'''
if(pairs.empty())return;
auto poly=qpoly();auto& qc=qstats[q];
qc[0]+=pairs.size();
size_t nn=0;
for(auto P:pairs){
    int a=quartic_gate(q,P,poly);
    if(a>=1)qc[1]++;
    if(a==2){qc[2]++;pairs[nn++]=P;}
}
pairs.resize(nn);
if(pairs.empty())return;
C.slope++;''')
    s=base.once(s,'rec(14,B(qmax)*denom);',r'''rec(14,B(qmax)*denom);
for(auto const&[q,c]:qstats)cout<<"QUARTIC "<<q<<" "<<c[0]<<" "<<c[1]<<" "<<c[2]<<'\n';''')
    return s

def main():
    pins()
    a=argparse.ArgumentParser()
    p=a.add_subparsers(dest='mode',required=True)
    b=p.add_parser('prepare');b.add_argument('path')
    p.add_parser('check')
    for mode in ('run','aggregate'):
        b=p.add_parser(mode)
        for name in ('q','nshards'):b.add_argument(name,type=int)
        if mode=='run':b.add_argument('shard',type=int)
        b.add_argument('path')
        if mode=='run':b.add_argument('prepared')
    args=a.parse_args()
    if args.mode=='prepare':prepare(args.path)
    elif args.mode=='check':orbit.check_literal()
    elif args.mode=='run':
        orbit.filter_src=lambda:filtered_source(args.prepared)
        orbit.census_src=index.census_src
        orbit.run(args.q,args.nshards,args.shard,args.path)
    else:orbit.aggregate(args.q,args.nshards,args.path)

if __name__=='__main__':main()
