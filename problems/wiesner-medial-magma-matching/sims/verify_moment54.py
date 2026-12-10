#!/usr/bin/env python3
"""Independent integer verifier of histogram-population dual certificates.
No solver, float arithmetic, or import from certificate search.
"""
import itertools,math,json,sys,glob,hashlib,os
import numpy as np

def histograms(m):
 return np.array([tuple(b-a-1 for a,b in zip((-1,)+s,s+(19+m-1,))) for s in itertools.combinations(range(19+m-1),m-1)],dtype=np.int16)

def domain(g,allH):
 m=len(g);a=19-m
 H=allH[(allH<=a+(g>0).sum(axis=0)).all(axis=1)]
 for b in g:
  B=b.copy();B[0]+=m;o=np.minimum(H,B).sum(axis=1);H=H[(o>=1)&(o<=9)]
 for z in range(m):
  if g[:,z].max()==a:H=H[H[:,z]>0]
 for U in range(1,1<<m):
  idx=[z for z in range(m) if U>>z&1];outside=[z for z in range(m) if not U>>z&1]
  k=int((g[:,outside].sum(axis=1)==0).sum())
  if k:H=H[H[:,idx].sum(axis=1)>=k]
 return H

def ensure(x,msg):
 if not x:raise ValueError(msg)

def group(H,idx,mults,items):
 d=len(idx);shape=(20,)*d;w=np.zeros(shape,dtype=np.int64);b=0;seen=set()
 for rec in items:
  t=tuple(rec[:-1]);k=rec[-1]
  ensure(len(t)==d and all(type(v) is int and 1<=v<=19 for v in t),'invalid threshold')
  ensure(type(k) is int and 0<=k<=19,'invalid tangent slope')
  ensure(t not in seen,'duplicate group threshold');seen.add(t)
  mult=math.prod(math.comb(l-1,r-1) if l>=r else 0 for l,r in zip(t,mults));w[t]=k*mult;b+=mult*k*(k+1)//2
 for j in range(d):w=np.cumsum(w,axis=j,dtype=np.int64)
 return w[tuple(H[:,z] for z in idx)],b

