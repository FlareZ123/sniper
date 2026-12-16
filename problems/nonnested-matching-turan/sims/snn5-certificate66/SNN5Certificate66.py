#!/usr/bin/env python3
"""Pure-integer independent checker for the three unbounded SNN5 obstructions.
Usage: python SNN5Certificate66.py [certificate_directory]
Certificate files cert-1.b64, cert-2.b64, cert-A.b64 are zlib-compressed JSON.
No solver or third-party library is used. Each added theory clause is checked
by a negative cycle in its falsifying difference inequalities; each Boolean
clause is checked by reverse unit propagation from prior clauses.
"""
import base64, collections, hashlib, json, pathlib, re, sys, zlib
from functools import lru_cache

# All rank subscripts are zero-based; c1,...,c4 are the centers.
STARS = {'1': [(1,1),(2,1),(3,3),(4,3),(2,2),(3,2),(2,3),(3,1)],
         '2': [(1,1),(2,1),(3,3),(4,3)],
         'A': [(1,1),(2,1),(3,3),(4,3)]}
WITNESSES = {
'1': '''c1L4 s0_0_5
s0_0_5 s0_1_6
s0_0_5 c1R3
s4_0_4 s0_0_5 s0_1_6 s0_2_7 s0_3_8
s4_2_7 c2R4 c3R4
c2L4 c3L4 s4_2_7 s4_3_8
c1L4 s4_0_4
s4_0_5 s4_1_6 s4_2_7 s4_3_8
c2L4 c3L4 s4_1_6 s4_2_7''',
'2': '''s2_0_5 s2_1_6 s2_2_7 s2_3_8
c4L2 s3_3_8
s2_0_5 s2_1_6 s2_2_7 c3R4
s3_2_7 s3_3_8
s2_4_8 c4R4
s3_3_8 c4R4
c3L4 c2R3 s2_1_6
c3L4 c2R3 s2_2_7
s3_0_5 s3_1_6 s3_2_7 s3_3_8 s2_4_8''',
'A': '''s0_1_6 s0_2_7
s0_1_6 c1R4
c3L2 s2_2_7
s3_2_7 s3_3_8
s1_0_5 s1_1_6 s1_2_7
c1L4 s0_0_5
s0_0_5 c1R4
s1_1_6 c2R4
s2_4_8 c4R4
s1_0_5 s1_1_6 s1_2_7 s1_3_8
s2_0_4 s2_1_5 s2_2_7 s2_3_8
s2_0_5 s2_1_6 s2_2_7 s2_3_8
s3_3_8 c4R4
c2L4 s1_2_6 s1_3_7
c2L4 s1_1_6 s1_2_7 s1_3_8
c1L4 s1_0_4
s1_0_4 s0_0_5 s0_1_6 s0_2_7 s0_3_8
s1_0_4 s0_1_5 s0_2_6 s0_3_7 s0_4_8
c3L2 s2_1_6
s3_0_5 s3_1_6 s3_2_7 s3_3_8 s2_4_8
c4L2 s3_3_8
s3_0_4 s3_1_5 s3_2_6 s3_3_7 s2_4_8
s2_1_5 s2_2_7 c3R4
s2_1_6 s2_2_7 c3R4
s2_0_5 s2_1_6 s2_2_7 c3R4
s2_0_4 s2_1_5 s2_2_6 s1_3_7 s1_4_8'''}

# Raw formula constructors. Terms and formulae are SMT-style tuples.
def add(x,d): return x if not d else ('+',x,str(d)) if d>0 else ('-',x,str(-d))
def lt(x,y): return ('<',x,y)
def le(x,y): return ('<=',x,y)
def eq(x,y): return ('=',x,y)
def AND(xs): return ('and',*xs) if len(xs)>1 else xs[0] if xs else 'true'
def OR(xs): return ('or',*xs) if len(xs)>1 else xs[0] if xs else 'false'
def NOT(x): return ('not',x)
def capbad(q,x,y): return AND([NOT(AND([le(x,f'c{i}'),le(f'c{i+q-1}',y)])) for i in range(1,6-q)])
def crossbad(es):
 return AND([e[2] for e in es]+[lt(e[0],f[0]) for e,f in zip(es,es[1:])]+[lt(e[1],f[1]) for e,f in zip(es,es[1:])]+[lt(es[-1][0],es[0][1]),capbad(len(es),es[0][0],es[-1][1])])

