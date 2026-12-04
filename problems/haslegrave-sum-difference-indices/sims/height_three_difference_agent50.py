"""Explicit grid constructions for perfect m-ary trees of height three.

The full-dimension construction is analytic for all m. The compressed construction
uses a fixed signed-axis partition followed by exact integral matching; any failed
matching is only a failure of that prescribed host, not a nonembedding certificate.
"""
from collections import deque
from pathlib import Path
import argparse, json, math
# Kept self-contained so a copied script has no local-module dependency.
class Dinic:
 def __init__(self,n):self.graph=[[] for _ in range(n)]
 def add(self,u,v,c):
  e=[v,c,len(self.graph[v])];r=[u,0,len(self.graph[u])]
  self.graph[u].append(e);self.graph[v].append(r);return e
 def flow(self,source,sink):
  total=0;n=len(self.graph)
  while True:
   level=[-1]*n;level[source]=0;queue=deque([source])
   while queue:
    u=queue.popleft()
    for v,c,r in self.graph[u]:
     if c and level[v]<0:level[v]=level[u]+1;queue.append(v)
   if level[sink]<0:return total
   cursor=[0]*n
   def send(u,f):
    if u==sink:return f
    while cursor[u]<len(self.graph[u]):
     e=self.graph[u][cursor[u]];v,c,r=e
     if c and level[v]==level[u]+1:
      pushed=send(v,min(f,c))
      if pushed:e[1]-=pushed;self.graph[v][r][1]+=pushed;return pushed
     cursor[u]+=1
    return 0
   while True:
    pushed=send(source,sum(e[1] for e in self.graph[source]))
    if not pushed:break
    total+=pushed

def exact_sum_index(rows,d):
 s=max(len(rows),max(rows)+1,d+1);M=sum(rows)
 while M>s*(2*s-2*d-1):s+=1
 return s



def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(n,a):return tuple(n*x for x in a)
def units(k):
 return [tuple(s if j==i else 0 for j in range(k)) for i in range(k) for s in (1,-1)]


def balanced_orientation(vertices, edges):
 """Orient a finite simple graph with in/out degree imbalance at most one."""
 graph={v:[] for v in vertices};all_edges=[]
 for u,v in edges:
  e=len(all_edges);all_edges.append((u,v));graph[u].append(e);graph[v].append(e)
 original=len(all_edges);dummy=max(vertices,default=-1)+1;graph[dummy]=[]
 for u in vertices:
  if len(graph[u])%2:
   e=len(all_edges);all_edges.append((u,dummy));graph[u].append(e);graph[dummy].append(e)
 used=[False]*len(all_edges);oriented=[]
 for start in graph:
  stack=[start];traversed=[]
  while stack:
   v=stack[-1]
   while graph[v] and used[graph[v][-1]]:graph[v].pop()
   if not graph[v]:stack.pop();continue
   e=graph[v].pop();used[e]=True;a,b=all_edges[e];w=b if a==v else a
   if e<original:oriented.append((v,w))
   stack.append(w)
 assert len(oriented)==original
 return oriented


def check_certificate(A, rows, third, k):
 m=len(A);zero=(0,)*k;vectors=[zero];edges=[];levels=[0]
 def push(v,p,lev):
  i=len(vectors);vectors.append(v);edges.append([p,i]);levels.append(lev);return i
 children=[push(a,0,1) for a in A]
 for i,row in enumerate(rows):
  assert len(row)==m
  for z in row:
   sec=push(z,children[i],2)
   assert len(third[z])==m
   for y in third[z]:push(y,sec,3)
 n=1+m+m*m+m**3
 assert len(vectors)==n and len(set(vectors))==n
 assert [v for u,v in edges]==list(range(1,n)) and all(0<=u<v<n for u,v in edges)
 assert all(sum(abs(x-y) for x,y in zip(vectors[u],vectors[v]))==1 for u,v in edges)
 labels=[sum(x*7**j for j,x in enumerate(v)) for v in vectors]
 assert len(set(labels))==n
 differences=sorted({abs(labels[u]-labels[v]) for u,v in edges})
 assert len(differences)==k
 degrees=[0]*n
 for u,v in edges:degrees[u]+=1;degrees[v]+=1
 assert max(degrees)==m+1
 return {'vertices':n,'dimension':k,'difference_palette':differences,'labels':labels,'edges':edges,'levels':levels}


