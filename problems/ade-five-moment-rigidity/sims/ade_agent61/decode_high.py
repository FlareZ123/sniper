"""Expand compact high-tail directions using exactly the original integer normalization."""
import json,math
from independent import columns
T,V,L=columns(319,9)
for name in ['high-rootcuts','high-knapcuts']:
 D=json.load(open(name+'-normal.json'));R=[]
 for row in D:
  i=row[0];z=row[-1];assert 483<=i<len(T) and len(z)==8 and all(isinstance(x,int) for x in z)
  S=[1<<max(0,max((abs(v[j])+r-1)//r for v,(r,f,x) in zip(V[:i+1],T)).bit_length()-1) for j in range(1,9)];Sm=max(S)
  a=[x*(Sm//s) for x,s in zip(z,S)];g=math.gcd(*a);assert g;a=[x//g for x in a];R.append(row[:-1]+[a])
 json.dump(dict(N=319,J=9,cuts=R),open(name+'.json','w'),separators=(',',':'))
