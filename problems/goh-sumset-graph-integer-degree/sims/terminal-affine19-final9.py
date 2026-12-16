#!/usr/bin/env python3
"""Exact reproducible affine-19 finite and prime/twice-prime continuum checkers."""
from pathlib import Path
from hashlib import sha1
from math import gcd,isqrt
import sys,subprocess,tempfile
from concurrent.futures import ThreadPoolExecutor

def blob(s):
 b=s.encode();return sha1(f"blob {len(b)}\0".encode()+b).hexdigest()

def build_v3(s):
 s=s.replace('def rect(pl,pu,dep=3):','def rect(pl,pu,dep=4):')
 s=s.replace('MY2=kn(ymin2,ymin2,False)','MY2=kn(ymin2,ymin2,avoid)\n   if locFull:MY2=max(MY2,L)')
 s=s.replace('Z=S-b-c-llo+lam','Z=min(U,S-b-c-llo+lam)')
 s=s.replace('Ymax=C if locFull else min(C,S-b-c-wl)\n   RP=max(pl-HP,2*(pl-G)-Z)','Ymax=min(C,S-b-c-wl)\n   HP0=min(HP,Z-pl+2*G)\n   if HP0<0 or Z<T or Ymax<ymin2:return True\n   RP=max(pl-HP0,2*(pl-G)-Z)')
 s=s.replace('RP>0 and R>0','RP>0 and (R>0 or locFull)')
 s=s.replace('MP=kn(pl,pl,False)','MP=kn(pl,pl,avoid)')
 s=s.replace('if R>G or RP>H+lam:','if R>G or RP>min(G,H+lam):')
 s=s.replace('min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True\n    if L0*R','min(L0*(pl-HP0)-pl*pl,L0*(pu-HP0)-pu*pu)>0:return True\n    if L0*R')
 s=s.replace('HY=max(0,J+H-llo+lam)','HY=min(max(0,J+H-llo+lam),Ymax-2*T+Z)\n   if HY<0:return True\n   if C+B<=CAP:\n    for K in {min(pl,T),min(pl,T)//2,*[min(pl,T)*i//16 for i in range(1,16)]}:\n     if K<=E:continue\n     if (K-E)*(T+pl-K-Z)-ERR>(pu-K+E)*J:return True\n     if (K-E)*(T+pl-max((4*K+2)//3,GAM)-Z)>(pu-K+E)*J:return True')
 s=s.replace('[(MY2,HP,pl-min(G,H+lam))','[(MY2,HP0,pl-min(G,H+lam))').replace('[(MY2,HP,min(pl,CAP-pu))','[(MY2,HP0,min(pl,CAP-pu))')
 return s

