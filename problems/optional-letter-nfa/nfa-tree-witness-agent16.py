from functools import lru_cache
@lru_cache(None)
def solve(m,b,a,f):
 if m==1:return b*(a+int(not f)),0
 return min((solve(k,b,a+1,True)[0]+solve(m-k,b+1,a,f)[0],k) for k in range(1,m))
def witness(n):
 def go(l,m,B,A,f):
  if m==1:return [(l,tuple(sorted(B)),tuple(sorted(set(A)|{l})))]
  _,k=solve(m,len(B),len(A),f);t=l+k-1
  return go(l,k,B,A+(t,),True)+go(t+1,m-k,B+(t,),A,f)
 C=solve(n,1,0,False)[0];W=go(1,n,(0,),(),False)
 assert sum(len(b)*len(a) for i,b,a in W)==C
 for i,b,a in W:assert 0 in b and i-1 in b and i in a and max(b)<i<=min(a)
 for i,b,a in W:
  for j,d,c in W:
   if i<j:assert set(a)&set(d)
 return C,W
if __name__=='__main__':
 import sys
 for n in range(1,int(sys.argv[1])+1):print(n,witness(n)[0])
 print(witness(int(sys.argv[1]))[1])
