from functools import lru_cache

A=[6,5,3]
B=[73,37,72,18,36,23,15]

def rank(R):
 @lru_cache(None)
 def f(U):
  return max((1+f(U|r) for r in R if r&~U),default=0)
 return f(0),f

def tensor(A,B,n):
 return [sum(b<<(n*j) for j in range(len(A)) if a>>j&1) for a in A for b in B]

def transpose(B,n):
 return [sum(((b>>j)&1)<<i for i,b in enumerate(B)) for j in range(n)]

def valid(R,rows,witnesses):
 U=0
 for i,j in zip(rows,witnesses):
  if not R[i]>>j&1 or U>>j&1:return False
  U|=R[i]
 return len(rows)==len(witnesses)

def incidence(B,n):
 m=len(B)
 return [b<<m for b in B]+transpose(B,n)

if __name__=='__main__':
 assert rank(A)[0]==2
 v,f=rank(B);assert v==5 and f.cache_info().currsize==22
 U={0}
 for b in B:U|={u|b for u in U}
 tab=[[127],[63,95,111,126],[31,47,55,79,91,109],[15,23,37,54,73,90,108],[18,36,72],[0]]
 assert [sorted(u for u in U if f(u)==k) for k in range(6)]==tab
 T=tensor(A,B,7)
 assert valid(T,[2,0,10,18,15,12,1,6,3,13,7],[10,7,1,2,0,16,19,8,11,3,6])
 v,f=rank(T);assert v==11 and f.cache_info().currsize==1258
 assert rank(incidence(B,7))[0]==10
 assert rank(tensor(A,incidence(B,7),14))[0]==22
 assert rank(tensor(A,transpose(B,7),7))[0]==11
 for n in range(6,101):
  M=[sum(1<<j for j in range(n) if i==j or abs(i-j)%3==2) for i in range(n)]
  T=tensor(A,M,n)
  assert valid(T,[(i%3)*n+i for i in range(n)],[((i+1)%3)*n+i for i in range(n)])
  if n<=19:assert rank(M)[0]==(n+1)//3+3
 print('42-vertex product exact 22 > 20; bipartite version exact 44 > 40; 95 parametric witness tests passed')
