#!/usr/bin/env python3
"""Generate ordinary kernel-checkable Lean 4 proof of the unbounded two-block window contradiction.
No external solver is used. The stored LRAT must be a pure RUP proof; every
arithmetic conflict is checked with omega, and each RUP hint is an explicit
proof term. The final theorem exposes the 26 original interval assumptions.
Usage: python ordered_two_block_lean91.py /tmp/OrderedTwoBlock91.lean
"""
import json,sys,re,functools
from pathlib import Path
from ordered_two_block_model91 import model,raw
ROOT=Path(__file__).resolve().parent
j=dict(model,selected=json.loads((ROOT/'ordered_two_block_cert91.json').read_text()))
A=j['atoms'];vs=j['vars'];base=j['clauses'];selected=j['selected'];cnf=base+[x['clause'] for x in selected]
def lin(a):
 return '('+' + '.join((str(v) if not k else k if v==1 else f'(-{k})' if v==-1 else f'({v} * {k})') for k,v in a)+')' if a else '0'
def atom(x):return f'({lin(A[abs(x)-1])} ≤ 0)'
def lit(x,arith=False):
 p=atom(x) if arith else f'p{abs(x)}'
 return p if x>0 else f'(¬ {p})'
def clause(c,arith=False):return 'False' if not c else '('+' ∨ '.join(lit(x,arith) for x in c)+')'
def vars_for(ls):return [v for v in vs if any(v==k for x in ls for k,c in A[abs(x)-1])]
def inj(c,i,h):
 e=h if i==len(c)-1 else f'Or.inl ({h})'
 for k in range(i):e=f'Or.inr ({e})'
 return e
def falsify(c,name,ar=False):
 # proof of clause by assuming negation of it, derive all complements
 if not c:return []
 o=['  apply Classical.byContradiction','  intro hn']
 for i,x in enumerate(c):
  e=inj(c,i,'hh')
  if x>0:o.append(f'  have {name(i)} : {lit(-x,ar)} := fun hh => hn ({e})')
  else:o.append(f'  have {name(i)} : {lit(-x,ar)} := Classical.byContradiction (fun hh => hn ({e}))')
 return o
def contradiction(x,falseproof,trueproof):
 # x false, falseproof : lit(-x), trueproof : lit(x)
 return f'({falseproof} {trueproof})' if x>0 else f'({trueproof} {falseproof})'
def or_elim(c,p,expr):
 if len(c)==1:return expr(c[0],p)
 return f'Or.elim {p} (fun q => {expr(c[0],"q")}) (fun qrest => {or_elim(c[1:],"qrest",expr)})'
# RUP replay; verify every propagation and final conflict independently.
db={i+1:c for i,c in enumerate(cnf)};adds=[]
for row in (ROOT/"ordered_two_block91.lrat").read_text().splitlines():
 a=row.split();idx=int(a[0]);
 if a[1]=='d':
  for x in a[2:-1]:db.pop(int(x),None)
  continue
 a=list(map(int,a));z=a.index(0);c=a[1:z];hints=a[z+1:-1];assert all(h>0 for h in hints)
 assigned={-x:f'n{i}' for i,x in enumerate(c)};steps=[]
 for q,h in enumerate(hints):
  d=db[h];assert not any(x in assigned for x in d),(idx,h,'satisfied hint')
  un=[x for x in d if -x not in assigned];assert len(un)<=1,(idx,h,un)
  steps.append((h,d,dict(assigned),un))
  if not un:assert q==len(hints)-1;break
  assigned[un[0]]=f'u{q}'
 else:raise ValueError(('no conflict',idx))
 db[idx]=c;adds.append((idx,c,steps))
assert adds[-1][1]==[]
out=['import Std','set_option maxHeartbeats 0','set_option linter.unusedVariables false','set_option maxRecDepth 100000','namespace OrderedTwoBlock91','-- Arithmetic conflicts, each checked by omega.']
for i,d in enumerate(selected,len(base)+1):
 conf=d['conflict'];vv=vars_for(conf)
 out.append(f'private theorem th{i} ({" ".join(vv)} : Int)')
 out.extend(f'    (qh{k} : {lit(x,True)})' for k,x in enumerate(conf))
 out.append('    : False := by omega')
 # prove learned clause from base premises and local assumption complements
 c=d['clause'];b=[x for x in conf if x in j['base']]
 v=vars_for(c+b);assert set(v)==set(vv) or set(vv)<=set(v)
 out.append(f'private theorem learn{i} ({" ".join(v)} : Int)')
 out.extend(f'    (qb{k} : {lit(x,True)})' for k,x in enumerate(b))
 out.append(f'    : {clause(c,True)} := by')
 out+=falsify(c,lambda k:f'n{k}',True)
 out.append(f'  exact th{i} '+ ' '.join(vv+[f'qb{b.index(x)}' if x in b else f'n{c.index(-x)}' for x in conf]))
