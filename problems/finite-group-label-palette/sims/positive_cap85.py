"""Exact scalar lower-bound certificate for one positive cap; no graph sampling.
Run Python 3. See positive-cap-agent85.md for the factor reduction.
A failing lower bound is not an infeasibility or graph counterexample.
"""
from itertools import product

def splits(n):
 return [(x,y) for x in range(n+1) for y in range(n-x+1)]

# G genuine bipartite, center u & special w on same shore.
# modes D: retain positive pair & pin w, credit same-side endpoints.
# A: delete pair fixed sign eps; avoid collision at center, w free.
# F: delete pair fixed eps, pin w to avoid at w.
def profiles(h,a,k,mode,b=0,eps=0,strict=False,high_extra=0,w_min=0,u_min=0,w_extra=0):
 positions=[(0,0),(1,0),(0,1)]
 if mode=='D': ca=a; wxmax=wymin=b
 else:
  ca=a-eps
  if mode=='A':
   wxmax=3-eps;wymin=-1-eps
   if w_min>=5 and -5-eps>=-(w_min-1):wymin=-5-eps
   # if degree of w can be as low as 3, its residual degree is 2;
   # use truncated upper, conservative; lower always within [-2,2].
   if h==2 and w_min<5 and eps==-1:wxmax=0
  else:wxmax=wymin=b-eps
 for (cx,cy),(wx,wy),(hx,hy),(lx,ly) in product(positions,positions,splits(k),splits(h-k)):
  c=cx+cy;w=wx+wy;p=hx+hy+lx+ly
  cp=ca*(cx-cy)+wxmax*wx-wymin*wy+3*(hx-hy)-(lx-ly)
  for fx in range((-4-cp)//3+1):
   L=5 if h+int(strict)>=4 else 1
   for fy in range((-4-cp-3*fx)//L+1):
    C=cp+3*fx+L*fy;z=c+w+p+fx+fy
    for fxa,fya in product(range(fx+1),range(fy+1)):
     za=c+w+fxa+fya;zb=z-za
     D=h*z+(z-c-w if strict else 0)+high_extra*(hx+hy+lx+ly)+w_extra*w
     M=(za-c)*zb+c*p
     E0=cx*(hy+ly)+cy*(hx+lx)
     Same=(fxa+wx)*(fx-fxa+hx+lx)+(fya+wy)*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
     if mode=='D':
      # positive pair degree2 normal. 2 credit on same-side pins,
      # zero for cross X/Y. 1 boundary stub if one end is outside.
      epos=abs(c-w)
      credit=2*(cx*wx+cy*wy)
      delta=max(3,D-2*M+epos,(h-p if c else p)+epos)
      def T(d):return d//3 if c else min(d//3,1+(d-max(3,p+w))//3)
     else:
      q=2-c-w;epos=credit=0
      delta=max(2 if q else 3,D-2*M,h-p if c else p)
      lo=max(2 if q else 3,p)
      def T(d):return (d+q)//3 if c else min((d+q)//3,1+(d-lo+q-int(lo==2))//3)
     B0=D-2*Same+epos; B=max(delta,B0-2*E0)
     val=C+2*E0+credit+min(d-2*T(d) for d in range(B,B+3))
     profile=(cx,cy,wx,wy,hx,hy,lx,ly,fx,fy,fxa,fya,C,D,delta,B0,E0,B)
     yield val,('proper',)+profile
     if c and w and p==h and z%2==0 and za>=h+int(strict) and zb>=h:
      both=cx+wx+hx+lx+fx>0 and cy+wy+hy+ly+fy>0
      yield C+credit+max(B0,2*E0,2 if both else 0),('full',)+profile

def solve(h,strict=False,w_extra=0,high_extra=0,report=False):
 cache={};count=0
 def chk(a,k,mode,b,eps,umin,wmin):
  nonlocal count
  if mode=='D' and (abs(a)>umin or abs(b)>wmin):return None
  if mode!='D' and (abs(a-eps)>umin-1 or mode=='F' and abs(b-eps)>wmin-1):return None
  key=(a,k,mode,b,eps,umin,wmin)
  if key not in cache:
   bad=[]
   for q,p in profiles(h,a,k,mode,b,eps,strict,high_extra,wmin,umin,w_extra):
    count+=1
    if q<=-4:bad.append((q,p))
   cache[key]=bad
  return cache[key]
 fail=[]; wins={}
 for m,Bu,Bw,Bcap in product(range(h+1),range(2),range(2),range(2)):
  umin=next(d for d in range(h+1,h+6) if d%4==2*Bu+1)
  wmin=next(d for d in range(h+1+w_extra,h+6+w_extra) if d%4==2*Bw+1)
  opts=[]
  for alpha,k in [(0,m),(1,h-m)]:
   for a in ((1,-7) if alpha==0 else (-3,5)):
    if abs(a)>umin:continue
    bh=alpha^Bu^Bw
    for b in ((3,-5) if bh else (-1,7)):
     opts.append((a,k,'D',b,0,umin,wmin))
    eps=2*(alpha^Bu^Bcap)-1
    opts.append((a,k,'A',0,eps,umin,wmin))
    for t in (0,1):
     bh=1^Bw^Bcap^t
     for b in ((3,-5) if bh else (-1,7)):
      opts.append((a,k,'F',b,2*t-1,umin,wmin))
  good=None;results=[]
  for opt in opts:
   v=chk(*opt);results.append((opt,v))
   if v==[]:good=opt;break
  if good:wins[m,Bu,Bw,Bcap]=good
  else:fail.append(((m,Bu,Bw,Bcap),results))
 print('h',h,'strict',strict,'wextra',w_extra,'profiles',count,'fail',len(fail),'/',8*(h+1),flush=True)
 if report:
  for params,rs in fail:
   print('FAIL',params,[(o,len(v) if v is not None else -1,v[:2] if v else None) for o,v in rs])
 return fail,wins,cache

if __name__=='__main__':
 expected=[(2,0,0,0),(2,1,1,1)]
 for h in range(2,12):
  failures,_,_=solve(h,strict=True)
  assert [x for x,_ in failures]==(expected if h in (2,3) else [])
 failures,_,_=solve(3,strict=False)
 assert [x for x,_ in failures]==[(1,0,1,0),(1,1,0,1)]+expected
 failures,_,_=solve(3,strict=True,high_extra=1)
 assert not failures
 failures,_,_=solve(2,strict=True,high_extra=4)
 assert not failures
 print('PASS terminal profiles')
