"""Lazy exact residue geometry. Each blocked model represents a whole finite row-word/gap class."""
import ast,re,sys,collections
from residue_complete import frames,labels,complete
from residue_automaton import possible,automaton
from residue_self import possible_self,DU
from residue_multivar import q,V,D,build,solve,lin,lt,le,add,neg,smt,eq,nt,And
_,_,_,MU,P=automaton()
def values(s,h):
 ans=solve(s+'(get-value ('+' '.join(f'r{i}'for i in range(h))+'))\n')
 if not ans.startswith('sat'):raise RuntimeError(ans[:1000])
 d={int(i):int(a)if a is not None and a!='' else -int(b)for i,a,b in re.findall(r'\(r(\d+)\s+(?:(\d+)|\(-\s+(\d+)\))\)',ans)}
 assert len(d)==h,ans
 return [d[i]for i in range(h)]
def pair_rows(ix,R):
 P=collections.defaultdict(list);S=[]
 for i,k in enumerate(ix):
  t,c=divmod(k,q);d=D[t]
  for j,x in enumerate(V[t]):
   for e in(-1,1):
    s=(d+e*x)//2;a0=c+s if j<2 else -c-d-1+s;sg=1 if j<2 else -1
    r,a=divmod(a0,q);a2=q-1-a;expr=lin(i,sg,r);value=sg*R[i]+r
    if a<a2:P[a].append((expr,value,0))
    elif a>a2:P[a2].append((add(neg(expr),'(- 1)'),-value-1,1))
    else:
     sign=lt(expr,'0')if value<0 else le('0',expr);S.append(sign)
     if value<0:P[a].append((add(neg(expr),'(- 1)'),-value-1,1))
     else:P[a].append((expr,value,0))
 return P,S
def block_class(rows,selfpair=False,signs=()):
 G=collections.defaultdict(list)
 for e,r,k in rows:G[r].append(e)
 A=list(signs)if selfpair else [];last=None;lastval=None
 for r,E in sorted(G.items()):
  e=E[0];A.extend(eq(e,f)for f in E[1:])
  if selfpair and r<DU:A.append(eq(e,smt(r)));continue
  if last is None:
   if not selfpair:last,lastval=e,r;continue
   last,lastval=smt(DU-1),DU-1
  g=r-lastval-1;diff=add(e,neg(last),'(- 1)')
  if g<MU:A.append(eq(diff,smt(g)))
  else:A.extend([le(smt(MU),diff),eq(f'(mod {diff} {P})',smt(g%P))])
  last,lastval=e,r
 return nt(And(A))

ct=collections.Counter()
for l in sys.stdin:
 if not l.startswith('['):continue
 ix=ast.literal_eval(l.split(']')[0]+']');base=build(ix).rsplit('(check-sat)',1)[0];blocks=[];h=len(ix)
 for iteration in range(1000):
  s=base+'\n'.join('(assert '+b+')'for b in blocks)+'\n(check-sat)\n';r=solve(s).splitlines()[0].strip()
  if r!='sat':ct[r]+=1;print(ix,r,'blocked',len(blocks),flush=True);break
  R=values(s,h);rows,signs=pair_rows(ix,R)
  failed=[]
  for c,A in sorted(rows.items(),key=lambda z:len(z[1])):
   selfpair=c==q-1-c;hits=[(r,k)for e,r,k in A]
   if not (possible_self(hits)if selfpair else possible(hits)):
    failed.append(block_class(A,selfpair,signs))
  if not failed:
   hor=[(k//q,2*(q*r+k%q)+D[k//q]+1)for k,r in zip(ix,R)];print('WITNESS',ix,hor,flush=True)
   sys.setrecursionlimit(100000);got=complete(q,(2,4,1,8),(1,3,4,5),hor);print('SCALED',got,flush=True);assert got is not None
   ct['witness']+=1;break
  blocks+=failed
 else:ct['iteration-limit']+=1;print(ix,'LIMIT',len(blocks),flush=True)
print('DONE',ct,file=sys.stderr)
