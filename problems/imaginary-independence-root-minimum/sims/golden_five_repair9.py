import os,sys,subprocess,itertools,random,json,time
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
import numpy as np
from golden_four_repair9 import A,prune

def run(D,work,s):
 f=work+'.bin';out=subprocess.run(['/tmp/golden_lib9',f,*map(str,D)],capture_output=True,text=True,check=True)
 m=27-len(D)
 with open(f,'rb') as z:
  n=np.fromfile(z,np.int32,1)[0];t=np.fromfile(z,np.int32,4).astype(np.int64);a=np.fromfile(z,np.uint32,m);v=np.fromfile(z,np.int32).reshape(n,5).astype(np.int64)
 v,c=prune(v,t,s=s,max_rounds=16)
 if len(v):
  f2=work+'.sums';
  with open(f2,'wb') as z:
   np.array([len(v),s],dtype=np.int64).tofile(z);t.tofile(z);np.ascontiguousarray(v[:,:4]).tofile(z)
  r=subprocess.check_output(['/tmp/golden_sums9',f2],text=True).split();status=r[0];pair_count=int(r[1]);ans=list(map(int,r[2:])) if status=='HIT' else None
 else:status='NONE';pair_count=0;ans=None
 print('D',D,'library',n,'remain',len(v),'cuts',len(c),'status',status,'pairs',pair_count,flush=True)
 if ans:
  w=v[ans];assert np.array_equal(w[:,:4].sum(0),t);masks=list(map(int,a))+[0]*s
  for i,row in enumerate(w):
   b=int(row[4]);masks[m+i]=b
   for j in range(m):
    if b>>j&1:masks[j]|=1<<(m+i)
  print('WITNESS',masks,flush=True);return {'D':D,'result':'WITNESS','masks':masks}
 return {'D':D,'library':int(n),'remain':len(v),'cuts':c,'pair_count':pair_count,'status':status}
if __name__=='__main__':
 s=int(sys.argv[1]);lo=int(sys.argv[2]);hi=int(sys.argv[3]);tag=sys.argv[4]
 # If s=5: delete an independent 5-set and one other vertex.
 # If s=6: delete an independent 5-set and two other vertices.
 ind5=[S for S in itertools.combinations(range(27),5) if all(not A[u]>>v&1 for u,v in itertools.combinations(S,2))]
 D=sorted(set(tuple(sorted((*S,*x))) for S in ind5 for x in itertools.combinations([v for v in range(27) if v not in S],s-4)))
 random.Random(92527+s).shuffle(D);print('cases',len(D),'range',lo,hi,'s',s,flush=True)
 with open('/tmp/golden_sums_cert9_'+tag+'.jsonl','a') as log:
  for x in D[lo:hi]:
   r=run(x,'/tmp/golden_sums9_'+tag,s);log.write(json.dumps(r)+'\n');log.flush()
   if r.get('result')=='WITNESS':break
