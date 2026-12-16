"""Direct ERZ 4.1 bijection: 123-avoiders <-> Dyck paths; no ranking."""
from functools import lru_cache
from math import comb
from collections import Counter
@lru_cache(None)
def dyck(n):
 if n==0:return ('',)
 return tuple('U'+p+'D'+q for j in range(n) for p in dyck(j) for q in dyck(n-1-j))
def first_return(w):
 h=0
 for i,c in enumerate(w):
  h+=1 if c=='U' else -1
  if h==0:return w[1:i],w[i+1:]
 raise ValueError(w)
def wrap(k,w):return 'U'*k+w+'D'*k
def peel(w):
 k=0
 while w:
  p,q=first_return(w)
  if q:break
  k+=1;w=p
 return k,w
def steps(w):
 return [i for i,c in enumerate(w) if c=='U'],[i for i,c in enumerate(w) if c=='D']
def peaks(w):
 u,d=steps(w)
 return [j+1 for j,i in enumerate(u) if i+1<len(w) and w[i+1]=='D'],[j+1 for j,i in enumerate(d) if i and w[i-1]=='U']
def path_from_peaks(m,a,b):
 if not m:return ''
 assert a[-1]==m and b[0]==1 and len(a)==len(b)
 aa=[0]+a;bb=b+[m+1]
 return ''.join('U'*(aa[i+1]-aa[i])+'D'*(bb[i+1]-bb[i]) for i in range(len(a)))
def chi_inverse(w):
 n=len(w)//2;a,b=peaks(w);p=[0]*n
 for i,j in zip(b,a):p[i-1]=j
 rem=iter(sorted(set(range(1,n+1))-set(a)))
 for i in range(n):
  if not p[i]:p[i]=next(rem)
 return tuple(p)
def chi(p):
 b=[i+1 for i,v in enumerate(p) if v>=i+1];a=[p[i-1] for i in b]
 return path_from_peaks(len(p),a,b)
def erase_peaks(w):
 v=[];r=[0];i=0
 while i<len(w):
  if w[i:i+2]=='UD':r[-1]+=1;i+=2
  else:v.append(w[i]);r.append(0);i+=1
 return ''.join(v),r
def motzkin_data(v,r):
 m=len(v)//2;us,ds=steps(v);a,b=map(set,peaks(v))
 p=(r[ds[0]],r[-1]);assert p[0]>0
 alpha=[]
 for i in range(1,m):
  u,d=r[us[i]],r[ds[i]]
  c={(False,False):'0',(False,True):'u',(True,False):'d',(True,True):'1'}[(i in a,i+1 in b)]
  if c in 'u1':assert d>0
  alpha.append((c,u,d))
 return p,tuple(alpha)
def motzkin_inverse(p,alpha):
 m=len(alpha)+1;a=[];b=[1]
 for i,(c,u,d) in enumerate(alpha,1):
  if c in 'd1':a.append(i)
  if c in 'u1':b.append(i+1)
 a.append(m);v=path_from_peaks(m,a,b);us,ds=steps(v);r=[0]*(2*m+1)
 r[ds[0]],r[-1]=p
 for i,(_,u,d) in enumerate(alpha,1):r[us[i]],r[ds[i]]=u,d
 return v,r
def tree(p,alpha):
 a,b=p
 if not alpha:return ('L',a,b)
 c,u,d=alpha[0]
 if c in '01':return ('H'+c,u,d,tree(p,alpha[1:]))
 assert c=='u';h=1
 for i,(c1,u1,d1) in enumerate(alpha[1:],1):
  h+=(c1=='u')-(c1=='d')
  if h==0:return ('B',u1,d1,tree(p,alpha[1:i]),tree((d,u),alpha[i+1:]))
 raise ValueError(alpha)
def untree(z):
 c=z[0]
 if c=='L':return z[1:],()
 if c in ('H0','H1'):
  p,alpha=untree(z[3]);return p,((c[-1],z[1],z[2]),)+alpha
 assert c=='B';p,a=untree(z[3]);p2,b=untree(z[4]);return p,(('u',p2[1],p2[0]),)+a+(('d',z[1],z[2]),)+b
