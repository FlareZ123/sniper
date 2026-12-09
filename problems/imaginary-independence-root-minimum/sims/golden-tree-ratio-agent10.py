# Exact verifier of compressed rooted-tree DAG, independent of discovery algorithm.
import base64,zlib,json,sys,hashlib
from pathlib import Path
X=(0,1,0,0);ONE=(1,0,0,0);ZERO=(0,0,0,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for k in range(6,3,-1):
  c[k-2]-=3*c[k];c[k-4]-=c[k]
 return tuple(c[:4])
def verify(path):
 raw=zlib.decompress(base64.b64decode(Path(path).read_text()))
 assert hashlib.sha256(raw).hexdigest()=="e22e4440e12ae71015badc666cc0a6d373ff0a3de79c3fcd5d64ba60e15c28c9"
 obj=json.loads(raw);A=[];B=[];S=[]
 for i,children in enumerate(obj['types']):
  assert all(isinstance(j,int) and 0<=j<i for j in children)
  b=ONE;p=ONE;s=1
  for j in children:
   b=mul(b,A[j]);p=mul(p,B[j]);s+=S[j]
  B.append(b);A.append(add(b,mul(X,p)));S.append(s)
 root=obj['root'];assert 0<=root<len(A)
 assert S[root]==obj['order']==53722 and A[root]==ZERO and B[root]!=ZERO
 print('PASS: types',len(A),'order',S[root],'root deletion nonzero; root residue zero')
if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('golden-tree-ratio-agent10.b64'))
