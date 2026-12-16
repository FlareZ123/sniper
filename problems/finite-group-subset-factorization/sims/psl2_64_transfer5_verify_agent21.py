"""Compact exact factorization of PSL2(64), sizes 1260 and 208."""
q=64;p=67;g=2

def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=p
 return c
M=[[mul(a,b) for b in range(q)] for a in range(q)];assert all(1 in M[a] for a in range(1,q))
inv=[0]+[M[a].index(1) for a in range(1,q)];P=[1]
for _ in range(q-2):P.append(M[P[-1]][g])
assert len(set(P))==q-1 and M[P[-1]][g]==1
sqroot=[0]*q
for a in range(q):sqroot[M[a][a]]=a

def prod(A,B):
 a,b,c,d=A;e,f,h,k=B
 return M[a][e]^M[b][h],M[a][f]^M[b][k],M[c][e]^M[d][h],M[c][f]^M[d][k]
def det(A):a,b,c,d=A;return M[a][d]^M[b][c]
def bit(mask,x):return (mask&x).bit_count()%2
def span(S):
 V={0}
 for x in S:V|={v^x for v in V}
 return V
V=span([4]);t=[1,2,4,8,16];z=[22,20,0,2,0];normal=1;exception=49
assert all(not bit(normal,v) for v in V) and all(bit(normal,inv[a]) for a in t)
W={0}
for a in range(q):
 if bit(normal,a) or a in {v^w for v in V for w in W}:continue
 W|={w^a for w in W}
assert len(W)==16 and len({w^v for w in W for v in V})==32
X=[];E=[];axes=[]
for i in range(5):
 Z={z[i]^M[t[i]][v]^e for v in V for e in [0,1]};assert len(Z)==4
 X.extend((1,M[a^1][inv[t[i]]],t[i],a) for a in Z)
 U={M[M[a][a^1]][inv[t[i]]] for a in Z};assert len(U)==2
 E.extend(x for x in U if x);axes.extend([t[i]] if 0 in U else [])
assert len(E)==len(set(E))==8 and len(axes)==2
assert all(bit(exception,inv[x]) for x in E) and bit(exception,axes[0]^axes[1])
positions=sorted(P.index(x) for x in E)
starts=[]
for i,a in enumerate(positions):
 b=positions[(i+1)%len(positions)];gap=(b-a)%(q-1)-1;assert gap%5==0
 starts.extend((a+1+k)%(q-1) for k in range(0,gap,5))
assert len(starts)==11
Y=[]
for j in starts:
 r=sqroot[P[j]];Y.extend(prod((r,0,0,inv[r]),(1,M[w][inv[P[j]]],0,1)) for w in W)
Y.extend(prod((0,1,1,0),(1,w,0,1)) for w in range(q) if not bit(exception,w))
assert len(X)==20==len(set(X)) and len(Y)==208==len(set(Y))
A={prod((u,0,0,inv[u]),x) for u in range(1,q) for x in X};B=set(Y)
assert len(A)==1260 and len(B)==208 and all(det(x)==1 for x in A|B)
n=q*(q*q-1);seen=bytearray(n);count=0
for x in A:
 for y in B:
  a,b,c,d=prod(x,y);assert M[a][d]^M[b][c]==1
  j=(a*q+c-1)*q+(M[b][inv[a]] if a else M[d][inv[c]])
  assert not seen[j];seen[j]=1;count+=1
assert count==n and all(seen)
print('PSL2(64) exact',len(A),len(B),count,'E',sorted(E),'gap starts',starts,'W',sorted(W))
