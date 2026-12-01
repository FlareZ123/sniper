from collections import defaultdict,deque
D=('0120212012102120210','1201020120210201021','2012101201021012102')
C=('01123024','02214213','30412443')
def factors(L):
 words=D
 while len(words[0])<L:words=tuple(''.join(D[int(c)] for c in w) for w in words)
 return sorted({(a+b)[i:i+L] for a in words for b in words if a!=b for i in range(len(a+b)-L+1)})
F=factors(7); V=[(w,p) for w in F for p in range(8)]; ix={v:i for i,v in enumerate(V)}
col=[C[int(w[3])][p] for w,p in V]
A=[]
for w,p in V:
 nbr=[(ix[w,p^1],0)]
 for dp in (-2,2):
  q=p+dp
  if 0<=q<8:nbr.append((ix[w,q],0))
  elif q<0:nbr += [(ix[v,q+8],-1) for v in F if v[1:]==w[:-1]]
  else:nbr += [(ix[v,q-8],1) for v in F if w[1:]==v[:-1]]
 A.append(nbr)
G={(u,v):[((x,y),a,b) for x,a in A[u] for y,b in A[v] if col[x]==col[y]] for u in range(len(V)) for v in range(len(V)) if col[u]==col[v]}
P={};S={};exception=[]; comps=0
for root in G:
 if root in P:continue
 comps+=1;P[root]=S[root]=0;todo=[root];bad=False
 for z in todo:
  for w,a,b in G[z]:
   p=P[z]+b-a;s=S[z]+a+b
   if w not in P:P[w]=p;S[w]=s;todo.append(w)
   else:
    assert P[w]==p
    bad |= S[w]!=s
 if bad:exception.append(todo)
 else:
  for sign in (-1,1):
   t=[S[z]+sign*P[z] for z in todo];assert max(t)-min(t)<=8
print('contexts, pair states, components, exceptional sizes:',len(F),len(G),comps,list(map(len,exception)))
assert len(exception)==1
E=set(exception[0]); diag={P[z] for z in E if z[0]==z[1]};assert len(diag)==1
p0=diag.pop();P={z:P[z]-p0 for z in E};assert min(P.values())==-3 and max(P.values())==3
for x in '012':
 for y in '012':
  if x==y:continue
  def ok(h,z):
   k=h+P[z];u,v=z
   return -2<=h<=2 and V[u][0][3-h]==x and (abs(k)>3 or V[v][0][3-k]==y)
  seen={(-2,z) for z in E if ok(-2,z)};todo=list(seen)
  for h,z in todo:
   assert h!=2
   for w,a,b in G[z]:
    if (h+a,w) not in seen and ok(h+a,w):seen.add((h+a,w));todo.append((h+a,w))
  print('barrier',x,y,len(seen))
def compat(z):
 u,v=z;A,p=V[u];B,q=V[v];d=P[z]
 return not(d==0 and p==q) and all(A[i]==B[i-d] for i in range(7) if 0<=i-d<7)
Z={z for z in E if compat(z)};T={};nc=0
for z in Z:
 if z in T:continue
 nc+=1;T[z]=0;todo=[z]
 for w in todo:
  for v,a,b in G[w]:
   if v not in Z:continue
   if v not in T:T[v]=T[w]+a;todo.append(v)
   else:assert T[v]==T[w]+a
 assert max(T[w] for w in todo)-min(T[w] for w in todo)<=2
print('zero compatible',len(Z),nc)
F56=factors(56); B=0
for d in range(1,29):
 rmax=0
 for w in F56:
  r=0
  for a,b in zip(w,w[d:]):
   r=r+1 if a==b else 0;rmax=max(rmax,r)
 if d<=7+rmax:
  span=3+rmax;width=span+max(6,d+3)+1;B=max(B,width)
  print('possible absolute displacement, match run, width',d,rmax,width)
print('sharpened width',B, 'factors',len(factors(B)))
assert B==26
for L in (26,9):
 with open(f'factors{L}.txt','w') as f:f.write('\n'.join(factors(L))+'\n')
