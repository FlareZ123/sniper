#!/usr/bin/env python3
"""Build the extended exact interval checker from its pinned source.

Usage: python3 build_extended.py path/to/check-centered-crossing-wide-more-agent2.cpp output.cpp
The input must be the exact original Git blob a0fc906168110d20a28f7367cb69c1c15ee6ce0d.
"""
from pathlib import Path
import hashlib,sys
assert len(sys.argv)==3
src=Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='a0fc906168110d20a28f7367cb69c1c15ee6ce0d'
s=src.decode()
def repl(a,b):
 global s
 assert s.count(a)==1,(a[:120],s.count(a))
 s=s.replace(a,b)
repl('using namespace std;', '''using namespace std;
// 0: wide p<=1/4, L=64w; 1: wide 1/4<=p<=1/2;
// 2: mixed 1/2<=p<=3/4, 0<=R<=1; 3: wide above p=1/2.
int regime=0;''')
repl('int M,N,mode,shift,Jprod;A p,R,w,L,l,inv;', 'int M,N,mode,shift,Jprod;A p,R,w,L,basep,l,inv;')
repl('A u=1-inv;vector<A>', '''A u=mode==3?L*inv:1-inv;
  if(mode==3){A v=1-basep*inv;u.v=I(max(u.v.l,v.v.l),min(u.v.h,v.v.h));for(int k=0;k<3;k++)u.d[k]=I(max(u.d[k].l,v.d[k].l),min(u.d[k].h,v.d[k].h));if constexpr(H)for(int k=0;k<6;k++)u.g[k]=I(max(u.g[k].l,v.g[k].l),min(u.g[k].h,v.g[k].h));}
  vector<A>''')
repl('Jprod(64),p(A::var(b.x[0],0)),R(A::var(b.x[1],1)),w(A::var(b.x[2],2)),L((12+15*R)*w),l(md==0?A(1):md==2?L:1+L),inv(1/l)', '''Jprod(regime<=1?64:120),p(A::var(b.x[0],0)),R(A::var(b.x[1],1)),w(A::var(b.x[2],2)),L(regime==0?64*w:(12+15*R)*w),basep(sh==0?p*p*p:p*p),l(md==0?A(1):md==2?L:md==3?basep+L:1+L),inv(1/l)''')
a=s.index(' // Bounds valid for 1/2<=p<=3/4')
b=s.index(' I e1=bound*eps1*b.L.d[2];',a)
s=s[:a]+''' // The mathematical bounds for each regime are proved in the companion note.
 int J=regime<=1?40:80;
 I gl=1,tl=1,ll=1;for(int j=1;j<=J;j++){gl=gl*(1-b.pw[2*j]);tl=tl*(1-b.pw[2*j-1]);ll=ll*(1-b.pw[j]);}
 gl=gl*(1-b.pw[2*J+2]/(1-sq(p)));tl=tl*(1-b.pw[2*J+1]/(1-sq(p)));ll=ll*(1-b.pw[J+1]/(1-p));
 double g=(gl*sq(tl)).l,lam=regime==2?ll.l:1;if(!(g>0&&lam>0))return {INFINITY,INFINITY};
 I eps,eps1,prodErr;
 if(regime<=1){
  if((I(3)*b.pw[m-1]+I(m-1)*L*b.pw[m-5]).h>.25)return {INFINITY,INFINITY};
  eps=I(800)*(b.pw[2*m-1]+I(m)*L*b.pw[2*m-5])+I(1e22)*b.pw[(m-1)*(m-1)];
  eps1=I(800*m)*b.pw[2*m-5]+I(1e25)*b.pw[(m-1)*(m-1)];
  prodErr=I(2000)*b.pw[b.Jprod]+I(1000*m)*b.pw[128];
 }else if(regime==2){
  if((I(8)*b.pw[m]+I(4*(m-1))*L*b.pw[m-5]).h>.25)return {INFINITY,INFINITY};
  eps=I(160)*(b.pw[2*m]+I(m)*L*b.pw[2*m-5])+I(1e20)*b.pw[(m-1)*(m-1)];
  eps1=I(160*m)*b.pw[2*m-5]+I(1e24)*b.pw[(m-1)*(m-1)];
  prodErr=I(100)*b.pw[120]+I(1000*m)*b.pw[128];
 }else{
  if((I(5)*b.pw[m-1]+I(m-1)*L*b.pw[m-5]).h>.25)return {INFINITY,INFINITY};
  eps=I(12000)*(b.pw[2*m-1]+I(m)*L*b.pw[2*m-5])+I(1e22)*b.pw[(m-1)*(m-1)];
  eps1=I(2000*m)*b.pw[2*m-5]+I(1e25)*b.pw[(m-1)*(m-1)];
  prodErr=I(20000)*b.pw[120]+I(100000*m)*b.pw[128];
 }
 I gap=I(lam)*I(g)-eps;if(gap.l<=0)return {INFINITY,INFINITY};
 I bound=(1+I(4)/I(g))*sq(1+eps/I(gap.l));
 I e=I(4)*eps/I(g)+prodErr;
'''+s[b:]
repl('int m=b.x[0].h<=.3125?18:b.x[0].h<=.375?20:b.x[0].h<=.40625?20:b.x[0].h<=.453125?22:24;', '''double ph=b.x[0].h;
 int m=ph<=.03125?10:ph<=.0625?12:ph<=.125?14:ph<=.1875?16:ph<=.3125?18:ph<=.40625?20:ph<=.453125?22:ph<=.53125?24:ph<=.5625?28:ph<=.59375?32:ph<=.625?36:ph<=.65625?41:ph<=.6875?47:ph<=.71875?56:68;
 if(regime==3)m+=4;''')
repl('int mode=b.x[2].h<=.375?0:b.x[2].l>=.125?2:1;', '''int mode=regime==0?3:b.x[2].h<=.375?0:b.x[2].l>=.125?2:1;''')
repl('double z=(b.x[j].h-b.x[j].l)*(j==0?6:j==1?1:2);', '''double z=(b.x[j].h-b.x[j].l)*(regime==0?(j==0?1/b.x[0].mid():j==1?1:1/(b.x[2].mid()+b.x[0].l*b.x[0].l*b.x[0].l/64)):(j==0?6:j==1?1:2));''')
repl('assert(b.x[0].l>=.25&&b.x[0].h<=.5&&b.x[1].l>=1&&b.x[1].h<=2&&b.x[2].l>=0&&b.x[2].h<=1);', '''assert(b.x[0].l>=.0078125&&b.x[0].h<=.75&&b.x[1].l>=0&&b.x[1].h<=2&&b.x[2].l>=0&&b.x[2].h<=1);
 if(b.x[1].l>=1){if(b.x[0].h<=.25)regime=0;else if(b.x[0].l>=.25&&b.x[0].h<=.5)regime=1;else if(b.x[0].l>=.5)regime=3;else assert(false);}else{assert(b.x[0].l>=.5&&b.x[1].h<=1);regime=2;}''')
Path(sys.argv[2]).write_text(s)
