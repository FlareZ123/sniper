"""Check the exact near-period/level-set certificates closing 18 of 19 rows
and the two structural bounds for the last row. No external solver needed.
Run in the same directory as coupled61-check97.py and the certificate JSON.
"""
import importlib.util,json
from pathlib import Path
here=Path(__file__).parent
p=here/'coupled61-check97.py'
if not p.exists():p=here/'checker97.py'
spec=importlib.util.spec_from_file_location('base',p)
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
P=61

def augmented(row,kind,profile,support_branch=False):
 b,c,s,T=row;a=b+c;u=P-s;t=(T+1)//2
 B,D,E,G=base.vector(*row,True,kind,profile)
 rb,rc,e,f,ra,ru=profile if kind==0 else (0,)*6
 X,Y,Z,F=profile if kind==1 else (0,)*4
 r,q,cat=profile if kind==2 else (0,0,-1)
 def ge(rhs,v):D.append(rhs);G.append(v)
 # Near-period sumset expansion. P_i={v:Delta(v)<=i}, including zero.
 for R,n,proper in [(rc,c,True),(ra,a,False),(rb,b,False),(ru,u,False)]:
  for k in range(1,n):
   for l in range(k,n-k):
    if proper or (P-1)*(n-k-l)>n*(n-1):
     ge(0,2*(int(R>=n-k-l)-int(R>=n-k)-int(R>=n-l)))
 # Superlevel expansion via Lipschitz translation of representation counts.
 # Representation function block, value(s), total mass, support cap, periods.
 data=[(0,(e,f),b*c,60,[(rb,b),(rc,c)]),
       (1,(X,),b*b,s,[(rb,b)]),
       (1,(Y,),b*c,s,[(rb,b),(rc,c)]),
       (1,(Z,),c*c,P,[(rc,c)]),
       (1,(X+Y,),a*b,s,[(ra,a),(rb,b)]),
       (1,(Y+Z,),a*c,P,[(ra,a),(rc,c)]),
       (1,(X+2*Y+Z,),a*a,P,[(ra,a)]),
       (2,(r,),u*b,P-a,[(ru,u),(rb,b)]),
       (2,(q,),u*c,P-b,[(ru,u),(rc,c)]),
       (2,(r+q,),u*a,P-b,[(ru,u),(ra,a)])]
 for block,values,mass,supp,sets in data:
  for k in range(2,(mass+supp-1)//supp+1):
   for l in range(1,k):
    if supp==P and P*(k-l)<=mass:continue
    for R0,n in sets:
     v=-2*int(R0>=n-l)+sum(int(v>=k-l)-int(v>=k) for v in values)
     ge(0,v)
 if support_branch:ge(32,2*int(rc>0))
 return B,D,E,G

def verify(row,certificate,branch='none'):
 b,c,s,T=row;B,D,_,_=augmented(row,0,(0,)*6,branch=='support')
 m=len(B)+len(D);coeff=[0]*m
 for i,v in certificate:
  assert type(i)==type(v)==int and 0<=i<m and coeff[i]==0
  coeff[i]=v
 assert all(v>=0 for v in coeff[len(B):])
 assert sum(v*x for v,x in zip(coeff,B+D))>0
 for kind,profiles in enumerate((base.dir_profiles(*row,True),base.sum_profiles(b,c),base.point_profiles(b,c,P-s,(T+1)//2))):
  for profile in profiles:
   if kind==0 and branch=='maxcorr' and profile[1]>11:continue
   _,_,E,G=augmented(row,kind,profile,branch=='support')
   vec=E+G;assert sum(v*vec[i] for i,v in certificate)<=0,(row,branch,kind,profile)
 return True

def main():
 rows=list(base.residual());old=json.loads((here/'coupled61-cert97.json').read_text());cert=json.loads((here/'strengthcert97.json').read_text())
 inds=[i for i in range(len(rows)) if f'{i}:0' not in old]
 assert len(inds)==19 and all(f'{i}:1' in old for i in inds)
 assert rows[4]==(10,15,40,22)
 assert set(cert)=={str(i) for i in inds}|{'4:maxcorr<=11'}
 for i in inds:assert verify(rows[i],cert[str(i)],'support' if i==4 else 'none')
 assert verify(rows[4],cert['4:maxcorr<=11'],'maxcorr')
 print('18 complete exclusions and final row bounds |C-C|<=31, max nonzero r_C>=12 verified exactly')
if __name__=='__main__':main()
