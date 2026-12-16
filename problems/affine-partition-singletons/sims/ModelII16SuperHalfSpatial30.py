"""GF16 model-II k12: exact direction profile and all natural GF4 shear lifts.
Python 3 standard library only. Run with C++ checker path as first argument.
The generated matrices use 0-based columns and rows.
"""
from collections import Counter
import os,subprocess,sys,tempfile
q=16
def mul(a,b):
 r=0
 while b:
  if b&1:r^=a
  b>>=1;a<<=1
  if a&q:a^=19
 return r
M=[[mul(a,b) for b in range(q)]for a in range(q)]
sq=[M[x][x]for x in range(q)]
inv=[0]+[next(y for y in range(1,q)if M[x][y]==1)for x in range(1,q)]
T=[x^sq[x]^sq[sq[x]]^sq[sq[sq[x]]]for x in range(q)]
K={x for x in range(q)if sq[sq[x]]==x};assert K=={0,1,6,7}
B={(x^t,sq[x^t^u])for u,x in [(1,0),(6,8),(7,10)]for t in K};assert len(B)==12
H={(x,sq[x],z)for x in range(q)for z in range(q)if not T[z]}
vertical={(x,y,z)for x,y in B for z in range(q)}
P={(x,y,z)for x in range(q)for y in range(q)for z in range(q)if (x,y,z)not in H|vertical}

def odd(a,c):
 if a in (0,q):return c in K
 roots=[A for A in range(q)if c==A^M[a][sq[A]]];assert len(roots)in (0,2)
 same=bool(roots)and(roots[0]in K)==(roots[1]in K)
 return same^(a in K)
