import sympy as s
from itertools import product, combinations
from time import time
import sys
from cert_gb import certify
p=int(sys.argv[1]) if len(sys.argv)>1 else 7
kind=sys.argv[2] if len(sys.argv)>2 else 'central'
which=int(sys.argv[3]) if len(sys.argv)>3 else 0
Q=s.diag(1,3,3);dot=lambda a,b:(a.T*Q*b)[0]
A=[s.Matrix([-10,0,0]),s.Matrix([0,20,10]),s.Matrix([10,0,0]),s.Matrix([0,-20,10])]
M=[s.Matrix(v) for v in [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]]
U=[s.Matrix(v) for v in [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]]
V=[s.Matrix(v) for v in [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]]
xs=s.symbols('t0:4')
for mask in range(16):
 t=time();vrs=[x for i,x in enumerate(xs) if not mask>>i&1]
 var=vrs or [s.Symbol('dummy')]
 def P(f):return s.Poly(f,*var,modulus=p)
 d=[];N=[]
 for i in range(4):
  x,y=(0,1) if mask>>i&1 else (1,xs[i]);d.append(P(x*x+y*y));N.append([P(v) for v in U[i]*(x*x-y*y)+2*V[i]*x*y])
 # outer fixed point index 4..7, no radius
 ds=d+[P(1)]*4;ms=M+A;ns=N+[[P(0)]*3 for i in range(4)]
 def pdot(a,b):return a[0]*b[0]+3*a[1]*b[1]+3*a[2]*b[2]
 def dist(i,j):
  if i==j:return P(0)
  dm=ms[i]-ms[j];di,dj=ds[i],ds[j];Ni,Nj=ns[i],ns[j]
  return (dot(dm,dm)+(1200 if i<4 else 0)+(1200 if j<4 else 0))*di*dj+2*pdot(list(dm),Ni)*dj-2*pdot(list(dm),Nj)*di-2*pdot(Ni,Nj)
 def unit(i,j):return dist(i,j)-1600*ds[i]*ds[j]
 def common_quad(i,j,k,l):
  di,dk,dj,dl=ds[i],ds[k],ds[j],ds[l];a,b=dist(i,k),dist(j,l)
  return (6400*di*dk-a)*(6400*dj*dl-b)-4*1600**2*di*dk*dj*dl
 def gram(i,j):
  if i==j:return 3200*ds[i]*ds[i]
  return 3200*ds[i]*ds[j]-dist(i,j)
 def det(mat):
  if not mat:return P(1)
  return sum(((-1)**j)*v*det([row[:j]+row[j+1:] for row in mat[1:]]) for j,v in enumerate(mat[0]) if not v.is_zero)
 if kind=='central':
  polys=[unit(i,(i+1)%4) for i in range(4)]+[common_quad(0,1,2,3)]
 else:
  a,b,c,e=[(i+which)%4 for i in range(4)];o=4+which
  polys=[unit(a,b),unit(b,c),unit(c,e)]
  if kind=='Q':polys += [unit(b,e),common_quad(o,a,b,e)]
  elif kind=='R':polys += [unit(a,c),common_quad(o,a,c,e)]
  elif kind=='T':
   O=A[which]
   L=[]
   for i in [a,b,c,e]:
    z=[(M[i][k]-O[k])*d[i]+N[i][k] for k in range(3)]
    L.append([2*z[0],6*z[1],6*z[2],-((dot(M[i],M[i])+1200-dot(O,O))*d[i]+2*pdot(list(M[i]),N[i]))])
   polys.append(det(L))
   for j in range(4):
    J=[r for k,r in enumerate(L) if k!=j]
    h=[(-1)**k*det([row[:k]+row[k+1:] for row in J]) for k in range(4)]
    z=[h[k]-O[k]*h[3] for k in range(3)]
    polys.append(pdot(z,z)-1600*h[3]**2)
  else:raise ValueError(kind)
 polys=[f for f in polys if not f.is_zero]
 goals=[P(1)]
 if kind=='T' and which==1 and p==7 and mask==0: goals=[P(xs[1]**2+1),P(xs[0]-xs[1]),P(xs[2]+3),P(xs[3]+3)]
 nn,terms,cert=certify(p,len(var),[f.as_dict() for f in polys],[g.as_dict() for g in goals]);print('mask',mask,'nodes',nn,'terms',terms,'time',time()-t,flush=True)
 if len(sys.argv)>4 and sys.argv[4]=='lean':
  steps,targets,vals=cert; B=256
  def pack(q):
   def ecode(e):
    ds=[0]*4
    for v,a in zip(var,e):
     if v in xs:ds[xs.index(v)]=a
     else:assert a==0
    assert max(ds)<128
    return sum(a*B**i for i,a in enumerate(ds))
   return '['+','.join('(%d,%d)'%(e,c) for e,c in sorted((ecode(e),int(c)%p) for e,c in q.items() if int(c)%p))+']'
  name='cert_%s_%d_%d'%(kind,which,mask); jkind=['central','Q','R','T'].index(kind)
  file=open('generated_%s_%d_%d.lean'%(kind,which,mask),'w')
  file.write('import DomeNine25\nopen DomeNine25\nnamespace '+name+'\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n')
  for i,f in enumerate(polys):file.write('def f%d : Poly := %s\n'%(i,pack(f.as_dict())))
  file.write('theorem exact_inputs : inputs %d %d %d %d = [%s] := by decide\n'%(p,mask,jkind,which,','.join('f%d'%i for i in range(len(polys)))))
  for i,ts in steps:
   file.write('def f%d : Poly := %s\n'%(i,pack(vals[i])))
   file.write('theorem step%d : identity %d [%s] f%d = true := by decide\n'%(i,p,','.join('(f%d,%s)'%(j,pack(q)) for j,q in ts),i))
  file.write('theorem exact_goals : goals %d %d %d %d = [%s] := by decide\n'%(p,mask,jkind,which,','.join('f%d'%i for i in targets)))
  file.write('#print axioms exact_inputs\n#print axioms exact_goals\n')
  for i,_ in steps:file.write('#print axioms step%d\n'%i)
  file.write('end '+name+'\n');file.close()
