#!/usr/bin/env python3
"""Exact order-27 obstruction for width-six presentations whose six-atoms are K5-free."""
from pathlib import Path
import subprocess,tempfile
from verify31 import table,dot

RAYS={
4:(67250458,-6119663,-99979544,-100000000),5:(1,0,0,0),6:(1,0,0,0),7:(100000000000,100000000000,-21509987030,21509987030),8:(1675573155,100000000,-664151730,97123802),9:(-32729205,100000000,0,-27265480),10:(-15916464,100000000,0,-44608232),11:(-59385259,47001885,22713478,-22713478),12:(-67485149,14517945,26994212,-6748362),13:(-51901301,-7847660,20443945,3498429),14:(-21257301,-19590064,8156272,8028791),15:(9180837,-17106214,-3638211,6708806),16:(16693521,-10897537,-6460284,4115010),17:(100000000,-10067103,-38248008,3478895),18:(100000000,25457446,-38087377,-9897598),19:(100000000,85198605,-38051770,-32485521),20:(12017038,100000000,-4563046,-38061419),21:(-84126228,100000000,32093882,-38121387)}
GAPS=[26381269320,240,660,5931610894800,232374311202,51129475050,43821502080,14561672040,11432184660,10194317580,10273324680,10636992900,18327250920,139645620540,225909020670,479439664890,585221603340,816936648300]

def weighted_source(s):
 # Five-vertex deletions need not be connected; exclude K5, and weight
 # each clique of order j by 60/(6-j). Only p=5 is used.
 a='if(reach!=(1<<p)-1)continue;'
 b='F[j][d]=dot(w,z[j][r-d]);'
 c='v=add(v,z[__builtin_popcount(mask)][r-def]);'
 assert all(s.count(x)==1 for x in (a,b,c))
 return s.replace(a,'if(p!=5||E==1023)continue;').replace(b,'F[j][d]=(60/(6-j))*dot(w,z[j][r-d]);').replace(c,'int j=__builtin_popcount(mask);V a=z[j][r-def];for(auto&x:a)x*=60/(6-j);v=add(v,a);')

def rooted_source(s):
 # Fix a root with missing-core degree d. Its remaining common-core universe
 # has size r-d. The k neighbor missing sets may now have size zero.
 replacements=[
 ('int r;I F','int r,R,base,degroot;I F'),
 ('if(reach!=(1<<p)-1)continue;', 'if(p!=degroot||E!=(1<<e.size())-1)continue;'),
 ('int j=__builtin_popcount(m),lo=j,hi=0;', 'int j=__builtin_popcount(m),lo=max(0,j+1-base),hi=0;'),
 ('if(u[m]<j)', 'if(u[m]+base<j+1)'),
 ('u[m]>=__builtin_popcount(m)', 'u[m]+base>=__builtin_popcount(m)+1'),
 ('int lo=max(j,q+', 'int lo=max(max(0,j+1-base),q+'),
 ('lo=max(lo,j);','lo=max(lo,max(0,j+1-base));'),
 ('r=atoi(argv[1]);V w;', 'R=atoi(argv[1]);base=atoi(argv[6]);degroot=atoi(argv[7]);r=R-base;V w;'),
 ('assert(r>=1&&r<50);','assert(r>=0&&r<50&&base>=1&&base<=R&&degroot>=1&&degroot<=5);'),
 ('for(int j=1;j<=5;j++)for(int d=1;d<=r;d++)F[j][d]=dot(w,z[j][r-d]);','for(int j=1;j<=5;j++)for(int d=0;d<=r;d++)F[j][d]=dot(w,xmul(z[j][r-d]));'),
 ('for(int l=1;l<=r;l++)','for(int l=0;l<=r;l++)'),
 ('int m=argc>6?atoi(argv[6]):0,pmin=argc>7?atoi(argv[7]):1,pmax=argc>8?atoi(argv[8]):5;','int pmin=degroot,pmax=degroot;'),
 ('if(argc>10){enumerate=true;T=stoll(argv[9]);cap=stoll(argv[10]);}',''),
 ('genD(p,0,1,d);','genD(p,0,0,d);'),
 ('v=add(v,z[__builtin_popcount(mask)][r-def]);','v=add(v,xmul(z[__builtin_popcount(mask)][r-def]));'),
 ('assert(dot(w,v)==best);cout<<best','assert(dot(w,v)==best);v=add(v,z[1][r]);best=dot(w,v);cout<<best')]
 for a,b in replacements:
  assert s.count(a)==1,a
  s=s.replace(a,b)
 return s

