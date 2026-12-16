import numpy as np, math, cmath
from scipy.optimize import root

def fun(q,z,u,J=50):
 t=1+q;den=t;qa=q;tz=t*z;zp=1;T=u*u;V=2*u;W=2;f=z-u+T;fu=-1+V;fuu=W;fz=1
 for j in range(2,J):
  qa*=q;den+=qa;zp*=tz;A=-t*zp/den
  W=A*(2*V+u*W);V=A*(T+u*V);T=A*u*T;f+=T;fu+=V;fuu+=W
  if z!=0:fz+=(j*(j-1)/2)*T/z
 return f,fu,fuu,fz

def crit(q,a,b):
 for _ in range(40):
  f,fu,fuu,fz=fun(q,a,b)
  dz=f/fz
  dzu=(fun(q,a+1e-6,b)[1]-fun(q,a-1e-6,b)[1])/2e-6
  du=(fu-dzu*dz)/fuu
  a-=dz;b-=du
  if abs(dz)+abs(du)<1e-10:break
 return float(a),float(b)

def guess(q,z,u):
 for _ in range(60):
  f,fu,_,_=fun(q,z,u)
  if abs(fu)<1e-16:break
  d=f/fu
  if abs(d)>.15:d*=.15/abs(d)
  u-=d
  if abs(d)<1e-11:break
 return u

def pts(q,a,b,R,h,N=100):
 # actual boundary traversal, starting at real left anchor
 f,fu,fuu,fz=fun(q,a,b);k=math.sqrt(2*fz*h/fuu)
 u=guess(q,a-h,b-k);z0=complex(a-h);arr=[]
 zlist=[]
 # Chebyshev clusters near endpoints, use squares to focus critical region
 for j in range(N+1):
  v=(1-math.cos(math.pi*j/N))/2;zlist.append(a-h-v*(R+a-h))
 for j in range(1,2*N+1):
  v=j/(2*N);zlist.append(R*cmath.exp(1j*math.pi*(1-v)))
 for j in range(1,N+1):
  v=(1-math.cos(math.pi*j/N))/2;zlist.append(R-v*(R-a-h))
 for j in range(1,N+1):
  v=j/N;zlist.append(a+h*cmath.exp(1j*math.pi*v))
 for z in zlist:
  z=complex(z)
  if abs(z.imag)<1e-14:z=complex(z.real,0)
  # track from previous, with small step relative to collision distance
  for _ in range(1000):
   delta=z-z0
   if abs(delta)<1e-14:break
   lim=min(.005,max(1e-7,.12*abs(z0-a)))
   if abs(delta)>lim:delta*=lim/abs(delta)
   z0+=delta;u=guess(q,z0,u)
  # choose negative imaginary sqrt for z upper lip
  s=cmath.sqrt(complex(a-z.real,-abs(z.imag)))
  arr.append((s,u,z))
 return arr

from scipy.interpolate import AAA
import subprocess,sys,os,json
S=1<<44
EXE=os.environ.get('RR_BOUNDARY_EXE','/tmp/rr_boundary136')
RADS={0:.47,1:.48,2:.49,3:.49}

def call(mode,g,l,u,ag,bg,table=None):
 return subprocess.run([EXE,mode,str(g),str(l),str(u),repr(ag),repr(bg)],input=table,text=True,capture_output=True,timeout=180)

def pairdata(out):
 z=out.stdout.splitlines()[0].split();assert z[0]=='PAIR';return list(map(int,z[1:]))

