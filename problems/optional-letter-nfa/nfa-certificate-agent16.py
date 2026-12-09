# Generate necessary Boolean constraints for a single-start optional-letter NFA.
import sys,itertools
n=int(sys.argv[1]);K=int(sys.argv[2]);depth=int(sys.argv[3]);out=sys.argv[4]
E=[(p,k,q) for k in range(1,n+1) for p in range(k) for q in range(k,n+1)]
M={(0,k,k) for k in range(1,n+1)}|{(k-1,k,k) for k in range(1,n+1)}
opt={e:i+1 for i,e in enumerate(e for e in E if e not in M)}
nv=len(opt);clauses=[];count=0
def new():
 global nv
 nv+=1;return nv
def add(*cl):
 c=list(dict.fromkeys(cl));assert all(x!=0 for x in c)
 if any(-x in c for x in c):return
 clauses.append(c)
for p in range(n):
 for length in range(2,depth+1):
  for w in itertools.combinations(range(p+1,n+1),length):
   if p>0 and w[0]!=p+1:continue
   if any(b==a+1 for a,b in zip(w,w[1:])):continue
   paths=[]
   for mid in itertools.product(*(range(a,b) for a,b in zip(w,w[1:]))):
    z=(p,)+mid+(w[-1],)
    terms=tuple(opt[(a,k,b)] for a,k,b in zip(z,w,z[1:]) if (a,k,b) not in M)
    if not terms:break
    paths.append(terms)
   else:
    count+=1
    ys=[]
    for t in set(paths):
     if len(t)==1:ys.append(t[0]);continue
     y=new();ys.append(y)
     for e in t:add(-y,e)
    add(*ys)
L=K-len(M)+1
assert L>0
def total(a,L):
 if len(a)==1:return a
 mid=len(a)//2;A=total(a[:mid],L);B=total(a[mid:],L);C=[new() for _ in range(min(L,len(A)+len(B)))]
 for i,x in enumerate(A,1):add(-x,C[i-1])
 for j,y in enumerate(B,1):add(-y,C[j-1])
 for i,x in enumerate(A,1):
  for j,y in enumerate(B,1):add(-x,-y,C[min(L,i+j)-1])
 return C
C=total(list(opt.values()),L);add(-C[L-1])
if len(sys.argv)>5:
 lower=int(sys.argv[5])
 for j in range(1,n+1):
  const=sum(k==j for p,k,q in M)
  loss=[v for (p,k,q),v in opt.items() if k==j]
  pairs=[((p,k,j-1),(p,k,j)) for k in range(1,j) for p in range(k)]
  pairs += [((j-1,k,q),(j,k,q)) for k in range(j+1,n+1) for q in range(k,n+1)]
  for a,b in pairs:
   if a in M and b in M:const+=1
   elif a in M:loss.append(opt[b])
   elif b in M:loss.append(opt[a])
   else:
    y=new();add(-opt[a],-opt[b],y);loss.append(y)
  L=K-lower-const+1
  assert L>0
  if len(loss)>=L:
   C=total(loss,L);add(-C[L-1])
# Optional additional constraints: project away two nearby letters at once.
if len(sys.argv)>6:
 from collections import defaultdict
 lower2=int(sys.argv[6])
 gap=int(sys.argv[7]) if len(sys.argv)>7 else 1
 for j in range(1,n):
  for h in range(j+1,min(n,j+gap)+1):
   deleted={j,h}
   cut=[p-sum(x<=p for x in deleted) for p in range(n+1)]
   groups=defaultdict(list)
   const=0;loss=[]
   for e in E:
    p,k,q=e
    if k in deleted:
     if e in M:const+=1
     else:loss.append(opt[e])
    else:
     groups[(cut[p],cut[k],cut[q])].append(e)
   for es in groups.values():
    if len(es)<2:continue
    mandatory=sum(e in M for e in es)
    xs=[opt[e] for e in es if e not in M]
    if mandatory:
     const+=mandatory-1;loss.extend(xs)
    else:
     for i,x in enumerate(xs[1:],1):
      y=new()
      for v in xs[:i]:add(-x,-v,y)
      loss.append(y)
   L=K-lower2-const+1
   if L<=0:add()
   elif len(loss)>=L:
    C=total(loss,L);add(-C[L-1])
print('optional',len(opt),'mandatory',len(M),'segments',count,'vars',nv,'clauses',len(clauses),file=sys.stderr)
with open(out+'.cnf','w') as f:
 print('p cnf',nv,len(clauses),file=f)
 for c in clauses:print(*c,0,file=f)
