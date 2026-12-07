"""Exact recurrence diagnostics for PF3 and curvature theorem; finite tests only."""
from random import Random

def poly(q,E,D):
    p=[1]; a=[1,E-1,1]
    if D==0:return p
    if D==1:return a
    for d in range(2,D+1):
        b=[0]*(2*d+1); x=(E-1)*q**(d-1);y=(q**(d-1)-1)*(1+E*q**(d-2))
        for i,v in enumerate(a):b[i]+=v;b[i+1]+=x*v;b[i+2]+=v
        for i,v in enumerate(p):b[i+2]+=y*v
        p,a=a,b
    return a

def det3(a,b,c,d,e,f,g,h,i):
    return a*e*i+b*f*g+c*d*h-b*d*i-a*f*h-c*e*g

def bad(q,E,D):
    return E==2 and (D==1 or (D>=2 and (q<=3 or (q==4 and D<=3) or (q==5 and D==2))))

def check():
    rng=Random(35); cases=curves=solids=general=0
    for q in range(2,17):
      for E in range(2,15):
        for D in range(1,31):
          m=poly(q,E,D); n=2*D
          get=lambda i:m[i] if 0<=i<=n else 0
          def minor(rows,cols):return det3(*(get(j-i) for i in rows for j in cols))
          cases+=1
          if D>=2:
            v=sum(q**i for i in range(D-1));g=1+q*v; a=E-1
            f2=a*a*q+E*(q-1);f3=a*(q*q*f2+E*q*(q*q-1));K=(q+1)*(q*q+q+1)
            assert m[1]==a*g and (q+1)*m[2]==g*(q+1+f2*v)
            assert q*K*m[3]==a*g*v*q*K+f3*g*v*(v-1)
            H=K*(a*a*g*g-2*g+v)-2*f2*g*v*(q*q+q+1)+(q*f2+E*(q*q-1))*v*(v-1)
            assert K*minor((0,1,2),(1,2,3))==a*g*H
          if bad(q,E,D):
            assert minor((0,1,2),(1,2,3))<0;continue
          for i in range(1,n):
            if q==4 and E==2 and i in (1,n-1):assert 3*m[i]**2>=5*m[i-1]*m[i+1]
            else:assert m[i]**2>=2*m[i-1]*m[i+1]
            curves+=1
          for i in range(-2,n+3):
            assert minor((0,1,2),(i,i+1,i+2))>=0;solids+=1
          for _ in range(20):
            rr=sorted(rng.sample(range(-n,n+1),3));cc=sorted(rng.sample(range(-n,2*n+1),3))
            assert minor(rr,cc)>=0;general+=1
    print('PASS cases, curvature, solid and sampled arbitrary minors:',cases,curves,solids,general)

if __name__=='__main__':check()