BAD4={6:[],7:[],8:[1],9:[1],10:[1],11:[1,4,5],12:[1,4,5],13:[1,4,5],14:[1,4,5],15:[1],16:[1],17:[1],18:[1],19:[1],20:[1],21:[1]}
BAD5={6:[1],7:[],8:[1,2,3],9:[1,2],10:[1,2,4,5],11:[1,2,3,4,5,6],12:[1,2,3,4,5,6],13:[1,2,3,4,5,6],14:[1,2,3,4,5,6],15:[1,2,3,4,5,6],16:[1,2,4,5],17:[1,2],18:[1,2],19:[1,2],20:[1,2],21:[1,2]}

def support(exe,r,w,p):
 out=subprocess.check_output([str(exe),str(r),*map(str,w),'0',str(p),str(p)],text=True).splitlines()
 row=list(map(int,out[0].split()));assert row[1]==p and dot(w,row[-4:])==row[0]
 return row[0]

def main():
 src=Path(__file__).resolve().parent/'exact5.cpp'
 with tempfile.TemporaryDirectory() as td:
  td=Path(td);weighted=td/'weighted.cpp';weighted.write_text(weighted_source(src.read_text()))
  rooted=td/'rooted.cpp';rooted.write_text(rooted_source(src.read_text()))
  exact=td/'exact';other=td/'weighted';root=td/'root'
  for f,e in ((src,exact),(weighted,other),(rooted,root)):subprocess.run(['g++','-std=c++17','-O3',str(f),'-o',str(e)],check=True)
  for r,w in RAYS.items():
   z=table(r);N=-60*dot(w,z[0][r]);assert max(abs(dot(w,v)) for a in z for v in a)*60*32<2**57
   assert max(abs(x) for a in z for v in a for x in v)*60*32<2**57
   B=[0]+[60*support(exact,r,w,p) for p in range(1,6)]+[6*support(other,r,w,5)]
   C=[0]
   for m in range(1,28-r):C.append(max(C[m-p]+B[p] for p in range(1,min(6,m)+1)))
   gap=N-C[-1];assert gap==GAPS[r-4]>0
   print(r,'B',B[1:],'N',N,'gap',gap,flush=True)
   # Largest integer six-atom score allowed uniformly at this core.
   C=[0]
   for m in range(1,28-r):C.append(max(C[m-p]+B[p] for p in range(1,min(5,m)+1)))
   T=min((N-C[27-r-6*j]-1)//j for j in range(1,(27-r)//6+1))
   assert C[-1]<N and B[6]<=T
   # r<5 cannot contain K5. Otherwise root off a K5 and let k be
   # its degree into the clique; k>=1 because the atom is connected.
   if r<5:continue
   for k in range(1,min(5,r-1)+1):
    bad=[]
    for d in range(1,r+1):
     row=list(map(int,subprocess.check_output([str(root),str(r),*map(str,w),str(d),str(k)],text=True).splitlines()[0].split()))
     assert row[1]==k and dot(w,row[-4:])==row[0]
     if B[5]+60*row[0]>T:bad.append(d)
    expected=[] if k<=3 or r==5 else (BAD4 if k==4 else BAD5)[r]
    assert bad==expected,(r,k,bad,expected)
    print('root',r,k,'bad deficits',bad,flush=True)
 # r<=3 impossible by degree. r>=22 leaves at most five vertices at n=27;
 # thus the established width-five lower bound 32 applies. Pad smaller
 # counterexamples by universal core vertices to order 27.
 print('PASS: order <=27 width-six presentation requires K6 or K6-e atom with listed deficits (after padding to 27)')
if __name__=='__main__':main()
