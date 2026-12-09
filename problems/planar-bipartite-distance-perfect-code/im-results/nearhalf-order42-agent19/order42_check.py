#!/usr/bin/env python3
import census as C
import itertools as I, collections as K, functools as F, sys, time
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'nearhalf-six-agent19'))
import nearhalf_six_finish as G
S=C.S

def seqword(w,k):
    if k<3:return tuple((-x if s==0 else 3+x) for t,c,s in w for x in [S.vlabel(t,c)[k]] if x<0)
    i,j=list(I.combinations(range(3),2))[k-3];out=[]
    for t,c,s in w:
        z=S.vlabel(t,c);x,y=z[i],z[j]
        if (x<0)!=(y<0):
            h=abs(x)+abs(y);out.append(h if s==0 else 5-h)
    return tuple(out)
@F.lru_cache(None)
def allwords(w):
    if not all(G.emptyword(seqword(w,k)) for k in range(6)):return False
    for p in I.combinations(range(3),2):
        for h in G.ALL:
            out=[]
            for t,c,s in w:
                x,y=[S.vlabel(t,c)[i] for i in p]
                if s:x,y=G.mate(x),G.mate(y)
                z=G.hletter(x,y,h)
                if z is not None:out.append(z)
            if not G.emptyword(out):return False
    return True


def match_classes(vs,targets):
 # targets multiset of pairs of vertex type, each vertex must be matched once.
 if not targets:
  assert not vs;yield ();return
 i=min(vs);a=vs[i]
 for b in sorted(set(vs.values())):
  e=tuple(sorted((a,b)))
  if targets[e]==0:continue
  for j in sorted(vs):
   if i==j or vs[j]!=b:continue
   vv=vs.copy();del vv[i],vv[j];tt=targets.copy();tt[e]-=1
   if not tt[e]:del tt[e]
   for rest in match_classes(vv,tt):yield ((i,j),)+rest

def graphs(cs,bm,extra):
 assert extra==0
 # edge data oriented by pair of darts and terminal word.
 al={};sp={};edges=[];offset=0;typ={}
 for cy in cs:
  side,w=cy.side,cy.w;n=len(w)
  for i,(p,e) in enumerate(w):
   v=offset+i;typ[v]=(side,p)
   dst=sp if e==2 or w[i-1][1]==2 else al
   dst[v]=6*side+p
   a=(v,1);b=(offset+(i+1)%n,0);p0=C.P[p]
   if e==0:zs=(('C',p0[2],1-side),)
   elif e==1:zs=(('A',p0[2],1-side),('E',p0[1],side),('A',p0[0],1-side))
   else:zs=(('B',p0[2],1-side),)
   edges.append((a,b,zs))
  offset+=n
 dt=K.Counter(tuple(sorted((i,6+C.SW[1][i]))) for i in al.values() if i<6)
 for dm in match_classes(al,dt):
  for sm in match_classes(sp,K.Counter(bm)):
   ee=edges.copy()
   for i,j in dm:ee.append(((i,2),(j,2),()))
   for i,j in sm:
    a,b=sp[i],sp[j];w=C.BP[tuple(sorted((a,b)))][1]
    if a>b:w=w[::-1]
    ee.append(((i,2),(j,2),w))
   assert len(ee)==3*offset//2
   yield tuple(ee),offset

def comps(ee,n):return S.connected_components(tuple((a[0],b[0]) for a,b,w in ee),n)

def embeddings(ee,cc):
 ec=tuple((a,b,w) for a,b,w in ee if a[0] in cc);es=tuple((a,b) for a,b,w in ec)
 # number each terminal, and for each face produce cyclic order
 darts={a:(i,0) for i,(a,b,w) in enumerate(ec)}|{b:(i,1) for i,(a,b,w) in enumerate(ec)}
 labels=[];eids=[]
 for a,b,w in ec:eids.append(tuple(range(len(labels),len(labels)+len(w))));labels+=list(w)
 seen=set()
 for bits in I.product((0,1),repeat=len(cc)-1):
  rot=sum(b<<v for b,v in zip(bits,cc[1:]))
  fs,mp=S.faces(es,rot,max(cc)+1)
  if len(cc)-len(es)+len(fs)!=2:continue
  # quotient only identical terminal order/face incidence (up to cyclic order/reversal globally)
  words=[]
  for f in fs:
   w=[]
   for x in f:
    i,rev=darts[x];w.extend(eids[i][::-1] if rev else eids[i])
   assert len(w)==len(set(w));words.append(tuple(w))
  key=tuple(sorted(min(w[i:]+w[:i] for i in range(len(w))) if w else () for w in words))
  if key in seen:continue
  seen.add(key)
  yield tuple(labels),tuple(words)