def raw_system(mode):
 V=['n']+[f'c{i}' for i in range(1,5)]
 A=[le('1','n'),le(add('c4',4),'n'),le('5','c1')]
 for i in range(1,4):A.append(le(add(f'c{i}',5),f'c{i+1}') if mode=='A' or i!=2 else eq(f'c{i+1}',add(f'c{i}',int(mode))))
 if mode=='A':V+=['ex','ey'];A += [le('1','ex'),le('ey','n'),lt(add('ex',4),'ey')]
 E={}
 for i in range(1,5):
  c=f'c{i}'
  for d in range(1,5):E[f'{c}L{d}']=(add(c,-d),c,'true');E[f'{c}R{d}']=(c,add(c,d),'true')
 used=set(re.findall(r's\d+_',WITNESSES[mode]))
 for si,(i,v) in enumerate(STARS[mode]):
  if f's{si}_' not in used:continue
  s=[f's{si}_{j}' for j in range(9)];V+=s;A.extend([le('1',s[0]),le(s[-1],'n')]);A.extend(lt(x,y) for x,y in zip(s,s[1:]))
  A.append(OR([AND([eq(s[j+t],add(f'c{i}',v-4+t)) for t in range(5)]) for j in range(5)]))
  for gap in (4,5):
   for j in range(9-gap):
    x,y=s[j],s[j+gap];a=lt(add(x,4),y) if gap==4 else 'true'
    if mode=='A':a=AND([a,NOT(AND([eq(x,'ex'),eq(y,'ey')]))])
    E[f's{si}_{j}_{j+gap}']=(x,y,a)
 W=[NOT(crossbad([E[e] for e in row.split()])) for row in WITNESSES[mode].splitlines()]
 return V,A,W

# Canonical exact integer difference atom: x-y <= c, with x<y in
# lexicographic order (symbol "0" means integer zero). The opposite
# orientation is expressed by the negation of the complementary atom.
@lru_cache(None)
def lin(t):
 if isinstance(t,str):
  try:return (),int(t)
  except ValueError:return ((t,1),),0
 op,*a=t;assert op in ('+','-');m=collections.Counter();c=0
 for i,s in enumerate(a):
  x,y=lin(s);k=1 if op=='+' or len(a)>1 and i==0 else -1
  for v,n in x:m[v]+=k*n
  c+=k*y
 return tuple(sorted((v,n) for v,n in m.items() if n)),c

def neg(a):
 if a is True:return False
 if a is False:return True
 if a[0]=='not':return a[1]
 return ('not',a)
def mk(op,A):
 unit=op=='and';absorb=not unit;S=set()
 for a in A:
  if a is absorb:return absorb
  if a is unit:continue
  if a[0]==op:S.update(a[1:])
  else:S.add(a)
 if any(neg(a) in S for a in S):return absorb
 if not S:return unit
 if len(S)==1:return next(iter(S))
 return (op,*sorted(S,key=repr))
def leq(x,y,delta=0):
 a,c=lin(('-',x,y));c=-c+delta
 if not a:return 0<=c
 pos=[v for v,n in a if n==1];nv=[v for v,n in a if n==-1];assert len(pos)<=1 and len(nv)<=1 and len(pos)+len(nv)==len(a)
 p=pos[0] if pos else '0';q=nv[0] if nv else '0'
 if p<q:return ('atom',p,q,c)
 return neg(('atom',q,p,-c-1))
@lru_cache(None)
def norm(t):
 if t=='true':return True
 if t=='false':return False
 op,*a=t
 if op=='not':return neg(norm(a[0]))
 if op in ('and','or'):return mk(op,[norm(x) for x in a])
 if op in ('<','<='):return leq(a[0],a[1],-1 if op=='<' else 0)
 if op=='=':return mk('and',[leq(a[0],a[1]),leq(a[1],a[0])])
 raise ValueError(t)

