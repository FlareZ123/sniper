#!/usr/bin/env python3
"""Finite closure of the thirteen-divisible order branch, 169<=q<=754.
The only other admissible multiple of 13 in 26..754 is 26 (prior envelope).
Run from anywhere; uses temporary compilation and exact pinned dependencies."""
from math import gcd
from fractions import Fraction as F
from pathlib import Path
import tempfile,hashlib,subprocess,sys,re
here=Path(__file__).parent
qs=[q for q in range(169,755,13) if gcd(q,1155)==1 and q%4]
assert qs==[169,221,247,299,338,377,403,442,481,494,533,559,598,611,689,754]
def pin(name,sha):
 data=(here/name).read_bytes()
 assert hashlib.sha1(("blob %d\0"%len(data)).encode()+data).hexdigest()==sha
 return data.decode()
def checked_run(args):
 r=subprocess.run(args,check=True,text=True,capture_output=True)
 print(r.stdout,end='',flush=True);print(r.stderr,end='',file=sys.stderr,flush=True)
 return r.stdout+r.stderr
base13=r'''
#include <cstdio>
#include <algorithm>
#include <cassert>
using namespace std;
int main(){const int q=13,full=(1<<q)-1;int num=0,den=1;
 auto sh=[&](int a,int i){return ((a<<i)|(a>>(q-i)))&full;};
 for(int B=1;B<=full;B+=2){int b=__builtin_popcount((unsigned)B);
  int avail=full^B;for(int C=avail;C;C=(C-1)&avail){
   int c=__builtin_popcount((unsigned)C);if(2*b+c-1>=q)continue;
   int S=0;for(int i=0;i<q;i++)if(B>>i&1)S|=sh(B|C,i);
   int s=__builtin_popcount((unsigned)S),t=c;
   for(int i=0;i<q;i++)if(C>>i&1)t=min(t,__builtin_popcount((unsigned)(sh(C,i)&~S&full)));
   if(t>0&&t<c&&b*t*den>num*s){num=b*t;den=s;}
 }}
 printf("q13 nonclique max=%d/%d\n",num,den);assert(3*num==2*den);
}
'''
def divs(q):return [j for j in range(1,q+1) if q%j==0]
def leading(m):return F(6*m,91) if m%13==0 else F(m,17)
def nc(m):
 if m==13:return F(2,3)
 if m==26:return max(F(28,19),2*nc(13))
 if m==17:return F(9,11)
 if m==19:return F(12,13)
 return F(m,17)-F(1,4)
def ub(m,r,V,s):
 T=min(V,int(leading(m)*s/r))
 if T<V:T=min(T,int(nc(m)*s/r))
 return T
def thin():
 N=0;bad=[]
 for q in qs:
  for j in divs(q):
   m=q//j
   if min(j,m)<13:continue
   for r in range(1,m):
    for V in range(1,m-2*r):
     for s0 in range(2*r+V,m):
      T=ub(m,r,V,s0);t1=ub(m,r+1,V,s0+1)
      if T<1:continue
      for v in range(1,j//2+1):
       w=2*v-1;b=r*j+v;s=j*s0+w;t=min(j*T,j*(t1+1)-w,q-s)
       N+=1
       if 91*b*t>=(6*q-26)*s:bad.append((q,j,m,r,V,s0,v,T,t1,b,t,s))
 print('thin checked',N,'bad',len(bad),flush=True);assert N==547978 and not bad
with tempfile.TemporaryDirectory() as td:
 tmp=Path(td)
 (tmp/'base.cpp').write_text(base13)
 checked_run(['g++','-O3','-std=c++17',str(tmp/'base.cpp'),'-o',str(tmp/'base')])
 checked_run([str(tmp/'base')])
 thin()
 s=pin('disjoint-affine-finite9.cpp','02d955a3e656fac4cb03aa46fb6005fe556369af')
 for old,new in [
 ('4*q-17','6*q-26'),('68LL','91LL'),('68*product','91*product'),
 ('int b0=(6*q-26)*s/(68*T)+1','int b0=((6*q-26)*s+91*T-1)/(91*T)'),
 ('int req=(6*q-26)*s/(68*b)+1','int req=((6*q-26)*s+91*b-1)/(91*b)'),
 ('<=2LL*(6*q-26)*s0','<2LL*(6*q-26)*s0'),('<=(I)(6*q-26)*s0','<(I)(6*q-26)*s0'),
 ('<=(I)(6*q-26)*s)','<(I)(6*q-26)*s)'),('n/17','n/13'),('17*b<=q','13*b<=q'),
 ('gcd(q,15015)!=1','gcd(q,1155)!=1||q%13')]:
  assert old in s,old;s=s.replace(old,new)
 (tmp/'disjoint.cpp').write_text(s)
 checked_run(['g++','-O3','-std=c++17',str(tmp/'disjoint.cpp'),'-o',str(tmp/'disjoint')])
 out=checked_run([str(tmp/'disjoint'),'755','169'])
 assert 'FINAL nodes=2902 leaves=1464 rows=0' in out
 s=pin('composite-mixed-terminal-finite37.py','3ed703225bddbfe0637747ecaacc3f93768cab60')
 for old,new in [('range(17,D+1,2)','range(13,D+1,2)'),('D//m<17','D//m<13'),('D//m>=17','D//m>=13'),('ceildiv(s*D,17*B)','ceildiv((6*D-26)*s,91*B)'),('D//17','D//13')]:
  assert old in s,old;s=s.replace(old,new)
 (tmp/'overlap.py').write_text(s)
 total=0;leaves=0
 for q in qs:
  out=checked_run([sys.executable,str(tmp/'overlap.py'),str(q)])
  assert re.search(r'bad 0\s*$',out)
  n=int(re.search(r"'nodes': (\d+)",out).group(1));total+=n;leaves+=(n+1)//2
 print('overlap',len(qs),'orders',total,'nodes',leaves,'leaves')
 assert (total,leaves)==(16530,8273)
