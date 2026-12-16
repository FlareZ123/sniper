from itertools import combinations, permutations
E=list(combinations(range(5),2)); ix={e:i for i,e in enumerate(E)}
P=[[ix[tuple(sorted((p[x],p[y])))] for x,y in E] for p in permutations(range(5))]
TR=[[ix[e] for e in combinations(t,2)] for t in combinations(range(5),3)]
def shapes(t):
 out=[]
 def rec(i,d,a,left):
  if i==10:
   if left==0 and all(sum(a[j] for j in tr)<=5 for tr in TR) and all(tuple(a)<=tuple(a[j] for j in p) for p in P):out.append(tuple(a))
   return
  x,y=E[i]
  for k in range(min(5-d[x],5-d[y],left)+1):
   d[x]+=k;d[y]+=k;a.append(k)
   if all(sum(a[j] for j in tr if j<=i)<=5 for tr in TR):rec(i+1,d,a,left-k)
   a.pop();d[x]-=k;d[y]-=k
 rec(0,[0]*5,[],t);return out
if __name__=='__main__':
 for t in range(7,11):
  s=shapes(t);from collections import Counter
  print(t,len(s),Counter(tuple(sorted(sum(a[i] for i,e in enumerate(E) if j in e) for j in range(5))) for a in s))
