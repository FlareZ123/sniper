import itertools as it, re, json, math, functools
def add(*v):return '(+ '+' '.join(str(x) for x in v)+')' if len(v)>1 else str(v[0])
def sub(x,y):return f'(- {x} {y})'
def neg(x):return f'(- {x})'
def le(x,y):return f'(<= {x} {y})'
def lt(x,y):return f'(< {x} {y})'
def OR(*x):return '(or '+' '.join(x)+')'
def interval(i,j):return (f'l{i}',f'a{i}',f'h{i}0') if j==0 else (f'b{i}',f'u{i}',f'h{i}1')
var=['t','r']+[f'{c}{i}' for i in range(3) for c in 'labu']+[f'h{i}{j}' for i in range(3) for j in range(2)]
clauses=[]
def mn(a,b):return f'(ite (<= {a} {b}) {a} {b})'
def mx(a,b):return f'(ite (<= {a} {b}) {b} {a})'
def length(l,u):return mx(0,add(sub(u,l),1))
windows=[]
def cl(s,tag):clauses.append((tag,s))
cl(le(1,'t'),'tpos');cl(le(add('t','t',2),'r'),'radius')
for i in range(3):
 l,a,h0=interval(i,0);b,u,h1=interval(i,1)
 for e,s in enumerate([le(neg('r'),l),le(l,a),lt(a,b),le(b,u),le(u,'r'),le(0,h0),le(0,h1),le(h0,sub(a,l)),le(h1,sub(u,b)),le(add(add(l,'r'),sub('r',u),sub(sub(b,a),1),h0,h1),'t')]):cl(s,f'base{i}_{e}')
# Forbid odd patterns; all endpoints, full sumset intersection.
for p in it.product(range(2),repeat=3):
 if sum(p)%2==0:continue
 for i in range(3):
  j,k=[v for v in range(3) if v!=i]
  l,u,h=interval(i,p[i]);l1,u1,h1=interval(j,p[j]);l2,u2,h2=interval(k,p[k]);H=add(h1,h2)
  for v,a in enumerate((l,u)):
   # length <= H for all forbidden endpoint windows
   cl(OR(le(add(sub(u1,l1),1),H),le(add(sub(u2,l2),1),H),le(add(neg(a),neg(l1),neg(l2),1),H),le(add(a,u1,u2,1),H)),f'p{"".join(map(str,p))}_{i}_{v}')
   L=mx(l1,sub(neg(a),u2));U=mn(u1,sub(neg(a),l2));N=length(L,U)
   windows.append((f'{"".join(map(str,p))}_{i}_{v}',N,{(j,p[j]):(L,U,h1),(k,p[k]):(sub(neg(a),U),sub(neg(a),L),h2)}))
  H=add(h,h1,h2)
  cl(OR(le(add(sub(u,l),1),H),le(add(sub(u1,l1),sub(u2,l2),1),H),le(add(neg(l),neg(l1),neg(l2),1),H),le(add(u,u1,u2,1),H)),f'p{"".join(map(str,p))}_{i}_s')

for (n1,N1,W1),(n2,N2,W2) in it.combinations(windows,2):
 if not W1.keys()&W2.keys():continue
 rhs=[]
 for key in W1.keys()|W2.keys():
  if key in W1 and key in W2:
   l,u,h=W1[key];l2,u2,_=W2[key]
   rhs += [h,mn(h,length(mx(l,l2),mn(u,u2)))]
  else:rhs.append((W1.get(key) or W2[key])[2])
 cl(le(add(N1,N2),add(*rhs)),f'joint_{n1}_{n2}')

CORE=['radius', 'base0_0', 'base0_2', 'base0_4', 'base0_5', 'base0_9', 'base1_0', 'base1_2', 'base1_4', 'base1_5', 'base1_6', 'base1_9', 'base2_0', 'base2_2', 'base2_4', 'base2_5', 'base2_6', 'base2_9', 'p001_2_s', 'p010_1_s', 'p100_0_1', 'p111_0_0', 'joint_001_1_1_111_1_0', 'joint_100_0_1_100_2_1', 'joint_100_2_1_111_2_0', 'joint_111_1_1_111_2_0']
raw={"vars":var,"clauses":[(k,dict(clauses)[k]) for k in CORE]}

vs=list(raw["vars"])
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
def add(a,b):
 c=dict(a)
 for k,v in b.items():c[k]=c.get(k,0)+v
 return {k:v for k,v in c.items() if v}
def neg(a):return {k:-v for k,v in a.items()}
def sub(a,b):return add(a,neg(b))
def key(a):return tuple(sorted(a.items()))
def normalize(a):
 c=a.get('',0);d=functools.reduce(math.gcd,[abs(v) for k,v in a.items() if k],0)
 if not d:return (('' ,int(c>0)),) if c>0 else ()
 b={k:v//d for k,v in a.items() if k};c=-((-c)//d)
 if c:b['']=c
 return key(b)
def opposite(a):return normalize(add(neg(dict(a)),{'':1}))
A=[]; idx={}; clauses=[];orig=[];aux={}
def atom(a):
 a=normalize(a);o=opposite(a)
 if a in idx:return idx[a]
 if o in idx:return -idx[o]
 A.append(a);idx[a]=len(A);return len(A)
def le(a,b):return atom(sub(a,b))
def cl(lits,tag):
 l=tuple(dict.fromkeys(lits))
 if any(-x in l for x in l):return
 clauses.append(l);orig.append(tag)
def lin(x):
 if isinstance(x,str):return {'':int(x)} if x.lstrip('-').isdigit() else {x:1}
 op,*v=x
 if op=='+':return functools.reduce(add,map(lin,v),{})
 if op=='-':return neg(lin(v[0])) if len(v)==1 else sub(lin(v[0]),lin(v[1]))
 if op=='ite':
  p,a,b=v
  if p==['<=',a,b]:typ='min'
  elif p==['<=',b,a]:typ='max'
  else:raise ValueError(x)
  aa,bb=lin(a),lin(b);k=(typ,tuple(sorted([key(aa),key(bb)])))
  if k in aux:return {aux[k]:1}
  name=f'v{len(aux)}';aux[k]=name;vs.append(name);c={name:1}
  if typ=='min':
   cl([le(c,aa)],('aux',name,typ,0));cl([le(c,bb)],('aux',name,typ,1));cl([le(aa,c),le(bb,c)],('aux',name,typ,2))
  else:
   cl([le(aa,c)],('aux',name,typ,0));cl([le(bb,c)],('aux',name,typ,1));cl([le(c,aa),le(c,bb)],('aux',name,typ,2))
  return c
 raise ValueError(x)
def at(x):
 op,a,b=x
 if op=='<=':return le(lin(a),lin(b))
 if op=='<':return le(add(lin(a),{'':1}),lin(b))
 raise ValueError(x)
for name,c in raw['clauses']:
 x=parse(c);cl([at(y) for y in x[1:]] if x[0]=='or' else [at(x)],('input',name))

model={"vars":vs,"atoms":A,"clauses":clauses,"orig":orig,"base":[c[0] for c in clauses if len(c)==1],"aux":[(k,n) for k,n in aux.items()]}
