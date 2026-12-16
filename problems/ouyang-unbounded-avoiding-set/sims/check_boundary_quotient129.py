"""Independent exact checks of the boundary-quotient inequality.

Exhaustively enumerate literal occupation pairs in small cyclic lifts of K_m,m.
No assertion of the general theorem is delegated to these finite examples.
"""
from itertools import product
import json
import argparse
from pathlib import Path

def run_case(m,q,labels,all_labels=None):
 n=m*q
 all_labels=labels if all_labels is None else all_labels
 assert len(labels)==m and sorted(s%m for s in labels)==list(range(m))
 mask=(1<<n)-1
 neighbors=[sum(1<<((d+s)%n) for s in all_labels) for d in range(n)]
 left_neighbors=[sum(1<<((a-s)%n) for s in all_labels) for a in range(n)]
 legal=dense=tight=0;worst=None;witness=None
 for A in range(1<<n):
  groups={};zero=[]
  for d,nb in enumerate(neighbors):
   z=A&nb
   if z.bit_count()>1:pass
   elif z:groups.setdefault(z,[]).append(d)
   else:zero.append(d)
  # Every legal D consists of arbitrary zero-neighbor vertices and at most one
  # vertex from each unique-left-neighbor group. This lists each D exactly once.
  choices=[[0]+[1<<d for d in ds] for ds in groups.values()]
  choices += [[0,1<<d] for d in zero]
  for selected in product(*choices):
   D=0
   for bit in selected:D|=bit
   assert all((D&nb).bit_count()<=1 for a,nb in enumerate(left_neighbors) if A>>a&1)
   legal+=1
   delta=A.bit_count()+D.bit_count()-n
   dense+=delta>0
   exact=boundary=refined=0
   counts=[]
   av=[sum(A>>x&1 for x in range(c,n,m)) for c in range(m)]
   dv=[sum(D>>x&1 for x in range(c,n,m)) for c in range(m)]
   outside_left=[0]*m;outside_right=[0]*m
   for s in all_labels:
    if s in labels:continue
    E=A&(((D<<s)|(D>>(n-s)))&mask) if s else A&D
    for x in range(n):
     if E>>x&1:
      outside_left[x%m]+=1
      outside_right[(x-s)%m]+=1
   for s in labels:
    E=A&(((D<<s)|(D>>(n-s)))&mask) if s else A&D
    b=(E&~(((E>>m)|(E<<(n-m)))&mask)).bit_count()
    boundary+=b
    for c in range(m):
     r=sum(E>>x&1 for x in range(c,n,m))
     exact+=min(r,q-r)
     a=av[c];d=dv[(c-s)%m]
     refined+=min(max(0,a+d-q),a+d-2*r-outside_left[c]-outside_right[(c-s)%m])
     counts.append(r)
   assert 2*delta<=refined<=exact<=q//2*boundary,(m,q,labels,A,D,delta,refined,exact,boundary)
   slack=exact-2*delta
   if worst is None or slack<worst:worst=slack
   if delta>0 and slack==0:
    tight+=1
    if witness is None:witness={'A':[i for i in range(n) if A>>i&1],'D':[i for i in range(n) if D>>i&1],'delta':delta,'cost':exact,'boundary':boundary}
 return {'m':m,'q':q,'labels':labels,'all_labels':all_labels,'legal':legal,'positive_surplus':dense,'tight_positive':tight,'minimum_slack':worst,'first_tight':witness}

def main():
 parser=argparse.ArgumentParser()
 parser.add_argument('--output')
 args=parser.parse_args()
 cases=[(2,q,[0,1],None) for q in range(2,6)]
 cases += [(3,2,[0,1,2],None),(3,3,[0,1,5],None),(4,2,[0,1,2,3],None),(4,2,[0,1,6,7],None),(2,6,[0,1],[0,1,5])]
 result=[]
 for m,q,S,allS in cases:
  row=run_case(m,q,S,allS);result.append(row);print(json.dumps(row),flush=True)
 if args.output:Path(args.output).write_text(json.dumps(result,indent=2)+'\n')

if __name__=='__main__':main()