def build_finite(s):
 a=s.index('D=1<<27');z=s.index('N=Counter()',a)
 s=s[:a]+'''D=Q0
E=1
ODD=D%2
P=next(p for p in range(19,D+1,2) if D%p==0)
GAM=D//P
CAP=D if ODD else D//2
MU=max(j for j in range(1,CAP) if D%j==0)
ERR=MU*MU//4
NUM,DEN=(12*D-57,209) if D%19==0 else (72*D-209,1254)
'''+s[z:]
 s=s.replace('IND=tuple(i for i in range(P,121) if allowed(i))','IND=tuple(i for i in range(P,D+1) if D%i==0)').replace('TAIL=(D+120)//121','TAIL=0')
 s=s.replace('ans=min(cap, max(0,x+y-TAIL))','ans=cap').replace('ans=min(cap, i*M-(i-1)*TAIL)','ans=cap')
 s=s.replace('if m< P:return True','if m<P or D//m<19:return True').replace('ceildiv(m*(b+c),D)+1-rr','ceildiv(m*(b+c),D)+(1 if D//m>=19 else 0)-rr')
 s=s.replace('lo=k-E','lo=k').replace('if lo<2*E:return 0','if lo<2:return 0')
 s=s.replace('if B<=0 or 2*b+c-E>S','if B<=0 or 2*b+c>S').replace('T=s*D*(12*Q0-57)//(209*Q0*B)','T=max(1,NUM*s//(DEN*B)+1,s-2*B-C+3)').replace('hi=min(C,U,S-b-c)','hi=min(C-1,U,S-b-c)').replace('loell=s-2*B-C','loell=s-2*B-C+1').replace('loell>=min(B,hi)','loell>=min(B-1,hi-1)').replace('useCore=max(B-b,C-c,S-s)<=D//64','useCore=max(B-b,C-c,S-s)<=max(1,D//64)')
 s=s.replace('klo=k-E','klo=k').replace('klo=K-E','klo=K').replace('if k>E and k<=c:','if k>0 and k<=c:').replace('(k-E)*','k*').replace('l<=G+E','l<=G').replace('k=max(G,(2*G*(l-G)+l-1)//l)+E','k=max(G,1,(2*G*(l-G)+l-1)//l)').replace('or k<=E:','or k<=0:').replace('(dl-D)*(l-E)+2*(l-E-G)','(dl-D)*l+2*(l-G)').replace('ll=l-E','ll=l').replace('K0w=ceildiv(cap*ll,ll-G)+E','K0w=ceildiv(cap*ll,ll-G)').replace('max(2*G+E,K0w),max(2*G+E,cap+E),2*G+E','max(2*G,K0w),max(2*G,cap),2*G').replace('kl=k-E','kl=k')
 s=s.replace('if b<=4*E:return None','if B<2:return "small-b"').replace('W=min(H,B)','W=min(H,B-2)').replace('mlo=b-wu; M=mlo-GAM; A=mlo-H-E','mlo=max(2,b-wu); M=max(mlo-GAM,ceildiv(mlo,2)); A=max(1,mlo-H-E)')
 s=s.replace('if K>E and (K-E)*','if K>0 and K*').replace('(Mhi-K+E)*J','(Mhi-K)*J').replace('def rect(pl,pu,dep=4):','def rect(pl,pu,dep=5):').replace('pu=min(pu,C)','pu=min(pu,C,Mhi-1)').replace('llo=max(0,mlo-pu)','llo=max(1,mlo-pu)')
 s=s.replace('for K in {min(pl,T),min(pl,T)//2,*[min(pl,T)*i//16 for i in range(1,16)]}:','for K in range(1,min(pl,T)+1):').replace('if K<=E:continue','if K<=0:continue').replace('(K-E)*','K*').replace('(pu-K+E)*J','(pu-K)*J').replace('if K-E<max(1,2*G)','if K<max(1,2*G)').replace('K-E-i*HH2','K-i*HH2').replace('K-E-rad','K-rad').replace('K-E-j*rad','K-j*rad').replace('K-E-j*RK','K-j*RK').replace('K-E-HH','K-HH').replace('K-E-i*HH','K-i*HH')
 s=s.replace('if dep<=0 or pu-pl<=1:return False','if dep<=0 or pu==pl:return False').replace('and rect(mid,pu,dep-1)','and rect(mid+1,pu,dep-1)').replace('if dep==0 or wu-wl<=1:return False','if dep==0 or wu==wl:return False').replace('and covers(mid,wu,dep-1)','and covers(mid+1,wu,dep-1)')
 s=s.replace('if depth>=DEP:','if box[0]==box[1] and box[2]==box[3] and box[4]==box[5]:').replace("if len(bad)<=12:print('BAD',tuple(round(x/D,7) for x in box),flush=True)","if len(bad)<=200:print('BAD',D,box,flush=True)").replace('if len(bad)>=100:','if len(bad)>=500:').replace('if m==box[i] or m==box[i+1]:','if m==box[i+1]:').replace('R[i]=m\n','R[i]=m+1\n').replace('visit((D//19,D//2,0,D,0,D),0)','visit((D//19+1,D//2,1,D-1,1,D-1),0)')
 s=s.replace('if T>hi:return \'degree\'','''if T>hi:return 'degree'
 if P==D:
  e=max(0,S-2*b-c+1); m=min(b,D-S)
  if e==0 and m>=2:return 'inverse'
  if e<=1 and m>=4:return 'inverse'
  if e<=2 and D>=53 and m>=5:return 'inverse'
  X=3926*D-9253*(20*e+33)
  if m>=9*(e+2) and X>=0 and X*X>=9253**2*(8*e+9):return 'inverse' ''')
 s=s.replace('from math import isqrt','from math import isqrt\nfrom exact_terminal19 import solve as exact_terminal\nfrom parity_affine19 import splits,hull_excludes',1)
 s=s.replace("  bad.append(box);N['bad']+=1","""  b,_,c,_,s,_=box
  t=max(1,NUM*s//(DEN*b)+1,s-2*b-c+3)
  if D==2*P:
   row=(D,b,c,s,t)
   pp=list(splits(*row))
   N['parity-splits']+=len(pp)
   if all(hull_excludes(row,sp) for sp in pp):
    N['parity-hull']+=1;return
  N['terminal-exact-triples']+=1
  if not exact_terminal(D,b,c,s,t):
   N['terminal-exact']+=1;return
  bad.append(box);N['bad']+=1""")
 return s

