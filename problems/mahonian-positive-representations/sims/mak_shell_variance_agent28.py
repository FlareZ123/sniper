"""Exact subleading variance slope and bounded-fibre support gate.

For Mahonian scores n>=6 the connected covariance difference is polynomial
of degree <=2; the already imposed leading variance kills its quadratic
coefficient. Equality at n=6 and n=7 forces the slope to vanish. The slope
is affine in the 11 local coordinates and the telescoping shift v.
"""
import argparse
from fractions import Fraction
import hashlib
import itertools as it
import math
from pathlib import Path
import subprocess as sub
import numpy as np
import sympy as sp
import mak_shell_quartic_agent28 as q4
import mak_shell_twoshift_agent28 as two
import mak_shell_orbit_agent28 as orbit
import mak_shell_split_agent13 as base

def literal_covariance():
    from mak_moments_agent14 import features
    out=[]
    for n in (5,6,7):
        row=np.zeros(51,dtype=np.int64);k=0
        for w in it.permutations(range(n)):
            g=int(w[n-3]>w[n-2])-int(w[1]>w[2])
            row+=g*features(w);k+=g*g
        assert np.all((720*row)%math.factorial(n)==0)
        out.append(720*row//math.factorial(n))
        assert Fraction(k,math.factorial(n))==(Fraction(2,3) if n==5 else Fraction(1,2))
    expect=[0]*51
    for j in (24,36):expect[j:j+6]=[0,-30,30,-30,30,0]
    assert list(out[2]-out[1])==expect
    h=[30,60,30,-30,-60,-30,-30,-30,-60,60,30,30,
       0,0,0,0,0,0,0,0,0,0,0,0,-60,240,-240,240,-240,60,
       -30,0,-30,30,0,30,60,240,-240,240,-240,-60,30,30,0,0,-30,-30,0,0,0]
    assert list(3*out[0]-4*out[1])==h
    assert all(x[50]==0 for x in out)
    print('EXACT TWIN COVARIANCE ROWS',expect,h,flush=True)
    return out

def bounds(F,offset,ns):
    ids=list(F.T.rref()[1]);assert len(ids)==34
    L=F[ids,:].inv()
    assert L*F[ids,:]==sp.eye(34)
    # First 28 coordinates unchanged; T_base = T - T3*g.
    Z=sp.eye(34)
    for j,g in enumerate(q4.GAUGE):Z[28+j,31]-=g
    def interval(row):
        lo=hi=sp.Integer(0)
        for a,i in zip(row,ids):
            x=-offset[i];y=ns[i]*(ns[i]-1)//2-offset[i]
            lo+=min(a*x,a*y);hi+=max(a*x,a*y)
        return int(sp.ceiling(lo)),int(sp.floor(hi))
    b=[interval((Z*L)[j,:]) for j in range(34)]
    v=interval(L[31,:])
    assert b[31]==(0,0)
    return b,v

def carray(v):return '{'+','.join(map(str,v))+'}'

def prepare(path):
    two.pins()
    from mak_moments_agent14 import features,moment
    N,Q,G,X,H,B=base.normalization()
    C=sp.Matrix.hstack(X,H)
    ns=[n for n in (4,5) for w in it.permutations(range(n))]
    rows=[list(map(int,features(w))) for n in (4,5) for w in it.permutations(range(n))]
    W=sp.Matrix(rows);F=W[:,:50]*C;off=list(map(int,W[:,50]))
    bound,vbound=bounds(F,off,ns)
    raw6=sp.Matrix(moment(6)[1]);raw7=sp.Matrix(moment(7)[1])
    D=raw7-raw6;A=C.T*D[:50,:50]*C;b=C.T*D[:50,50]
    assert A==A.T and all(x.q==1 for x in A) and all(x.q==1 for x in b)
    gauge=sp.zeros(34,1);gauge[28:34,0]=sp.Matrix(q4.GAUGE)
    loc=range(15,26)
    assert A[15:26,15:26]==sp.zeros(11)
    assert (A*gauge)[15:26,0]==sp.zeros(11,1)
    assert (gauge.T*A*gauge)[0]==0
    # In fact the gauge slope depends only on the macro direction.
    literal=literal_covariance()
    assert C.T*sp.Matrix(list(map(int,(literal[2]-literal[1])[:50])))==A*gauge
    assert (gauge.T*b)[0]==0
    assert (A*gauge)[15:34,0]==sp.zeros(19,1)
    print('MACRO GAUGE SLOPE',list((A*gauge)[:15,0]),flush=True)
    print('EXACT BASE COORDINATE BOUNDS',bound,'v',vbound,flush=True)

    # Exact rank-11 reconstruction of local parameters from S4 scores.
    J=F[:24,15:26];ix=list(J.T.rref()[1]);assert len(ix)==11
    Li=J[ix,:].inv();L=sp.zeros(11,24)
    for j,i in enumerate(ix):L[:,i]=Li[:,j]
    assert L*J==sp.eye(11)
    den=math.lcm(*(int(x.q) for x in L));L=den*L
    assert all(x.q==1 for x in L)
    # Check every previously proved all-order catalogue law, including
    # the exact affine slope expression after resetting its T3 to zero.
    cat={}
    for line in sub.check_output(['node',str(Path(__file__).with_name('conditional_twin_seeds67.js'))],text=True).splitlines():
        label,key=line.split('|');assert key not in cat;cat[key]=label
    cat['cdbcddabdac9dddcdccbcdbbbbcdcccdab']='A67:G'
    cat['dcccccaceac9cdecccdbccbabbccdcccbc']='A67:G*'
    assert len(cat)==188
    inv=(B*C).inv()
    for key,label in cat.items():
        x=inv*sp.Matrix([int(k,36)-12 for k in key])
        assert all(t.q==1 for t in x)
        assert (x.T*A*x+2*b.T*x)[0]==0,label
        v=x[31];z=x-v*gauge
        assert all(lo<=t<=hi for t,(lo,hi) in zip(z,bound)),label
        assert vbound[0]<=v<=vbound[1],label
        p=z[15:26,0];z[15:26,0]=sp.zeros(11,1)
        e=2*(A*z+b);c=(z.T*A*z+2*b.T*z)[0]
        lv=(gauge.T*e)[0]
        assert c+(e[15:26,0].T*p)[0]+lv*v==0,label
        a=e[15:26,0].T*L
        offs=sp.Matrix(off[:24])+F[:24,:]*z
        scores=offs+J*p
        assert sorted(scores)==list(q4.target(4))
        assert (a*scores)[0]==(a*offs)[0]-den*(c+lv*v)
    print('ALL 188 PROVED CATALOGUE LAWS PASS SUBLEADING VARIANCE',flush=True)

    # Arithmetic certificates for generated exact signed 128-bit code.
    maxz=max(abs(t) for r in bound for t in r)
    maxv=max(map(abs,vbound))
    mA=max(map(abs,map(int,A)));mb=max(map(abs,map(int,b)))
    ml=max(map(abs,map(int,L)));mf=max(map(abs,map(int,F[:24,:])))
    assert max(maxz,maxv,mA,mb,ml,mf,den)<2**62
    u=34*mA*maxz+mb
    ec=34*maxz*(u+mb);el=2*u;ev=4*el
    aw=11*el*ml
    fmax=max(map(abs,off))+34*mf*maxz
    assert max(ec+11*el*maxz+ev*maxv,24*aw*(fmax+6)+den*(ec+ev*maxv))<2**115

    # Drop the local columns from the S4 offset calculation; they are zero
    # in the base vector used by the macro-stage variance gate.
    vals=lambda M:[list(map(int,M[i,:])) for i in range(M.rows)]
    target=list(map(int,q4.target(4)))
    s='// Exact generated subleading covariance data (720 scale).\n'
    s+='using VI=__int128_t;\n'
    s+='const I vA[34][34]={'+','.join(map(carray,vals(A)))+'};\n'
    s+='const I vb[34]='+carray(map(int,b))+';\n'
    s+='const I vL[11][24]={'+','.join(map(carray,vals(L)))+'};\n'
    s+='const I vd='+str(den)+';\n'
    s+='const I vF[24][34]={'+','.join(map(carray,vals(F[:24,:])))+'};\n'
    s+='const I vM[24]='+carray(off[:24])+';\n'
    s+='const I vtarget[24]='+carray(target)+';\n'
    s+='const I vbound[34][2]={'+','.join(map(carray,bound))+'};\n'
    s+='const I vrange[2]='+carray(vbound)+';\n'
    s+=r'''
struct VLine {VI c=0,lv=0;array<VI,11> ell{};array<VI,34> z{};};
template<class YY,class TT>
bool vbase(YY const&y,I al,I be,TT const&T,VLine&v){
    for(int j=0;j<15;++j)v.z[j]=y[j];
    v.z[26]=al;v.z[27]=be;
    for(int j=0;j<6;++j)v.z[28+j]=T[j];
    for(int j=0;j<34;++j){
        // Local entries are not assigned yet and need not contain zero
        // in their actual-score intervals.
        if(15<=j&&j<26)continue;
        if(v.z[j]<vbound[j][0]||v.z[j]>vbound[j][1])return false;
    }
    for(int i=0;i<34;++i){
        VI u=vb[i];
        for(int j=0;j<34;++j)u+=VI(vA[i][j])*v.z[j];
        v.c+=v.z[i]*(u+vb[i]);
        if(15<=i&&i<26)v.ell[i-15]=2*u;
        if(i==29||i==31)v.lv+=2*u;
        if(i==30||i==32)v.lv-=2*u;
    }
    return true;
}
VI vfloor(VI a,VI d){assert(d>0);VI v=a/d;if(a<0&&a%d)--v;return v;}
VI vceil(VI a,VI d){return -vfloor(-a,d);}
bool vinterval(VLine const&v,VI&lo,VI&hi){
    lo=max(lo,VI(vrange[0]));hi=min(hi,VI(vrange[1]));
    if(lo>hi)return false;
    array<VI,24> a{};VI c=VI(vd)*v.c;
    for(int i=0;i<24;++i){
        VI f=vM[i];
        for(int j=0;j<34;++j)f+=VI(vF[i][j])*v.z[j];
        for(int j=0;j<11;++j)a[i]+=v.ell[j]*vL[j][i];
        c-=a[i]*f;
    }
    sort(a.begin(),a.end());VI low=0,high=0;
    for(int i=0;i<24;++i){low+=a[i]*vtarget[23-i];high+=a[i]*vtarget[i];}
    VI x=-high-c,z=-low-c,h=VI(vd)*v.lv;
    if(!h)return x<=0&&0<=z;
    if(h<0){h=-h;VI old=x;x=-z;z=-old;}
    lo=max(lo,vceil(x,h));hi=min(hi,vfloor(z,h));return lo<=hi;
}
'''
    path=Path(path);path.mkdir(parents=True,exist_ok=True)
    data=s.encode()
    (path/'variance.hpp').write_bytes(data)
    h=hashlib.sha256(data).hexdigest()
    (path/'variance.sha256').write_text(h+'\n')
    print('PREPARED EXACT VARIANCE HEADER',len(data),'SHA256',h,flush=True)

def read_header(path):
    path=Path(path);data=(path/'variance.hpp').read_bytes()
    assert hashlib.sha256(data).hexdigest()==(path/'variance.sha256').read_text().strip()
    return data.decode()

def filter_src(qpath,vpath):
    s=q4.filtered_source(qpath)
    s=base.once(s,'map<I,array<I,3>> qstats;',read_header(vpath)+'\nmap<I,array<I,3>> qstats;')
    s=base.once(s,'if(lo>hi)return 1;\n }\n return 2;\n}',r'''
    if(lo>hi)return 1;
 }
 VLine vl;
 if(!vbase(y,al,be,T,vl)||!vinterval(vl,lo,hi))return 1;
 return 2;
}''')
    return s

def census_src(qpath,vpath):
    s=two.census_src(qpath)
    s=base.once(s,'struct Task {',read_header(vpath)+'\nstruct Task {')
    s=base.once(s,'auto qtbase=qline(t.q,t.y,P,quarticpoly);',
        'auto qtbase=qline(t.q,t.y,P,quarticpoly);\n'
        '    VLine vl;assert(vbase(t.y,P.al,P.be,qtbase,vl));')
    s=base.once(s,'array<QInt,40> plus{},minus{};',r'''
            VI vr=vl.c;
            for(int j=0;j<11;++j)vr+=vl.ell[j]*p[j];
            bool unique=vl.lv!=0;VI required=0;
            if(unique){
                if(vr%vl.lv)continue;
                required=-vr/vl.lv;
                if(required<vrange[0]||required>vrange[1])continue;
            }else if(vr)continue;
            array<QInt,40> plus{},minus{};''')
    s=base.once(s,'if(i==1&&v==shifts[0])continue;',
        'if(i==1&&v==shifts[0])continue;\n'
        '                if(v<vrange[0]||v>vrange[1]||(unique&&v!=required))continue;')
    return s

def main():
    two.pins()
    a=argparse.ArgumentParser()
    p=a.add_subparsers(dest='mode',required=True)
    b=p.add_parser('prepare');b.add_argument('path')
    p.add_parser('check')
    for mode in ('run','aggregate'):
        b=p.add_parser(mode)
        for name in ('q','nshards'):b.add_argument(name,type=int)
        if mode=='run':b.add_argument('shard',type=int)
        b.add_argument('path')
        if mode=='run':b.add_argument('qprepared');b.add_argument('vprepared')
    args=a.parse_args()
    if args.mode=='prepare':prepare(args.path)
    elif args.mode=='check':two.small_test();orbit.check_literal()
    elif args.mode=='run':
        orbit.filter_src=lambda:filter_src(args.qprepared,args.vprepared)
        orbit.census_src=lambda:census_src(args.qprepared,args.vprepared)
        orbit.run(args.q,args.nshards,args.shard,args.path)
    else:orbit.aggregate(args.q,args.nshards,args.path)

if __name__=='__main__':main()
