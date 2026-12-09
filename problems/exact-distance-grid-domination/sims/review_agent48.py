from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
O=(0,0)
def add(p,q):return p[0]+q[0],p[1]+q[1]
def l1(p):return abs(p[0])+abs(p[1])
def linf(p):return max(abs(p[0]),abs(p[1]))
def sub(p,q):return p[0]-q[0],p[1]-q[1]
def ball(norm,r):return {(x,y) for x,y in product(range(-r,r+1),repeat=2) if norm((x,y))<=r}
def shape(norm,r):return {O}|{p for p in ball(norm,r) if norm(p)==r}
def reg(C,T):return {add(c,p) for c in C for p in T}
def component_checks(norm,r,n):
 T=shape(norm,r);adj=ball(norm,1)-{O};C={frozenset({O})}
 for i in range(n-1):C={S|{add(v,p)} for S in C for v in S for p in adj if add(v,p) not in S}
 print('connected',r,n,len(C),'min e',min(n*len(T)-len(reg(S,T)) for S in C))
 return min(n*len(T)-len(reg(S,T)) for S in C)
def local(C,norm,r):
 T=shape(norm,r);U=reg(C,T);H=reg(C,ball(norm,1))-U
 Z={add(h,p) for h in H for p in T if p!=O and min(norm(sub(add(h,p),v)) for v in C)>1}
 R={z:reg({z},T) for z in Z};L={h:tuple(sorted(z for z in Z if h in R[z])) for h in H};return T,U,H,Z,R,L
def overlaps(C,norm,r,cap,forced=()):
 T,U,H,Z,R,L=local(C,norm,r);H=set(H)-reg(forced,T);I=U&reg(forced,T);n=0
 if len(I)>cap:return False
 remaining=sorted(U-I)
 for k in range(cap-len(I)+1):
  for S in combinations(remaining,k):
   n+=1;J=I|set(S)
   if all(any(R[z]&U<=J for z in L[h]) for h in H):return True,n,J
 return False,n,None
T=shape(l1,3)
assert component_checks(l1,3,4)==6
assert component_checks(l1,3,2)==0
adj=ball(l1,1)-{O}
assert min(len(T&reg({add(p,q)},T)) for p in adj for q in adj if add(p,q)!=O)>=2
for C,cap,forced in [({O},2,()),({O,(1,0)},5,()),({O},3,((0,-4),))]:
 ans=overlaps(C,l1,3,cap,forced);print('k3 overlap cap',C,cap,forced,ans[:2]);assert not ans[0]
C={(-1,0),O,(1,0)};T,U,H,Z,R,L=local(C,l1,3);P=(0,1);Q=(0,-1)
pairs=[(len(U&(R[z]|R[w])),z,w) for z in L[P] for w in L[Q]]
print('straight triple pairs',len(pairs),'minimum',min(pairs));assert min(q[0] for q in pairs)==4
assert {(z,w) for h,z,w in pairs if h==4}=={((0,4),(0,-4))}
J=U&reg({(0,4),(0,-4)},T)
assert len(J)==4
for z in ((0,4),(0,-4)):
 for p in adj:assert (reg({add(z,p)},T)&U)-J
assert len(set().union(*(T&reg({(4*p[0],4*p[1])},T) for p in adj)))==8
assert { (x+7*y+7*j)%46 for x,y in T for j in range(4)}==set(range(46))
print('k3 all tests PASS')
T=shape(linf,2);adj=ball(linf,1)-{O}
assert component_checks(linf,2,3)==8
assert min(len(T&reg({p,add(p,q)},T)) for p in adj for q in adj if add(p,q)!=O)>=4
def frac_min(C,norm,r,threshold):
 T,U,H,Z,R,L=local(C,norm,r);a=Counter(add(c,p) for c in C for p in T);e=len(C)*len(T)-len(U)
 n=0;least=F(100);b=Counter()
 def dfs(H,credit):
  nonlocal n,least
  n+=1
  if credit>=threshold: return
  if not H:least=min(least,credit);return
  h=min(H,key=lambda h:len(L[h]))
  for z in L[h]:
   I=R[z]&U
   d=sum(F(a[p],(a[p]+b[p])*(a[p]+b[p]+1)) for p in I)
   for p in I:b[p]+=1
   dfs(H-R[z],credit+d)
   for p in I:b[p]-=1
 dfs(H,F(e));return n,least
for C in [{O},{O,(1,1)}]:
 n,least=frac_min(C,linf,2,F(8,3)*len(C));print('k4 frac',C,n,'counterexample',least if least<100 else None);assert least==100
assert len(reg({O,(1,0)},T))==26
assert { (5*x-4*y+9*j)%43 for x,y in T for j in range(3)}==set(range(43))
print('k4 all tests PASS')
