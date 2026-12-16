#!/usr/bin/env python3
"""Exact canonical joint residual-color cube cover of selected classes.
For each cube, an exact equality-CNF, with symmetry only from the subgroup
fixing the cube. All possible rules transport into at least one cube.
"""
from equality_sat37 import *

def patterns(mask):
 selected=[j for j in range(60) if mask>>j&1]; pats=[]; front=set()
 for j in selected:
  pp=[tuple(sorted(set(V[s][1:4])-{40+j})) for s in O[40+j]];vs=sorted({v for pair in pp for v in pair});vi={v:i for i,v in enumerate(vs)};front.update(vs)
  assert len(vs)==8
  pp=[(vi[a],vi[b]) for a,b in pp];rows=[dict(zip(vs,t)) for t in product(range(3),repeat=8) if len({tuple(sorted((t[a],t[b]))) for a,b in pp})==6]
  assert len(rows)==24;pats.append(rows)
 front=sorted(front);group=[a for a in A if sum(1<<(a[40+j]-40) for j in selected)==mask];rows=[];raw=0
 for rr in product(*pats):
  d={};ok=True
  for r in rr:
   for v,c in r.items():
    if v in d and d[v]!=c:ok=False;break
    d[v]=c
   if not ok:break
  if not ok:continue
  raw+=1;t=tuple(d[v] for v in front)
  assert all(set(a[v] for v in front)==set(front) for a in group)
  if all(t<=tuple(p[d[a[v]]] for v in front) for a in group for p in permutations(range(3))):rows.append(t)
 assert len(rows)==len(set(rows));return front,sorted(rows),group,raw

def cube(mask,front,row,group):
 q=EqualityCNF().build(mask,False,True,True,False);d=dict(zip(front,row));rest=[i for i in range(100) if i not in d]
 for v,c in d.items():q.add(q.X[v][c])
 # Only a transformation preserving this fixed cube may normalize the rest.
 for a in group:
  for p in permutations(range(3)):
   if all(d[v]==p[d[a[v]]] for v in front):
    if a==list(range(100)) and p==(0,1,2):continue
    q.lex(rest,a,p)
 return q

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('r',type=int);p.add_argument('out');p.add_argument('--lo',type=int,default=0);p.add_argument('--hi',type=int,default=None);a=p.parse_args()
 mask=representatives(a.k)[a.r];front,rows,group,raw=patterns(mask);out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
 print('CUBES',a.k,a.r,mask,'FRONT',len(front),'RAW',raw,'GROUP',len(group),'CANONICAL',len(rows),flush=True)
 hi=len(rows) if a.hi is None else a.hi;assert 0<=a.lo<=hi<=len(rows)
 for i in range(a.lo,hi):
  q=cube(mask,front,rows[i],group);q.write(out/f'{a.k}-{a.r}-{i}.cnf');print(i,''.join(map(str,rows[i])),q.n,len(q.cl),flush=True)
if __name__=='__main__':main()
