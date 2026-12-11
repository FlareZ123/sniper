import sys,itertools as I
P=sys.argv[1]; E=[tuple(map(int,e)) for e in sys.argv[2:]]; Q=range(9);H=sorted(set(sum((list(e) for e in E),[])));N={h:set() for h in H}
for h,k in E:N[h].add(k);N[k].add(h)
D2={h:set().union(*(N[k] for k in N[h]))-{h}-N[h] for h in H}
C=[]; ids={};n=0

def var():
 global n
 n+=1;return n

def card(v,k):
 if len(v)<k:C.append([]);return
 for s in I.combinations(v,k+1):C.append([-x for x in s])
 for s in I.combinations(v,len(v)-k+1):C.append(list(s))

def one(v):card(v,1)

for h in H:
 for i in range(4):
  for a,b in ([(0,b) for b in Q] if i==0 else [(a,0) for a in Q] if i==3 else I.product(Q,Q)):
   obs={b} if i==0 else {a} if i==3 else {a,b}
   if h in obs:continue
   v=[]
   for x in Q:
    if x==h or x in obs:continue
    if i in (0,3) and x in N[h]:continue
    if i in (0,3) and (len(D2[h])==4 or len(N[h])==4) and x not in (D2[h] if len(D2[h])==4 else set(Q)-{h}-N[h]):continue
    z=var();ids[h,i,a,b,x]=z;v.append(z)
   one(v)
with open(P+'.map','w') as f:
 for t,z in ids.items():print(z,*t,file=f)

def hits(e,i,a,b,x):return [z for h in e if (z:=ids.get((h,i,a,b,x)))]
for e in E:
 h,k=e;D=sorted(set(Q)-set(e));S={(b,c):var() for b,c in I.permutations(D,2)}
 for i in (0,3):
  for c in D:
   for x in D:
    v=hits(e,i,0 if i==0 else c,c if i==0 else 0,x)
    if len(v)==2:C.append([-z for z in v])
  for x in D:
   v=[z for c in D if c!=x for z in hits(e,i,0 if i==0 else c,c if i==0 else 0,x)]
   card(v,2)
 for b in D:
  card([S[b,c] for c in D if b!=c],3);card([S[c,b] for c in D if b!=c],3)
 for b,c in S:
  s=S[b,c]
  for a in D:
   if a!=b:C.append([-s]+hits(e,0,0,b,a)+hits(e,1,a,c,b))
   if a!=c:C.append([s]+hits(e,3,c,0,a)+hits(e,2,b,a,c))
 # common distance-2 targets force endpoint opposite-observation guesses
 for z in D2[h]&D2[k]:
  for i in (0,3):
   for u,v in [(h,k),(k,h)]:
    z0=ids.get((u,i,0 if i==0 else v,v if i==0 else 0,z));C.append([z0] if z0 else [])
# C5: each hub's endpoint output multiplicities fixed; all outsiders once
if E==[(0,1),(1,2),(2,3),(3,4),(0,4)]:
 for h in H:
  for i in (0,3):
   for x in Q:
    if x==h or x in N[h]:continue
    v=[z for c in Q if (z:=ids.get((h,i,0 if i==0 else c,c if i==0 else 0,x)))]
    card(v,2 if x in H else 1)
with open(P+'.cnf','w') as f:
 print('p cnf',n,len(C),file=f)
 for c in C:print(*c,0,file=f)
print(P,n,len(C))
