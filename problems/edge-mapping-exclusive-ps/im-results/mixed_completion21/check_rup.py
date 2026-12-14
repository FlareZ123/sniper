#!/usr/bin/env python3
"""Small independent checker for the positive-hint (RUP-only) LRAT subset.
Deletion records are deliberately ignored: every retained clause is entailed
by the original CNF, so this cannot invalidate the RUP soundness induction.
No external solver library is imported. Rejects RAT hints and malformed input.
"""
import argparse, gzip, hashlib, json, pathlib

def op(path):
 return gzip.open(path,'rt') if str(path).endswith('.gz') else open(path)

def check(cnfpath,proofpath):
 clauses={}; bound=None;expected=None;pending=[];clause_id=0
 with op(cnfpath) as f:
  for ln,line in enumerate(f,1):
   t=line.split()
   if not t or t[0]=='c':continue
   if t[0]=='p':
    if bound is not None or len(t)!=4 or t[1]!='cnf':raise ValueError('bad header')
    bound,expected=map(int,t[2:]);continue
   if bound is None:raise ValueError('clause before header')
   for tok in t:
    x=int(tok)
    if x==0:
     clause_id+=1;clauses[clause_id]=tuple(set(pending));pending=[]
    else:
     if abs(x)>bound:raise ValueError('literal bound')
     pending.append(x)
 if pending or expected!=clause_id:raise ValueError('incomplete CNF')
 ninput=clause_id;nsteps=0;nhints=0;deletions=0;last=clause_id;empty=False
 with op(proofpath) as f:
  for lineno,line in enumerate(f,1):
   t=line.split()
   if not t or t[0]=='c':continue
   ident=int(t[0])
   if len(t)>1 and t[1]=='d':
    if t[-1]!='0':raise ValueError('bad deletion')
    deletions+=1;continue
   if ident<=last or ident in clauses:raise ValueError('nonincreasing addition id')
   data=list(map(int,t[1:]));sep=data.index(0)
   clause=tuple(set(data[:sep]));hints=data[sep+1:]
   if not hints or hints[-1]!=0 or any(h<=0 for h in hints[:-1]):raise ValueError('not positive-hint LRAT')
   if any(abs(x)>bound for x in clause):raise ValueError('new variable')
   assigned=set(-x for x in clause)
   contradiction=any(-x in assigned for x in assigned)
   for h in hints[:-1]:
    if contradiction:break
    if h not in clauses:raise ValueError(f'line {lineno}: missing hint {h}')
    parent=clauses[h];nhints+=1
    if any(x in assigned for x in parent):continue
    remaining=[x for x in parent if -x not in assigned]
    if not remaining:contradiction=True;break
    if len(remaining)!=1:raise ValueError(f'line {lineno}: hint {h} is not unit')
    assigned.add(remaining[0])
   if not contradiction:raise ValueError(f'line {lineno}: RUP does not end in conflict')
   clauses[ident]=clause;last=ident;nsteps+=1
   if not clause:empty=True
 if not empty:raise ValueError('no empty clause proved')
 return {'verified':True,'variables':bound,'input_clauses':ninput,'rup_additions':nsteps,'used_hints':nhints,'ignored_deletion_records':deletions}

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('cnf');p.add_argument('lrat');a=p.parse_args()
 print(json.dumps(check(a.cnf,a.lrat),sort_keys=True))
