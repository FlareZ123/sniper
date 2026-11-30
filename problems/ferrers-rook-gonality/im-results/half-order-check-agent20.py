from functools import lru_cache

def transpose(L):return tuple(sum(r>=j for r in L) for j in range(1,L[0]+1))
def can(L):return max(L,transpose(L))
def parts(n,m=None):
 if n==0:yield ();return
 for k in range(min(n,m or n),0,-1):
  for p in parts(n-k,k):yield (k,)+p

def formula(L):
 M=transpose(L)
 if L[0]<len(L):L,M=M,L
 a,b=L[0],len(L);N=sum(L)
 if b==1:return max(1,a-1),max(1,a-1)
 I=max([0]+[L[i]+M[L[i]] for i in range(1,b) if L[i]<a])
 x=[m-1 for m in M]
 R=0 if L[1]==a else min(sum(max(0,a-s-t) for t in x[:s])+sum(x[s:]) for s in range(1,a))
 g=N-max(b,I,a-R)
 C=max(M[1],max(L[i]+(M[L[i]] if L[i]<a else 0) for i in range(1,b)))
 if M[L[1]-1]>=a-L[1]+1:C=max(C,a)
 if L[M[1]-1]>=b-M[1]+1:C=max(C,b)
 return g,N-C

def expected(N):
 g=N//2
 if N%2:
  return {can((g+1,)+(1,)*g),can((g+1,g))}
 if g==1:return {(2,)}
 out={can((g+1,)+(1,)*(g-1)),can((g,2)+(1,)*(g-2)),can((g,g)),can((g+1,g-1)),can((g,g-1,1))}
 if g==4:out|={can((3,3,2)),can((4,2,2))}
 return out

if __name__=='__main__':
 count=0
 for N in range(2,31):
  actual=set()
  for L in parts(N):
   if L!=can(L):continue
   count+=1
   g,mf=formula(L)
   if g==N//2:actual.add(L)
   if g>=4 and mf==2*g-3:
    assert L==can((g,2)+(1,)*(g-2)),(L,g,mf)
  assert actual==expected(N),(N,actual-expected(N),expected(N)-actual)
 print('PASS',count,'transpose canonical partitions orders 2..30')
 for N in range(2,17):print(N,sorted(expected(N),reverse=True))
