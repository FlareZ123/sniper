"""Rational test graphs, adapted from A98 adaptive_global_lower98.py.
The literal pool is checked for unit Sobolev energy.
"""
from fractions import Fraction as F
from math import isqrt

# Integer ordinates on the twelve- or twenty-four-interval grids, denominator 100000.
RAW = [
[0,-7173,-14345,-6844,658,8159,15660,23162,14396,5631,-3134,-11900,0],
[0,12933,25865,38798,32204,25610,19017,12423,5829,-764,-7358,-3679,0],
[0,8010,16021,24031,32042,29094,26147,23200,20252,17305,14358,11410,8463,5516,2568,-379,-3326,-6274,-9221,-12168,-9735,-7301,-4867,-2434,0],
[0,3355,6710,10065,13420,4165,-5091,-14346,-23601,-32856,-21904,-10952,0],
[0,8459,16918,9902,2886,-4130,-11146,-18162,-25178,-32194,-21463,-10731,0],
[0,6174,12347,6274,200,-5874,-11948,-18021,-24095,-30169,-31524,-15762,0],
[0,6226,12452,18678,10465,2252,-5961,-14174,-22387,-30601,-20400,-10200,0],
[0,8897,14387,8756,5020,-2507,-8139,-13770,-19402,-25033,-30665,-15332,0],
[0,-14313,-28625,-29322,-21799,-14276,-6753,771,8294,15817,10545,5272,0],
[0,13260,4802,-3655,-12112,-20570,-13417,-6264,889,8042,20388,7597,0],
[0,-14601,-8223,-1845,4533,10911,17289,10911,4533,-1845,-8223,-14601,0],
[0,7144,14287,5599,-3090,-11778,-20466,-29155,-30747,-32339,-21559,-10780,0],
[0,15893,31786,26226,20665,15104,9544,3983,-1577,-7138,-12698,-6349,0],
[0,-15064,-7122,820,8762,10440,10082,3459,-1582,-9786,-16409,-8205,0],
[0,-15442,-18426,-2984,3246,7580,7852,7613,-479,-1714,-16661,-8331,0],
[0,-3036,-6071,-9107,-12143,-8711,-5279,-1847,1584,5016,8448,11880,15312,18744,22175,25607,29039,32471,35903,29919,23935,17951,11968,5984,0],
[0,7997,15993,23990,31987,29035,26084,23133,20182,17231,14280,11329,8378,5426,2475,-476,-3427,-6378,-9329,-12280,-9824,-7368,-4912,-2456,0],
]
# These arrays are candidate data only. Discard none silently: if an altered
# transcription exceeds unit energy, rescale it by an exactly certified factor.
def energy(g):
 return sum((y1-y0)**2/(x1-x0) for (x0,y0),(x1,y1) in zip(g,g[1:]))
def collinear(g):
 out=[]
 for x,y in g:
  while len(out)>=2 and (out[-1][1]-out[-2][1])*(x-out[-1][0])==(y-out[-1][1])*(out[-1][0]-out[-2][0]):out.pop()
  out.append((x,y))
 return tuple(out)
def safe(g):
 E=energy(g)
 if E>1:
  # maximal rational factor k/100000 with k^2 E <= 100000^2
  k=isqrt((100000**2*E.denominator)//E.numerator)
  g=[(x,y*F(k,100000)) for x,y in g]
 assert energy(g)<=1
 return collinear(g)
def pool():
 P=tuple((F(j,24),F(12,7)*F(j,24)*(1-F(j,24))) for j in range(25))
 S=((F(0),F(0)),(F(1,4),F(1,4)),(F(3,4),-F(1,4)),(F(1),F(0)))
 T=((F(0),F(0)),(F(1,2),F(1,2)),(F(1),F(0)))
 out=[P,S,T]
 # Rational tents and antisymmetric double tents on every 1/24 position.
 for j in range(1,12):
  x=F(j,24)
  for z in [x*(1-x),x*(1-2*x)/2]:
   h=F(isqrt((10**10*z.numerator)//z.denominator),100000)
   if z==x*(1-x):g=[(F(0),F(0)),(x,h),(F(1),F(0))]
   else:g=[(F(0),F(0)),(x,h),(1-x,-h),(F(1),F(0))]
   out.append(safe(g))
 for arr in RAW:
  out.append(safe([(F(i,len(arr)-1),F(y,100000)) for i,y in enumerate(arr)]))
 # Add all exact two-apex normalized bridge shapes, with apex coordinates
 # from a coarser 1/8 grid and a few rational relative amplitudes.
 for j in range(1,7):
  for k in range(j+1,8):
   if j+k>8:continue # reversal duplicate
   for rat in [F(-2),F(-1),F(-1,2),F(1,2)]:
    g=[(F(0),F(0)),(F(j,8),F(1)),(F(k,8),rat),(F(1),F(0))]
    out.append(safe(g))
 # Deduplicate orientation orbits, keeping the anchor and initial S,T.
 seen=set(); result=[]
 for g in out:
  assert g[0]==(0,0) and g[-1]==(1,0) and energy(g)<=1
  o=orient(g)
  if o[0] in seen:continue
  seen.add(o[0]);result.append(g)
 return result

def orient(g):
 return sorted({tuple(sorted((1-x if rev else x,sgn*y) for x,y in g)) for sgn in [-1,1] for rev in [False,True]})

if __name__=='__main__':
 G=pool();print('graphs',len(G),'max energy',max(energy(g) for g in G))
