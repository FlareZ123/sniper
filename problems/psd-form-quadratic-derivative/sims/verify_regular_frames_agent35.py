"""Finite signed-orbit tight-frame search over all length-eight separating codes."""
from itertools import product,combinations
from collections import Counter
from verify_pair_v4_agent35 import group,word,REPS,mul,inv,act

def basis(xs):
 B={}
 for x in xs:
  while x:
   i=x.bit_length()-1
   if i in B:x^=B[i]
   else:B[i]=x;break
 return list(B.values())

def span(B):
 A=[0]
 for x in B:A += [x^y for y in A]
 return A

def rref(rows,n):
 # rows use n coefficient bits plus RHS at bit n
 A={}
 for x in rows:
  for i,r in sorted(A.items()):
   if x>>i&1:x^=r
  y=x&((1<<n)-1)
  if not y:
   if x>>n&1:return None
   continue
  i=(y&-y).bit_length()-1
  for j,r in list(A.items()):
   if r>>i&1:A[j]=r^x
  A[i]=x
 return A

def nullbasis(rows,n):
 A=rref(rows,n);assert A is not None
 return [1<<j|sum(1<<i for i,r in A.items() if r>>j&1) for j in range(n) if j not in A]

W={w for w in range(256) if w.bit_count() in (0,4,8)}
Cs={frozenset([0])};todo=list(Cs)
for C in todo:
 for w in W-C:
  D=C|frozenset(x^w for x in C)
  if D<=W and D not in Cs: Cs.add(D);todo.append(D)

def init(k):
 G=sorted(group([word(w) for w in REPS[k].split()])); D={g:i for i,g in enumerate(G)};assert len(G)==8
 codes=[C for C in Cs if all(act(g,w) in C for g in G for w in C)]
 pairs=[]
 for i,j in combinations(range(8),2):
  L={}
  for g,p in enumerate(G):
   z=tuple(sorted((p.index(i),p.index(j))));L.setdefault(z,[]).append(g)
  assert all(len(v) in (1,2) for v in L.values());pairs.append((i,j,list(L.values())))
 return G,D,codes,pairs

def cocycle(G,D,C):
 cb=basis(sorted(C));r=len(cb);mp={w:i for i,w in enumerate(span(cb))};assert set(mp)==set(C)
 eq=[]
 for i,g in enumerate(G):
  for j,h in enumerate(G):
   k=D[mul(g,h)]
   for b,w in enumerate(cb):
    z=mp[act(inv(g),w)];row=(1<<(k*r+b))^(1<<(i*r+b))^(z<<(j*r));eq.append(row)
 Z=nullbasis(eq,8*r)
 return cb,Z

def frame_conditions(cb,Z,pairs,d):
 # eliminate sign variables in a system with parameters in cocycle basis
 # sign variables indices g*8+i; then len(Z) parameter bits; RHS last
 r=len(cb);n=64+len(Z);rows=[]
 for g in range(8):
  for b,w in enumerate(cb):
   row=w<<(8*g);t=g*r+b
   row|=sum(1<<(64+j) for j,z in enumerate(Z) if z>>t&1);rows.append(row)
 for i,j,L in pairs:
  if ((d>>i)^(d>>j))&1:continue
  for gs in L:
   if len(gs)!=2:return None
   g,h=gs;rows.append((1<<(8*g+i))^(1<<(8*g+j))^(1<<(8*h+i))^(1<<(8*h+j))^(1<<n))
 A=rref(rows,n)
 if A is None:return None
 return tuple((v>>64) for i,v in sorted(A.items()) if i>=64)

def covers(v,conds,n):return all((v&(c&((1<<n)-1))).bit_count()%2==c>>n&1 for c in conds)


def mat_eval(cb,ep,g,w):
 c=span(cb).index(w);return ((ep>>(g*len(cb)))&c).bit_count()%2

def active(G,cb,ep):
 words=span(cb);A=[w for w in words if w.bit_count()==4 and all(act(g,w)!=w or mat_eval(cb,ep,i,w)==0 for i,g in enumerate(G))]
 return frozenset(span(basis(A)))

def covdict(k):
 G,D,codes,pairs=init(k);seen={}
 for C in sorted(codes,key=lambda C:(len(C),sorted(C))):
  cb,Z=cocycle(G,D,C);n=len(Z)
  H=[d for d in range(0,256,2) if all((d&w).bit_count()%2==0 for w in C)]
  conds={co for d in H if (co:=frame_conditions(cb,Z,pairs,d)) is not None}
  seen[C]=(cb,{ep:any(covers(j,co,n) for co in conds) for j,ep in enumerate(span(Z))})
 out=[];cnt=Counter()
 for C,(cb,vals) in seen.items():
  for ep,ok in vals.items():
   if ok:cnt['frame']+=1;continue
   A=active(G,cb,ep);ab,good=seen[A]
   red=sum(mat_eval(cb,ep,g,w)<<(g*len(ab)+i) for g in range(8) for i,w in enumerate(ab))
   if not any(w.bit_count()==4 for w in A):cnt['even']+=1
   elif good[red]:cnt['active-frame']+=1
   else:cnt['residual']+=1;out.append((A,red))
 # distinct residual after active reduction; then quotient by diagonal gauges and normalizers
 out=set(out);print('group',k,cnt,'distinct active residual',len(out),Counter(len(a) for a,b in out),flush=True)
 expected={0:(24,543,364,230,0,0),1:(12,61,20,18,50,50),2:(16,132,26,27,48,48),4:(8,0,0,13,52,46)}
 assert (len(codes),cnt['frame'],cnt['active-frame'],cnt['even'],cnt['residual'],len(out))==expected[k]
 # diagonal gauges
 def gauges(C,cb):
  return {sum(((t&(w^act(inv(g),w))).bit_count()%2)<<(j*len(cb)+i) for j,g in enumerate(G) for i,w in enumerate(cb)) for t in range(256)}
 from itertools import permutations
 normal=[]
 GG=set(G)
 for rest in permutations(range(1,8)):
  p=(0,*rest);ip=inv(p)
  if all(mul(mul(p,g),ip) in GG for g in G):normal.append(p)
 reps=[]
 while out:
  C,ep=min(out,key=lambda a:(len(a[0]),sorted(a[0]),a[1]));cb=seen[C][0];O=set()
  for p in normal:
   ip=inv(p);C2=frozenset(act(p,w) for w in C);ab=seen[C2][0]
   ee=sum(mat_eval(cb,ep,D[mul(mul(ip,g),p)],act(ip,w))<<(j*len(ab)+i) for j,g in enumerate(G) for i,w in enumerate(ab))
   for gg in gauges(C2,ab):O.add((C2,ee^gg))
  # active reduction property and frame coverage invariant; out may omit cases original reduced duplicates; okay
  assert (C,ep) in O;reps.append((C,ep,len(out&O)));out-=O
 print('reps',len(reps),Counter(len(C) for C,e,n in reps),flush=True)
 for C,ep,n in reps:print('rep',len(C),sorted(C),'eps',ep,'orbit',n,flush=True)
 assert len(reps)=={0:0,1:5,2:2,4:5}[k]
 return [(sorted(C),ep,n) for C,ep,n in reps]

if __name__=='__main__':
 assert len(Cs)==902
 for k in (0,1,2,4):covdict(k)
 print('PASS: all elementary abelian signed classes; 12 residual gauge types')
