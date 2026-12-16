"""Additional weighted-forest cut labels, exact singleton and leaf-degree reserves."""
from nb456_leaf34 import *

def high_data(q,kind,pmin=2,require2=False,sizes=None,root_filter=None,rmax=6):
 if sizes is None:data=make(q,q,kind,pmin,require2,root_filter)
 else:data=leaf_data(q,2 if kind=='two' else 3,pmin,sizes,require2,root_filter)
 keys,EQ,UB,obj=data;keys=list(keys);EQ=list(EQ);UB=list(UB);obj=list(obj)
 if kind in ('three','four'):pmin=max(3,pmin)
 types=[(d,p) for d in range(4,7) for p in range(pmin,d+1) if p<q]
 n=len(types);pairs=list(combinations_with_replacement(range(n),2))
 for r in range(4,rmax+1):
  keys += [('z'+str(r),i,j) for i,j in pairs]
  keys += [('s'+str(r),i) for i in range(n)]
 keys += [('l',i) for i in range(n)]
 obj += [F(0)]*(len(keys)-len(obj));ids={v:i for i,v in enumerate(keys)}
 def vec(a):
  z={}
  for key,v in a:
   i=ids[key];z[i]=z.get(i,F(0))+F(v)
  return {i:v for i,v in z.items() if v}
 def eq(a,b=0):EQ.append((vec(a),F(b)))
 def ub(a,b=0):UB.append((vec(a),F(b)))
 def inc(name,i,sgn=1):return [((name,a,b),sgn*(int(a==i)+int(b==i))) for a,b in pairs if i in (a,b)]
 def ag(name,fn=lambda i,j:1):return [((name,i,j),fn(i,j)) for i,j in pairs]
 def ni(name,fn=lambda i:1):return [((name,i),fn(i)) for i in range(n)]
 def z(r):return 'z'+str(r)
 def s(r):return 's' if r==3 else 's'+str(r)
 def R(i,j):return 1-F(1,types[i][0])-F(1,types[j][0])
 ub(ag('j1',lambda i,j:3*R(i,j))+ag('j2',lambda i,j:3*R(i,j))+ag('z',lambda i,j:-R(i,j))+ag('w',lambda i,j:-2*R(i,j)/(rmax+1))+sum((ag(z(r),lambda i,j:-2*R(i,j)/(r*(r+1))) for r in range(2,rmax+1)),[]))
 for i,j in pairs:
  di,pi=types[i];dj,pj=types[j];r0=R(i,j)
  alt=(F(3,4)-F(1,di))/(pi-1)+(F(3,4)-F(1,dj))/(pj-1);ell=alt/(r0+alt)
  for r in range(4,rmax+1):
   ub([((z(r-1),i,j),1),((z(r),i,j),-1)]);ub([((z(r),i,j),1),(('w',i,j),-1)])
   if pi+pj>q+r-1:eq([((z(r),i,j),1)])
   floor=F(1,2)/(F(1,2)+(r-1)*r0)
   if floor>ell:
    ub([((z(r),i,j),floor-ell),(('m',i,j),floor*ell),(('w',i,j),-floor)])
    ub([(('w',i,j),ell),((z(r),i,j),floor-ell),(('z',i,j),-1)])
 for r in range(4,rmax+1):
  ub(ag(z(r),lambda i,j:2)+ni(s(r),lambda i:-1),1-F(2,q))
  ub(ni(s(r),lambda i:types[i][1]-1)+ag(z(r),lambda i,j:-r)+sum((ag(z(k)) for k in range(2,r)),[]))
  ub(ni(s(r),lambda i:types[i][1]-2)+ag(z(r),lambda i,j:-2*(r-2))+sum((ag(z(k),lambda i,j:2) for k in range(2,r)),[]))
  ub(ni(s(r),lambda i:max(0,(types[i][1]-3+r-2)//(r-2)-1))+ag(z(r),lambda i,j:-1))
  for i,(d,p) in enumerate(types):
   ub([((s(r),i),1),(('n',i),-1)])
   ub([((s(r-1),i),1),((s(r),i),-1)])
   ub([((s(r),i),p-2)]+inc(z(r),i,-(r-2))+sum((inc(z(k),i) for k in range(2,r)),[]))
   ub([(('n',i),1),((s(r),i),-1)]+inc('w',i,-1)+inc(z(r),i))
 # UST leaf probability: bounded Bernoulli eigenvalues and piecewise-linear product envelope.
 for i,(d,p) in enumerate(types):
  ub([(('l',i),1),(('n',i),-1)])
  if p<=rmax:
   ub([(('l',i),1)]+inc(z(p),i,-1)+(inc(z(p-1),i) if p>2 else []))
  alpha=1/(1+2*F(2,3)*F((p*p//4)*(q-2),p));u=1-alpha
  for j in range(p-1):
   ub([(('l',i),-1),(('n',i),alpha**j*(2+j*u))]+inc('w',i,-alpha**j))
 for p in range(2,rmax+1):
  ub([(('l',i),1) for i,(d,pp) in enumerate(types) if pp==p]+ag(z(p),lambda i,j:-1)+(ag(z(p-1)) if p>2 else []))
 return keys,EQ,UB,obj
