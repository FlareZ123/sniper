#!/usr/bin/env python3
import itertools, math

def poly_add(P,Q):
 return tuple((P[i] if i<len(P) else 0)+(Q[i] if i<len(Q) else 0) for i in range(max(len(P),len(Q))))
def poly_mul(P,Q):
 R=[0]*(len(P)+len(Q)-1)
 for i,p in enumerate(P):
  for j,q in enumerate(Q):R[i+j]+=p*q
 return tuple(R)
def ypow(a,minus=False):
 P=[math.comb(a,j) for j in range(a+1)];P[0]-=minus;return tuple(P)
def mon(a):return (0,)*a+(1,)
def formulas(A,B):
 m=len(A);D=(0,);I=(0,)
 for j in range(m+1):
  w=mon(sum(B[:j])+sum(A[j:]));I=poly_add(I,w);D=poly_add(D,w)
 for i in range(m):
  for j in range(i,m):
   w=mon(sum(B[:i])+sum(A[j+1:]));w=poly_mul(w,ypow(A[i],True));w=poly_mul(w,ypow(B[j],True));w=poly_mul(w,ypow(sum(A[i+1:j+1])+sum(B[i:j])));D=poly_add(D,w)
 return D,I

def brute(A,B):
 n=sum(A)+sum(B);ab=[];bb=[];p=0
 for a in A:ab.append(list(range(p,p+a)));p+=a
 for b in B:bb.append(list(range(p,p+b)));p+=b
 nb=[1<<i for i in range(n)]
 for i in range(len(A)):
  for j in range(i,len(B)):
   for u in ab[i]:
    for v in bb[j]:nb[u]|=1<<v;nb[v]|=1<<u
 D=[0]*(n+1);I=[0]*(n+1);cov=[0]*(1<<n);ind=[True]*(1<<n)
 for s in range(1,1<<n):
  z=s&-s;v=z.bit_length()-1;t=s^z;cov[s]=cov[t]|nb[v];ind[s]=ind[t] and not (nb[v]&t)
  if cov[s]==(1<<n)-1:
   D[s.bit_count()]+=1
   if ind[s]:I[s.bit_count()]+=1
 while I and not I[-1]:I.pop()
 return tuple(D),tuple(I)
if __name__=='__main__':
 count=0
 for m in range(1,5):
  for sizes in itertools.product((1,2),repeat=2*m):
   if sum(sizes)>13:continue
   A=sizes[:m];B=sizes[m:];assert formulas(A,B)==brute(A,B),(A,B,formulas(A,B),brute(A,B));count+=1
 print('PASS',count,'chain group assignments, ordinary and independent polynomials')
 for r in range(1,11):
  M=2;last=((r+M-1)//M)*M;delta=last-r
  P=(6,9,3);e=[k for k,c in enumerate(P) for _ in range(c)];
  for z in [0,1,delta,0]:e.remove(z)
  e=[0,1]+e+[delta,0];A=[];B=[]
  for j in range(1,len(e)):
   a=last if j==len(e)-1 else ((max(r,r-e[j]+e[j-1])+M-1)//M)*M
   A.append(a);B.append(a+e[j]-e[j-1])
  D,I=formulas(A,B);assert sum(v*(-2)**i for i,v in enumerate(D))==0
  assert min(A+B)==r and B[-1]==r
  print('r=',r,'n=',sum(A+B),'root -2 exact')
