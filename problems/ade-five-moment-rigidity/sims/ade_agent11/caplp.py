import pickle,numpy as np
from math import lcm
from fractions import Fraction as F
from scipy.optimize import linprog
from functools import lru_cache
cols=pickle.load(open('cols.pkl','rb'));N=319;J=9
r=np.array([c[2] for c in cols]);fam=np.array([c[1] for c in cols]);K=325
# P_j(r)=r*K^j*T_j(2r/K-1), exact integer Newton coordinates.
from math import comb
P=[]
for x in range(10):
 Q=[1,2*x-K]
 for j in range(2,9): Q.append(2*(2*x-K)*Q[-1]-K*K*Q[-2])
 P.append([x*Q[j] for j in range(1,9)])
coeff=[[sum((-1)**(j-i)*comb(j,i)*P[i][k] for i in range(j+1)) for j in range(1,10)] for k in range(8)]
C0=[[sum(x*y for x,y in zip(c[3],a)) for a in coeff] for c in cols]
sc=[K**j for j in range(1,9)]
A=np.array([[float(x) for x in c] for c in C0]);rates=A/r[:,None]/sc
weights=np.array([[c[1]!='A',c[1]=='E' or (c[1]=='A' and c[2] not in (1,3)),(c[1]!='A')/c[2],(c[1]=='A' and c[2]>=29)/c[2]] for c in cols],dtype=float)
# raw rank budget h contains required >=206 D/E cost, >=301 reduced A/E cost, >=7 distinct D/E types, >=1 A>=29.
req=np.array([206,301,7,1]);wi=weights*r[:,None]
# decision vars 8 normalized moments, 4 nonnegative family multipliers, two support rates
B=12;M=14
@lru_cache(None)
def mat(k):
 return np.vstack([np.column_stack([rates[:k],weights[:k],-np.ones(k),np.zeros(k)]),np.column_stack([-rates[:k],weights[:k],np.zeros(k),-np.ones(k)])])
def allowed(k,H,p,q):
 dc=337-sum(int(r[i])*abs(a) for i,a in H if fam[i]=='D')
 ac=432-sum(int(r[i])*abs(a) for i,a in H if fam[i]=='A')
 ix=np.arange(k);ok=((fam[:k]!='D')|(r[:k]<=dc))&((fam[:k]!='A')|(r[:k]<=ac))
 return ix[ok&(r[:k]<=p)],ix[ok&(r[:k]<=q)]
def solve(k,H):
 p=N-sum(r[i]*a for i,a in H if a>0);q=N+sum(r[i]*a for i,a in H if a<0)
 if min(p,q)<0:return 'budget',None
 # h for cost and distinct support, A occurrence: adjust by |coeff| for occurrence count relaxation and exactly one for distinct
 h=req.copy()
 for i,a in H:
  h[0]-=abs(a)*int(fam[i]!='A')*r[i];h[1]-=abs(a)*int(fam[i]=='E' or (fam[i]=='A' and r[i] not in (1,3)))*r[i];h[2]-=int(fam[i]!='A');h[3]-=int(fam[i]=='A' and r[i]>=29)
 h=np.maximum(h,0)
 t=-sum(a*rates[i]*r[i] for i,a in H)
 if k<1:return 'leaf',None
 c=np.r_[-t,-h,p,q]
 ip,iq=allowed(k,H,p,q);rows=np.r_[ip,iq+k];
 # An absent sign has zero contribution. If the cap itself is already violated, the caller records the direct budget rejection.
 if any(337-sum(int(r[i])*abs(a) for i,a in H if fam[i]=='D')<0 for _ in [0]) or 432-sum(int(r[i])*abs(a) for i,a in H if fam[i]=='A')<0:return 'family',None
 bounds=[(-1,1)]*8+[(0,1)]*4+[(None,None) if len(ip) else (0,0),(None,None) if len(iq) else (0,0)]
 sol=linprog(c,A_ub=mat(k)[rows],b_ub=np.zeros(len(rows)),bounds=bounds,method='highs')
 if not sol.success or sol.fun>-1e-6:return 'remain',None
 # convert exact normalized direction and multipliers to integers at scale 1e8. Include common denominator of A columns.
 z=[int(round(x*10**10)) for x in sol.x[:8]]+[max(0,int(round(x*10**10))) for x in sol.x[8:B]]
 if exact(k,H,z,sc):return 'cut',z
 return 'roundfail',None
@lru_cache(None)
def ints(sc_tuple):
 D=lcm(*(c[j].denominator*sc_tuple[j] for c in C0 for j in range(8)))
 C=[[int(c[j]*D/sc_tuple[j]) for j in range(8)] for c in C0];return D,C

def exact(k,H,z,sc):
 D,C=ints(tuple(sc));t=-sum(a*sum(x*y for x,y in zip(C[i],z)) for i,a in H);p=N-sum(int(r[i])*a for i,a in H if a>0);q=N+sum(int(r[i])*a for i,a in H if a<0);h=list(map(int,req));
 for i,a in H:
  h[0]-=abs(a)*int(fam[i]!='A')*int(r[i]);h[1]-=abs(a)*int(fam[i]=='E' or (fam[i]=='A' and r[i] not in (1,3)))*int(r[i]);h[2]-=int(fam[i]!='A');h[3]-=int(fam[i]=='A' and r[i]>=29)
 h=[max(x,0) for x in h];assert min(z[8:])>=0
 target=t+D*sum(a*b for a,b in zip(z[8:],h));up=None;un=None
 ip,iq=allowed(k,H,p,q);ip=set(ip);iq=set(iq)
 for i in sorted(ip|iq):
  rr=int(r[i]);v=sum(a*b for a,b in zip(C[i],z));w=D*(z[8]*int(fam[i]!='A')*rr+z[9]*int(fam[i]=='E' or (fam[i]=='A' and rr not in (1,3)))*rr+z[10]*int(fam[i]!='A')+z[11]*int(fam[i]=='A' and rr>=29));
  if i in ip and (up is None or (v+w)*up[1]>up[0]*rr):up=(v+w,rr)
  if i in iq and (un is None or (-v+w)*un[1]>un[0]*rr):un=(-v+w,rr)
 if up is None:up=(0,1)
 if un is None:un=(0,1)
 spread=up[0]*un[1]+un[0]*up[1]
 return target*up[1]*un[1]>p*up[0]*un[1]+q*un[0]*up[1]+max(0,-min(p,q)*spread)
if __name__=='__main__':
 import time,json
 t=time.time();cuts=[];rem=[]
 for i,c in enumerate(cols):
  if c[1]!='D' or not 130<=c[2]<=164:continue
  for a in range(1,N//c[2]+1):
   status,z=solve(i,[(i,a)]);print(c[:3],a,status,flush=True)
   if z:cuts.append([i,a,z])
   else:rem.append([i,a])
 print('elapsed',time.time()-t,'cuts',len(cuts),'remaining',rem)
 json.dump({'sc':sc,'cuts':cuts,'rem':rem},open('rootlp.json','w'))
