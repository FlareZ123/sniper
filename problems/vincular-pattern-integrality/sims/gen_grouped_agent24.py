#!/usr/bin/env python3
"""Generate the Lean arithmetic certificate for Agent24's grouped K2,3 obstruction."""
import itertools as I
from pathlib import Path
import sys
B=[False,True]
def b(x):return str(x).lower()
def app(f,args):return f+' '+' '.join(map(b,args))
def summ(xs):return '('+' + '.join(xs)+')'
def hargs(free):
 return [free.get(i,False)for i in range(8)]
# a b c d p q r s
spec={'lp':([0,1,4],0,4,1),'lq':([0,1,5],1,5,0),'mp':([2,3,4],2,4,3),'mq':([2,3,5],3,5,2),'lr':([0,1,6,7],None,None,None),'mr':([2,3,6,7],None,None,None)}
code=['import Std.Tactic\n','namespace QuarticGroupedAgent24\n','set_option maxHeartbeats 4000000','def diff (a b : Bool) : Nat := if a = b then 0 else 1','def same (a b : Bool) : Nat := if a = b then 1 else 0','def cost (a b c d p q r s : Bool) : Nat :=','  diff a r + diff r c + diff c p + same p a +','  diff b s + diff s d + diff d q + same q b\n','theorem no_grouped_tables','    (lp lq mp mq : Bool → Bool → Bool → Nat)','    (lr mr : Bool → Bool → Bool → Bool → Nat)','    (h : ∀ a b c d p q r s : Bool,','      2 * (lp a b p + lq a b q + mp c d p + mq c d q + lr a b r s + mr c d r s) =','        cost a b c d p q r s) : False := by']

prior=[]
def proof_eq(name,statement,assignments):
 code.append(f'  have {name} : {statement} := by')
 if prior: code.append('    clear '+' '.join(prior))
 for i,x in enumerate(assignments):code.append(f'    have e{i} := '+app('h',x))
 code.append('    simp [cost, diff, same] at '+ ' '.join(f'e{i}'for i in range(len(assignments))))
 code.append('    omega')
 prior.append(name)

sums={};zeros={};rels={}
for f,(inds,x,y,o) in spec.items():
 allapps=[app(f,t)for t in I.product(B,repeat=len(inds))];sums[f]=allapps
 z=[];rr=[]
 if len(inds)==3:
  sign=int(f in ['lp','lq'])
  for ov in B:
   vs=[];zs=[];ass=[]
   for xv,yv in I.product(B,repeat=2):
    m={x:xv,y:yv,o:ov};args=[m[i]for i in inds];ass.append(hargs(m))
    (vs if (xv==yv)==bool(sign) else zs).append(app(f,args))
   name=f'{f}_mix_{int(ov)}';proof_eq(name,f'{summ(vs)} = {summ(zs)} + 1',ass);rr.append(name);z+=zs
 else:
  us=list(I.product(B,repeat=2));z=[app(f,u+u)for u in us]
  for n,(u,v) in enumerate(I.combinations(us,2)):
   ass=[]
   for a,c in [(u,v),(v,u),(u,u),(v,v)]:ass.append(hargs(dict(zip(inds,a+c))))
   name=f'{f}_mix_{n}';hd=sum(a!=b for a,b in zip(u,v));proof_eq(name,f'{app(f,u+v)} + {app(f,v+u)} = {app(f,u+u)} + {app(f,v+v)} + {hd}',ass);rr.append(name)
 zeros[f]=z;rels[f]=rr
 const,fac=(2,2)if len(inds)==3 else (8,4)
 code.append(f'  have {f}_sum : {summ(allapps)} = {fac} * {summ(z)} + {const} := by')
 other=[x for x in prior if x not in rr]
 if other:code.append('    clear '+' '.join(other))
 code.append('    omega')
 prior.append(f'{f}_sum')

assignments=[[a,bv,a,bv,r,s,r,s] for a,bv,r,s in I.product(B,repeat=4)]
proof_eq('budget',f'2 * {summ(sum((sums[f]for f in ["lp","lq","mp","mq"]),[]))} + {summ(sums["lr"]+sums["mr"])} = 32',assignments)
zall=sum(zeros.values(),[])
code.append(f'  have zeros : {summ(zall)} = 0 := by')
code.append('    clear '+' '.join(sum(rels.values(),[])))
code.append('    omega')
clear=[f'{f}_sum'for f in spec]+['budget']+sum(rels.values(),[])
clear.remove('lp_mix_0')
code.append('  clear '+' '.join(clear))
for i,t in enumerate(zall):code.append(f'  have z{i} : {t} = 0 := by omega')
ass=[
 [0,0,0,0,0,1,0,0],[0,0,0,0,1,1,0,0],
 [0,0,0,0,1,0,0,0],[0,0,1,0,1,0,0,0],
 [0,0,1,0,1,1,0,0],[0,0,1,0,1,1,1,0],
 [0,0,0,0,1,1,1,0],[1,0,0,0,1,1,1,0],
]
for i,t in enumerate(ass):code.append(f'  have fin{i} := '+app('h',map(bool,t)))
code.append('  simp [cost, diff, same] at '+' '.join(f'fin{i}'for i in range(len(ass))))
code.append('  omega\n')
code+=['#print axioms no_grouped_tables','end QuarticGroupedAgent24\n']
Path(sys.argv[1] if len(sys.argv)>1 else 'QuarticGroupedAgent24.lean').write_text('\n'.join(code), encoding='utf-8')
