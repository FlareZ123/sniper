import re,collections,sys
q=11
Q=121
def enc(a,b=0): return a%q+q*(b%q)
def add(x,y): return enc(x%q+y%q,x//q+y//q)
def neg(x): return enc(-x%q,-(x//q))
def mul(x,y): return enc((x%q)*(y%q)-(x//q)*(y//q),(x%q)*(y//q)+(x//q)*(y%q))
A=[[add(x,y) for y in range(Q)] for x in range(Q)]
M=[[mul(x,y) for y in range(Q)] for x in range(Q)]
N=[neg(x) for x in range(Q)]
I=[0]+[next(y for y in range(1,Q) if M[x][y]==1) for x in range(1,Q)]
C=[enc(x%q,-(x//q)) for x in range(Q)]
def trim(p):
 p=p[:]
 while p and not p[-1]:p.pop()
 return p
def pmul(p,s):
 if not p or not s: return []
 o=[0]*(len(p)+len(s)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(s):o[i+j]=A[o[i+j]][M[x][y]]
 return trim(o)
def sub(p,s):
 o=p+[0]*max(0,len(s)-len(p))
 for i,y in enumerate(s):o[i]=A[o[i]][N[y]]
 return trim(o)
def rem(p,s):
 p=trim(p)
 while len(p)>=len(s) and p:
  a=M[p[-1]][I[s[-1]]]; k=len(p)-len(s)
  for i,y in enumerate(s):p[k+i]=A[p[k+i]][N[M[a][y]]]
  p=trim(p)
 return p
def gcd(p,s):
 while s:p,s=s,rem(p,s)
 return [M[x][I[p[-1]]] for x in p] if p else []
def der(p): return trim([M[i%q][x] for i,x in enumerate(p) if i])
def square_root_over_closure(p):
 p=trim(p)
 if not p:return []
 if (len(p)-1)%2:return None
 p=[M[x][I[p[-1]]] for x in p]
 n=(len(p)-1)//2
 v=[0]*n+[1]
 for k in range(n-1,-1,-1):
  w=pmul(v,v)
  v[k]=M[A[p[n+k]][N[w[n+k]]]][I[2]]
 return v if pmul(v,v)==p else None
P=[[1]*6 for _ in range(Q)]
for x in range(Q):
 for j in range(1,6): P[x][j]=M[P[x][j-1]][x]
def direct(anti,d,b,f):
 for x in range(Q+1):
  for y in range(Q+1):
   if x==Q or y==Q:
    if x==y: z=d
    elif x==Q: z=A[f[5] if anti else b][M[d][P[y][5]]]
    else: z=A[f[0] if anti else C[b]][M[d][P[x][5]]]
   elif anti:
    z=A[1][M[d][M[P[x][5]][P[y][5]]]]
    for i,c in enumerate(f): z=A[z][M[c][M[P[x][i]][P[y][5-i]]]]
   else:
    z=A[A[1][M[b][P[x][5]]]][M[C[b]][P[y][5]]]
    for i in range(1,6): z=A[z][M[f[i]][M[P[x][i]][P[y][i]]]]
   assert z != 0,(anti,d,b,f,x,y)
stats=collections.Counter(); examples={}; smooth=[]; nonsquare=[]; seen=set()
for line in open(sys.argv[1]):
 v=list(map(int,re.findall(r'\d+',line)))
 assert line.strip() not in seen; seen.add(line.strip())
 if line.startswith('ANTI'):
  d,*f=v; k=d; b=0
  assert all(f[i]==C[f[5-i]] for i in range(6))
 else:
  assert line.startswith('DIAG')
  d,b,*cs=v; f=[1]+cs+[d]; k=M[b][C[b]]
 direct(line.startswith('ANTI'),d,b,f)
 D=sub(pmul(f,f),[0]*5+[M[4][k]])
 assert len(D)==11 and D[0]
 g=gcd(D,der(D))
 sr=square_root_over_closure(D)
 typ=line.split()[0]; status=(typ,len(g)-1,sr is not None)
 stats[status]+=1;examples.setdefault(status,line.strip())
 if len(g)==1:smooth.append(line.strip())
 if sr is None:nonsquare.append((line.strip(),D,g))
print(stats)
assert sum(stats.values())==1056 and len(smooth)==0 and len(nonsquare)==864
assert sum(v for (typ,_,sq),v in stats.items() if typ=='ANTI' and sq)==96
assert sum(v for (typ,_,sq),v in stats.items() if typ=='DIAG' and sq)==96
def div(p,s):
 p=trim(p); o=[0]*(len(p)-len(s)+1)
 while len(p)>=len(s) and p:
  a=M[p[-1]][I[s[-1]]]; k=len(p)-len(s); o[k]=a
  for i,y in enumerate(s):p[k+i]=A[p[k+i]][N[M[a][y]]]
  p=trim(p)
 assert not p
 return trim(o)
def squarefree_parts(p):
 c=gcd(p,der(p));w=div(p,c); out=[]; i=1
 while len(w)>1:
  y=gcd(w,c);z=div(w,y);out.append((i,len(z)-1));w=y;c=div(c,y);i+=1
 return out
ss=collections.Counter()
for line,D,g in nonsquare: ss[tuple(squarefree_parts(D))]+=1
print('multiplicity patterns',ss)
assert ss=={((1,2),(2,4)):672,((1,2),(2,2),(3,0),(4,1)):192}
print("PASS: direct projective-grid checks and discriminant multiplicities")
