"""Exact scalar certificate for a 116-vertex tree with (sum,difference)=(6,5).
The lower difference bound is analytic in ../im-results/radius-three-indices-agent50.md.
"""
import json,math,argparse
from pathlib import Path
B=5
a=[0]+[B**j for j in range(5)];x=B**5
labels=[x];parity=[0];edges=[];node_names=['root'];child={};second={}
def vertex(name,value,p,parent):
 idx=len(labels);labels.append(value);parity.append(p);node_names.append(name);edges.append((parent,idx));return idx
for i in range(5):child[i]=vertex(f'child_{i}',a[i]-x,1,0)
for i in range(5):
 for j in range(6):
  if i!=j:second[i,j]=vertex(f'second_{i}_{j}',x+a[j]-a[i],0,child[i])
for j in range(6):
 I=[i for i in range(5) if i!=j]
 # Private third vertices: k=i, and additionally k=5 when j!=5.
 for i in I:
  for k in ([i,5] if j!=5 else [i]):
   vertex(f'private_{i}_{j}_{k}',a[i]+a[k]-a[j]-x,1,second[i,j])
 # Head is the parent branch for a shared third vertex.
 if j==5:
  oriented=[(i,k) for i in I for k in I if (k-i)%5 in (1,2)]
 else:
  # On offsets1,2,3,4, the directed4cycle plus diagonals3->1,4->2.
  oriented=[((j+p)%5,(j+q)%5) for p,q in [(1,2),(2,3),(3,4),(4,1),(3,1),(4,2)]]
 assert len(oriented)==len(I)*(len(I)-1)//2
 for tail,head in oriented:
  vertex(f'shared_{min(tail,head)}_{max(tail,head)}_{j}',a[tail]+a[head]-a[j]-x,1,second[head,j])
diffs=[2*f if p==0 else 1-2*f for f,p in zip(labels,parity)]
sums=sorted({labels[u]+labels[v] for u,v in edges})
difference_values=sorted({abs(diffs[u]-diffs[v]) for u,v in edges})
degrees=[0]*len(labels)
for u,v in edges:degrees[u]+=1;degrees[v]+=1
assert len(labels)==116 and len(edges)==115
assert len(set(labels))==116 and len(set(diffs))==116
assert sums==a and len(difference_values)==5
assert max(degrees)==6
profiles=[]
for i in range(5):
 profiles.append(sorted([degrees[second[i,j]]-1 for j in range(6) if j!=i],reverse=True))
assert profiles==[[4,4,3,3,3]]*5
# Independently enumerate the two root direction types in Z4 and their exact odd unions.
D=[]
for i in range(4):
 for s in (1,-1):
  vec=[0]*4;vec[i]=s;D.append(tuple(vec))
add=lambda u,v:tuple(x+y for x,y in zip(u,v))
checks=[]
for ids in [(0,1,2,4,6),(0,1,2,3,4)]:
 A={D[i] for i in ids};S={add(u,d) for u in A for d in D}-{(0,)*4};P={add(z,d) for z in S for d in D}-A
 t=sum(tuple(-v for v in u) in A for u in A)//2
 formula=8+3*5*(8-5+1)+math.comb(5,3)+t*(8-5)
 assert len(P)==formula
 checks.append({'opposite_pairs':t,'second_union':len(S),'third_union':len(P)})
assert max(r['third_union'] for r in checks)==84
result={'status':'PASS','vertices':116,'edges':115,'maximum_degree':6,'sum_index':6,'difference_index':5,'root_degree':5,'branch_leaf_profiles':profiles,'third_vertices':85,'four_grid_third_capacity':84,'grid_direction_checks':checks,'sum_palette':sums,'difference_palette':difference_values,'sum_labels':labels,'difference_labels':diffs,'edges_list':edges,'node_names':node_names}
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output', type=Path, default=Path('radius-three-endpoint-agent50.json'))
args=parser.parse_args()
args.output.parent.mkdir(parents=True, exist_ok=True)
with args.output.open('w') as f:json.dump(result,f,indent=2)
print(json.dumps({k:v for k,v in result.items() if k not in ('sum_labels','difference_labels','edges_list','node_names')},indent=2))