# Local RUP lemmas in abstract propositions.
for idx,c,steps in adds:
 used=sorted({abs(x) for x in c}|{abs(x) for _,d,_,_ in steps for x in d});
 hs=list(dict.fromkeys(h for h,_,_,_ in steps));cl={h:d for h,d,_,_ in steps}
 out.append(f'private theorem rup{idx} ({" ".join("p"+str(x) for x in used)} : Prop)')
 out.extend(f'    (c{h} : {clause(cl[h])})' for h in hs)
 out.append(f'    : {clause(c)} := by')
 out+=falsify(c,lambda k:f'n{k}')
 for q,(h,d,assigned,un) in enumerate(steps):
  if not d:e=f'c{h}'
  else:
   def expr(x,p):
    if un and x==un[0]:return p
    return contradiction(x,assigned[-x],p) if not un else f'False.elim ({contradiction(x,assigned[-x],p)})'
   e=or_elim(d,f'c{h}',expr)
  if un:out.append(f'  have u{q} : {lit(un[0])} := {e}')
  else:out.append('  exact '+e)
# Flattened theorem composed from local lemmas.
out.append(f'private theorem flat ({" ".join(vs)} : Int)')
out.extend(f'    (c{i} : {clause(c,True)})' for i,c in enumerate(base,1))
out.append('    : False := by')
unit={c[0]:i for i,c in enumerate(base,1) if len(c)==1}
for i,d in enumerate(selected,len(base)+1):
 b=[x for x in d['conflict'] if x in j['base']];v=vars_for(d['clause']+b)
 out.append(f'  have c{i} : {clause(d["clause"],True)} := learn{i} '+ ' '.join(v+[f'c{unit[x]}' for x in b]))
for idx,c,steps in adds:
 used=sorted({abs(x) for x in c}|{abs(x) for _,d,_,_ in steps for x in d});hs=list(dict.fromkeys(h for h,_,_,_ in steps))
 out.append((f'  have c{idx} : {clause(c,True)} :=' if c else '  exact')+f' rup{idx} '+' '.join([atom(x) for x in used]+[f'c{h}' for h in hs]))
out+=['#print axioms flat','end OrderedTwoBlock91']

flat="\n".join(out)+"\n"
def linstr(a):
 return '('+' + '.join((str(v) if not k else k if v==1 else f'(-{k})' if v==-1 else f'({v} * {k})') for k,v in a if v)+')' if any(v for k,v in a) else '0'
def atom(x):return f'({linstr(A[abs(x)-1])} ≤ 0)'
def lit(x):return atom(x) if x>0 else f'(¬ {atom(x)})'
def clause(c):return 'False' if not c else '('+' ∨ '.join(lit(x) for x in c)+')'
def vars_for(ls):return [v for v in vs if any(v==k for a in ls for k,c in a)]
def parse(s):
 tokens=re.findall(r'\(|\)|[^\s()]+',s);i=0
 def p():
  nonlocal i
  x=tokens[i];i+=1
  if x!='(':return x
  a=[]
  while tokens[i]!=')':a.append(p())
  i+=1;return a
 return p()
def lean(a):
 if isinstance(a,str):return a
 op,*v=a
 if op=='ite':
  p,x,y=v
  if p==['<=',x,y]:return f'(min {lean(x)} {lean(y)})'
  if p==['<=',y,x]:return f'(max {lean(x)} {lean(y)})'
  raise ValueError(a)
 if op=='-' and len(v)==1:return f'(-{lean(v[0])})'
 ops={'+':'+','-':'-','<=':'≤','<':'<','or':'∨','and':'∧'}
 return '('+(' '+ops[op]+' ').join(map(lean,v))+')'
def add(a,b):
 c=dict(a)
 for k,v in b:c[k]=c.get(k,0)+v
 return tuple(sorted((k,v) for k,v in c.items() if v))
def neg(a):return tuple((k,-v) for k,v in a)
def key(x):return tuple(map(tuple,x))
aux={(a[0],tuple(key(b) for b in a[1])):v for a,v in j['aux']}
aux_by={v:k for k,v in aux.items()}
pre=['private theorem congrTwo {α β γ : Sort _} (f : α → β → γ) {a a\' : α} {b b\' : β} (ha : a = a\') (hb : b = b\') : f a b = f a\' b\' := by cases ha; cases hb; rfl']
body=[];cnt=0;ecache={}
def mk_norm(a,b,left,output):
 global cnt
 if left==output:return 'rfl'
 v=vars_for([a,b]);name=f'norm{cnt}';cnt+=1
 pre.append(f'private theorem {name} ({" ".join(v)} : Int) : {left} = {output} := by omega' if v else f'private theorem {name} : ({left} : Int) = {output} := by omega')
 return ' '.join([name]+v)