def binary(f):
 if isinstance(f,bool) or f[0]=='atom':return f
 if f[0]=='not':return ('not',binary(f[1]))
 a=list(map(binary,f[1:]));assert len(a)>=2;h=a[-1]
 for x in a[-2::-1]:h=(f[0],x,h)
 return h

def cnf_system(mode):
 V,A,W=raw_system(mode);F=[norm(x) for x in A+W]
 clauses=[];origin=[];ids={};back=[None];nodes={}
 def addcl(C,why):clauses.append(C);origin.append(why)
 def lit(f):
  if isinstance(f,tuple) and f[0]=='not':return -lit(f[1])
  if f in ids:return ids[f]
  k=len(back);ids[f]=k;back.append(f)
  if f is True:addcl([k],['true',k])
  elif f is False:addcl([-k],['false',k])
  elif f[0] in ('and','or'):
   a,b=lit(f[1]),lit(f[2]);nodes[k]=(f[0],a,b)
   if f[0]=='and':addcl([-k,a],['and1',k,a,b]);addcl([-k,b],['and2',k,a,b]);addcl([k,-a,-b],['and3',k,a,b])
   else:addcl([k,-a],['or1',k,a,b]);addcl([k,-b],['or2',k,a,b]);addcl([-k,a,b],['or3',k,a,b])
  return k
 for i,f in enumerate(F):addcl([lit(binary(f))],['hyp',i])
 return dict(V=V,A=A,W=W,F=F,back=back,nodes=nodes,clauses=clauses,origin=origin)

# If all literals of a theory clause are false, their difference constraints
# must contain a negative cycle. Bellman-Ford from a zero super-source is exact.
def check_cycle(C,back):
 edges=[];names=set()
 for l in C:
  assert type(l) is int and 0<abs(l)<len(back)
  f=back[abs(l)];assert isinstance(f,tuple) and f[0]=='atom'
  _,p,q,c=f
  if l>0:u,v,w=p,q,-c-1
  else:u,v,w=q,p,c
  edges.append((u,v,w));names.update((u,v))
 dist={x:0 for x in names}
 for _ in names:
  change=False
  for u,v,w in edges:
   if dist[v]>dist[u]+w:dist[v]=dist[u]+w;change=True
  if not change:return False
 return bool(names)

def check_rup(C,hints,db,nvars):
 assert all(type(l) is int and 0<abs(l)<=nvars for l in C)
 assert all(type(j) is int and 1<=j<=len(db) for j in hints)
 s={-l for l in C}
 if any(-l in s for l in s):return True
 for j in hints:
  H=db[j-1]
  if any(l in s for l in H):continue
  U={l for l in H if -l not in s}
  if not U:return True
  if len(U)!=1:return False
  s.update(U)
 return False

def verify(mode,path):
 d=cnf_system(mode);db=d['clauses'];nvars=len(d['back'])-1;base=len(db)
 raw=zlib.decompress(base64.b64decode(path.read_bytes(),validate=False));cert=json.loads(raw)
 for i,C in enumerate(cert['cycles']):
  if not check_cycle(C,d['back']):raise ValueError((mode,'bad integer clause',i))
  db.append(C);d['origin'].append(['cycle'])
 for i,(C,H) in enumerate(cert['rup']):
  if not check_rup(C,H,db,nvars):raise ValueError((mode,'bad RUP',i))
  db.append(C)
 if not cert['rup'] or cert['rup'][-1][0]!=[]:raise ValueError('no final contradiction')
 print(mode,'PASS',nvars,'variables',base,'base clauses',len(cert['cycles']),'negative cycles',len(cert['rup']),'RUP steps','SHA256',hashlib.sha256(raw).hexdigest())
 return d,cert
if __name__=='__main__':
 root=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path(__file__).parent
 for m in ('1','2','A'):verify(m,root/f'cert-{m}.b64')
