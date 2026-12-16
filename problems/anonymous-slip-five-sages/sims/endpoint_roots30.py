from itertools import permutations, product, combinations
from collections import Counter
P=list(permutations(range(5))); T=list(permutations(range(5),3)); W=[tuple(((-1,)+p+(-1,))[i:i+3]) for p in P for i in range(5)]; V=sorted(set(W)); vi={v:i for i,v in enumerate(V)}; S=[[vi[v] for v in W[5*s:5*s+5]] for s in range(120)]; VS=[[s for s in range(120) if v in S[s]] for v in range(100)]; Q=[vi[t] for t in T];
D2=[(a,b,2-a-b) for a in range(3) for b in range(3-a)]; D3=[(a,b,3-a-b) for a in range(4) for b in range(4-a)];D5=[(a,b,5-a-b) for a in range(6) for b in range(6-a)];h5={t:i for i,t in enumerate(D5)}
cyc=lambda p: p[p.index(0):]+p[:p.index(0)]; cs=[{cyc(P[s]) for s in VS[q]} for q in Q]; assert set(map(len,cs))=={2}
acts=[]
for p in P:
 for rev in range(2):acts.append([vi[tuple(p[x] if x>=0 else x for x in (v[::-1] if rev else v))] for v in V])
qi={v:i for i,v in enumerate(Q)}; masks=[]
for a,b in combinations(range(60),2):
 if cs[a]&cs[b]:continue
 m=(1<<a)|(1<<b)
 if any((1<<qi[x[Q[a]]])|(1<<qi[x[Q[b]]])<m for x in acts):continue
 masks.append(m)
masks.sort();assert len(masks)==13
COL=list(permutations(range(3)))
def pairs(q):return [[v for v in S[s][1:4] if v!=q] for s in VS[q]]
def words(q):
 ps=pairs(q);vs=sorted(set(sum(ps,[])));assert len(vs)==8
 ii={v:i for i,v in enumerate(vs)}; out=[]
 for w in product(range(3),repeat=8):
  if len({tuple(sorted(w[ii[v]] for v in p)) for p in ps})==6:out.append(dict(zip(vs,w)))
 assert len(out)==24
 return out

def cubes(a,b):
 qs={Q[a],Q[b]};v=sorted(set(sum(pairs(Q[a])+pairs(Q[b]),[])));ii={k:i for i,k in enumerate(v)}; stabilizer=[x for x in acts if {x[q] for q in qs}==qs];maps=[[ii[x[k]] for k in v] for x in stabilizer];raw=set()
 for w1,w2 in product(words(Q[a]),words(Q[b])):
  if any(k in w2 and w2[k]!=c for k,c in w1.items()):continue
  w=w1|w2;raw.add(tuple(w[k] for k in v))
 out=[]
 for w in sorted(raw):
  if any(tuple(c[w[j]] for j in mp)<w for mp in maps for c in COL):continue
  out.append(w)
 return v,out,len(raw)

def roots(rep):
 m=masks[rep];a,b=[i for i in range(60) if m>>i&1];v,cub,raw=cubes(a,b); ss=VS[Q[a]]+VS[Q[b]];ps=pairs(Q[a])+pairs(Q[b]);conf=[(i,j) for i,j in combinations(range(12),2) if set(S[ss[i]])&set(S[ss[j]])];out=[];counts=[]
 for k,w in enumerate(cub):
  color=dict(zip(v,w));hh=[tuple(sum(color[x]==c for x in p) for c in range(3)) for p in ps];valid=0
  for l,r in product(range(10),repeat=2):
   t=[D3[l] if j<6 else D3[r] for j in range(12)];h=[h5[tuple(x+y for x,y in zip(t[j],hh[j]))] for j in range(12)]
   if any(h[i]==h[j] for i,j in conf):continue
   valid+=1;out.append((k,l,r,list(zip(v,w)),list(zip(ss,h))))
  counts.append(valid)
 return (a,b),out,counts,raw
if __name__=='__main__':
 import sys
 for i in range(13):
  ab,rr,cc,raw=roots(i);print(i,masks[i],ab,'raw',raw,'cubes',len(cc),'base pairs',len(rr),'per cube',cc)
  with open(f'roots{i}.txt','w') as f:
   for k,l,r,x,y in rr:f.write(' '.join(map(str,[k,l,r,len(x)]+[z for p in x for z in p]+[z for p in y for z in p]))+'\n')
