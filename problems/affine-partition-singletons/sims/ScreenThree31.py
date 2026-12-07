import itertools,collections
F=range(11)
# Values at t=0,1,2. Convert to f=c+b*t+a*t^2.
vals=[(0,0,0),(9,0,10),(5,0,7),(1,1,2),(6,1,9),(0,1,5),(7,2,0),(3,2,8),(1,2,7)]
Q=[]
for c,f1,f2 in vals:
 a=6*(f2-2*f1+c)%11;b=(f1-c-a)%11;Q.append((a,b,c))
T=(0,2,3,4,6)
A=[a for a in itertools.combinations(F,4) if a==min(tuple(sorted((x+b)%11 for x in a)) for b in F)]
assert len(A)==30
stats=collections.Counter();surv=[]
def f(q,t):a,b,c=q;return (a*t*t+b*t+c)%11
for ref in range(9):
 for U in A:
  # Candidate lambda masks for all cosets, conditional on reference being full.
  base=sum(1<<x for x in U); trans=[sum(1<<((x+d)%11) for x in U) for d in F]
  masks=[]
  for t in T:
   variants=[]
   for w in F:
    offsets=[(-q[0]*t+w*f(q,t))%11 for q in Q];r=offsets[ref]
    variants.append(tuple(trans[(r-o)%11] for o in offsets))
   masks.append(variants)
  def dfs(i,C,ws):
   stats['nodes']+=1
   if sum(c.bit_count() for c in C)<30:return
   if i==len(T):
    stats['survivors']+=1;surv.append((ref,U,C,ws));return
   for w,B in enumerate(masks[i]):dfs(i+1,tuple(c&b for c,b in zip(C,B)),ws+[w])
  dfs(0,((1<<11)-1,)*9,[])
assert not surv
print('Q',Q,'stats',stats)
for x in surv[:20]:print(x)
