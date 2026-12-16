#!/usr/bin/env python3
"""Exact replay of grouped histogram anticode certificates; NumPy integer arithmetic only.
Usage: verify_ball_group54.py certificates.jsonl < canonical_profiles.txt
The census is produced by partial_profile54.cpp --profiles.
No solver or search code is imported. Every accepted profile has a positive integer cover gap.
"""
import argparse,base64,collections,itertools as it,json,sys,time,zlib
import numpy as np
from verify_partial_packing54 import compositions,group,perm,orbit
ZERO=(0,)*6;N=13

def bits(a):return int.from_bytes(np.packbits(a,bitorder='little').tobytes(),'little')
def enc(a):return ''.join(format(int(x),'X') for x in a)
def readvec(s):return tuple(int(x,16) for x in s)
def aligned(h,p,mode):
 f=tuple(max(r[z] for r in p) for z in range(6));f=tuple(x if x>=4 else 0 for x in f)
 c=tuple(int(x>0) if mode=='support' else (0 if x==0 else 1 if x<10 else 2) if mode=='coarse' else min(x,10) for x in f)
 c,g=min((perm(c,g),g) for g in group(h,ZERO,ZERO));return c,tuple(perm(r,g) for r in p)

class Exact:
 def __init__(self):
  self.H=np.array(compositions(19,6),dtype=np.int64);assert len(self.H)==42504
  self.code=np.array([32**i for i in range(5,-1,-1)],dtype=np.int64);self.codes=self.H@self.code
  self.W=np.array(compositions(10,6),dtype=np.int64);self.wcodes=self.W@self.code
  tail=np.array(compositions(9,6),dtype=np.int64);tc=tail@self.code
  # Every dominating H is obtained exactly once as w+tail.
  self.inc=np.searchsorted(self.codes,self.wcodes[:,None]+tc[None,:]).astype(np.int32)
  assert np.array_equal(self.codes[self.inc],self.wcodes[:,None]+tc[None,:])
  self.ones=(1<<len(self.H))-1;self.B={};self.S={};self.supports={}
  self.Z=np.array([[int(bool(j&(1<<i))) for i in range(6)] for j in range(1,63)],dtype=np.int64)
  self.sumU=self.Z@self.H.T;self.hall={(u,k):bits(self.sumU[u-1]>=k) for u in range(1,63) for k in range(1,7)}
  self.cap={(z,k):bits(self.H[:,z]<=k) for z in range(6) for k in range(13,20)}
 def domain(self,h,p):
  mask=self.ones;ss=[]
  for r in (h,*p):
   if r not in self.B:
    full=np.array(r,dtype=np.int64);full[0]+=6;v=np.minimum(self.H,full).sum(1);self.B[r]=bits((v>=1)&(v<=9));self.supports[r]=sum(1<<z for z in range(6) if r[z])
   mask&=self.B[r];ss.append(self.supports[r])
  key=tuple(sorted(ss))
  if key not in self.S:
   m=self.ones
   # Test ALL proper colour subsets, not the proposal's support-union reduction.
   for u in range(1,63):
    k=sum((s&u)==s for s in ss)
    if k:m&=self.hall[u,k]
   for z in range(6):m&=self.cap[z,13+sum(bool(s&(1<<z)) for s in ss)]
   self.S[key]=m
  return mask&self.S[key]
 def score_base(self,records,G):
  score=np.zeros(len(self.H),dtype=np.int64);seen=set();cost=0
  for v,w in records:
   v=tuple(v);assert len(v)==6 and min(v)>=0 and sum(v)==10 and type(w) is int and 0<w<10**10
   O=orbit(v,G);assert v==min(O) and not O.intersection(seen);seen|=O;cost+=len(O)*w
   for a in O:
    i=np.searchsorted(self.wcodes,sum(x*32**(5-j) for j,x in enumerate(a)));assert tuple(self.W[i])==a
    score[self.inc[i]]+=w
  return score,cost
 def old(self,d):
  h=tuple(d['h']);L=d['scale'];kind=d['kind'];assert type(L) is int and 0<L<10**10
  if kind=='union':
   s,cost=self.score_base(d['weights'],[tuple(range(6))]);assert cost==d['cost'] and cost<13*L;return ('union',bits(s>=L),13*L-cost)
  c=tuple(d['c']);assert len(c)==6 and all(x==0 or 4<=x<=13 for x in c);G=group(h,ZERO,c);s,cost=self.score_base(d['weights'],G)
  assert kind in ('plain','moment') and cost==d['cost'] and cost<13*L
  for j,w in d.get('beta',[]):
   assert kind=='moment' and 0<=j<434 and type(w) is int and 0<w<10**10
   if j<372:
    u,k=divmod(j,6);k+=1;Z=[z for z in range(6) if (u+1)&(1<<z)];a=sum(sorted([sum(h[z] for z in Z)]+[c[z] for z in Z],reverse=True)[:k]);F=sum(np.minimum(k,self.H[:,[g[z] for z in Z]].sum(1)) for g in G)
   else:
    Z=[z for z in range(6) if (j-371)&(1<<z)];a=max(0,13-sum(13-c[z] for z in Z));F=sum((self.H[:,[g[z] for z in Z]]>0).all(1) for g in G)
   s+=w*(len(G)*a-13*F)
  b=np.array(h,dtype=np.int64);b[0]+=6;v=np.minimum(self.H,b).sum(1);ok=(v>=1)&(v<=9)
  for z,x in enumerate(c):
   if x:
    b=np.zeros(6,dtype=np.int64);b[0]=6;b[z]+=x;ok&=np.minimum(self.H,b).sum(1)<=9
  if kind=='moment':ok&=(self.H[:,np.array(h)>0].sum(1)>0)
  assert np.all(s[ok]>=L),(h,c,kind,int(s[ok].min()),L)
  return ('group',c,13*L-cost)
 def new(self,d):
  h=tuple(d['h']);c=tuple(d['c']);L=d['scale'];assert len(c)==6 and 0<L<10**10 and type(L) is int
  mode=d.get('mode','support' if d.get('super') else 'clip');assert mode in ('clip','support','coarse')
  assert all(x in ({0,1} if mode=='support' else {0,1,2} if mode=='coarse' else {0,4,5,6,7,8,9,10}) for x in c)
  assert c==min(perm(c,g) for g in group(h,ZERO,ZERO))
  G=group(h,ZERO,c);s,cost=self.score_base(d['weights'],G);ng=len(G);req=[];seen=set();maxabs=cost
  for desc,beta in d['cuts']:
   assert type(beta) is int and 0<beta<10**10
   kind=desc[0]
   if kind=='b':
    a=tuple(desc[1]);assert len(a)==6 and min(a)>=0 and 12<=sum(a)<=28 and sum(a)%2==0
    O=orbit(a,G);assert a==min(O) and not O.intersection(seen);seen|=O;t=(sum(a)+10)//2
    for v in O:s+=beta*(np.minimum(self.H,v).sum(1)>=t)
    cost+=beta*len(O);maxabs+=beta*len(O)
   elif kind=='m':
    j=int(desc[1]);assert 0<=j<372;u,k=divmod(j,6);k+=1;Z=[z for z in range(6) if (u+1)&(1<<z)];a=int(desc[2] if len(desc)==3 else d['dem'][j]);assert 0<=a<=13*k
    F=sum(np.minimum(k,self.H[:,[g[z] for z in Z]].sum(1)) for g in G);s+=beta*(ng*a-13*F);req.append(('m',tuple(sorted(set(tuple(sorted(g[z] for z in Z)) for g in G))),k,a));maxabs+=beta*ng*13*k
   elif kind=='c':
    j=int(desc[1]);assert 0<=j<114;z,l=divmod(j,19);l+=1;a=int(desc[2] if len(desc)==3 else d['caps'][z][l-1]);assert 0<=a<=13
    F=sum(self.H[:,g[z]]>=l for g in G);s+=beta*(13*F-ng*a);req.append(('c',tuple(sorted(set(g[z] for g in G))),l,a));maxabs+=beta*ng*13
   elif kind=='p':
    a=np.array(desc[1],dtype=np.int64);q=int(desc[2]);assert a.shape==(6,19) and (a>=0).all() and (a<=13).all() and q>=702+int(np.sum(a*(a+1)//2));F=np.zeros(len(self.H),dtype=np.int64)
    for g in G:F+=((self.H[:,g,None]>=np.arange(1,20))*a).sum(axis=(1,2))
    s+=beta*(13*F-ng*q);maxabs+=beta*ng*(13*int(a.sum())+abs(q))
   else:raise ValueError('unsupported cut '+kind)
   assert maxabs<2**60
  assert cost==d['cost'] and cost<13*L,(h,c,cost,L)
  return {'h':h,'c':c,'mode':mode,'good':bits(s>=L),'req':req,'gap':13*L-cost,'rows':int(np.count_nonzero(s>=L)),'cert':d}
 def check_profiles(self,h,PP,rec):
  # PP already aligned to the certificate's symmetry convention.
  n=len(PP);ok=np.ones(n,dtype=bool);Q=np.concatenate([np.broadcast_to(np.array(h,dtype=np.int64),(n,1,6)),np.array(PP,dtype=np.int64)],axis=1);coll={}
  for kind,Z,l,a in rec['req']:
   if kind=='m':
    for U in Z:
     v=np.sort(Q[:,:,U].sum(2),axis=1)[:,-l:].sum(1);ok&=v>=a
   else:
    if a==13:continue
    k=a+1;B=k*(k-1)//2
    if k not in coll:
     v=np.maximum(Q-13+k,0);cc=(v*(v-1)//2).sum(1);coll[k]=cc.sum(1)[:,None]-cc
    for z in Z:ok&=(l*B+coll[k][:,z]>9*B)
  for i in np.flatnonzero(ok):
   D=self.domain(h,PP[i]);ok[i]=(D&rec['good']==D)
  return ok

def certificate_records(fn):
 if not fn.endswith('.b64'):
  yield from map(json.loads,open(fn));return
 raw=zlib.decompress(base64.b64decode(open(fn).read())).decode('ascii')
 for line in raw.splitlines():
  mode,h,c,L,cost,ws,cs=line.split();d={'h':list(readvec(h)),'scale':int(L),'cost':int(cost),'weights':[[list(int(x,32) for x in a),int(b)] for a,b in (t.split(':') for t in ws.split(','))] if ws!='-' else []}
  if c!='-':d['c']=list(readvec(c))
  if mode in ('p','m','u'):
   d['kind']={'p':'plain','m':'moment','u':'union'}[mode];d['beta']=[[int(a),int(b)] for a,b in (t.split(':') for t in cs.split(','))] if cs!='-' else []
  else:
   d['mode']={'s':'support','g':'coarse','x':'clip'}[mode];d['cuts']=[]
   if cs!='-':
    for t in cs.split(','):
     kind=t[0];v=t[1:].split(':')
     if kind=='b':d['cuts'].append([['b',[int(x,32) for x in v[0]]],int(v[1])])
     else:
      assert kind in ('c','m');d['cuts'].append([[kind,int(v[0]),int(v[1])],int(v[2])])
  yield d

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('cert',nargs='+');ap.add_argument('--placements',nargs='*',default=['202333','301333','302233']);ap.add_argument('--residual',default=None);ap.add_argument('--allow-residual',action='store_true');args=ap.parse_args();hs={readvec(s) for s in args.placements};E=Exact();old=collections.defaultdict(list);unions=collections.defaultdict(list);new=collections.defaultdict(list);gaps=[]
 for fn in args.cert:
  for d in certificate_records(fn):
   h=tuple(d['h']) if not isinstance(d['h'],str) else readvec(d['h'])
   if h not in hs:continue
   d['h']=list(h);assert sorted(h) in ([0,1,3,3,3,3],[0,2,2,3,3,3])
   if d.get('kind') in ('plain','moment','union'):
    kind,val,gap=E.old(d);gaps.append(gap);(unions if kind=='union' else old)[h].append(val)
   else:
    v=E.new(d);gaps.append(v['gap']);new[h].append(v)
 print('CERT REPLAY',len(gaps),'minimum gap',min(gaps),flush=True)
 P=collections.defaultdict(list)
 for line in sys.stdin:
  w=line.split();h=readvec(w[0]);
  if h not in hs:continue
  p=tuple(readvec(r) for r in w[1:]);assert len(p)==5
  Q=(h,*p);assert all(len(r)==6 and sum(r)==13 for r in Q)
  assert all(sum(min(x,y) for x,y in zip(a,b))<=3 for a,b in it.combinations(Q,2))
  assert sum(x*(x-1)//2 for a in Q for x in a)<=352
  P[h].append(p)
 residual=[]
 assert set(P)==hs
 expected={'202333':134256,'301333':101443,'302233':194271}
 for h,pp in P.items():
  t=time.time();total=len(pp);assert total==expected[enc(h)] and len(set(pp))==total;G=group(h,ZERO,ZERO);cache={};rems=[];n_pure=n_old=n_union=n_new=0
  for p in pp:
   f=tuple(max(r[z] for r in p) for z in range(6));f=tuple(x if x>=4 else 0 for x in f)
   if f.count(13)>=2:n_pure+=1;continue
   c=tuple(min(x,10) for x in f)
   if c not in cache:cache[c]=any(any(all(x<=y for x,y in zip(perm(v,g),c)) for g in G) for v in old[h])
   if cache[c]:n_old+=1;continue
   if unions[h]:
    D=E.domain(h,p)
    if any(D&u==D for u in unions[h]):n_union+=1;continue
   rems.append(p)
  print('FIRST',enc(h),total,n_pure,n_old,n_union,len(rems),flush=True)
  # support-mode certificates first, then clipped-heavy groups.
  for mode in ('support','coarse','clip'):
   by=collections.defaultdict(list)
   for p in rems:
    c,q=aligned(h,p,mode);by[c].append((p,q))
   rems=[]
   for c,pq in by.items():
    orig=[x[0] for x in pq];qq=[x[1] for x in pq];ok=np.zeros(len(qq),dtype=bool)
    for rec in new[h]:
     if rec['mode']!=mode or rec['c']!=c:continue
     ids=np.flatnonzero(~ok)
     if not len(ids):break
     yes=E.check_profiles(h,[qq[i] for i in ids],rec);ok[ids[yes]]=True
     if np.any(yes):print('COVER',enc(h),mode,enc(c),int(yes.sum()),'of',len(qq),'gap',rec['gap'],flush=True)
    n_new+=int(ok.sum());rems.extend(orig[i] for i in np.flatnonzero(~ok))
  residual.extend((h,p) for p in rems)
  print('COVERAGE',enc(h),total,n_pure,n_old,n_union,n_new,len(rems),'sec',round(time.time()-t,2),flush=True)
 if args.residual:
  with open(args.residual,'w') as f:
   for h,p in residual:f.write(' '.join([enc(h),*(enc(r) for r in p)])+'\n')
 print('TOTAL RESIDUAL',len(residual),flush=True)
 assert args.allow_residual or not residual, 'uncovered canonical profiles'
if __name__=='__main__':main()
