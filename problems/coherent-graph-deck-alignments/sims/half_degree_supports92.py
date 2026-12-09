#!/usr/bin/env python3
import itertools

def graphs(deg):
 n=len(deg);N=[0]*n
 def rec(a,R):
  if a==n:yield tuple(N);return
  c=R[a];V=[i for i in range(a+1,n) if R[i]]
  if c>len(V):return
  for B in itertools.combinations(V,c):
   R1=R[:];R1[a]=0
   for b in B:N[a]|=1<<b;N[b]|=1<<a;R1[b]-=1
   if not any(R1[i]>sum(r>0 for r in R1[a+1:])-1 for i in range(a+1,n) if R1[i]>0):yield from rec(a+1,R1)
   for b in B:N[a]^=1<<b;N[b]^=1<<a
 yield from rec(0,list(deg))

def reps(D):
 n=len(D);G=set(graphs(D));count=len(G);perms=[p+q for p in itertools.permutations([i for i in range(n) if D[i]==D[0]]) for q in itertools.permutations([i for i in range(n) if D[i]!=D[0]])];ans=[]
 while G:
  g=min(G);ans.append(g);E=[(i,j) for i in range(n) for j in range(i+1,n) if g[i]>>j&1]
  for p in perms:
   h=[0]*n
   for a,b in E:h[p[a]]|=1<<p[b];h[p[b]]|=1<<p[a]
   G.discard(tuple(h))
 print('labelled',count,'types',len(ans),flush=True);return ans
if __name__=='__main__':
 for D in [[2]*4+[3]*4,[2]*5+[3]*4]:
  A=reps(D);open('H'+str(len(D))+'.txt','w').write('\n'.join(' '.join(map(str,g)) for g in A)+'\n')
