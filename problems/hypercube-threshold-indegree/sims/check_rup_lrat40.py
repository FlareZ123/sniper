"""Independent exact checker for the positive-hint (RUP-only) subset of text LRAT.
It accepts an UNSAT claim only after a checked derivation of the empty clause.
A deletion merely weakens the set of available premises. Negative (RAT) hints
are deliberately unsupported and cause rejection, not silent acceptance.
"""
import sys,hashlib,time

def check(cnf,proof):
 clauses={};nvars=nclauses=None
 with open(cnf) as f:
  for line in f:
   if not line.strip() or line.startswith('c'):continue
   if line.startswith('p '):
    p,kind,n,m=line.split();assert p=='p' and kind=='cnf' and nvars is None
    nvars,nclauses=int(n),int(m);continue
   row=list(map(int,line.split()));assert nvars is not None and row[-1]==0
   c=tuple(row[:-1]);assert all(0<abs(x)<=nvars for x in c) and len(c)==len(set(c))
   assert not any(-x in c for x in c);clauses[len(clauses)+1]=c
 assert len(clauses)==nclauses
 maxid=nclauses;additions=deletions=0
 with open(proof) as f:
  for line in f:
   row=line.split();assert len(row)>=3 and row[-1]=='0'
   idx=int(row[0]);assert idx>=maxid
   if row[1]=='d':
    for key in map(int,row[2:-1]):
     assert key in clauses
     del clauses[key];deletions+=1
    continue
   assert idx>maxid and idx not in clauses
   k=row.index('0',1);c=tuple(map(int,row[1:k]));hints=list(map(int,row[k+1:-1]));assert all(0<abs(x)<=nvars for x in c)
   assert all(x>0 for x in hints)
   # Negate all proposed literals. A conflict using only available clauses is a RUP proof.
   assignment={};conflict=False
   for lit in c:
    v=abs(lit);b=lit<0
    if v in assignment and assignment[v]!=b:conflict=True;break
    assignment[v]=b
   if not conflict:
    for h in hints:
     assert h in clauses
     pending=[];satisfied=False
     for lit in clauses[h]:
      v=abs(lit)
      if v not in assignment:pending.append(lit)
      elif assignment[v]==(lit>0):satisfied=True;break
     if satisfied:continue # skipping a satisfied clause is sound
     if not pending:conflict=True;break
     assert len(pending)==1,(idx,h,pending)
     lit=pending[0];assignment[abs(lit)]=lit>0
   assert conflict,('no RUP conflict',idx)
   maxid=idx;clauses[idx]=c;additions+=1
   if not c:
    return nvars,nclauses,additions,deletions,idx
 raise AssertionError('no checked empty clause')
if __name__=='__main__':
 assert __debug__,'do not disable assertions'
 print('VERIFIED UNSAT',check(sys.argv[1],sys.argv[2]))
