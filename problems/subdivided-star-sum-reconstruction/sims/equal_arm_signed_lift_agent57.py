import sys,itertools,collections,time

def subsums(vals):
 s=[0]
 for v in vals:s += [x+v for x in s]
 return s

def solve(m,ps,qs,W,K):
 p=[i for i in range(m) if ps>>i&1];q=[i for i in range(m) if qs>>i&1]
 if len(p)>len(q):p,q=q,p
 if not p or not q:raise ValueError
 # overall signs of p,q do not matter; fix first p and q positive
 vl=[sum(W[i][j] for i in p) for j in q];kl=[sum(K[i][j] for i in p) for j in q]
 n=len(q)-1;d=n//2
 cnt=unsep=0;ex=None
 for t in range(1<<(len(p)-1)):
  if t:
   k=(t&-t).bit_length();i=p[k];gray=t^(t>>1);sg=-1 if (gray>>(k-1))&1 else 1
   vl=[v+2*sg*W[i][j] for v,j in zip(vl,q)];kl=[v+2*sg*K[i][j] for v,j in zip(kl,q)]
  target=sum(vl)
  if target%2:continue
  target//=2
  s1=subsums(vl[1:1+d]);s2=subsums(vl[1+d:])
  # use exact dict of all matching subsets (normally singleton)
  dct={}
  for i,s in enumerate(s1):dct.setdefault(s,[]).append(i)
  for j,s in enumerate(s2):
   for i in dct.get(target-s,()):
    cnt+=1;qi=i|(j<<d)
    rt=sum(kl)-2*sum(v for k,v in enumerate(kl[1:]) if qi>>k&1)
    if rt:
     unsep+=1
     if ex is None:ex=(p,q,t^(t>>1),qi,rt)
 return cnt,unsep,ex

cases=collections.defaultdict(list)
for line in open('/tmp/mod2supports.txt'):
 if line.startswith('C '):
  _,m,p,q=line.split();cases[int(m)].append((int(p),int(q)))
B=1<<20
for m,ss in sorted(cases.items()):
 if len(sys.argv)>1 and m<int(sys.argv[1]):continue
 S=[sum(B**i for i in range(k)) for k in range(m+2)]
 W=[[0]*m for _ in range(m)];K=[[0]*m for _ in range(m)]
 for i in range(1,m+1):
  for j in range(i+1,m+1):
   K[i-1][j-1]=K[j-1][i-1]=B**j*S[i]*S[m+1-j]
   W[i-1][j-1]=W[j-1][i-1]=B**(j-i+1)*S[i]*S[m+1-j]+B*(1+B)*K[i-1][j-1]
 c=u=0;ex=None
 for p,q in ss:
  a,b,e=solve(m,p,q,W,K);c+=a;u+=b
  if e and ex is None:ex=e
 print(m,len(ss),c,u,ex,flush=True)
