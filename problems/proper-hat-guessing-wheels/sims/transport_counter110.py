#!/usr/bin/env python3
"""Literal counterexamples to two adjacent-pair projection rigidity conjectures."""
from itertools import product

# Each case has two templates (L,R,UL,UR), on D01=[2,3,4,...,9] and
# D12=[0,3,4,...,9], so their normalized index maps are the single swap.
CASES={
'both_change':[
 [[170,177,177,85,78,78,170,85],[86,197,58,212,232,23,169,43],[67,7,133,152,56,104,98,148],[21,138,100,28,145,98,74,161]],
 [[170,240,240,85,15,15,170,85],[116,204,51,212,225,30,139,43],[97,7,134,152,56,104,67,148],[13,146,37,76,152,98,82,161]]],
'low_change':[
 [[116,116,170,149,75,149,170,75],[46,209,106,114,204,141,149,51],[41,35,69,28,146,56,196,194],[73,146,148,11,28,100,97,162]],
 [[116,116,169,150,75,150,169,75],[46,209,106,114,204,141,149,51],[19,35,70,44,152,41,196,208],[41,146,148,11,28,100,97,194]]]
}
E=[(0,1),(1,2)];Q=range(10);P=range(8);D=[[x for x in Q if x not in hk] for hk in E]
N={0:{1},1:{0,2},2:{1}}
def rank(M):
 p=10007;A=[[1 if m>>j&1 else p-1 for j in P] for m in M];r=0
 for j in P:
  a=next((a for a in range(r,8) if A[a][j]),None)
  if a is None:continue
  A[a],A[r]=A[r],A[a]
  for b in range(r+1,8):
   x,y=A[b][j],A[r][j];A[b]=[(y*u-x*v)%p for u,v in zip(A[b],A[r])]
  r+=1
 return r

def targets(t,i,a,b):
 L,R,U,V=t
 if i==0:return {x for x in P if x!=b and U[b]>>x&1}
 if i==1:return {x for x in P if x!=b and not(L[b]>>x&1) and not(U[x]>>a&1)}
 if i==2:return {x for x in P if L[x]>>a&1 and R[x]>>b&1}
 if i==3:return {x for x in P if x!=a and not(R[a]>>x&1) and not(V[x]>>b&1)}
 return {x for x in P if x!=a and V[a]>>x&1}

def check(name,T):
 for L,R,U,V in T:
  for A in (L,R,U,V):
   k=4 if A in (L,R) else 3
   assert all(m.bit_count()==k for m in A) and all(sum(m>>j&1 for m in A)==k for j in P)
   assert all(bool(m>>i&1)==(k==3) for i,m in enumerate(A))
  for A,B in ((L,U),(R,V)):
   Z=[[sum(B[b]>>a&1 for b in P if b!=c and not(A[c]>>b&1)) for a in P] for c in P]
   assert all(sorted(z)==[1]*7+[2] for z in Z)
   assert all(sorted(Z[c][a] for c in P)==[1]*7+[2] for a in P)
  assert all(sum((L[c]>>b&1)*(R[c]>>d&1) for c in P)==2 for b in P for d in P)
 rules={}
 for i in range(5):
  for a in (Q if i else [0]):
   for b in (Q if i!=4 else [0]):
    seen=({a} if i else set())|({b} if i!=4 else set());H=[h for h in range(3) if h not in seen];obs=[]
    for (h,k),d,t in zip(E,D,T):
     if h in seen or k in seen:continue
     z={d[x] for x in targets(t,i,d.index(a) if i else 0,d.index(b) if i!=4 else 0)};obs.append((h,k,z))
    for xs in product(*[[x for x in Q if x not in seen and x!=h and (i in (1,3) or x not in N[h])] for h in H]):
     G=dict(zip(H,xs))
     if all(z<={G[h],G[k]} for h,k,z in obs):
      for h,x in G.items():rules[i,h,a,b]=x
      break
    else:raise AssertionError((name,i,a,b))
 count=0
 for (h,k),d in zip(E,D):
  for w in product(d,repeat=5):
   if any(x==y for x,y in zip(w,w[1:])):continue
   assert any(rules[i,z,w[i-1] if i else 0,w[i+1] if i!=4 else 0]==w[i] for i in range(5) for z in (h,k));count+=1
 # The center target lists are saturated, so their projections are exactly
 # the given L,R, not merely lower bounds on the successful center targets.
 for (h,k),d,t in zip(E,D,T):
  for a in d:
   for b in d:
    assert {rules[2,h,a,b],rules[2,k,a,b]}=={d[x] for x in targets(t,2,d.index(a),d.index(b))}
 diffs=[sum((x^y).bit_count() for x,y in zip(T[0][j],T[1][j])) for j in (0,1)]
 ranks=[[rank(t[j]) for j in (0,1)] for t in T]
 assert count==38416
 if name=='both_change':assert diffs==[8,12] and ranks==[[2,4],[2,4]]
 if name=='low_change':assert diffs==[8,0] and ranks==[[3,4],[3,4]]
 print(name,'literal',count,'differences',diffs,'ranks',ranks)

if __name__=='__main__':
 for name,T in CASES.items():check(name,T)
