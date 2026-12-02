#!/usr/bin/env python3
"""Two virtual cycle gadgets, two active pairs, arbitrarily many inactive pairs."""
def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b

def close(a,x,inert=0):
 while True:
  old=x
  for v in bits(x&~inert):
   w=a[v]&~x
   if w and not w&(w-1):x|=w
  if x==old:return x

def mask(xs):return sum(1<<v for v in set(xs))
def dom(a,s):
 x=mask(s)
 for v in s:x|=a[v]
 return close(a,x)

def build(n):
 assert n>=6
 a=[0]*(6*n+4)
 def v(b,t,j):return 3*n*b+n*t+j
 def edge(u,w):
  assert not(a[u]>>w&1);a[u]|=1<<w;a[w]|=1<<u
 def new():a.append(0);return len(a)-1
 h=n//2;B=(h-1,h);G=(0,n-1);R=[j for j in range(n)if j not in B+G]
 S=[];P=[];Q=[];groups=[];active=[];inactive=[]
 for b in range(2):
  for j in range(n):
   edge(v(b,0,j),v(b,0,(j+1)%n));edge(v(b,0,j),v(b,1,j));edge(v(b,1,j),v(b,2,j))
  S.extend([v(b,0,j)for j in G]+[v(b,1,j)for j in range(n)if j not in B])
  P.extend(v(b,2,j)for j in range(n)if j not in G)
  for t,j in enumerate(G):
   q=6*n+2*b+t;Q.append(q);edge(v(b,2,j),q);edge(v(b,2,j),v(1-b,1,B[t]))
 P+=Q;D=[]
 for p in P:
  d,l,r=new(),new(),new();D.append(d);edge(d,p);edge(d,l);edge(d,r)
 def group(p,q,act):
  x=new();edge(x,p);edge(x,q);groups.append((x,p,q));(active if act else inactive).append(x)
 for b in range(2):group(v(b,2,B[0]),v(b,2,B[1]),False)
 for j in R:group(v(0,2,j),v(1,2,j),False)
 for t in range(2):group(6*n+t,6*n+2+t,True)
 return a,S,P,D,active,inactive,groups

def run(n):
 a,S,P,D,A,I,groups=build(n);N=len(a);k=len(S);full=(1<<N)-1;sm=mask(S);C=(1<<(6*n+4))-1;pm=mask(P);core=[x&C for x in a[:6*n+4]]
 assert N==13*n+4 and k==2*n and len(A)==2 and len(I)==n-2
 assert max(v.bit_count()for v in a)==3
 reached=1
 while True:
  old=reached
  for v in bits(old):reached|=a[v]
  if old==reached:break
 assert reached==full
 assert close(a,sm)==C
 dels={s:close(core,sm^(1<<s),pm)for s in S}
 W={p:[s for s,x in dels.items()if not(x>>p&1)and close(core,x|1<<p,pm)==C]for p in P}
 for _,p,q in groups:
  for u,w in [(p,q),(q,p)]:assert any(dels[s]>>u&1 and core[u]&~dels[s]==0 for s in W[w]),(n,u,w,W[w])
 assert all(not(close(a,sm^(1<<s))>>s&1)for s in S)
 for z in range(N):
  if sm>>z&1 or C>>z&1:continue
  assert any(close(a,sm^(1<<s)|1<<z)>>s&1 for s in S)
 base=dom(a,D+A);assert not(base&mask(I))
 for z in range(N):
  g=close(a,base|1<<z|a[z])&mask(I)
  assert g.bit_count()<=1,(n,z,g)
 # Select cycle dominating set in first gadget only; all ordinary groups
 # pair equal positions, linked groups each have two positions per gadget.
 # Thus one fully observed gadget is sufficient, plus maybe active groups.
 # Seed cycle x at positions 0,3,6,... and one extra if needed.
 extras=list(range(0,n,3));X=dom(a,D+extras)
 assert X==full
 # Disjoint forts on regular triple intervals, mirrored in both gadgets.
 h=n//2;rr=[list(range(1,h-1)),list(range(h+1,n-1))];F=[]
 group_of={p:r for r,p,q in groups}|{q:r for r,p,q in groups}
 for run in rr:
  for t in range(0,len(run)-2,3):
   j0,j1,j2=run[t:t+3];fs=[]
   for b in range(2):
    fs+=[3*n*b+j1]+[3*n*b+n+j for j in (j0,j1,j2)]
   fs += [group_of[2*n+j] for j in (j0,j1,j2)]
   f=mask(fs);assert not(f&base)
   assert all((a[v]&f).bit_count()!=1 for v in range(N)if not(f>>v&1))
   nf=f
   for v in bits(f):nf|=a[v]
   assert not any(nf&old for old in F);F.append(nf)
 print('PASS',n,'N',N,'k',k,'active',len(A),'inactive',len(I),'forts',len(F),'upper extra',len(extras),flush=True)

if __name__=='__main__':
 for n in (6,7,8,9,10,12,16,20,30,40):run(n)