def build_eq(s):
 return s.replace('NUM*s//(DEN*B)+1','(NUM*s+DEN*B-1)//(DEN*B)').replace('NUM*s//(DEN*b)+1','(NUM*s+DEN*b-1)//(DEN*b)')

def multi(q):
 p=q//2 if q%2==0 else q
 return any(p%d==0 for d in range(3,isqrt(p)+1,2))

def main():
 here=Path(__file__).resolve().parent
 w=here/'terminal-affine19-large9.py'
 ws=w.read_text()
 assert blob(ws)=='fff905bee4cf918d62604913deb67f7de374d45c'
 ns={'__file__':str(w)}
 exec(ws.split('with tempfile.TemporaryDirectory() as td:')[0],ns)
 v3=build_v3(ns['s'])
 large=v3.replace('T=s*D*(12*Q0-57)//(209*Q0*B)','T=s*D*(72*Q0-209)//(1254*Q0*B)')
 finite=build_finite(v3);eq=build_eq(finite)
 assert blob(large)=='ad29100365f8cd0993d182833f944721c6bdfadf',blob(large)
 assert blob(finite)=='9add0a46457f7dbd1a5f6d66c932ad0484319c13',blob(finite)
 assert blob(eq)=='832b39e123c48826affdc7c8024c007014f11767',blob(eq)
 for name,expected in [('exact_terminal19.py','d7e3857823bb892cc820ceac4236564b2c844fe3'),('parity_affine19.py','e056f29d2111f9f7ede209870b3deb44b7cb351b')]:
  assert blob((here/name).read_text())==expected
 mode=sys.argv[1] if len(sys.argv)>1 else 'all'
 qs=[q for q in range(60,1824) if q%4 and gcd(q,255255)==1]
 selected=[q for q in qs if q<500 or multi(q)]
 equality=[q for q in qs if q%19==0 and multi(q)]
 assert (len(qs),len(selected),len(equality))==(476,187,25)
 assert all(q%19 for q in qs if q not in selected)
 with tempfile.TemporaryDirectory() as td:
  d=Path(td)
  for name,code in [('large.py',large),('finite.py',finite),('eq.py',eq)]: (d/name).write_text(code)
  for name in ['exact_terminal19.py','parity_affine19.py']:(d/name).write_bytes((here/name).read_bytes())
  if mode in ('all','large'):
   subprocess.run([sys.executable,str(d/'large.py'),'500','251','0','42','3'],check=True)
  jobs=[]
  if mode in ('all','finite'):jobs.extend(('finite.py',q) for q in selected)
  if mode in ('all','equality'):jobs.extend(('eq.py',q) for q in equality)
  if mode=='one':jobs.append(('eq.py' if int(sys.argv[2])%19==0 else 'finite.py',int(sys.argv[2])))
  workers=int(sys.argv[2]) if len(sys.argv)>2 and mode!='one' else 3
  def run(job):
   f,q=job
   r=subprocess.run([sys.executable,str(d/f),str(q)],check=True,text=True,capture_output=True)
   return f,q,r.stdout.strip()
  with ThreadPoolExecutor(max_workers=workers) as pool:
   for f,q,out in pool.map(run,jobs): print(f,q,out,flush=True)
if __name__=='__main__':main()
