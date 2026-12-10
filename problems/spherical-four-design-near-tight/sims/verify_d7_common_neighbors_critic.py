#!/usr/bin/env python3
"""Exact certificate for common-neighbor and phase-gap bounds in d=7.
All polynomial/interval operations use Fraction. No floating point or solver.
"""
from fractions import Fraction as Q
from math import comb,isqrt
H=Q(36,7)
# Rows: s interval endpoints, e=negative pair flag, direction, 5 dual
# coefficients scaled by 10^7, strict target for direction*T.
ROWS = [
    ('0', '3/20', 0, 1, [-227144, 62926, -1627065, 1141213, 36950], 7),
    ('3/20', '9/40', 0, 1, [-249317, -61747, -1256187, 1135860, 114306], 7),
    ('9/40', '3/10', 0, 1, [-289766, -175923, -995539, 1125595, 167209], 7),
    ('3/10', '33/100', 0, 1, [-255772, -287219, -750208, 1121940, 209857], -1),
    ('33/100', '159/400', 0, 1, [-308614, -253554, -604654, 1111585, 230367], 7),
    ('159/400', '93/200', 0, 1, [-316647, -285103, -314491, 1100755, 269030], 7),
    ('93/200', '213/400', 0, 1, [-287043, -210995, -93840, 1092419, 298230], 7),
    ('213/400', '453/800', 0, 1, [-219067, -97823, -45647, 1099041, 325933], 7),
    ('453/800', '933/1600', 0, 1, [-229042, -37935, 40910, 1102386, 338558], 7),
    ('933/1600', '1893/3200', 0, 1, [-241697, -9772, 93295, 1104433, 344977], 7),
    ('1893/3200', '3/5', 0, 1, [-251039, 6363, 114885, 1105706, 349545], 7),
    ('3/5', '31/50', 0, 1, [-313267, 28489, 120196, 1107649, 358096], -1),
    ('31/50', '71/100', 0, 1, [-570923, 68789, 120419, 1120445, 399312], 3),
    ('71/100', '4/5', 0, 1, [-463057, -332458, -561384, 1077249, 394218], 3),
    ('4/5', '99/100', 0, 1, [-508964, -1090463, -1651425, 1006768, 372557], -1),
    ('99/100', '1', 0, 1, [-293230, -1357448, -1864046, 976498, 364882], -1),
    ('0', '3/10', 0, -1, [-1541206, -88056, 670632, -1012197, -80666], -15),
    ('3/10', '33/100', 0, -1, [-926397, -166290, 663718, -1045096, -184511], -15),
    ('33/100', '16923/51200', 0, -1, [-857783, -156938, 695755, -1048579, -193769], -11),
    ('16923/51200', '339/1024', 0, -1, [-856369, -157184, 693804, -1048713, -194100], -11),
    ('339/1024', '4251/12800', 0, -1, [-853447, -158137, 688589, -1048952, -194636], -11),
    ('4251/12800', '2139/6400', 0, -1, [-847586, -160043, 678137, -1049431, -195709], -11),
    ('2139/6400', '1083/3200', 0, -1, [-835792, -163859, 657153, -1050394, -197857], -11),
    ('1083/3200', '111/320', 0, -1, [-811919, -171507, 614862, -1052337, -202158], -11),
    ('111/320', '291/800', 0, -1, [-777995, -177315, 553546, -1055128, -209628], -11),
    ('291/800', '159/400', 0, -1, [-719248, -182121, 446898, -1060075, -223780], -11),
    ('159/400', '93/200', 0, -1, [-593136, -190812, 230260, -1070629, -252155], -11),
    ('93/200', '3/5', 0, -1, [-315336, -160479, -245930, -1091155, -314069], -11),
    ('3/5', '31/50', 0, -1, [-219354, 71697, -66769, -1106047, -366907], -15),
    ('31/50', '4/5', 0, -1, [-283831, -17119, -1071092, -1072425, -413354], -11),
    ('4/5', '99/100', 0, -1, [-360567, -569659, -1941848, -1023056, -435194], -15),
    ('99/100', '199/200', 0, -1, [-93741, -833929, -2154759, -993776, -424564], -7),
    ('199/200', '1', 0, -1, [-96719, -847281, -2178377, -992423, -424931], -7),
    ('0', '3/10', 1, 1, [-1555675, -88590, 693483, 1011418, 80660], -17),
    ('3/10', '37/100', 1, 1, [-906872, -170476, 552849, 1046969, 193935], -17),
    ('37/100', '321/800', 1, 1, [-687554, -183145, 432642, 1061511, 227011], -13),
    ('321/800', '173/400', 1, 1, [-600680, -188227, 321396, 1069620, 246164], -13),
    ('173/400', '99/200', 1, 1, [-465641, -194407, 111468, 1080088, 272660], -13),
    ('99/200', '31/50', 1, 1, [-256084, -96772, -327391, 1094712, 334030], -13),
    ('31/50', '33/50', 1, 1, [-262391, 179559, -159713, 1107106, 392219], -17),
    ('33/50', '41/50', 1, 1, [-249447, -149113, -1224206, 1061493, 411554], -13),
    ('41/50', '499/500', 1, 1, [-363416, -671931, -1954069, 1018105, 428363], -17),
    ('499/500', '1997/2000', 1, 1, [-96034, -882832, -2155821, 991468, 420845], -9),
    ('1997/2000', '999/1000', 1, 1, [-95987, -884241, -2158762, 991288, 420843], -9),
    ('999/1000', '1', 1, 1, [-104665, -921141, -2143212, 990238, 417004], -9),
    ('0', '3/20', 1, -1, [-229588, 67648, -1672803, -1143278, -37196], 9),
    ('3/20', '3/10', 1, -1, [-319842, 30109, -1264352, -1126181, -123949], 9),
    ('3/10', '37/100', 1, -1, [-291950, -239785, -765332, -1117789, -214466], 1),
    ('37/100', '173/400', 1, -1, [-299404, -279529, -481128, -1107952, -254264], 9),
    ('173/400', '99/200', 1, -1, [-303190, -284143, -217349, -1098069, -287615], 9),
    ('99/200', '223/400', 1, -1, [-238202, -157461, -150320, -1095924, -314953], 9),
    ('223/400', '471/800', 1, -1, [-255632, -46459, 13467, -1101363, -337328], 9),
    ('471/800', '31/50', 1, -1, [-291144, 12028, 92516, -1106089, -354351], 9),
    ('31/50', '33/50', 1, -1, [-426229, 62280, 171165, -1114232, -377787], 1),
    ('33/50', '37/50', 1, -1, [-814991, 53020, 410542, -1138586, -423914], 5),
    ('37/50', '41/50', 1, -1, [-1404407, 27845, 1019702, -1182635, -487213], 5),
    ('41/50', '499/500', 1, -1, [-478970, -1082376, -1721877, -1005205, -379030], 1),
    ('499/500', '1', 1, -1, [-259745, -1314192, -1905621, -977591, -371030], 1),
]
def add(*ps):
 out={}
 for p in ps:
  for k,v in p.items():out[k]=out.get(k,Q(0))+v
 return {k:v for k,v in out.items() if v}