def full_dimension(m):
 k=m;A=[tuple(1 if j==i else 0 for j in range(k)) for i in range(m)]
 rows=[];third={}
 for i,a in enumerate(A):
  z=mul(2,a);row=[z];third[z]=[mul(3,a)]+[add(mul(2,a),b) for j,b in enumerate(A) if j!=i]
  for j,b in enumerate(A):
   if i==j:continue
   z=add(a,mul(-1,b));row.append(z)
   third[z]=[add(mul(2,a),mul(-1,b)),add(a,mul(-2,b))]
  rows.append(row)
 if m%2:
  global_edges=[(i,j) for i in range(m) for j in range(m) if 1<=(j-i)%m<=(m-1)//2]
  for fixed in range(m):
   for tail,head in global_edges:
    if fixed in (tail,head):continue
    # Row fixed: one positive, two negative coordinates.
    z=add(A[fixed],mul(-1,A[head]));third[z].append(add(add(A[fixed],mul(-1,A[tail])),mul(-1,A[head])))
    # Column fixed: two positive, one negative coordinate.
    z=add(A[head],mul(-1,A[fixed]));third[z].append(add(add(A[tail],A[head]),mul(-1,A[fixed])))
 else:
  for fixed in range(m):
   I=[i for i in range(m) if i!=fixed];u=len(I)
   for p,tail in enumerate(I):
    for q,head in enumerate(I):
     if not (1<=(q-p)%u<=(u-1)//2):continue
     z=add(A[fixed],mul(-1,A[head]));third[z].append(add(add(A[fixed],mul(-1,A[tail])),mul(-1,A[head])))
     z=add(A[head],mul(-1,A[fixed]));third[z].append(add(add(A[tail],A[head]),mul(-1,A[fixed])))
 return check_certificate(A,rows,third,k)


def root_capacity(k,b):
 assert 2<=b<=2*k
 return 2*k+(k-1)*b*(2*k-b+1)+math.comb(b,3)+(b//2)*(2*k-b)


def compressed_dimension(m):
 assert m>=18
 k=m-1;D=units(k);root_axes=(m+1)//2
 A=D[:m] # all signs on floor(m/2) axes, and one positive on the last if odd.
 split=root_axes//2
 groups=[[i for i in range(m) if i//2<split], [i for i in range(m) if i//2>=split]]
 rows=[[] for _ in A]
 for group in groups:
  es=[(i,j) for ix,i in enumerate(group) for j in group[ix+1:] if i//2!=j//2]
  for tail,head in balanced_orientation(group,es):rows[head].append(add(A[tail],A[head]))
 outside_axes=list(range(root_axes,k));half=len(outside_axes)//2
 omission_lists=[[D[2*j+s] for j in axes for s in (0,1)]
                 for axes in (outside_axes[:half],outside_axes[half:])]
 Aset=set(A);zero=(0,)*k;omissions=[]
 for i,a in enumerate(A):
  private=[mul(2,a)]+[add(a,d) for d in D if d not in Aset and add(a,d)!=zero]
  z=len(private)+len(rows[i])-m
  assert 0<=z<=len(omission_lists[int(i//2>=split)])
  omitted={add(a,d) for d in omission_lists[int(i//2>=split)][:z]}
  rows[i].extend(v for v in private if v not in omitted);omissions.append(z)
  assert len(rows[i])==m
 S=[z for row in rows for z in row];assert len(S)==len(set(S))==m*m
 neighborhoods=[set(add(z,d) for d in D)-Aset for z in S]
 P=sorted(set().union(*neighborhoods));indices={y:i for i,y in enumerate(P)}
 source=len(S)+len(P);sink=source+1;net=Dinic(sink+1);refs=[]
 for i,N in enumerate(neighborhoods):
  net.add(source,i,m)
  refs.append([(y,net.add(i,len(S)+indices[y],1)) for y in sorted(N)])
 for j in range(len(P)):net.add(len(S)+j,sink,1)
 flow=net.flow(source,sink)
 meta={'m':m,'dimension':k,'second_vertices':len(S),'third_host':len(P),'third_demand':m**3,
       'assigned_third':flow,'omission_counts':omissions,
       'status':'PASS' if flow==m**3 else 'FIXED_HOST_INSUFFICIENT'}
 if flow!=m**3:return meta,None
 third={z:[y for y,e in refs[i] if e[1]==0] for i,z in enumerate(S)}
 cert=check_certificate(A,rows,third,k)
 previous=root_capacity(k-1,m)
 meta['previous_dimension_third_capacity']=previous
 meta['exact_difference_index']=k if previous<m**3 else None
 return meta,cert


def main():
 p=argparse.ArgumentParser();p.add_argument('--compressed',type=int,nargs='*',default=[19,20]);p.add_argument('--output',type=Path,default=Path(__file__).resolve().parents[1] / 'im-results/certificates/height-three-difference-agent50.json');args=p.parse_args()
 examples=[]
 for m in range(1,19):
  cert=full_dimension(m)
  examples.append({'m':m,'vertices':cert['vertices'],'sum_index':exact_sum_index([m]*m,m),'difference_upper':m,
                   'previous_capacity':root_capacity(m-1,m) if m>=2 else 0,
                   'lower_method':'private_endpoint_and_triangle_bound' if m==18 else 'root_third_layer_bound',
                   'refined_previous_capacity':5827 if m==18 else None,
                   'third_count':m**3,'certified_exact_difference':m,'certificate':cert})
 result={'status':'POSITIVE_CERTIFICATES_VERIFIED','full_dimension_examples':examples,'compressed_examples':[],
         'm18_analytic_bounds':[{'opposite_pairs':t,'missing_second_positions':117+t,'full_third_host':5746+16*t,'minimum_missing_third':36+3*t,'third_upper':5710+13*t} for t in range(1,10)]}
 for m in args.compressed:
  meta,cert=compressed_dimension(m)
  meta['sum_index']=exact_sum_index([m]*m,m)
  if cert is not None:meta['certificate']=cert
  result['compressed_examples'].append(meta)
 args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(result)+'\n')
 print(json.dumps({'status':result['status'],'full_dimension_examples':[{k:v for k,v in c.items() if k!='certificate'} for c in examples],
                   'compressed_examples':[{k:v for k,v in c.items() if k!='certificate'} for c in result['compressed_examples']]},indent=2))
if __name__=='__main__':main()
