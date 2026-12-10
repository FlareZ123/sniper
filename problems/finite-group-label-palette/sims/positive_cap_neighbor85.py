"""Scalar lower bounds for one positive cap; nonterminal center.
All enumeration is of bounded integer profiles, not graph order.
"""
from itertools import product

def splits(n):return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def profiles(h,g,a,k,adj,hi,strict=True,L=1,Ls=(1,1),extras=(0,0),side=1,ordinary_min=0):
 # special terminals on opposite shore from center; adj=(1, 0/1)
 pos=[(0,0),(1,0),(0,1)]
 n_hi=k-sum(x*y for x,y in zip(adj,hi));n_lo=g-k-sum(x*(1-y) for x,y in zip(adj,hi))
 if min(n_hi,n_lo)<0:return
 for (cx,cy),(ux,uy),(wx,wy),(hx,hy),(lx,ly) in product(pos,pos,pos,splits(n_hi),splits(n_lo)):
  c=cx+cy;u=ux+uy;w=wx+wy
  px=hx+lx+adj[0]*ux+adj[1]*wx;py=hy+ly+adj[0]*uy+adj[1]*wy;p=px+py
  C0=a*(cx-cy)+3*(hx-hy)-(lx-ly)
  for x,y,j in [(ux,uy,0),(wx,wy,1)]:
   if adj[j]: C0+=(3 if hi[j] else -1)*(x-y)
   else:C0+=3*x+Ls[j]*y
  for fx in range((-4-C0)//3+1):
   for fy in range((-4-C0-3*fx)//L+1):
    C=C0+3*fx+L*fy;z=c+u+w+hx+hy+lx+ly+fx+fy
    for fxa,fya in product(range(fx+1),range(fy+1)):
     za=c+fxa+fya+(u+w if side==0 else 0);zb=z-za
     D=h*(u+w)+(ordinary_min or h+int(strict))*(z-u-w)+(g-(ordinary_min or h+int(strict)))*c+extras[0]*u+extras[1]*w
     M=(za-c)*zb+c*p
     E0=cx*py+cy*px
     Same=(fxa+((ux+wx) if side==0 else 0))*(fx-fxa+hx+lx+((ux+wx) if side==1 else 0))+(fya+((uy+wy) if side==0 else 0))*(fy-fya+hy+ly+((uy+wy) if side==1 else 0))+cx*px+cy*py
     epos=abs(u-w);credit=2*(ux*wx+uy*wy)
     delta=max(3,D-2*M+epos,(g-p if c else p))
     def T(d):return d//3 if c else min(d//3,1+(d-max(3,p))//3)
     B0=D-2*Same+epos;B=max(delta,B0-2*E0)
     val=C+2*E0+credit+min(d-2*T(d) for d in range(B,B+3))
     profile=(cx,cy,ux,uy,wx,wy,hx,hy,lx,ly,fx,fy,fxa,fya,C,D,delta,B0,E0,B)
     yield val,('proper',)+profile
     if c and u and w and p==g and z%2==0 and za>=h and zb>=max(h,g):
      both=cx+ux+wx+hx+lx+fx>0 and cy+uy+wy+hy+ly+fy>0
      yield C+credit+max(B0,2*E0,2 if both else 0),('full',)+profile

def solve(h,g,strict=True,report=False,side=1,ordinary_min=0,only_equal=False):
 cache={};count=0
 def chk(a,k,adj,hi,L,Ls):
  nonlocal count
  key=(a,k,adj,hi,L,Ls)
  if key not in cache:
   bad=[]
   for q,p in profiles(h,g,a,k,adj,hi,strict,L,Ls,side=side,ordinary_min=ordinary_min):
    count+=1
    if q<=-4:bad.append((q,p))
   cache[key]=bad
  return cache[key]
 fail=[];wins={}
 for au,aw,Bv,Bu,Bw,m in product(range(2),range(2),range(2),range(2),range(2),range(g+1)):
  adj=(au,aw)
  if side==0 and any(adj):continue
  if only_equal and Bu!=Bw:continue
  matches=(int(Bu==Bv),int(Bw==Bv));m0=sum(a*b for a,b in zip(adj,matches))
  if not m0<=m<=m0+g-sum(adj):continue
  # d>=g for center; special d>=h+1
  vmin=next(d for d in range(g,g+5) if d%4==2*Bv+1)
  umin=next(d for d in range(h+1,h+6) if d%4==2*Bu+1)
  wmin=next(d for d in range(h+1,h+6) if d%4==2*Bw+1)
  L=5 if (ordinary_min or h+int(strict))>=4 else 1;Ls=(5 if umin>=5 else 1,5 if wmin>=5 else 1)
  opts=[]
  for alpha,k in [(0,m),(1,g-m)]:
   hi=tuple(x^alpha for x in matches)
   for a in ((1,-7) if alpha==0 else (-3,5)):
    if abs(a)<=vmin:opts.append((a,k,adj,hi,L,Ls))
  good=None;rs=[]
  for o in opts:
   v=chk(*o);rs.append((o,v))
   if v==[]:good=o;break
  if good:wins[au,aw,Bv,Bu,Bw,m]=good
  else:fail.append(((au,aw,Bv,Bu,Bw,m),rs))
 print('h,g',h,g,'strict',strict,'profiles',count,'fail',len(fail),'/',len(wins)+len(fail),flush=True)
 if report:
  for x,rs in fail:print(x,[(o,len(v),v[:1]) for o,v in rs])
 return fail,wins,cache

def check_cubic():
 count=cases=bad=0
 for side,au,aw,Bv,B,m in product(range(2),range(2),range(2),range(2),range(2),range(4)):
  if side==0 and (au or aw):continue
  adj=(au,aw);match=int(B==Bv);m0=match*sum(adj)
  if not m0<=m<=m0+3-sum(adj):continue
  cases+=1;alpha=int(m>=2);a=-3 if alpha else 1;k=3-m if alpha else m
  hi=(match^alpha,)*2;fail=[]
  for q,p in profiles(2,3,a,k,adj,hi,True,1,(5 if B==0 else 1,)*2,side=side):
   count+=1
   if q<=-4:fail.append((q,p))
  if not fail:continue
  bad+=1
  assert len(fail)==1 and m>=2 and sum(adj)<=1
  q,p=fail[0]
  # all and only the closed genuine star, center/low X, high Y
  assert q==-4 and p[0]=='proper'
  cx,cy,ux,uy,wx,wy,hx,hy,lx,ly,fx,fy,fxa,fya,C,D,delta,B0,E0,bound=p[1:]
  assert (cx,cy)==(1,0) and (fx,fy,fxa,fya)==(0,0,0,0)
  assert (ux,uy)==(au*(1-hi[0]),au*hi[0])
  assert (wx,wy)==(aw*(1-hi[1]),aw*hi[1])
  assert hx==ly==0 and hy+uy+wy==k and lx+ux+wx==3-k
  assert (delta,bound,E0,C)==(6,6,k,-6-2*k)
 assert (cases,bad)==(64,28)
 print('CUBIC',count,'profiles',cases,'parameters',bad,'unique star exceptions')

if __name__=='__main__':
 failures,wins,_=solve(3,4,strict=True)
 # This generalized solver includes nonadjacent centers too; require all
 # 56 original parameter combinations with first-port adjacency to pass.
 assert all(not x[0] for x,_ in failures)
 assert sum(x[0]==1 for x in wins)==56
 check_cubic()
 for g in (4,5,6):
  for side in (0,1):
   fail,wins,_=solve(2,g,side=side,ordinary_min=g,only_equal=True)
   if g==4 or side==0:
    assert not fail
    continue
   expected=[]
   for au,aw,B in product(range(2),range(2),range(2)):
    if au+aw!=1:continue
    expected.append((au,aw,B if g==5 else 1-B,B,B,2 if g==5 else 3))
   assert sorted(x for x,_ in fail)==sorted(expected)
   for x,results in fail:
    matches=[v for o,v in results if o[0]==1 and o[1]==(2 if g==5 else 3)]
    assert len(matches)==1 and len(matches[0])==1
    q,p=matches[0][0]
    cx,cy,ux,uy,wx,wy,hx,hy,lx,ly,fx,fy,fxa,fya,C,D,delta,B0,E0,bound=p[1:]
    assert q==-4 and p[0]=='proper' and (cx,cy)==(0,1)
    assert hx==lx==ly==fx==fy==fxa==fya==0 and ux==wx==0
    if g==5:
     assert (uy,wy)==x[:2] and hy==1 and (C,delta,bound,E0)==(-7,9,9,0)
    else:
     assert uy==wy==0 and hy==3 and (C,delta,bound,E0)==(-10,18,18,0)
 print('PASS nonterminal profiles and exact exceptions')
