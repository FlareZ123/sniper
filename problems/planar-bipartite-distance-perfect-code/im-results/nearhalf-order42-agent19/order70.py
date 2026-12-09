#!/usr/bin/env python3
import census as C, fast_embeddings as E, order56_finish as Z, ordinary_balance as B
import itertools as I,collections as K,functools as F,sys,time,pickle
O=E.O;G=E.G;S=E.S
@F.lru_cache(maxsize=200000)
def disk(w,internal):
 if internal==0:return Z.face_possible(w)
 K,u,v,r=G.demand(w)
 if 3*r>internal:return False
 return G.valid(w,True)

def allocs(labels,words,internal,k):
 cands=[]
 for w in words:
  cc=[]
  for b,z in E.word_candidates(labels,w):
   ok=disk(z,internal)
   if ok or k>1:cc.append((b,z,ok))
  if not cc:return
  cands.append(cc)
 order=sorted(range(len(words)),key=lambda i:len(cands[i]));full=(1<<len(labels))-1
 support=[sum(1<<i for i in w) for w in words];tails=[0]*(len(order)+1)
 for j in range(len(order)-1,-1,-1):tails[j]=tails[j+1]|support[order[j]]
 def rec(j,m,ws,bad):
  if j==len(order):
   assert m==full;yield tuple(ws);return
  need=(full^m)&~tails[j+1]
  for b,w,ok in cands[order[j]]:
   if b&m or need&~b or bad+int(not ok)>k-1:continue
   yield from rec(j+1,m|b,ws+[w],bad+int(not ok))
 yield from rec(0,0,[],0)

def main(N=70,mod=0,rem=1):
 s=pickle.load(open(f'ordinary_sur_{N}.pkl','rb'));s.sort(key=lambda x:(sum(x[3][:2]),x[3][:4],x[2]));stats=K.Counter();sur=[];hist=K.Counter();start=time.time();loc=K.Counter();key=None
 for i,(cs,bm,extra,row,vals) in enumerate(s):
  if i%rem!=mod:continue
  k0=row[:2]
  if k0!=key:
   if key is not None:print('group',key,loc,'total',stats,'elapsed',round(time.time()-start,2),flush=True)
   key=k0;loc=K.Counter()
  loc['patterns']+=1;stats['patterns']+=1
  for ee,n,internal in E.graph_variants(cs,bm,extra):
   loc['graphs']+=1;stats['graphs']+=1;cc=O.comps(ee,n);opts=[]
   for c in cc:
    out=[]
    for lab,ws in E.embeddings(ee,c):
     loc['embeddings']+=1;stats['embeddings']+=1
     for ww in allocs(lab,ws,internal,len(cc)):out.append(ww);loc['allocs']+=1;stats['allocs']+=1
    opts.append(out)
    if not out:break
   if not all(opts) or len(opts)!=len(cc):continue
   for ww in I.product(*opts):
    loc['sur']+=1;stats['sur']+=1;sur.append((row,ee,cc,ww,vals,internal));hist[row[:4]]+=1
  if loc['patterns']%20==0:print('progress',key,loc,'total',stats,'elapsed',round(time.time()-start,2),flush=True)
 print('FINAL',stats,hist,'elapsed',time.time()-start,flush=True)
 pickle.dump(sur,open(f'ordinary_emb_{N}_{mod}_{rem}.pkl','wb'))
if __name__=='__main__':main(*map(int,sys.argv[1:]))
