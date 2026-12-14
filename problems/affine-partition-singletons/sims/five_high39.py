
"""Exact F17 five-high-plane obstruction. Pure integer arithmetic."""
import itertools as it,json,time,collections,hashlib
P=17;started=time.monotonic()
triples=[tuple(a) for a in it.combinations(range(P),3) if sum(a)%P==0]
hist=collections.Counter();exceptional=[];tested=0
def convolution(v,A):return [sum(v[(j-a)%P] for a in A) for j in range(P)]
def visit(start,chosen,v):
 global tested
 if len(chosen)==5:
  tested+=1;m=max(v);hist[m]+=1
  if m>45:
   assert len(set(chosen))==1 and 0 in triples[chosen[0]]
   assert m==51 and [i for i,n in enumerate(v) if n>45]==[0]
   exceptional.append((chosen[0],m))
  return
 for i in range(start,len(triples)):visit(i,chosen+(i,),convolution(v,triples[i]))
visit(0,(),[1]+[0]*16)
assert len(triples)==40 and tested==1086008 and len(exceptional)==8
print(json.dumps({'stage':'convolution','triples':len(triples),'cases':tested,'histogram':dict(sorted(hist.items())),'exceptional':len(exceptional),'seconds':time.monotonic()-started}),flush=True)
points=[tuple(x%P for x in a) for a in it.product((-1,0,1),repeat=4) if abs(sum(a))<=1]
groups={}
for i,x in enumerate(points):
 for j in range(i):
  w=tuple((a-b)%P for a,b in zip(x,points[j]));scale=pow(next(a for a in w if a),-1,P);w=tuple(a*scale%P for a in w)
  groups.setdefault(w,[]).append((j,i))
def matching(edges):
 used=set();out=[]
 for a,b in edges:
  if a not in used and b not in used:out.append((a,b));used.add(a);used.add(b)
 assert len(used)==2*len(out)
 return out
directions=list(groups);matchings={w:matching(groups[w]) for w in directions}
assert len(points)==51 and len(directions)==165
assert min(len(M) for M in matchings.values() if len(M)>=5)==6
def det3(A):
 return (A[0][0]*(A[1][1]*A[2][2]-A[1][2]*A[2][1])-A[0][1]*(A[1][0]*A[2][2]-A[1][2]*A[2][0])+A[0][2]*(A[1][0]*A[2][1]-A[1][1]*A[2][0]))
def adjugate(A):
 return [[((-1)**(i+j)*det3([[A[r][c] for c in range(4) if c!=i] for r in range(4) if r!=j]))%P for j in range(4)] for i in range(4)]
def bilinear(v,w,K):return sum(v[i]*K[i][j]*w[j] for i in range(4) for j in range(4))%P
squares={x*x%P for x in range(1,P)};nonsingular=split=easy=0;hard=[]
for b,c,d,e in it.product(range(1,P),repeat=4):
 f=(-1-b-c-d-e)%P
 if f==0:continue
 S=[[0,1,b,c],[1,0,d,e],[b,d,0,f],[c,e,f,0]]
 if any(sum(row)%P==0 for row in S):continue
 K=adjugate(S);determinant=sum(S[0][j]*K[j][0] for j in range(4))%P
 if determinant==0:continue
 nonsingular+=1
 if determinant not in squares:continue
 split+=1
 assert all(sum(S[i][k]*K[k][j] for k in range(4))%P==(determinant if i==j else 0) for i in range(4) for j in range(4))
 zero=[w for w in directions if bilinear(w,w,K)==0]
 large=[w for w in zero if len(matchings[w])>=5]
 assert large
 if any(bilinear(v,w,K) for v,w in it.combinations(large,2)):easy+=1
 else:
  assert len(large)==1
  hard.append(((1,b,c,d,e,f),K,zero,large[0]))
assert (nonsingular,split,easy,len(hard))==(45856,15120,15030,90)
print(json.dumps({'stage':'quadrics','nonsingular':nonsingular,'split':split,'nonorthogonal_pair':easy,'exceptional':len(hard),'seconds':time.monotonic()-started}),flush=True)
def row_basis(v,w):
 A=[list(v),list(w)];r=0
 for c in range(4):
  k=next((k for k in range(r,2) if A[k][c]),None)
  if k is None:continue
  A[k],A[r]=A[r],A[k];factor=pow(A[r][c],-1,P);A[r]=[a*factor%P for a in A[r]]
  for k in range(2):
   if k!=r:
    factor=A[k][c];A[k]=[(a-factor*b)%P for a,b in zip(A[k],A[r])]
  r+=1
  if r==2:return tuple(map(tuple,A))
 return None
def in_span(w,U):
 v=list(w)
 for row in U:
  c=next(i for i,a in enumerate(row) if a);factor=v[c];v=[(a-factor*b)%P for a,b in zip(v,row)]
 return not any(v)
projective=[]
for first in range(4):
 for tail in it.product(range(P),repeat=3-first):projective.append((0,)*first+(1,)+tail)
assert len(projective)==5220
plane_count=0;least=51;certificate=[]
for coeff,K,zero,v in hard:
 planes={row_basis(v,w) for w in projective if bilinear(w,w,K)==0 and bilinear(v,w,K)==0};planes.discard(None)
 assert len(planes)==2
 for U in sorted(planes):
  edges=[edge for w in zero if not in_span(w,U) for edge in groups[w]];M=matching(edges)
  assert len(M)>=6
  least=min(least,len(M));plane_count+=1
  certificate.append({'coeff':coeff,'U':U,'matching':M})
assert plane_count==180
print(json.dumps({'stage':'exceptional_planes','planes':plane_count,'minimum_greedy_matching':least,'certificate_sha256':hashlib.sha256(json.dumps(certificate,sort_keys=True,separators=(',',':')).encode()).hexdigest(),'seconds':time.monotonic()-started}),flush=True)
print('PASS: every admissible five-form system has at most 45 disjoint trajectories.',flush=True)

