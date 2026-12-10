from collections import Counter, defaultdict

def quotients(M):
 for m in range(1,M+1):
  for a in range(1,m+1):
   if m%a:continue
   b=m//a
   for c in range(a):yield a,b,c

def red(a,b,c,x,y):return ((x-(y//b)*c)%a,y%b)

def check(a,b,c,Emax):
 r=lambda x,y:red(a,b,c,x,y)
 prev=set();cur={(0,0)};aligned=None;obstruct=None
 for E in range(Emax+1):
  t0={r(j,E-j) for j in range(E+1)}
  t1={r(-1,j) for j in range(E+1)}
  t2={r(j,-1) for j in range(E+1)}
  align=t0&t1&t2
  obs={z for z in cur-prev if r(z[0]+1,z[1]) in cur and r(z[0],z[1]+1) in cur}
  assert obs<=align
  if align and aligned is None:aligned=E
  if obs and obstruct is None:obstruct=E
  if aligned is not None and obstruct is not None:break
  prev=cur;cur=cur|{r(x+1,y) for x,y in cur}|{r(x,y+1) for x,y in cur}
 return aligned,obstruct
if __name__=='__main__':
 H=Counter();bad=[]
 for a,b,c in quotients(73):
  x,y=check(a,b,c,8)
  if x is None or a*b>1+x+x*x:continue
  H[x,y]+=1
  if x!=y:bad.append((a,b,c,x,y))
 print(H);assert not bad
 assert H=={(0,0):1,(1,1):4,(2,2):12,(3,3):26,(4,4):49,(5,5):82,(6,6):128,(7,7):188,(8,8):265}
