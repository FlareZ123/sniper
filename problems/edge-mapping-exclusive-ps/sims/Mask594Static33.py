#!/usr/bin/env python3
"""Necessary finite CNF for sparse four-unit canonical mask 594; SAT != host."""
import argparse,itertools,hashlib

def build(m1,m3,odds,groups=True,nearclean=True):
 assert 0<=m1<4 and 0<=m3<4 and len(set(odds))==6 and all(0<=o<8 for o in odds)
 miss=(0,m1,1,m3)
 R=[set() for _ in range(4)]
 for i,j in [(0,2),(1,2),(2,0),(3,0)]:R[i].add(j)
 for i in range(4):R[i]|={4+a for a in range(4) if a!=miss[i]}
 def edge(i,j):return tuple(sorted((i,j)))
 def good(i,j):return j>=4 or i not in R[j]
 all_edges={edge(i,j) for i in range(4) for j in R[i]}
 good_edges={edge(i,j) for i in range(4) for j in R[i] if good(i,j)}
 bad_edges=all_edges-good_edges
 assert len(all_edges)==15 and len(good_edges)==14 and bad_edges=={(0,2)}
 var={};nv=0;cnf=[]
 def fresh(key):
  nonlocal nv
  if key not in var:nv+=1;var[key]=nv
  return var[key]
 def flag(i,a,t):return fresh(('F',edge(i,a),t))
 def group(a,s,t):return fresh(('G',a,*edge(s,t)))
 def add(*lits):
  clause=tuple(dict.fromkeys(lits))
  if any(-i in clause for i in clause):return
  cnf.append(clause)
 def exactly(vs,k):
  n=len(vs);assert 0<=k<=n
  for ss in itertools.combinations(vs,k+1):add(*[-a for a in ss])
  for ss in itertools.combinations(vs,n-k+1):add(*ss)
 # Literal two-endpoint physical images; mutual edge may use two outsiders.
 for e in sorted(all_edges):
  vs=[flag(*e,t) for t in range(10 if e in bad_edges else 8) if t not in e]
  exactly(vs,2)
 # Four residual rows are K4 local conflict cliques.
 for i in range(4):
  for a,b in itertools.combinations(sorted(R[i]),2):
   add(flag(i,a,b),flag(i,b,a))
 # Asymmetric site-source edges are regular at the site source: their
 # image targets cannot lie in that source's residual K4.
 for i,a in [(1,2),(3,0)]:
  for t in sorted(R[a]):
   if t not in (i,a):add(-flag(i,a,t))
 # A35 strict (a,b)=(0,0) EVEN one-path census: when site 1 or 3 is
 # even with two tags, both unmatched-tag sources lie in a single regular
 # five-group. Its one guaranteed source is respectively site 0 or site 2,
 # so a saturated tag source cannot be residual at that site.
 # IMPORTANT: only apply this when the site is EVEN (not in 'odds').
 for v in (1,3):
  if v in odds:continue
  for i in range(4):
   for a in sorted(R[i]):
    if a>=4 and a in R[v]:add(-flag(i,a,v))
 # 14 good edges give all 28 actual tags; six odd four-tags, two even two-tags.
 for t in range(8):
  vs=[var[('F',e,t)] for e in sorted(good_edges) if ('F',e,t) in var]
  exactly(vs,4 if t in odds else 2)
 if nearclean:
  # A21 mutual-row support cover + marked recipient excludes eligible near-clean
  # rows; the sole site leaf of rows 1 and 3 has internal indegree >=2.
  for i,s in [(1,2),(3,0)]:
   hits=[flag(i,a,s) for a in sorted(R[i]) if a>=4]
   assert len(hits)==3
   for p,q in itertools.combinations(hits,2):add(p,q)
 if groups:
  # Every saturated vertex has regular K5 tournament groups on its neighbours.
  for a in range(4,8):
   labels=[x for x in range(8) if x!=a]
   for s,t in itertools.combinations(labels,2):group(a,s,t)
   for s in range(4):
    if a not in R[s]:continue
    for t in labels:
     if t==s:continue
     add(-flag(s,a,t),group(a,s,t))
   for s,t,u in itertools.permutations(labels,3):
    add(-group(a,s,t),-group(a,t,u),group(a,s,u))
   for chosen in itertools.combinations(labels,6):
    root=chosen[0];add(*[-group(a,root,x) for x in chosen[1:]])
   incident=[s for s in range(4) if a in R[s]]
   for s,t in itertools.combinations(incident,2):
    p=flag(s,a,t);q=flag(t,a,s)
    add(-p,-q)
    add(-group(a,s,t),p,q)
 return nv,cnf,var

def dimacs(nv,cls):return ('p cnf %s %s\n'%(nv,len(cls))+''.join(' '.join(map(str,c))+' 0\n' for c in cls)).encode()

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('m1',type=int);p.add_argument('m3',type=int);p.add_argument('odds');p.add_argument('--output');p.add_argument('--no-groups',action='store_true');p.add_argument('--no-nearclean',action='store_true');args=p.parse_args()
 ods=tuple(int(x) for x in args.odds);n,c,_=build(args.m1,args.m3,ods,not args.no_groups,not args.no_nearclean);data=dimacs(n,c)
 if args.output:open(args.output,'wb').write(data)
 print('mask594 missing=(0,%d,1,%d) odds=%s vars=%d clauses=%d sha256=%s'%(args.m1,args.m3,args.odds,n,len(c),hashlib.sha256(data).hexdigest()))
