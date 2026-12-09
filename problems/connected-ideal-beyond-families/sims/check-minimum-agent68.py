from itertools import combinations

def masks(n,k):return [sum(1<<j for j in c) for c in combinations(range(n),k)]
def reach(a,S):
 if not S:return 0
 R=S&-S;Q=R
 while Q:
  b=Q&-Q;Q^=b
  add=a[b.bit_length()-1]&S&~R;R|=add;Q|=add
 return R

def big(a,S,r):
 while S.bit_count()>=r:
  R=reach(a,S)
  if R.bit_count()>=r:return True
  S^=R
 return False

def graph(n,edges):
 a=[0]*n
 for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
 return a

def even(r):
 m=r+2
 return graph(r+4,[(i,(i+1)%m) for i in range(m)]+[(0,m),(3,m+1)])
def odd(r):
 long=[0]+list(range(6,r+3))+[1]
 return graph(r+4,[(0,2),(2,3),(3,1),(0,4),(4,5),(5,1)]+list(zip(long,long[1:]))+[(7,r+3)])

C5=[(0,1),(0,3),(0,8),(1,3),(2,3),(2,4),(2,6),(4,6),(5,6),(5,7),(5,8),(7,8)]
B5=[(0,3),(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(1,7),(2,6),(2,7),(2,8),(2,9)]
def check(a,r,orientation=None):
 n=len(a);U=(1<<n)-1;rs=masks(n,r);es=masks(n,r-1)
 assert reach(a,U)==U
 assert all(big(a,U&~(1<<v|a[v]),r) for v in range(n))
 if orientation=='natural':
  for i in range(n):
   for j in range(i+1,n):
    if a[i]>>j&1:assert not(a[j]&~((1<<(j+1))-1)&~a[i])
 else:
  color={0:0};todo=[0]
  while todo:
   i=todo.pop()
   for j in range(n):
    if not(a[i]>>j&1):continue
    if j in color:assert color[j]!=color[i]
    else:color[j]=1-color[i];todo.append(j)
 C={s for s in rs if reach(a,s)!=s};steps=[]
 while C:
  for e in es:
   inc=[s for s in C if e&s==e]
   if not inc:continue
   N=0
   for s in inc:N|=s
   if all(s in C for s in rs if s&N==s):C.difference_update(inc);steps.append(e);break
  else:raise AssertionError(('stuck',n,r,len(C)))
 remaining={s for s in rs if reach(a,s)==s};ordered=[]
 while remaining:
  for s in sorted(remaining):
   diffs=[t&~s for t in ordered];singleton=0
   for d in diffs:
    if d.bit_count()==1:singleton|=d
   if all(d&singleton for d in diffs):ordered.append(s);remaining.remove(s);break
  else:raise AssertionError(('LQ stuck',n,r,len(remaining)))
 print('n',n,'r',r,'disconnected elimination',len(steps),'LQ',len(ordered))
 return steps,ordered

if __name__=='__main__':
 steps,lq=check(graph(9,C5),5,'natural');assert (len(steps),len(lq))==(67,27);print('C5 steps:',steps,'LQ:',lq)
 steps,lq=check(graph(10,B5),5);assert (len(steps),len(lq))==(118,50);print('B5 steps:',steps,'LQ:',lq)
 for r in range(4,11):
  if r!=5:check(even(r) if r%2==0 else odd(r),r)