def scale(p,c):return {k:c*v for k,v in p.items() if c*v}
def mul(p,q):
 out={}
 for (i,j),v in p.items():
  for (k,l),w in q.items():out[i+k,j+l]=out.get((i+k,j+l),Q(0))+v*w
 return {k:v for k,v in out.items() if v}
def square(p):return mul(p,p)
ONE={(0,0):Q(1)}
R={(0,0):100-H*H,(1,1):-20*H,(0,2):H*H,(2,0):H*H}
def bernstein(p,lo,hi):
 # Substitute s=lo+(hi-lo)x,t=-1+2y then convert power to Bernstein.
 m=max((i for i,j in p),default=0);n=max((j for i,j in p),default=0)
 q=[[Q(0) for j in range(n+1)] for i in range(m+1)]
 for (i,j),v in p.items():
  for a in range(i+1):
   for b in range(j+1):
    q[a][b]+=v*comb(i,a)*lo**(i-a)*(hi-lo)**a*comb(j,b)*(-1)**(j-b)*2**b
 return [[sum(q[a][b]*Q(comb(i,a),comb(m,a))*Q(comb(j,b),comb(n,b)) for a in range(i+1) for b in range(j+1)) for j in range(n+1)] for i in range(m+1)]
def split1(v):
 L=[v[0]];R=[v[-1]]
 while len(v)>1:
  v=[(a+b)/2 for a,b in zip(v,v[1:])];L.append(v[0]);R.append(v[-1])
 return L,R[::-1]
