"""Independent exact checker for the new convex-charge bootstraps.
Only Fraction arithmetic is used.  Search/optimization is not imported.
"""
from fractions import Fraction as Q
from pathlib import Path
import json
HERE=Path(__file__).parent

def phi(H,d,y):
    return y*y/H if 2*y<=H*d else d*y-Q(H)*d*d/4

def verify_one(path):
 rows=json.loads(path.read_text());prev=None
 for i,r in enumerate(rows):
  K=r['K']; a=Q(r['alpha']);mu=Q(r['mu']);tau=Q(r['tau']);H=r['H'];theta=Q(r['theta']);C=Q(r['C']);J=r['J'];fm=Q(r['Fmax']);mp=Q(r['mup'])
  assert K>0 and a==Q(5,6)-Q(1,3*K)
  assert H>0 and 0<mp and 0<=mu and 0<theta and 2*theta<a
  assert (H+1)*theta>tau+Q(H*(H+1),2*K)
  d=a-2*theta; lip=min(2*mu/H,d)
  assert min(tau-a,tau/2)+lip>=0
  for p in range(H+1):
   for q in range(p+1):
    if p+q<=H:
     charge=2*p*tau-2*p*p*theta+Q((p-q)*p*(p-1),K)+p*q*(min(tau-a,tau/2)+lip)
     assert charge<=C,(i,p,q,charge,C)
  f=lambda j:1+C+mu+j*(mu+tau-a)-a*j*j
  assert all(f(j)<=fm for j in range(J+1))
  assert f(J+1)<0 and mu+tau-a<=2*a*(J+1)
  assert K*phi(H,d,mp)>=fm
  if prev is None:assert mu>=1 and tau>=2
  else:
   assert mu>=Q(prev['mup'])
   assert tau>=min(Q(prev['tau']),1+Q(prev['mup'])+Q(prev['J']*(prev['J']+1),K))
  prev=r
 print(path.name,'PASS',len(rows),'rows','final j<=',J,'m/k<=',mp)
 return rows

def verify_cond(path):
 r=json.loads(path.read_text());K=r['K'];a=Q(r['alpha']);mu=Q(r['mu']);tau=Q(r['tau']);theta=Q(r['theta']);d=a-2*theta
 assert K==250 and a==Q(5,6)-Q(1,3*K)
 assert 4*theta>tau+Q(6,K) and d>0
 assert {(x['p'],x['q']) for x in r['rows']}=={(0,0),(1,0),(1,1),(2,0),(2,1),(3,0)}
 for row in r['rows']:
  p,q,h=row['p'],row['q'],row['h'];mp=Q(row['mup'])
  assert h==p+q and p>=q>=0 and mp>0
  if h==0:
   # Direct low-low bound, and retain the exact t bound already obtained.
   f=lambda j:1+j*tau-a*j*(j+1)
   assert all(f(j)<=d*mp*K for j in range(3))
  else:
   C=2*p*tau-2*p*p*theta+Q((p-q)*p*(p-1),K)+p*q*(min(tau-a,tau/2)+min(2*mu/h,d))
   assert C==Q(row['C'])
   f=lambda j:1+C+mu+j*(mu+tau-a)-a*j*j
   assert max(f(j) for j in range(3))<=Q(row['Fmax'])
   assert K*phi(h,d,mp)>=Q(row['Fmax'])
 print(path.name,'PASS',len(r['rows']),'conditional cases')
 return r


def verify_all():
    r200=verify_one(HERE/'rational200.json')[-1]
    r250=verify_one(HERE/'rational250.json')[-1]
    conditional=verify_cond(HERE/'conditional250.json')
    assert r200['J']==3 and Q(r200['mup'])<=Q(203,500)
    assert 1+Q(r200['mup'])+Q(12,200)<=Q(733,500)
    assert r250['J']==2 and Q(r250['mup'])<=Q(conditional['mu'])
    assert 1+Q(r250['mup'])+Q(6,250)<=Q(conditional['tau'])


if __name__=='__main__':
    verify_all()
