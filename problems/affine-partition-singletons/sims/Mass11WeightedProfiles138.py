import itertools as it,subprocess,sys
from collections import Counter
p=17;H={1,4,13,16}
V=[(1,t) for t in range(17)]+[(0,1)]
def roots(q,s):
 c=(q*q-4*s)%17
 out=[]
 for x in range(17):
  f=[1,0,-2*q%17,0,c]
  while len(f)>1:
   v=f[0];g=[v]
   for a in f[1:]:v=(v*x+a)%17;g.append(v)
   if v:break
   out.append(x);f=g[:-1]
 assert len(out)==4,(q,s,out)
 return out

def profile(v,K,qfun,sfun):
 w0,w1=K[:2];det=(w0[0]*w1[1]-w0[1]*w1[0])%17;iv=pow(det,-1,17)
 lines=[]
 for w in K:
  a=(w[0]*w1[1]-w[1]*w1[0])*iv%17;b=(w0[0]*w[1]-w0[1]*w[0])*iv%17
  q,s=qfun(v,w)%17,sfun(v,w)%17
  rs=roots(q,s);counts=[1+rs.count(i) for i in range(17)]
  lines.append(counts if w==w0 else [a,b,*counts])
 return ' '.join(str(x) for l in lines for x in l)

cases=[]
for A,B,C,D in it.product(range(1,17),repeat=4):
 L=[l for l in H if (A+C*l)%17 in H and (B+D*l)%17 in H and ((A+C*l)*(B+D*l)-l*16)%17==0]
 M=[m for m in H if (A+B*m)%17 in H and (C+D*m)%17 in H and ((A+B*m)*(C+D*m)-m*16)%17==0]
 if len(L)==len(M)==2:
  K=[(1,t) for t in range(1,17) if pow(t,4,17) in M]
  R=[v for v in V if v[0]==0 or pow(v[1],4,17) not in L]
  qfun=lambda v,w:2*v[0]*v[1]*w[0]*w[1]
  sfun=lambda v,w:(A*v[0]**4+C*v[1]**4)*w[0]**4+(B*v[0]**4+D*v[1]**4)*w[1]**4+9*v[0]**2*v[1]**2*w[0]**2*w[1]**2
  cases.append(('sep', (A,B,C,D), [(v,profile(v,K,qfun,sfun)) for v in R]))
assert len(cases)==48
for rho in [4,13,16]:
 K=[(1,t) for t in range(1,17) if pow(t,4,17) in (1,rho)]
 R=[v for v in V if v[0]==0 or pow(v[1],4,17) not in (1,rho)]
 qfun=lambda v,w:0
 sfun=lambda v,w:pow(rho-1,-1,17)*(rho*v[0]**4*w[0]**4-v[1]**4*w[0]**4-v[0]**4*w[1]**4+v[1]**4*w[1]**4)
 cases.append(('rank2',rho,[(v,profile(v,K,qfun,sfun)) for v in R]))
keys=sorted({s for _,_,rows in cases for v,s in rows});print('unique',len(keys),flush=True)
r=subprocess.run([sys.argv[1] if len(sys.argv)>1 else './mass11profile'],input='\n'.join(keys)+'\n',text=True,capture_output=True,check=True)
res={s:tuple(map(int,l.split())) for s,l in zip(keys,r.stdout.splitlines())};assert len(res)==len(keys)
hist=Counter()
for typ,c,rows in cases:
 fail=[v for v,s in rows if not res[s][0]];hist[(typ,len(fail))]+=1
 assert len(fail)>=2,(typ,c,fail)
print('hist',hist,'nodes',sum(n for _,n in res.values()))
assert len(keys)==262 and sum(n for _,n in res.values())==3461687
assert hist=={('sep',8):32,('sep',10):16,('rank2',2):2,('rank2',10):1}
