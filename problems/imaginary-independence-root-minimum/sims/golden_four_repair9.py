import os,sys,subprocess,itertools,time,math,random,json,struct
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
import numpy as np
from scipy.spatial import ConvexHull,QhullError
A=[38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356]
phi=(1+np.sqrt(5))/2
L=np.array([[1,0,-phi**2,0],[0,phi,0,-phi**3],[1,0,-phi**-2,0],[0,phi**-1,0,-phi**-3]]).T

def det3(a,b,c):
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def normal(verts):
 x=[list(map(int,p)) for p in verts]
 D=[[a-b for a,b in zip(p,x[0])] for p in x[1:]]
 w=[(-1)**i*det3(*[[r[j] for j in range(4) if j!=i] for r in D]) for i in range(4)]
 g=math.gcd(*w)
 if not g:return None
 return [a//g for a in w]

def prune(V,T,s=4,max_rounds=8):
 # V int64 with representative mask in last column, target T int64.
 cert=[]
 def apply(w):
  nonlocal V
  w=np.array(w,dtype=np.int64)
  assert max(5,s)*sum(abs(int(x)) for x in w)*max(int(abs(V[:,:4]).max()),int(abs(T).max()))<2**63
  q=V[:,:4]@w; z=int(T@w); lo=int(q.min());hi=int(q.max());
  keep=(q>=z-(s-1)*hi)&(q<=z-(s-1)*lo)
  if not keep.all():
   cert.append((list(map(int,w)),lo,hi,len(V),int(keep.sum())))
   V=V[keep]
  return len(V)
 for i in range(4):
  if not apply([int(j==i) for j in range(4)]):return V,cert
 for rep in range(max_rounds):
  if len(V)<=400: break
  n0=len(V)
  P=V[:,:4]@L;scale=P.std(0);scale=np.where(scale>1e-10,scale,1)
  try:h=ConvexHull(P/scale)
  except QhullError:break
  margin=h.equations[:,:4]@((T@L)/scale/s)+h.equations[:,4]
  # Retain exact normals from integer vertices before any filtering.
  normals=[]
  for i in np.argsort(margin)[::-1]:
   w=normal(V[h.simplices[i],:4]);
   if w is not None:normals.append(w)
  for w in normals:
   if not apply(w):return V,cert
   if len(V)<=400:break
  if len(V)==n0:break
 return V,cert

def exact_four(V,T):
 if len(V)==0:return None
 if len(V)>4500:return 'too-many'
 a=[tuple(map(int,row[:4])) for row in V];t=tuple(map(int,T));D={}
 for i,x in enumerate(a):
  for j in range(i,len(a)):
   y=a[j];p=tuple(x[k]+y[k] for k in range(4));q=tuple(t[k]-p[k] for k in range(4))
   if q==p:return [i,j,i,j]
   if q in D:return [i,j,*D[q]]
   D[p]=(i,j)
 return None

def run(D,work='/tmp/golden4_9',verbose=False):
 f=work+'.bin';out=subprocess.run(['/tmp/golden_lib9',f,*map(str,D)],capture_output=True,text=True,check=True)
 with open(f,'rb') as z:
  n=np.fromfile(z,np.int32,1)[0];t=np.fromfile(z,np.int32,4).astype(np.int64);a=np.fromfile(z,np.uint32,22);v=np.fromfile(z,np.int32).reshape(n,5).astype(np.int64)
 v,c=prune(v,t); ans=exact_four(v,t)
 print('D',D,'library',n,'remain',len(v),'cuts',len(c),'result',ans,flush=True)
 if isinstance(ans,list):
  w=v[ans];assert np.array_equal(w[:,:4].sum(0),t);masks=list(map(int,a))+[0]*4
  for i,row in enumerate(w):
   b=int(row[4]);masks[22+i]=b
   for j in range(22):
    if b>>j&1:masks[j]|=1<<(22+i)
  print('WITNESS',masks,flush=True)
  return {'D':D,'result':'WITNESS','masks':masks,'library':int(n),'remain':len(v),'cut_count':len(c)}
 return {'D':D,'library':int(n),'remain':len(v),'cuts':c,'result':ans,'survivors':v.tolist() if ans is None and len(v)<=400 else None}

if __name__=='__main__':
 ind4=[S for S in itertools.combinations(range(27),4) if all(not A[u]>>v&1 for u,v in itertools.combinations(S,2))]
 ind5=[S for S in itertools.combinations(range(27),5) if all(not A[u]>>v&1 for u,v in itertools.combinations(S,2))]
 D=sorted(set(tuple(sorted((*S,x))) for S in ind4 for x in range(27) if x not in S))
 other=[x for x in D if x not in ind5];random.Random(92427).shuffle(other);cases=ind5+other
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 0;hi=int(sys.argv[2]) if len(sys.argv)>2 else len(cases);tag=sys.argv[3] if len(sys.argv)>3 else '0'
 print('cases',len(cases),'ind5',len(ind5),'range',lo,hi,flush=True)
 with open('/tmp/golden4_cert9_'+tag+'.jsonl','a') as log:
  for D in cases[lo:hi]:
   r=run(D,'/tmp/golden4_9_'+tag);log.write(json.dumps(r)+'\n');log.flush()
   if r['result']=='WITNESS':break
