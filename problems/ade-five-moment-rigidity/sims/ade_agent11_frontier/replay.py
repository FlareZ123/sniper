# LP-independent integer verification of two/three-root certificates.
import json,sys,glob
from fractions import Fraction as F
from collections import Counter
C=json.load(open('columns.json')); N=319;R=[x[2] for x in C]; X=[x[3][1:] for x in C]; H=[x[0] for x in C]
assert len(C)==638 and all(x[3][0]==5624532213300*x[2] for x in C)
rate=[[F(x,r) for x in col] for r,col in zip(R,X)]
maxlast=[];minlast=[]
for a in rate:
 maxlast.append(max(maxlast[-1] if maxlast else 0,a[-1]));minlast.append(min(minlast[-1] if minlast else 0,a[-1]))
def data(fp,fq,cp,cq):
 p=N-sum(c*R[i] for i,c in fp);q=N-sum(c*R[i] for i,c in fq);assert p>=0 and q>=0
 fixed={i for i,c in fp+fq};assert len(fixed)==len(fp)+len(fq)
 ap=[i for i in range(cp) if i not in fixed and R[i]<=p];an=[i for i in range(cq) if i not in fixed and R[i]<=q]
 t=[sum(c*X[i][h] for i,c in fq)-sum(c*X[i][h] for i,c in fp) for h in range(8)]
 return p,q,ap,an,t

def ratecheck(D,h,sgn):
 p,q,ap,an,t=D
 a=[0]+[rate[i][h] for i in ap];b=[0]+[rate[i][h] for i in an]
 return t[h]>p*max(a)-q*min(b) if sgn==1 else t[h]<p*min(a)-q*max(b)
def dp(a,sgn,budget,f):
 # Independent rank-bucket recurrence; one best coefficient at each physical rank suffices.
 best={}
 for i in a:
  w=sgn*sum(x*y for x,y in zip(f,X[i]));r=R[i];best[r]=max(best.get(r,w),w)
 B=[None]*(budget+1);B[0]=0
 for s in range(1,budget+1):
  vals=[B[s-r]+w for r,w in best.items() if r<=s and B[s-r] is not None]
  if vals:B[s]=max(vals)
 return B

def exact(D,f,weights,margin):
 assert weights==[0]*4 and len(f)==8 and all(type(x)==int for x in f)
 p,q,ap,an,t=D;a=dp(ap,1,p,f);b=dp(an,-1,q,f)
 v=[a[p-u]+b[q-u] for u in range(min(p,q)+1) if a[p-u] is not None and b[q-u] is not None]
 if not v:assert margin=='empty';return
 assert margin!='empty';gap=sum(x*y for x,y in zip(f,t))-max(v);assert gap==int(margin)>0

def branches(fp,fq,cp,cq,side):
 p,q,ap,an,t=data(fp,fq,cp,cq)
 if side==1:
  if p<=q:yield (-1,0),fp,fq,0,cq
  for i in ap:
   for c in range(1,p//R[i]+1):yield (i,c),fp+[(i,c)],fq,i,cq
 else:
  if q<=p:yield (-1,0),fp,fq,cp,0
  for i in an:
   for c in range(1,q//R[i]+1):yield (i,c),fp,fq+[(i,c)],cp,i

def read(path):return [json.loads(l) for l in open(path)]

def unique(rows,n):
 d={tuple(r[:n]):r[n:] for r in rows};assert len(d)==len(rows);return d

def replay(lo,hi,prefix,trfiles):
 pairs=unique(read(prefix+'.jsonl'),4);cheap=unique(read(prefix+'.cheap.jsonl'),4);un=unique(read(prefix+'.unresolved.jsonl'),4)
 trs=unique([row for path in trfiles for row in read(path)],4);assert set(un)==set(trs)
 count=Counter();rems=[]
 for i in range(len(C)):
  if not lo<=H[i]<=hi:continue
  count['roots']+=1
  for c in range(1,N//R[i]+1):
   count['root_mult']+=1
   for j in range(i):
    if c*X[i][-1]+(N-c*R[i])*minlast[i-1]>N*maxlast[j]:count['skip']+=N//R[j];continue
    for k in range(1,N//R[j]+1):
     key=(i,c,j,k);D=data([(i,c)],[(j,k)],i,j)
     if key in cheap:
      assert ratecheck(D,*cheap.pop(key));count['pair_rate']+=1
     elif key in pairs:
      exact(D,*pairs.pop(key));count['pair_knap']+=1
     else:
      assert key in un;un.pop(key);count['pair_branch']+=1
      side,certs,openkeys=trs.pop(key);assert side==(1 if D[0]>=D[1] else -1)
      d={tuple(x[0]):x[1:] for x in certs};assert len(d)==len(certs);o={tuple(x) for x in openkeys};assert len(o)==len(openkeys)
      for key2,fp,fq,cp,cq in branches([(i,c)],[(j,k)],i,j,side):
       if key2 in o:o.remove(key2);rems.append([i,c,j,k,side,list(key2)]);count['triple_open']+=1;continue
       kind,cert=d.pop(key2);D2=data(fp,fq,cp,cq)
       if kind=='cheap':assert ratecheck(D2,*cert);count['triple_rate']+=1
       else:assert kind=='lp';exact(D2,*cert);count['triple_knap']+=1
      assert not d and not o
  if i%50==0:print('REPLAY ROOT',i,dict(count),flush=True)
 assert not any([pairs,cheap,un,trs]);print('COMPLETE',dict(count),flush=True)
 return rems
if __name__=='__main__':
 lo,hi=map(int,sys.argv[1:3]);rems=replay(lo,hi,sys.argv[3],sys.argv[4:]);json.dump(rems,open(sys.argv[3]+'.triple-open.json','w'));print('OPEN',len(rems))