def xchain(k,z):
 for _ in range(k):z=('x',z)
 return z
def stripx(z):
 k=0
 while z[0]=='x':k+=1;z=z[1]
 return k,z
def convert(z):
 c=z[0];tag=0
 if c=='L':base=('L',z[1]);tag=z[2]
 elif c=='B':base=('B',z[2]+1,convert(z[3]),convert(z[4]));tag=z[1]
 else:
  u,d,w=z[1],z[2],convert(z[3]);tag=u
  if c=='H1':base=('a2',d,w)
  elif d:base=('a1',d,w)
  elif u:base=('t',w)
  else:base=('x',w)
 return ('t',xchain(tag-1,base)) if tag else base
def unconvert(z):
 tag=0
 if z[0]=='t':
  k,z=stripx(z[1]);tag=k+1
 c=z[0]
 if c=='L':return ('L',z[1],tag)
 if c=='B':return ('B',tag,z[1]-1,unconvert(z[2]),unconvert(z[3]))
 if c=='x':assert not tag;return ('H0',0,0,unconvert(z[1]))
 if c=='t':assert tag;return ('H0',tag,0,unconvert(z[1]))
 return ('H0' if c=='a1' else 'H1',tag,z[1],unconvert(z[2]))
def to_z(t):
 a,t=stripx(t);c=t[0];p=q=''
 if c=='L':b=t[1]
 elif c=='t':b=0;q=to_z(t[1])
 elif c=='a1':b=t[1];q=to_z(t[2])
 elif c=='a2':b=t[1];p=to_z(t[2])
 else:b=t[1]-1;p,q=to_z(t[2]),to_z(t[3])
 return 'U'+wrap(a,p)+'D'+wrap(b,q)
def from_z(w):
 p,q=first_return(w);assert q;a,p=peel(p);b,q=peel(q)
 if not p and not q:assert b;base=('L',b)
 elif not p:base=('a1',b,from_z(q)) if b else ('t',from_z(q))
 elif not q:assert b;base=('a2',b,from_z(p))
 else:base=('B',b+1,from_z(p),from_z(q))
 return xchain(a,base)
def bijection(mu):
 v,r=erase_peaks(mu)
 if not v:return wrap(r[0],'')
 p,alpha=motzkin_data(v,r)
 return wrap(r[0],to_z(convert(tree(p,alpha))))
def inverse(w):
 k,z=peel(w)
 if not z:return 'UD'*k
 p,alpha=untree(unconvert(from_z(z)));v,r=motzkin_inverse(p,alpha);r[0]=k
 return ''.join('UD'*r[i]+c for i,c in enumerate(v))+'UD'*r[-1]
def bdes(p):return sum(x>y+1 for x,y in zip(p,p[1:]))
def C(n,k):return comb(n,k) if 0<=k<=n else 0
if __name__=='__main__':
 checked=0
 for n in range(11):
  H=Counter();R=Counter();paths=set(dyck(n))
  for mu in dyck(n):
   p=chi_inverse(mu)[::-1];assert chi(p[::-1])==mu
   d=bijection(mu);assert len(d)==len(mu) and inverse(d)==mu
   assert d in paths and bijection(inverse(mu))==mu
   ordinary=bdes(p);extra=bool(p and p[-1]>1);valleys=d.count('DU')
   assert ordinary+extra==valleys,(p,mu,d,ordinary,extra)
   assert extra==bool(d and first_return(d)[1]),(p,mu,d)
   H[ordinary]+=1;R[valleys]+=1;checked+=1
  for k in range(n+1):
   assert H[k]==(2*C(n+1,k+2)*C(n-2,k)//(n+1) if n>=2 else int(k==0))
   assert R[k]==(C(n-1,k)*C(n,k)//(k+1) if n else int(k==0))
  print('n',n,'bijections',len(dyck(n)),flush=True)
 print('total',checked)
