"""Literal graph certificate; no search-state assumptions."""
from collections import Counter
GADGET = [[1,2,3],[0,2,4],[0,1,6],[0,7,27],[1,14,15],[6,7,8],
 [2,5,7],[3,5,6],[5,11,30],[13,16,22],[11,12,13],[8,10,12],
 [10,11,14],[9,10,15],[4,12,15],[4,13,14],[9,17,18],[16,18,19],
 [16,17,21],[17,28,29],[21,22,23],[18,20,22],[9,20,21],[20,25,30],
 [25,26,27],[23,24,26],[24,25,28],[3,24,29],[19,26,29],[19,27,28],[8,23]]
ORDER=[0,6,10,14,16,21,24,28,1,7,11,15,17,22,25,29,2,12,18,26,5,13,20,27,4,19,23,3,8,9]
def check():
 G=list(map(set,GADGET))+[{w+31 for w in a} for a in GADGET];G[30].add(61);G[61].add(30)
 V=set(range(len(G)))
 assert len(G)==62 and all(len(a)==3 and a<=V and v not in a and all(v in G[w] for w in a) for v,a in enumerate(G))
 seen={0};q=[0]
 for v in q:
  for w in G[v]-seen:seen.add(w);q.append(w)
 assert seen==V
 O=ORDER+[v+31 for v in ORDER]+[30,61];assert set(O)==V and len(O)==len(V)
 H=list(map(set,G));deg=[]
 for v in O:
  N=H[v];deg.append(len(N));assert len(N)<=3
  for w in N:H[w].update(N-{w});H[w].remove(v)
  H[v].clear()
 counts={};witness=None
 for L in (4,8,16):
  cnt=0
  for s in V:
   def rec(v,path,used):
    nonlocal cnt,witness
    if len(path)==L:
     if s in G[v] and path[1]<v:cnt+=1;witness=path
     return
    for w in G[v]:
     if w>s and w not in used:rec(w,path+[w],used|{w})
   rec(s,[s],{s})
  counts[L]=cnt
 assert counts=={4:0,8:0,16:402}
 print('vertices',len(G),'edges',sum(map(len,G))//2,'degree counts',Counter(map(len,G)))
 print('elimination width',max(deg),'cycle counts',counts,'C16 witness',witness)
if __name__=='__main__':check()