base={(A,D):int(A in K)+int(D in K)+sum((3 if a in K else 1)*odd(a,A^M[D][a])for a in range(1,q))for A in range(q)for D in range(q)}
assert all(b%2==0 for b in base.values())
ell={(A,D):((8*int(D==sq[A])-b)//2)%8 for (A,D),b in base.items()};assert sum(ell.values())==864
mass={p:base[p]+2*ell[p]for p in base}
assert all(t in (0,16)if D!=sq[A]else t==8 for (A,D),t in mass.items())
even={(a,c):(sum(ell[c^M[D][a],D]for D in range(q))-54+(2 if a in K else 4))//q for a in range(1,q)for c in range(q)}
assert all(sum(ell[c^M[D][a],D]for D in range(q))==q*v+54-(2 if a in K else 4) and v in (0,1) and not(v and odd(a,c))for (a,c),v in even.items())
W={}
for a in range(q+1):
 cnt=Counter(x if a==q else y^M[a][x]for x,y in B)
 for b in range(q):
  w=(2 if a in K and a!=0 else 1)+(0 if a in(0,q)else T[M[b][sq[inv[a]]]])
  if cnt[b]:assert cnt[b]==w;continue
  W[a,b]=w
DIR={(a,c):(3 if a in K and a!=0 else 1) if odd(a,c)else 2*even.get((a,c),0)for a in range(q+1)for c in range(q)}
DIR={p:w for p,w in DIR.items()if w}
assert Counter((a,w)for (a,c),w in DIR.items())==Counter((a,w)for (a,b),w in W.items())
planes={(A,D,C)for (A,D),v in mass.items()if v for C in range(q)if D!=sq[A]or T[C]}
assert len(DIR)==len(W)==134 and len(P)==len(planes)==3776
def pts(l):
 a,b,c,e=l
 return {(b,t,M[c][t]^e)if a==q else(t,M[a][t]^b,M[c][t]^e)for t in range(q)}
def plns(l):
 a,b,c,e=l
 return {(A,D,e^M[A if a==q else D][b])for A in range(q)for D in range(q)if c==(D if a==q else A^M[D][a])}
def Cpair(pair):
 c,d=pair;return {0:0,1:c,6:d,7:c^d^1}
def shear(pair,A):
 return tuple(Cpair(pair)[t]^M[A][t]^M[sq[A]][sq[t]]for t in (1,6))
def scale(pair,b):
 C=Cpair(pair);tb=M[2][1^b];CC={}
 for t in K:
  r=M[b][t];CC[r]=C[t]^M[sq[r]][tb]^M[r][sq[tb]]
 assert {(M[b][x]^tb,M[sq[b]][y]^sq[tb])for x,y in B}==B
 return CC[1],CC[6]
def frob(pair):
 C={sq[t]:sq[c]for t,c in Cpair(pair).items()}
 assert {(sq[x],sq[y])for x,y in B}==B
 return C[1],C[6]
def classes():
 Z=[x for x in range(q)if not T[x]]
 left={(c,d)for c in Z for d in Z};reps=[]
 while left:
  first=min(left);seen={first};front=[first]
  while front:
   p=front.pop()
   new={shear(p,A)for A in K}|{scale(p,b)for b in K if b}|{frob(p)}
   for v in new-seen:seen.add(v);front.append(v)
  assert seen<=left;left-=seen;reps.append(first);print('group',first,'orbit',len(seen),flush=True)
 assert reps==[(0,0),(0,2),(0,6),(2,0),(6,4)]
 return reps
def make(filename,c1,c6):
 C=Cpair((c1,c6));assert not any(T[c]for c in C.values())
 def gpoint(p,t):
  x,y,z=p;return (x^t,y^sq[t],z^M[sq[t]][x]^M[t][y]^C[t])
 def gline(l,t):
  a,b,c,e=l
  if a==q:
   bb=b^t;cc=c^t;ee=e^M[sq[t]][b]^C[t]^M[cc][sq[t]]
  else:
   bb=b^sq[t]^M[a][t];cc=c^sq[t]^M[t][a];ee=e^M[t][b]^C[t]^M[cc][t]
  return (a,bb,cc,ee)
 def gplane(p,t):
  A,D,Z=p;AA=A^sq[t];DD=D^t;ZZ=Z^C[t]^M[AA][t]^M[DD][sq[t]]
  return AA,DD,ZZ
 rp={p:min(gpoint(p,t)for t in K)for p in P}
 rq={p:min(gplane(p,t)for t in K)for p in planes}
 assert set(rp.values())<=P and set(rq.values())<=planes
 pp={p:i for i,p in enumerate(sorted(set(rp.values())))}
 qq={p:i+len(pp)for i,p in enumerate(sorted(set(rq.values())))}
 def b_represent(a,b):return min(gline((a,b,0,0),t)[:2]for t in K)
 def d_represent(a,c):return min((a,gline((a,0,c,0),t)[2])for t in K)
 BD=sorted({b_represent(a,b)for a,b in W});DD=sorted({d_represent(a,c)for a,c in DIR})
 bc={p:i+len(pp)+len(qq)for i,p in enumerate(BD)}
 dc={p:i+len(pp)+len(qq)+len(BD)for i,p in enumerate(DD)}
 rows=[]
 for (a,b) in BD:
  w=W[a,b];BO={gline((a,b,0,0),t)[:2]for t in K};assert all(W[B0]==w for B0 in BO)
  found={}
  for c in range(q):
   if DIR.get((a,c),0)!=w:continue
   E=list(range(q))
   # Global trace-zero z translation normalizes one horizontal tangent.
   if a==0 and b==min(x for aa,x in W if aa==0):E=[min(e for e in E if pts((a,b,c,e))<=P)]
   cand=[];seen=set()
   for e in E:
    O=tuple(sorted({gline((a,b,c,e),t)for t in K}))
    if O in seen:continue
    seen.add(O)
    if any(len({l[2]for l in O if l[:2]==B0})!=1 for B0 in BO):continue
    if any(W.get(l[:2],0)!=w or DIR.get((l[0],l[2]),0)!=w for l in O):continue
    nr=len(O)//len(BO)
    if nr>w:continue
    points=[p for l in O for p in pts(l)];Q=[p for l in O for p in plns(l)]
    if len(set(points))!=len(points)or not all(p in P for p in points) or len(set(Q))!=len(Q)or not all(p in planes for p in Q):continue
    P0={pp[rp[p]]for p in points};Q0={qq[rq[p]]for p in Q}
    assert len(P0)*4==len(points) and len(Q0)*4==len(Q)
    cand.append((nr,sum(1<<p for p in P0|Q0),O))
   def rec(i,left,mask,lines):
    if not left:
     cols=[]
     while mask:
      z=mask&-mask;mask^=z;cols.append(z.bit_length()-1)
     found[tuple(sorted(lines))]=cols+[bc[a,b],dc[d_represent(a,c)]];return
    for j in range(i,len(cand)):
     nr,bits,O=cand[j]
     if nr<=left and not(bits&mask):rec(j+1,left-nr,mask|bits,lines+O)
   rec(0,w,0,())
  for lines,row in sorted(found.items()):rows.append(row)
 ncol=len(pp)+len(qq)+len(BD)+len(DD)
 assert (len(pp),len(qq),len(BD),len(DD))==(944,944,41,41)
 print('C',C,'columns',ncol,'rows',len(rows),'nnz',sum(map(len,rows)),flush=True)
 with open(filename,'w')as f0:
  print(ncol,len(rows),file=f0)
  for row in rows:print(len(row),*row,file=f0)
 return len(rows)
if __name__=='__main__':
 print('normal table',Counter((A in K or D in K,D==sq[A],b,ell[A,D])for (A,D),b in base.items()),flush=True)
 for a in range(1,q):print('even',a,[c for c in range(q)if even[a,c]],flush=True)
 reps=classes()
 if len(sys.argv)>1:
  expected=[(12924,105),(12948,2085),(12924,99),(12948,1241),(12996,61417)]
  with tempfile.TemporaryDirectory()as d:
   for (c1,c6),(nr,nodes)in zip(reps,expected):
    fn=os.path.join(d,'matrix.txt');assert make(fn,c1,c6)==nr
    res=subprocess.run([sys.argv[1],fn],capture_output=True,text=True)
    print(res.stdout.strip(),flush=True)
    assert res.returncode==20 and res.stdout.split()[:3]==['UNSAT','nodes',str(nodes)]
