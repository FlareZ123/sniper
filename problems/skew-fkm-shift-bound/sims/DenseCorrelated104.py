from DenseFinite104 import *
S=1<<1536;G=1<<64;KMAX=400

def ceildiv(a,b):return -((-a)//b)
def mus(d,j):return 2 if j<=d else 3 if j<=2*d else 4

@lru_cache(None)
def raw(d,c):
 P,D=symbolic(d,c);K=max(i-j for i,j in P);h=3*d-5;E=D-1
 assert K==D+4
 T=shifted(P,2*d+3)
 bad=[j for j in range(E+1) if T[0,j]<=0 or any(v<0 for (k,l),v in T.items() if l==j)]
 p=max(bad,default=-1)+1
 assert p<=h
 Q=[[P.get((K+j-r,j),0) for r in range(K+j+1)] for j in range(h+1)]
 return Q,p,h,K,E

def rawlo(d,c,M,U):
 # Reciprocal-variable direct bounds, with signed powers evaluated at endpoints.
 Q,p,h,K,E=raw(d,c);out=[]
 P=[M**i for i in range(K+h+1)]
 if U is not None:Qp=[U**i for i in range(K+h+1)]
 for a in Q:
  L=len(a)-1
  if U is None:
   v=(a[0]*P[L]+sum(x*P[L-r] for r,x in enumerate(a[1:],1) if x<0))*G//P[L]
  elif U==M:v=sum(x*P[L-r] for r,x in enumerate(a))*G//P[L]
  else:
   neg=sum(x*P[L-r] for r,x in enumerate(a) if x<0)
   pos=sum(x*Qp[L-r] for r,x in enumerate(a) if x>0)
   v=(neg*Qp[L]+pos*P[L])*G//(P[L]*Qp[L])
  out.append(v)
 return out

class Prefix:
 def __init__(self,d,c,maxk=KMAX):
  self.d=d;self.c=c;self.K=maxk;self.J=0;self.lo=[0]*(maxk+1);self.hi=self.lo[:]
 def advance(self,J):
  assert J>=self.J
  for j in range(self.J+1,J+1):
   mult=mus(self.d,j);den=1
   for r in range(self.K+1):
    z,rem=divmod(S,den)
    self.lo[r]+=mult*z;self.hi[r]+=mult*(z+bool(rem));den*=self.c+j
    if z==0:
     for rr in range(r+1,self.K+1):self.hi[rr]+=mult
     break
  self.J=J
 def eval(self,m,maxk):
  if m is None:return self.lo[:maxk+1],self.hi[:maxk+1]
  a=[1];b=[1]
  for _ in range(maxk):a.append(a[-1]*(m+self.c));b.append(b[-1]*m)
  pl=[self.lo[0]];ph=[self.hi[0]]
  for l in range(1,maxk+1):
   lsum=hsum=0
   for r in range(l+1):
    x=comb(l,r)*a[r]
    if (l-r)&1:lsum-=x*self.hi[r];hsum-=x*self.lo[r]
    else:lsum+=x*self.lo[r];hsum+=x*self.hi[r]
   pl.append(max(0,lsum//b[l]));ph.append(max(0,ceildiv(hsum,b[l])))
  return pl,ph

def newton_es(pl,ph):
 K=len(pl)-1;lo=[S];hi=[S]
 for k in range(1,K+1):
  ls=hs=0
  for l in range(1,k+1):
   if l&1:ls+=pl[l]*lo[k-l];hs+=ph[l]*hi[k-l]
   else:ls-=ph[l]*hi[k-l];hs-=pl[l]*lo[k-l]
  lo.append(max(0,ls//(k*S)));hi.append(max(0,ceildiv(hs,k*S)))
  assert lo[-1]<=hi[-1]
 return lo,hi

def tailK(g,p,h,Hhi):
 assert g[p]>0 and all(v>=0 for v in g[p:])
 for r in range(4,401):
  z=sum(v*r**i*4**(h-i) for i,v in enumerate(g) if i>=p or v<0)
  if z>=G*r**p*4**(h-p):return max(h,ceildiv(r*Hhi,4*S)+h-2),r
 return None,None

def lowtest(g,eM,eU,K):
 ml,mh=eM;ul,uh=eU
 for k in range(K+1):
  if ml[k]<=0 or uh[k]<=0:return False,k
  pos=sum(v*ul[k-i] for i,v in enumerate(g[:k+1]) if v>=0)
  neg=sum(v*mh[k-i] for i,v in enumerate(g[:k+1]) if v<0)
  if pos*ml[k]+neg*uh[k]<G*ml[k]*uh[k]:return False,k
 return True,None

def interval(d,c,M,U,J,pre,verbose=False):
 assert pre.J==J and J<=M-3
 g=rawlo(d,c,M,U);_,p,h,K0,E=raw(d,c)
 if any(v<0 for v in g[p:]) or g[p]<=0:return False,'raw'
 K,r=tailK(g,p,h,pre.eval(U,1)[1][1])
 if K is None or K>pre.K or K>=sum(mus(d,j) for j in range(1,J+1)):return False,('tail',K,r,p)
 eM=newton_es(*pre.eval(M,K));eU=eM if M==U else newton_es(*pre.eval(U,K))
 ok,k=lowtest(g,eM,eU,K)
 return ok,('low',k,K,r,p)

def reserve_tail(d,c):
 D=3*d+6;M=2*d+3
 while 16**(4*M)<11**(4*M)*3**(4*c)*8*M**5*(2*M)**(2*D-5) or 16**4*M**(2*D)<11**4*(M+1)**(2*D):M+=1
 return M


def poly_mul(a,b):
 if not a or not b:return []
 n=len(a)+len(b)-1
 bits=max(1,max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2)
 bits=(bits+7)//8*8;byte=bits//8
 def pack(x):
  return int.from_bytes(b''.join(max(y,0).to_bytes(byte,'little') for y in x),'little')-int.from_bytes(b''.join(max(-y,0).to_bytes(byte,'little') for y in x),'little')
 z=pack(a)*pack(b);base=1<<bits;mask=base-1;half=base>>1;out=[]
 for _ in range(n):
  q=z&mask
  if q>=half:q-=base
  out.append(q);z=(z-q)>>bits
 assert z==0
 return out

def epolys(pre,K):
 # Scaled interval coefficient representation of e_k(a(v)), a_j(v)=(1+c*v)/(c+j)-v.
 N=sum(mus(pre.d,j) for j in range(1,pre.J+1));c=pre.c
 assert K<=N
 lo,hi=newton_es(*pre.eval(None,K))
 mid=[(a+b)//2 for a,b in zip(lo,hi)];rad=[max(x-a,b-x) for x,a,b in zip(mid,lo,hi)]
 C=[[0]*(k+1) for k in range(K+1)];R=[[0]*(k+1) for k in range(K+1)]
 for r in range(K+1):
  power=[comb(r,i)*c**i for i in range(r+1)]
  for k in range(r,K+1):
   x=comb(N-r,k-r);a=mid[r]*x*(-1 if (k-r)&1 else 1);b=rad[r]*x
   for i,z in enumerate(power):
    C[k][k-r+i]+=a*z;R[k][k-r+i]+=b*z
 return C,R

def corr_prepare(d,c,J,K,pre):
 C,R=epolys(pre,K);Q,p,h,K0,E=raw(d,c)
 absQ=[[abs(x) for x in q] for q in Q];out=[]
 for k in range(K+1):
  n=K0+k+1;mid=[0]*n;err=[0]*n
  for i,q in enumerate(Q[:k+1]):
   cm=poly_mul(q,C[k-i]);er=poly_mul(absQ[i],R[k-i]);assert len(cm)==len(er)==n
   for j in range(n):mid[j]+=cm[j];err[j]+=er[j]
  # subtract e_k; interval radius adds
  for j in range(k+1):mid[j]-=C[k][j];err[j]+=R[k][j]
  out.append([a-b for a,b in zip(mid,err)])
 return out

def shift_rev_positive(P,M):
 # P(v) >= 0 for 0<v<=1/M by nonnegative coefficients after m^degree P(1/m), m=M+x.
 L=len(P)-1;powers=[M**i for i in range(L+1)]
 for k in range(L+1):
  z=sum(P[L-j]*comb(j,k)*powers[j-k] for j in range(k,L+1))
  if z<0:return False,k
 return True,None

def corr_tail(d,c,J,M0):
 pre=Prefix(d,c);pre.advance(J);_,p,h,K0,E=raw(d,c)
 g=rawlo(d,c,M0,None)
 if any(v<0 for v in g[p:]) or g[p]<=0:return None,('raw',p)
 K,r=tailK(g,p,h,pre.eval(None,1)[1][1]);assert K is not None and K<=KMAX
 print('prepare',d,c,J,M0,K,r,flush=True)
 P=corr_prepare(d,c,J,K,pre)
 # If all low coefficients pass at M0, they pass forever. Test powers of two if needed.
 M=M0
 for _ in range(20):
  bad=next(((k,where) for k,q in enumerate(P) for ok,where in [shift_rev_positive(q,M)] if not ok),None)
  print('corr',d,c,J,M,bad,flush=True)
  if bad is None:return M,(K,r)
  M*=2
 return None,('no',bad)


def raw_bounds(d,c,M,U,root=False,truncate=False):
 P,D=symbolic(d,c,root);K=3*d+10;E=D if root else D-1;h=3*d-5+root
 assert all(i-j<=K for i,j in P)
 a=[0]*(h+1 if truncate else E+1);b=a[:]
 for (i,j),v in P.items():
  if j>=len(a):continue
  r=K+j-i;loM=v*S//M**r;hiM=ceildiv(v*S,M**r)
  loU=v*S//U**r if U is not None else (v*S if r==0 else 0)
  hiU=ceildiv(v*S,U**r) if U is not None else loU
  a[j]+=min(loM,loU);b[j]+=max(hiM,hiU)
 return a,b

def reference_es(P):
 lo=[S];hi=[S]
 for k in range(1,len(P)):
  a=b=0
  for l in range(1,k+1):
   x=P[l]*lo[k-l];y=P[l]*hi[k-l]
   if not l&1:x,y=-x,-y
   a+=min(x,y);b+=max(x,y)
  lo.append(a//(k*S));hi.append(ceildiv(b,k*S))
 return lo,hi

def conv(G,el,eh):
 lo=[];hi=[]
 for k in range(len(el)):
  a=b=0
  for i,v in enumerate(G[:k+1]):
   x,y=v*el[k-i],v*eh[k-i];a+=min(x,y);b+=max(x,y)
  lo.append(a//S);hi.append(ceildiv(b,S))
 return lo,hi

def coeff_bounds(d,c,M,U,kmax,pre,positive=True,root=False):
 ml,mh=pre.eval(M,kmax);ul,uh=pre.eval(U,kmax)
 P=[(a+b)//2 for a,b in zip(ml,uh)];dp=[max(p-a,b-p) for p,a,b in zip(P,ml,uh)]
 if positive:P[1]=ml[1];dp[1]=0
 gl,gh=raw_bounds(d,c,M,U,root,truncate=positive)
 G=[(a+b)//2 for a,b in zip(gl,gh)];dg=[max(p-a,b-p) for p,a,b in zip(G,gl,gh)]
 el,eh=reference_es(P);fl,fh=conv(G,el,eh)
 ae=[max(abs(a),abs(b)) for a,b in zip(el,eh)];af=[max(abs(a),abs(b)) for a,b in zip(fl,fh)]
 V=[S]
 for k in range(1,kmax+1):V.append(ceildiv(sum(dp[l]*V[k-l] for l in range(1,k+1)),k*S))
 ev=[ceildiv(sum(ae[k-l]*V[l] for l in range(k+1)),S) for k in range(kmax+1)]
 for k in range(kmax+1):
  err=ceildiv(sum(af[k-l]*V[l] for l in range(1,k+1)),S)+ceildiv(sum(v*ev[k-i] for i,v in enumerate(dg[:k+1])),S)
  fl[k]-=err;fh[k]+=err
 return fl,fh

def hybrid(d,c,M,U,J,pre,ratio=3):
 g=rawlo(d,c,M,U);_,p,h,K0,E=raw(d,c)
 if any(v<0 for v in g[p:]) or g[p]<=0:return False,'raw'
 K,r=tailK(g,p,h,pre.eval(U,1)[1][1])
 if K is None or K>pre.K or K>=sum(mus(d,j) for j in range(1,J+1)):return False,('tail',K,r,p)
 H=pre.eval(M,1)[0][1];t=min(K,ceildiv(ratio*H,S)+20)
 lo,hi=coeff_bounds(d,c,M,U,t,pre,True)
 for i,v in enumerate(lo):
  if v<=0 or v*M**(K0+i)<S:return False,('exp',i,t,K)
 if t<K:
  ml,mh=newton_es(*pre.eval(M,K));ul,uh=newton_es(*pre.eval(U,K))
  for k in range(t+1,K+1):
   if ml[k]<=0 or uh[k]<=0:return False,('es',k)
   pos=sum(v*ul[k-i] for i,v in enumerate(g[:k+1]) if v>=0);neg=sum(v*mh[k-i] for i,v in enumerate(g[:k+1]) if v<0)
   if pos*ml[k]+neg*uh[k]<G*ml[k]*uh[k]:return False,('ratio',k,t,K)
 return True,('pass',t,K)

def cover(d,c,M,stop,Jmax):
 pre=Prefix(d,c);step=max(1,M//20);n=0;rows=[]
 while M<stop:
  J=min(M-3,Jmax);pre.advance(J)
  while True:
   U=min(M+step,stop-1);ok,msg=hybrid(d,c,M,U,J,pre,ratio=4)
   if ok:break
   if step==0:print('FAIL',M,J,msg,flush=True);return False,rows
   step//=2
  rows.append((M,U,J));n+=1
  if n%25==0:print('intervals',n,'through',U,'width',U-M,flush=True)
  M=U+1;step=max(step+1,step*5//4)
 print('COVER PASS',d,c,n,'through',stop-1,flush=True);return True,rows
TABLE2={18:(51,80,569,250,569,129,24),19:(53,80,603,6000,6003,227,27)}

def run2(d):
 a,b,M0,J,M,K,r=TABLE2[d];c=2
 assert M0>=reserve_tail(d,c)
 B=neg_tail(d,1);assert B==86
 for m in range(d+4,M0):
  cap=0 if m<a else 1 if m<b else 2
  for z in range(cap):assert m>=B or lower_case(d,z,m,lim=100) is not None,(d,m,z)
  assert upper_case(d,cap,m) is not None,(d,m,cap)
  eval_data.cache_clear();finite_data.cache_clear()
 print('PASS finite bridge',d,M0-d-4,'lengths',flush=True)
 if M0<M:
  ok,rows=cover(d,c,M0,M,J);assert ok and rows[0][0]==M0 and rows[-1][1]==M-1
  assert all(x[1]+1==y[0] for x,y in zip(rows,rows[1:]))
 assert corr_tail(d,c,J,M)==(M,(K,r))
 print('PASS full classification',d,a,b,flush=True)

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:] or TABLE2):run2(d)
