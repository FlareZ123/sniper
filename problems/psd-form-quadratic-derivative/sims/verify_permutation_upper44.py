"""Exact replay of upper angular band and high pure arc (Agent44).
No optimization or floating point. Optional --lean-out writes independent
ordinary-kernel certificate declarations using explicit positive integer weights.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, lcm
from pathlib import Path
import argparse, base64, json, zlib

S0,S1=F(1,6),F(9,14)
from math import isqrt
C0=F(isqrt(S0.numerator*10**28//S0.denominator)+1,10**14)
C1=F(isqrt(S1.numerator*10**28//S1.denominator)+1,10**14)
assert C0>0 and C0*C0>=S0 and C1>0 and C1*C1>=S1

def basis(p):
 z,*y=p; assert len(y)==8 and sum(y)==0 and any(p)
 t,p3,p4,p5,p6=(sum(a**k for a in y) for k in range(2,7))
 return [z**6,z**4*t,z**3*p3,z*z*t*t,z*z*p4,z*t*p3,z*p5,t**3,t*p4,p3**2,p6]

def target(D,B,G,S):
 U=S+D/8
 return [30*D,12*B+2*D,6*G,2*D+F(36,7)*B,2*U+F(3,2)*B,F(26,7)*G,F(5,2)*G,F(66,7)*D,F(30,7)*U+F(3,2)*D,F(18,7)*S,F(15,4)*U]

def powbern(k,i,a,b):
 return sum((F(comb(k,j)*comb(i,j),comb(4,j))*a**(k-j)*(b-a)**j for j in range(min(i,k)+1)),F(0))

def control(rect,i,j):
 a,b,c,d=rect;x,x2,x4=[powbern(k,i,a,b) for k in (1,2,4)];v2,v3,v4=[powbern(k,j,c,d) for k in (2,3,4)]
 return (1-x4*v4,(1-x4)*v2+(1-v4)*x2,(1-x4)*v3,(1-v4)*x,(1-x4)*v4*S1+(1-v4)*S0)

def special(q):
 D,B,g1,g0,S=q
 return (D==0 and B==g1==g0==S==0) or (D>0 and D==B and ((g1==D and g0==0 and S==S1*D) or (g0==D and g1==0 and S==S0*D)))

def solve(ps,tgt):
 # exact overdetermined Gaussian elimination; require independent columns
 A=[[F(v) for v in row]+[F(b)] for row,b in zip(zip(*(basis(p) for p in ps)),tgt)]
 n=len(ps);m=len(A)
 for j in range(n):
  k=next(i for i in range(j,m) if A[i][j]);A[j],A[k]=A[k],A[j];d=A[j][j];A[j]=[v/d for v in A[j]]
  for i in range(m):
   if i!=j:
    d=A[i][j];A[i]=[x-d*y for x,y in zip(A[i],A[j])]
 assert all(not any(row) for row in A[n:])
 w=[A[i][-1] for i in range(n)];assert all(x>0 for x in w)
 assert all(sum(x*y for x,y in zip(w,row))==v for row,v in zip(zip(*(basis(p) for p in ps)),tgt))
 den=lcm(*(x.denominator for x in w));return [int(x*den) for x in w],den

def alt(k,m):
 # raw angular simplex (7,-1,...,-1), normalized angular coord y/sqrt(56)
 # target for (1,y), operator partial_z^2+8 Delta_H, plus the auxiliary increments
 H=[30,784,2016,22400,9520,69888,47040,1655808,841344,290304,505680]
 H[0]=m;H[1]+=56*k;H[2]+=2016;H[3]+=6272;H[4]+=4816
 return H

def lr(x):
 x=F(x);return f'({x.numerator}/{x.denominator} : Rat)'
def lint(x):return str(x) if x>=0 else f'({x})'
def ll(xs):return '['+','.join(lint(x) for x in xs)+']'
def decl(name,expr,ps,w,den):
 points='['+','.join(ll(p) for p in ps)+']'
 return f'theorem {name} : {expr} {points} {ll(w)} {den} = true := by decide +kernel\n#print axioms {name}\n'

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--lean-out',type=Path);args=ap.parse_args();root=Path(__file__).parent
 points,supports,alts=json.loads(zlib.decompress(base64.b64decode((root/'upper_band44_data.b64').read_text().strip())))
 a,b,c=F(0),F(1,2),F(1);m=F(3,4)
 rects=[(a,b,a,b),(a,b,b,c),(b,c,a,b),(b,m,b,m),(b,m,m,c),(m,c,b,m),(m,c,m,c)]
 # exact grid coverage, not just areas
 for i,j in product(range(4),repeat=2):
  x,y=F(2*i+1,8),F(2*j+1,8)
  assert sum(a<x<b and c<y<d for a,b,c,d in rects)==1
 ds=[];ns=nsp=0
 for k,rect in enumerate(rects):
  for i,j in product(range(5),repeat=2):
   q=control(rect,i,j);D,B,g1,g0,S=q;expr='checkCtrl (control '+' '.join(lr(x) for x in rect)+f' {i} {j})'
   if special(q):ps=[];w=[];den=1;nsp+=1
   else:
    assert D>0;ps=[points[v] for v in supports[ns]];w,den=solve(ps,target(D,B,abs(g1)*C1+abs(g0)*C0,S));ns+=1
   ds.append(decl(f'control_{k}_{i}_{j}',expr,ps,w,den))
 assert ns==len(supports)==146 and nsp==29
 for i,(k,m) in enumerate([(F(16),F(115)),(F(114,7),F(119))]):
  ps=alts[i];w,den=solve(ps,alt(k,m));ds.append(decl(f'alt_{i}',f'checkAlt {lr(k)} {lr(m)}',ps,w,den))
 print(f'PASS {ns} upper cubatures, {nsp} analytic controls, 2 auxiliary cubatures; {11*(ns+2)} exact equations')
 if args.lean_out:
  args.lean_out.mkdir(parents=True,exist_ok=True);template=(root/'PermUpper44.lean.in').read_text()
  for i in range(0,len(ds),10):
   (args.lean_out/f'Upper{i//10:02d}.lean').write_text(template+'\n'+''.join(ds[i:i+10])+'\nend PermUpper44\n')