@F.lru_cache(None)
def coarse(w):
 if not w:return True
 b0=[0]*3;b1=[0]*3;parity=0;side=0
 for t,c,s in w:
  b0[c]+={'B':1,'C':-1,'F':-1}.get(t,0);b1[c]+=S.F2.get(t,0);parity^=S.INV[t,c,s];side+=1-2*s
 return len(set(b0))==len(set(b1))==1 and not parity and side%3==0

def word_candidates(labels,word):
 n=len(word);labs=tuple(labels[i] for i in word)
 # efficient meet-in-middle on whole face flux parity and degree side
 vec=[]
 for t,c,s in labs:
  x={'B':1,'C':-1,'F':-1}.get(t,0);y=S.F2.get(t,0)
  v=(x*(int(c==0)-int(c==2)),x*(int(c==1)-int(c==2)),y*(int(c==0)-int(c==2)),y*(int(c==1)-int(c==2)))
  vec.append((*v,(1-2*s)%3,S.INV[t,c,s]))
 def subsets(lo,hi):
  z=[(0,0,0,0,0,0,0)]
  for i in range(lo,hi):
   v=vec[i];z+=[(a+v[0],b+v[1],c+v[2],d+v[3],(e+v[4])%3,f^v[5],m|1<<i) for a,b,c,d,e,f,m in z]
  return z
 mid=n//2;tab=K.defaultdict(list)
 for *a,m in subsets(0,mid):tab[tuple(a)].append(m)
 out=[]
 for a,b,c,d,e,f,m in subsets(mid,n):
  for mm in tab.get((-a,-b,-c,-d,-e%3,f),()):
   x=m|mm;w=tuple(labs[i] for i in range(n) if x>>i&1)
   assert coarse(w)
   if not allwords(w):continue
   z=sum(1<<word[i] for i in range(n) if x>>i&1)
   out.append((z,w,True))
 return out

def allocs(labels,words):
 cands=[word_candidates(labels,w) for w in words]
 if not all(cands):return
 order=sorted(range(len(words)),key=lambda i:len(cands[i]));full=(1<<len(labels))-1
 # For a terminal in two faces, assignment to one is mandatory if other unselected.
 support=[sum(1<<i for i in w) for w in words]
 tails=[0]*(len(order)+1)
 for j in range(len(order)-1,-1,-1):tails[j]=tails[j+1]|support[order[j]]
 def rec(j,m,ws):
  if j==len(order):
   assert m==full;yield tuple(ws);return
  need=(full^m)&~tails[j+1]
  for b,w,ok in cands[order[j]]:
   if b&m or need&~b:continue
   yield from rec(j+1,m|b,ws+[(w,ok)])
 yield from rec(0,0,[])

def main(N=42):
 rr=C.arithmetic(N);a=N//14;groups=K.defaultdict(list)
 for row in rr:groups[row[:3]].append(row)
 stats=K.Counter();rowhist=K.Counter()
 for (p,q,l),rows in groups.items():
  for cs,roots,aligned,split,nr in C.all_cycle_multisets(p,q,l,a):
   for bm in C.bmatch_counts(split,max(r[3] for r in rows)):
    f0=sum(C.BP[e][0] for e in bm);nr1=nr
    for e in bm:nr1=C.plus(nr1,C.BP[e][2])
    for row in rows:
     extra=row[3]-f0
     if extra<0 or extra%6:continue
     vals=list(C.feasible_stubs(N,cs,bm,extra,row,nr1,roots))
     if not vals:continue
     stats['patterns']+=1
     assert extra==0
     start=time.time();loc=K.Counter()
     for ee,n in graphs(cs,bm,extra):
      loc['graphs']+=1;cc=comps(ee,n)
      opts=[]
      for c in cc:
       out=[]
       for lab,ws in embeddings(ee,c):
        loc['embeddings']+=1
        for ww in allocs(lab,ws):out.append(ww);loc['allocs']+=1
       opts.append(out)
       if not out:break
      if not all(opts) or len(opts)!=len(cc):continue
      loc['sur']+=1
     print('pattern',stats['patterns'],row[:4],loc,'time',round(time.time()-start,3),flush=True);stats+=loc
 print('TOTAL',stats,'row histogram',rowhist,flush=True)
 assert N==42 and stats==K.Counter(patterns=22,graphs=22,embeddings=345),stats
 print('PASS: no order-42 realization')
if __name__=='__main__':main()