def flatten(x):
 # returns coefficient tuple, raw equality proof. memoize to avoid repeated subterms.
 k=repr(x)
 if k in ecache:return ecache[k]
 if isinstance(x,str):
  a=(("",int(x)),) if x.lstrip('-').isdigit() else ((x,1),)
  return a,'rfl'
 op,*v=x
 if op=='ite':
  p,a,b=v;typ='min' if p==['<=',a,b] else 'max';assert p in (['<=',a,b],['<=',b,a]);aa,pa=flatten(a);bb,pb=flatten(b)
  ab=tuple(sorted((aa,bb)));vv=aux[typ,ab];out=((vv,1),)
  normproof='rfl' if (aa,bb)==ab else f'(Int.{typ}_comm {linstr(aa)} {linstr(bb)})'
  proof=f'Eq.trans (congrTwo (fun x y : Int => {typ} x y) ({pa}) ({pb})) ({normproof})'
 elif op=='-' and len(v)==1:
  aa,pa=flatten(v[0]);out=neg(aa);left=f'(-{linstr(aa)})';norm=mk_norm(aa,(),left,linstr(out));proof=f'Eq.trans (congrArg (fun x : Int => -x) ({pa})) ({norm})'
 elif op in ['+','-']:
  assert op=='+' or len(v)==2
  aa,pa=flatten(v[0]);rr=lean(v[0]);out=aa;proof=pa
  for b in v[1:]:
   bb,pb=flatten(b);new=add(out,bb if op=='+' else neg(bb));left=f'({linstr(out)} {op} {linstr(bb)})';norm=mk_norm(out,bb,left,linstr(new))
   proof=f'Eq.trans (congrTwo (fun x y : Int => x {op} y) ({proof}) ({pb})) ({norm})';out=new
 else:raise ValueError(x)
 name=f'e{len(ecache)}';body.append(f'  have {name} : ({lean(x)} : Int) = {linstr(out)} := {proof}')
 ecache[k]=out,name
 return out,name
for (typ,ab),v in aux.items():
 a,b=ab;body.append(f'  let {v} : Int := {typ} {linstr(a)} {linstr(b)}')
# generate input hypotheses in original unflattened syntax and prove flattening.
for idx,(c,tag) in enumerate(zip(base,j['orig']),1):
 if tag[0]=='aux':
  _,v,typ,_=tag;a,b=aux_by[v][1];vv=vars_for([a,b,((v,1),)]+[A[abs(x)-1] for x in c]);name=f'auxProof{idx}'
  pre.append(f'private theorem {name} ({" ".join(vv)} : Int) (hv : {v} = {typ} {linstr(a)} {linstr(b)}) : {clause(c)} := by rw [hv]; omega')
  body.append(f'  have c{idx} : {clause(c)} := {name} '+ ' '.join(vv)+ ' rfl')
  continue
 name=tag[1];ast=parse(dict(raw['clauses'])[name]);items=ast[1:] if ast[0]=='or' else [ast];assert len(items)==len(c)
 funcs=[]
 for ii,(p,x) in enumerate(zip(items,c)):
  op,a,b=p;aa,ea=flatten(a);bb,eb=flatten(b);s='≤' if op=='<=' else '<';vv=vars_for([aa,bb,A[abs(x)-1]]);nm=f'inputProof{idx}_{ii}'
  pre.append(f'private theorem {nm} ({" ".join(vv)} : Int) (hh : {linstr(aa)} {s} {linstr(bb)}) : {lit(x)} := by omega')
  funcs.append(f'(fun hh => {nm} '+ ' '.join(vv)+f' (Eq.mp (congrTwo (fun x y : Int => x {s} y) ({ea}) ({eb})) hh))')
 def mapor(f,h):
  if len(f)==1:return f'{f[0]} {h}'
  return f'Or.elim {h} (fun q => Or.inl ({f[0]} q)) (fun qs => Or.inr ({mapor(f[1:],"qs")}))'
 body.append(f'  have c{idx} : {clause(c)} := {mapor(funcs,name)}')
body.append('  exact flat '+' '.join(vs+[f'c{i}' for i in range(1,len(base)+1)]))
head=['-- Bridge from unflattened interval inequalities to checked propositional clauses.']+pre+[f'theorem exclusion ({" ".join(raw["vars"])} : Int)']+[f'    ({k} : {lean(parse(s))})' for k,s in raw['clauses']]+['    : False := by']
bridge='\n'.join(head+body+['#print axioms exclusion'])+'\n'

Path(sys.argv[1] if len(sys.argv)>1 else "OrderedTwoBlock91.lean").write_text(flat.replace("end OrderedTwoBlock91",bridge+"end OrderedTwoBlock91"))