def propose(g,l,u,p,tol=1e-6):
 q0,a,b,aq,bq,H,delta,kl,kh=p;Q=max(q0-l,u-q0);h=(H//2)/S;R=RADS[g];d=delta//5
 qs=[l,(l+q0)//2,q0,(q0+u)//2,u];ss=[];us=[];ys=[]
 for qn in qs:
  q=qn/S;y=(qn-q0)/Q;aa=a/S+(aq/S)*((qn-q0)/S);bb=b/S+(bq/S)*((qn-q0)/S)
  data=pts(q,aa,bb,R,h,64);s=np.array([v[0] for v in data]);v=np.array([v[1] for v in data]);
  if abs(v[0]-v[-1])>1e-4 or max(abs(v))>10:raise ValueError('bad numerical tracking')
  ss.append(s);us.append(v);ys.append(np.full(len(s),y))
 app=AAA(ss[2],us[2],rtol=tol,max_terms=28,clean_up=True);poles=app.poles()
 # Extra poles strictly inside the removed disk model the tiny moving-center
 # error as a Laurent expansion; all poles are checked exactly by C++.
 k=math.sqrt(h);poles=np.concatenate([poles,np.array([0,k/4,-k/4,1j*k/4,-1j*k/4])]);
 qlo=l/S;qhi=u/S;ac=[a/S+(aq/S)*(qlo-q0/S),a/S+(aq/S)*(qhi-q0/S)]
 for pole in poles:
  if pole.real>=0 and pole.imag<=0 and abs(pole)**2>=h and any(abs(aa-pole*pole)<=R for aa in ac):raise ValueError('proposal pole inside')
 poles=np.array([complex(round(x.real*S)/S,round(x.imag*S)/S) for x in poles]);s=np.concatenate(ss);v=np.concatenate(us);y=np.concatenate(ys)
 V=np.column_stack([np.ones(len(s)),1/(s[:,None]-poles[None,:])]);W=np.column_stack([V,V*y[:,None],V*y[:,None]**2]);scale=np.linalg.norm(W,axis=0);coef=np.linalg.lstsq(W/scale,v,rcond=1e-12)[0]/scale;err=max(abs(W@coef-v));
 if err>d/S/4:raise ValueError('fit error '+str(err)+' radius '+str(d/S))
 m=len(poles)+1;coef=coef.reshape(3,m).T
 def fix(z):return str(round(z.real*S))+' '+str(round(z.imag*S))
 lines=[f'{len(poles)} {d} {Q}']+[fix(z) for z in poles]+[' '.join(fix(z) for z in row) for row in coef]
 return '\n'.join(lines)+'\n',err

def cover(g,l,u,ag,bg,records,depth=0):
 out=call('propose',g,l,u,ag,bg)
 if out.returncode==0:
  p=pairdata(out)
  try:
   table,err=propose(g,l,u,p)
   out=call('check',g,l,u,ag,bg,table)
   if out.returncode==0:
    print(out.stdout.splitlines()[-1], 'fit',err,flush=True)
    records.append({'group':g,'lo':l,'hi':u,'ag':ag,'bg':bg,'table':table,'result':out.stdout.splitlines()[-1]})
    return p[1]/S,p[2]/S
   print('FAIL',g,l/S,u/S,depth,out.stderr.strip()[-300:],flush=True)
  except (ValueError,subprocess.TimeoutExpired,AssertionError) as e:print('PROPOSAL FAIL',g,l/S,u/S,depth,str(e),flush=True)
 else:print('PAIR FAIL',g,l/S,u/S,depth,flush=True)
 if depth>=12 or u-l<1000:raise RuntimeError('unresolved')
 m=(l+u)//2;ag,bg=cover(g,l,m,ag,bg,records,depth+1);return cover(g,m,u,ag,bg,records,depth+1)

def main():
 g,lo,hi=map(int,sys.argv[1:4]);step=int(sys.argv[4]) if len(sys.argv)>4 else 5
 a,b=.3996023962,1.4318348337
 for k in range(550,lo+1):a,b=crit(k/1000,a,b)
 records=[]
 for k in range(lo,hi,step):
  l=k*S//1000;u=(min(k+step,hi)*S+999)//1000
  a,b=cover(g,l,u,a,b,records)
  with open(f'/tmp/rr_boundary_records_{g}_{lo}_{hi}.json','w') as f:json.dump(records,f,separators=(',',':'))
 print('ALL PASS BOUNDARY',g,lo,hi,'slabs',len(records),flush=True)
if __name__=='__main__':main()
