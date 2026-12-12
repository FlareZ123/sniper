from math import isqrt
F=lambda a: 1+(a+1)**2//4
def Q(c,b):
 c=max(c,0); t,r=divmod(c,b)
 return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ceildiv(x,y):return -(-x//y)
rows=profiles=bad=nonempty=0; tailmax=(0,None); minmargin=None; maxq=0; maxM=0
for h in range(5,81,2):
 for l in range(5,h+1,2):
  if h%l or not prime(l): continue
  for a in range(isqrt(4*h-5)):
   assert F(a)<h
   aj=a if h==l else 0
   for L in range(isqrt(4*l-5)+1,l+1):
    t=next(t for t in range(1,L//2+1) if t*(L-t)+F(aj)>=l)
    assert aj+2*t<=isqrt(4*l-5)+1
    b=h//l*L
    if h%3==0: b=min(b,h//3+1)
    d=a+2*t
    A=h-b; B=2*b*(h-1)-2*h*d; C=h*d*d-2*b*h*d+4*b*(h+F(a))-5*b
    assert A>=0 and (A>0 or B>0 or (B==0 and C>=0))
    start=max(1,d,aj+L)
    m0=start
    while 2*A*m0+B<0 or A*m0*m0+B*m0+C<0: m0+=1
    assert m0<=100
    profiles+=1
    if m0>tailmax[0]:tailmax=(m0,(h,l,a,L,b,t,A,B,C,start))
    for m in range(1,m0):
     if m<aj+L: continue
     rows+=1
     z=Q(m-d,b)
     lo=max(3,ceildiv(57,h),F(m-1)//h+1,z+1)
     # q odd; if h has no factor 3 then q is an odd multiple of 3
     step=2 if h%3==0 else 6
     first=1 if h%3==0 else 3
     q=first+step*ceildiv(lo-first,step)
     hi=min((2*F(m)-2)//h,(F(m)-1)//F(a))
     if q>hi: continue
     nonempty+=1
     maxq=max(maxq,q); maxM=max(maxM,q*h)
     margin=q*F(a)+(h-F(a))*z-F(m)
     if minmargin is None or margin<minmargin[0]:minmargin=(margin,(h,l,a,L,t,m,q,z,hi))
     if margin<0:bad+=1;print('FAIL',h,l,a,L,t,m,q,z,hi,margin)
print(dict(profiles=profiles,rows=rows,nonempty=nonempty,bad=bad,maxq=maxq,maxM=maxM,minmargin=minmargin,tailmax=tailmax))
assert (profiles,rows,nonempty,bad)==(9061,3258,1,0)