def coefficients(label,g,H):
 m=len(g);a=19-m;t=label[0];b=0
 if t=='mix':
  _,U,k=label;ensure(0<U<(1<<m) and 1<=k<=m,'invalid mix');idx=[z for z in range(m) if U>>z&1]
  row=-np.minimum(H[:,idx].sum(1),k);b=-sum(sorted(map(int,g[:,idx].sum(1)),reverse=True)[:k])
 elif t=='positive':
  _,z=label;ensure(0<=z<m,'invalid color');row=-(H[:,z]>0).astype(np.int64);b=-int(g[:,z].max())
 elif t in ('lower','upper'):
  w=label[1:];ensure(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w),'invalid orthant');ensure(sum(w)>=10 if t=='lower' else sum(w)<=28,'invalid orthant diameter');row=(H>=w).all(1) if t=='lower' else (H<=w).all(1);b=1
 elif t=='ball':
  c=label[1:m+1];d=label[m+1:];ensure(len(c)==len(d)==m and all(type(x) is int and x>=0 for x in c+d) and sum(c)==sum(d)==19 and sum(abs(x-y) for x,y in zip(c,d))<=2,'invalid ball centers');row=(np.abs(H-c).sum(1)<=8)|(np.abs(H-d).sum(1)<=8);b=1
 elif t=='union':
  _,raw=label;A=json.loads(raw);ensure(len(A)>0 and all(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w) for w in A),'invalid union anchors')
  ensure(all(sum(min(x,y) for x,y in zip(u,v))>=10 for u in A for v in A),'union not an anticode');row=np.zeros(len(H),dtype=bool)
  for w in A:row|=(H>=w).all(1)
  b=1
 elif t=='rankcap':
  _,z,l=label;ensure(0<=z<m and 1<=l<=19,'invalid rank cap');caps=[int(H[:,z].max())]
  for k in range(2,a+1):
   den=math.comb(k,2);c=sum(math.comb(max(0,int(g[u,v])-a+k),2) for u in range(m) for v in range(m) if v!=z);caps.append(min(caps[-1],9-(c+den-1)//den))
  row=H[:,z]>=l;b=sum(c>=l for c in caps)
 elif t=='regret':
  _,raw=label;K=json.loads(raw);ensure(len(K)==m and all(len(k)==20 and k[0]==0 and all(type(v) is int and 0<=v<a for v in k) for k in K),'invalid regret tangency ranks');ld,lp=(2,7) if m==6 else (1,6);M=sum(math.comb(int(x),2) for x in g.flat);S=9*math.comb(a,2)-M-(350 if m==6 else 247);c=0;row=np.zeros(len(H),dtype=np.int64)
  for z in range(m):
   W=[]
   for r in range(a):
    w=sorted([2*(r-int(g[b,z])) for b in range(m) if g[b,z]]+[2*(r-ld)]+[r+t-lp for t in range(a) if t!=r]);c-=sum(min(0,x) for x in w);W.append([0]+w+[0]*(19-len(w)))
   W=np.array(W,dtype=np.int64);ensure(np.all(W[1:]>=W[:-1]),'nonconvex rank weights')
   for l in range(1,20):
    k=K[z][l];v=int(W[k,l]);c+=int(W[:k,l].sum())-k*v;row+=v*(H[:,z]>=l)
  b=2*S-c
 elif t in ('moment','multi'):
  _,j,data=label;ensure(type(j) is int and 1<=j<=3,'invalid moment');raw=json.loads(data);row=np.zeros(len(H),dtype=np.int64);b=math.comb(9,j)*math.comb(a,2)
  if t=='moment':
   ensure(j in (1,2),'legacy moment order');single,pair=raw;ensure(len(single)==m and len(pair)==(math.comb(m,2) if j==2 else 0),'bad legacy moment shape')
   for z,k in enumerate(single):
    ensure(len(k)==20 and k[0]==0,'bad level vector');r,c=group(H,(z,),(j,),[[l,k[l]] for l in range(1,20)]);row+=r;b+=c
   for (z,w),K in zip(itertools.combinations(range(m),2),pair):
    ensure(len(K)==20 and all(len(x)==20 for x in K) and all(x==0 for x in K[0]) and all(x[0]==0 for x in K),'bad joint thresholds');r,c=group(H,(z,w),(1,1),[[l,q,K[l][q]] for l in range(1,20) for q in range(1,20)]);row+=r;b+=c
  else:
   seen=set()
   for idx,mults,items in raw:
    idx=tuple(idx);mults=tuple(mults);key=(idx,mults)
    ensure(key not in seen and len(idx)==len(mults)>0 and tuple(sorted(set(idx)))==idx and all(0<=z<m for z in idx) and all(type(r) is int and r>=1 for r in mults) and sum(mults)==j,'invalid threshold group');seen.add(key);r,c=group(H,idx,mults,items);row+=r;b+=c
 else:raise ValueError('unknown cut '+str(t))
 return row.astype(np.int64),int(b)

def verify(g,H,record):
 a=19-len(g);ensure(len(H)==record['N'],'row domain differs')
 if record.get('empty'):
  ensure(not len(H),'false empty domain');return 1
 ensure('cert' in record and record['margin']>0,'not a certificate');c=np.zeros(len(H),dtype=np.int64);b=0;bound=0;seen=set()
 for label,w in record['cert']:
  ensure(type(w) is int and w>0,'negative/nonintegral multiplier');key=json.dumps(label,separators=(',',':'));ensure(key not in seen,'duplicate constraint');seen.add(key)
  r,d=coefficients(label,g,H);bound+=w*max(abs(d),int(np.abs(r).max()));ensure(bound<(1<<60),'integer accumulation would overflow');c+=w*r;b+=w*d
 gap=a*int(c.min())-b;ensure(gap==record['margin'] and gap>0,'bad exact margin');return gap

if __name__=='__main__':
 m=int(sys.argv[1]);profiles=np.loadtxt(sys.argv[2],dtype=np.int16).reshape(-1,m,m);allH=histograms(m);ensure(len(allH)==math.comb(19+m-1,m-1) and np.all(allH.sum(1)==19),'histogram generation');done=set();gaps=[]
 paths=sys.argv[3:]
 for p in paths:
  if os.path.isdir(p):files=sorted(glob.glob(p+'/*.json'),key=lambda f:int(os.path.basename(f).split('.')[0]));records=(json.load(open(f)) for f in files)
  else:records=(json.loads(l) for l in open(p) if l.strip())
  for rec in records:
   if 'cert' not in rec and not rec.get('empty'):continue
   i=rec['i'];ensure(type(i) is int and 1<=i<=len(profiles),'invalid profile index');ensure(i not in done,'duplicate certified profile');g=profiles[i-1];H=domain(g,allH);gap=verify(g,H,rec);done.add(i);gaps.append(gap);print(i,gap,flush=True)
 print('CERTIFIED',len(done),'of',len(profiles),'minimum',min(gaps) if gaps else None,file=sys.stderr)
