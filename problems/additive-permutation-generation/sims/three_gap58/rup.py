"""Turn the pure Boolean part into CNF, replay a RUP-only LRAT certificate,
then emit an explicit Lean proof (no native evaluation)."""
import os,subprocess,tempfile
class CNF:
 def __init__(self,C,lems):
  self.C=C;self.lems=lems;self.names=[f'u{i}' for i in range(len(C.atoms))]+C.props;self.n=len(self.names);self.props={n:i+1 for i,n in enumerate(self.names)};self.gates={};self.gatelist=[];self.clauses=[];self.kinds=[]
  for i,f in enumerate(C.base+lems):
   v=self.form(f)
   if v is True:continue
   if v is False:self.add([],('base',i))
   else:self.add([v],('base',i))
 def add(self,c,kind):self.clauses.append(c);self.kinds.append(kind)
 def gate(self,op,a,b):
  if (op,a,b) in self.gates:return self.gates[(op,a,b)]
  self.n+=1;v=self.n;self.gates[(op,a,b)]=v;self.gatelist.append((v,op,a,b))
  cc=[[-v,a],[-v,b],[v,-a,-b]] if op=='and' else [[v,-a],[v,-b],[-v,a,b]]
  for i,c in enumerate(cc):self.add(c,('gate',v,i))
  return v
 def form(self,f):
  if type(f) is bool:return f
  if type(f) is int:return f+1
  if type(f) is str:return self.props[f]
  if f[0]=='not':
   a=self.form(f[1]);return not a if type(a) is bool else -a
  vs=[self.form(x) for x in f[1:]]
  # Compiler simplifies constants. Still handle defensively.
  op=f[0];unit=op=='and';zero=not unit
  if any(v is zero for v in vs):return zero
  vs=[v for v in vs if v is not unit]
  if not vs:return unit
  a=vs[0]
  for b in vs[1:]:a=self.gate(op,a,b)
  return a
 def dimacs(self):return f'p cnf {self.n} {len(self.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.clauses)
 def solve(self,cadical):
  with tempfile.TemporaryDirectory() as td:
   ip=td+'/input.cnf';op=td+'/proof.lrat';open(ip,'w').write(self.dimacs())
   p=subprocess.run([cadical,'--lrat','--no-binary',ip,op],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=60)
   if p.returncode!=20:raise RuntimeError(('cadical',p.returncode,p.stdout[-1000:]))
   return open(op).read()
 def lit(self,l):return f'v{abs(l)}'
 def false_type(self,l):return f'{self.lit(l)} = '+('false' if l>0 else 'true')
 def true_type(self,l):return self.false_type(-l)
 def clause_type(self,c):return ' → '.join([f'({self.false_type(l)})' for l in c]+['False'])
 def replay(self,lrat,emit=False):
  # Strict independent RUP-only verifier. A deletion is allowed only for a
  # known active clause. Every addition must be certified by a unit chain.
  db={i+1:c for i,c in enumerate(self.clauses)};out=[];count=0
  for line in lrat.splitlines():
   toks=line.split()
   if not toks or toks[0]=='c':continue
   k=int(toks[0])
   if toks[1]=='d':
    for j in map(int,toks[2:-1]):db.pop(j,None)
    assert toks[-1]=='0';continue
   z=toks.index('0',1);c=list(map(int,toks[1:z]));hints=list(map(int,toks[z+1:-1]));assert toks[-1]=='0';assert k not in db;assert all(0<abs(l)<=self.n for l in c)
   val={};steps=[];conflict=None
   for j,l in enumerate(c):
    if l in val:conflict=f'clash {self.lit(l)} {val[l]} a{j}' if l>0 else f'clash {self.lit(l)} a{j} {val[l]}';break
    val[-l]=f'a{j}'
   if conflict is None:
    for j in hints:
     assert j>0 and j in db,('non-RUP or missing hint',k,j)
     cc=db[j];unknown=[l for l in cc if -l not in val]
     if any(l in val for l in cc):raise ValueError(('satisfied hint',k,j,cc))
     assert len(unknown)<=1,('not unit',k,j,len(unknown))
     if not unknown:
      conflict=' '.join([f'c{j}']+[val[-l] for l in cc]);break
     l=unknown[0];name=f'vproof{len(steps)}';term=' '.join([f'c{j}']+['h' if w==l else val[-w] for w in cc]);steps.append(f'  have {name} : {self.true_type(l)} := must{"True" if l>0 else "False"} {self.lit(l)} (fun h => {term})');val[l]=name
   assert conflict is not None,('no conflict',k)
   db[k]=c;count+=1
   if emit:
    out.append(f'  have c{k} : {self.clause_type(c)} := by')
    if c:out.append('    intro '+' '.join(f'a{j}' for j in range(len(c))))
    out.extend('  '+s for s in steps);out.append('    exact '+conflict)
   if not c:
    if emit:out.append(f'  exact c{k}')
    return out,count
  raise ValueError('proof never derives empty clause')
