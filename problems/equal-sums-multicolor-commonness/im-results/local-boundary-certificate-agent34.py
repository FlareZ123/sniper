"""Exact eventual weighted positivity at ratios 12,13, all n mod t."""
from fractions import Fraction as Q
from pathlib import Path
from runpy import run_path
verify=run_path(str(Path(__file__).with_name('exact-blocks-agent34.py')))['verify']

# lambda in millionths; delta_t and delta_(t+1) in hundred-millionths,
# with a further safety subtraction of 20 units.
LAMS={12:[922480,922480,914198,913927,915272,916487,917570,918572,919508,920374,921167,921879],13:[846850,846850,839097,838839,839979,841011,841943,842817,843642,844414,845127,845777,846358]}
DELTAS={12:[(3145818,2804127),(3145818,2804127),(3096546,2761847),(3094904,2760437),(3103034,2767417),(3110339,2773687),(3116818,2779247),(3122785,2784369),(3128337,2789129),(3133453,2793520),(3138120,2797526),(3142301,2801110)],13:[(2778484,2494717),(2778484,2494717),(2734617,2456747),(2733130,2455460),(2739690,2461140),(2745599,2466257),(2750912,2470857),(2755871,2475165),(2760532,2479184),(2764878,2482945),(2768876,2486404),(2772509,2489549),(2775748,2492351)]}

def check_robin(q,m,d):
 assert q>0 and 0<d<=Q(8,m*m)
 p=1+q-d;assert p>0
 for j in range(1,m):
  p=(1+q if j==m-1 else 2)-d-1/p;assert p>0

def mat(t,mass,lam,beta=Q(47,10)):
 n=2*t+1;M=[[Q(int(i==j)) for j in range(n)] for i in range(n)];M[-1][-1]=beta
 def sq(v,c):
  for i,a in v.items():
   for j,b in v.items():M[i][j]+=c*a*b
 def f(r):return {i:Q(1) for i in list(range(r,t))+list(range(t,t+r))}
 for r in range(t+1):sq(f(r),mass[r]*(Q(1,2) if r in (0,t) else 1))
 for r in (0,t):
  v=f(r);v[n-1]=-Q(1,2);sq(v,-lam/2)
 return M

def congr_add(M,H,R):
 for i,u in enumerate(R):
  for j,v in enumerate(R):
   for a,c in u.items():
    for b,d in v.items():M[a][b]+=c*d*H[i][j]

def combined(t,r,mass,dl,lam):
 Hf=mat(t,[mass-dl if 1<=i<r else mass for i in range(t+1)],lam);Hl=mat(t,[mass]*(t+1),lam)
 d=2*t+r;M=[[Q(0)]*d for _ in range(d)]
 R=[{t+r+s:-Q(1,2)} for s in range(t)]+[{s:Q(1)} for s in range(t)]+[{t+r+s:Q(1) for s in range(t)}];congr_add(M,Hf,R)
 R=[{} for _ in range(2*t+1)];R[-1]={t+r+s:Q(1) for s in range(t)}
 for s in range(t):
  sp=(r-1-s)%t
  if s<r:R[s]={t+sp:Q(-1)};R[t+s]={sp:Q(-1)}
  else:R[s]={sp:Q(-1)};R[t+s]={t+r+s:Q(1,2)}
 congr_add(M,Hl,R)
 for s in range(r):M[s][s]+=1
 for s in range(t):M[t+r+s][t+r+s]+=20
 v={s:Q(1) for s in range(r)};v.update({t+r+s:Q(1,2) for s in range(r)})
 for i,a in v.items():
  for j,b in v.items():M[i][j]-=lam*a*b
 return M

if __name__=='__main__':
 total=0
 for t in (12,13):
  for r in range(t):
   lam=Q(LAMS[t][r],10**6);da,db=[Q(v-20,10**8) for v in DELTAS[t][r]];q=1-8/(lam*t)
   check_robin(q,t,da);check_robin(q,t+1,db);assert da>=db
   mass=t*da;dl=(t-r)*(da-db);assert mass<1
   length=max(r-1,0);count=0
   for s in range(t+2-length) if length else [0]:
    w=[mass-dl if s<=i<s+length else mass for i in range(t+1)];verify(mat(t,w,lam),delta=Q(1,10000));count+=1
   if r:verify(combined(t,r,mass,dl,lam));count+=1
   total+=count;print('PASS',t,r,count,flush=True)
 assert total==211
 print('PASS: 50 Robin matrices; 211 local/boundary matrices')