def split(B,axis):
 if axis==0:
  cols=[split1(list(col)) for col in zip(*B)]
  return [list(row) for row in zip(*(x[0] for x in cols))],[list(row) for row in zip(*(x[1] for x in cols))]
 rows=[split1(row) for row in B]
 return [x[0] for x in rows],[x[1] for x in rows]
def positive(B,depth=0):
 flat=[x for row in B for x in row]
 if min(flat)>=0:return 1
 if max(flat)<0 or depth>=40:raise AssertionError(('Bernstein failed',str(min(flat)),str(max(flat)),depth))
 # Split along direction with larger max adjacent coefficient change.
 ds=max((abs(a-b) for x,y in zip(B,B[1:]) for a,b in zip(x,y)),default=0)
 dt=max((abs(a-b) for row in B for a,b in zip(row,row[1:])),default=0)
 return sum(positive(x,depth+1) for x in split(B,0 if ds>dt else 1))
def sqrt_range(x):
 assert x>0
 D=10**12;a=isqrt(x.numerator*D*D//x.denominator)
 return Q(a,D),Q(a+1,D)
def imul(x,y):
 vals=[a*b for a in x for b in y];return min(vals),max(vals)
def lin(c,a,b):return tuple(sorted((c*a,c*b)))
def objective(lo,hi,e,coeff,target,depth=0):
 a,b,d,f,g=coeff
 rlo=sqrt_range(10+H-2*H*hi*hi)[0];rhi=sqrt_range(10+H-2*H*lo*lo)[1]
 p=lin(-2*b,lo,hi);q=lin(d,Q(37,2)-2*hi*hi,Q(37,2)-2*lo*lo)
 w=tuple(sorted(((-1)**e*(Q(193,7)*f-20*g*lo),(-1)**e*(Q(193,7)*f-20*g*hi))))
 low=35*a-Q(74,7)*f+p[0]+q[0]+imul(w,(rlo,rhi))[0]
 if low>target:return 1
 if depth>=30:raise AssertionError(('objective failed',str(lo),str(hi),str(low),target))
 mid=(lo+hi)/2
 return objective(lo,mid,e,coeff,target,depth+1)+objective(mid,hi,e,coeff,target,depth+1)
RANGES={0:[(Q(0),Q(3,10),7,9),(Q(33,100),Q(3,5),7,8),(Q(31,50),Q(4,5),6,8),(Q(99,100),Q(1),5,7)],
        1:[(Q(0),Q(3,10),0,2),(Q(37,100),Q(31,50),1,2),(Q(33,50),Q(41,50),1,3),(Q(499,500),Q(1),2,4)]}
def threshold(lo,hi,e,direction):
 lower,upper=(5,9) if e==0 else (0,4)
 for l,r,L,U in RANGES[e]:
  if lo>=l and hi<=r: lower,upper=L,U
 return direction*(4*(lower if direction==1 else upper)-21+4*e)

def main():
 buckets={};leaves=0;objleaves=0
 for rawlo,rawhi,e,direction,ints,target in ROWS:
  lo,hi=Q(rawlo),Q(rawhi);assert 0<=lo<hi<=1 and e in (0,1) and direction in (-1,1)
  assert target==threshold(lo,hi,e,direction)
  coeff=[Q(v,10**7) for v in ints];a,b,d,f,g=coeff
  q={(0,0):-a,(0,1):-b,(0,2):-d};F={(0,0):direction*f,(0,1):direction*g}
  # q >=0, 1-q >=0, F>=0, and (1-q)^2<=F^2 R<=(1+q)^2
  fq=mul(square(F),R);low=add(ONE,scale(q,-1));high=add(ONE,q)
  for p in [q,low,F,add(fq,scale(square(low),-1)),add(square(high),scale(fq,-1))]:
   leaves+=positive(bernstein(p,lo,hi))
  objleaves+=objective(lo,hi,e,coeff,target)
  buckets.setdefault((e,direction),[]).append((lo,hi))
 for key,rs in buckets.items():
  assert rs[0][0]==0 and rs[-1][1]==1 and all(a[1]==b[0] for a,b in zip(rs,rs[1:]))
  assert {x for l,r,_,_ in RANGES[key[0]] for x in (l,r)} <= {x for a in rs for x in a}
 assert set(buckets)=={(e,d) for e in (0,1) for d in (-1,1)}
 print(f'PASS: {len(ROWS)} rational dual rows; {leaves} Bernstein leaves; {objleaves} strict objective leaves')
if __name__=='__main__':main()
