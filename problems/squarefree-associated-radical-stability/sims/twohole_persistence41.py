"""Exact certificate: seven-coordinate patterns with exactly two C holes persist.
Run: python twohole_persistence41.py modules.jsonl
Input is stdout of hole_modules41.py on the complete six-hole seed table.
Requires libisl.so.23; no floating point or finite-power cutoff.
"""
import ctypes as C,sys,json,itertools,collections,functools,time
lib=C.CDLL('libisl.so.23');P=C.c_void_p;I=C.c_int;S=C.c_char_p
def bind(n,r,*a):
 f=getattr(lib,n);f.restype=r;f.argtypes=a;return f
ctx=bind('isl_ctx_alloc',P)();read=bind('isl_set_read_from_str',P,P,S);copy=bind('isl_set_copy',P,P);free=bind('isl_set_free',P,P);tos=bind('isl_set_to_str',P,P);lf=C.CDLL(None);lf.free.argtypes=[P]
inter=bind('isl_set_intersect',P,P,P);sub=bind('isl_set_subtract',P,P,P);uni=bind('isl_set_union',P,P,P);proj=bind('isl_set_project_out',P,P,I,C.c_uint,C.c_uint);coal=bind('isl_set_coalesce',P,P);empty=bind('isl_set_is_empty',I,P);subset=bind('isl_set_is_subset',I,P,P);dim=bind('isl_set_dim',I,P,I);insert=bind('isl_set_insert_dims',P,P,I,C.c_uint,C.c_uint);frombs=bind('isl_set_from_basic_set',P,P);DIM_SET=3
class Set:
 def __init__(self,x):
  self.p=read(ctx,x.encode())if isinstance(x,str)else x
  if not self.p:raise RuntimeError('null isl_set')
 def __del__(self):
  if getattr(self,'p',None):free(self.p);self.p=None
 def __str__(self):
  p=tos(self.p);s=C.string_at(p).decode();lf.free(p);return s
 def __and__(self,o):return Set(inter(copy(self.p),copy(o.p)))
 def __sub__(self,o):return Set(sub(copy(self.p),copy(o.p)))
 def __or__(self,o):return Set(uni(copy(self.p),copy(o.p)))
 def co(self):return Set(coal(copy(self.p)))
 def project(self,start,num):return Set(proj(copy(self.p),DIM_SET,start,num))
 def is_empty(self):
  r=empty(self.p);assert r>=0;return bool(r)
 def is_subset(self,o):
  r=subset(self.p,o.p);assert r>=0;return bool(r)
# Exact eventual-tail certificate via recession lattices.
getlist=bind('isl_set_get_basic_set_list',P,P);size=bind('isl_basic_set_list_n_basic_set',I,P);getbs=bind('isl_basic_set_list_get_basic_set',P,P,I);freelist=bind('isl_basic_set_list_free',P,P);rec=bind('isl_basic_set_recession_cone',P,P);blift=bind('isl_basic_set_lift',P,P);flat=bind('isl_basic_set_flatten',P,P);aff=bind('isl_basic_set_affine_hull',P,P);bsfree=bind('isl_basic_set_free',P,P);bscopy=bind('isl_basic_set_copy',P,P);bsempty=bind('isl_basic_set_is_empty',I,P);residue=bind('isl_set_dim_residue_class_val',I,P,I,C.POINTER(P),C.POINTER(P));valtos=bind('isl_val_to_str',P,P);valfree=bind('isl_val_free',P,P)
def valint(x):
 assert x;p=valtos(x);s=C.string_at(p).decode();lf.free(p);valfree(x);return int(s)
def eventual_tail(X):
 l=getlist(X.p);assert l;classes=set()
 try:
  for i in range(size(l)):
   b=getbs(l,i);assert b;e=bsempty(b);assert e>=0
   if e:bsfree(b);continue
   B=Set(frombs(bscopy(b)));r=rec(flat(blift(b)));assert r;H=Set(frombs(aff(r)));h=H.project(1,dim(H.p,DIM_SET)-1).co()
   m=P();a=P();assert residue(h.p,0,C.byref(m),C.byref(a))>=0;g=valint(m);z=valint(a);assert z==0 and g>=0
   if g==0:assert h.is_subset(Set('{[s]:s=0}'));continue
   lattice=Set('{[s]:s mod '+str(g)+'=0}');assert h.is_subset(lattice)and lattice.is_subset(h)
   if g==1:return True
   names=['s']+[f'b{j}'for j in range(dim(B.p,DIM_SET)-1)]
   for z in range(g):
    if any(z%a==b and g%a==0 for a,b in classes):continue
    if not (B&Set('{['+','.join(names)+']:s mod '+str(g)+'='+str(z)+'}')).is_empty():classes.add((g,z))
  U=Set('{[s]:false}')
  for g,z in sorted(classes):U=U|Set('{[s]:s mod '+str(g)+'='+str(z)+'}')
  return Set('{[s]}').is_subset(U)
 finally:freelist(l)
# Build every labeled module by permutations, and record canonical families.
D6mods=collections.defaultdict(set);C6=set();E6=set();canonical={};aut=collections.defaultdict(set);canD=set();perms=[]
for p in itertools.permutations(range(6)):
 pm=tuple(sum(1<<p[i]for i in range(6)if m>>i&1)for m in range(64));iv=[0]*6
 for i,j in enumerate(p):iv[j]=i
 ipm=tuple(sum(1<<iv[i]for i in range(6)if m>>i&1)for m in range(64));perms.append((p,pm,ipm))
def permD(D,p):return sum(1<<p[m]for m in range(64)if D>>m&1)
for line in open(sys.argv[1]):
 r=json.loads(line);D=int(r['D'],16);canD.add(D)
 for p,pm,ipm in perms:
  d=permD(D,pm);canonical[d]=(D,ipm)
  if d==D:aut[D].add(pm)
  b=[0]*6
  for i in range(6):b[p[i]]=r['b'][i]
  for v in r['certs']:
   g=tuple(sorted(pm[m]for m in v['free']));D6mods[d].add((r['s'],tuple(b),g));(C6 if v['seed']else E6).add(d)
assert len(canD)==98 and len(D6mods)==29272 and sum(map(len,D6mods.values()))==40462 and not C6&E6 and C6|E6==set(D6mods)
# Directly enumerate compatible pairs of six-coordinate restrictions.
def delete_mask(m,i):return (m&((1<<i)-1))|((m>>(i+1))<<i)
def embed_mask(m,i):return (m&((1<<i)-1))|((m>>i)<<(i+1))
def compress(D,i,bit):return sum(1<<m for m in range(32)if D>>(embed_mask(m,i)|(bit<<i))&1)
def merge(A,B,i):return sum(1<<embed_mask(m,i)for m in range(32)if A>>m&1)|sum(1<<(embed_mask(m,i)|(1<<i))for m in range(32)if B>>m&1)
def can7(D,L):
 best=None
 for i in range(7):
  P,Q=(D,L)if i==6 else (compress(D,i,0)|(compress(L,i,0)<<32),compress(D,i,1)|(compress(L,i,1)<<32))
  if P not in canonical:continue
  d,p=canonical[P];q=permD(Q,p);q=min(permD(q,r)for r in aut[d]);z=(d,q);best=z if best is None else min(best,z)
 return best
all5=[0,1]
for n in range(1,6):all5=[a|(b<<(1<<(n-1)))for a in all5 for b in all5 if a&b==b]
Pby=collections.defaultdict(list)
for P0 in C6:Pby[P0&0xffffffff].append(P0)
@functools.lru_cache(maxsize=4000)
def subs(D):return [B for B in all5 if B&D==B]
def candidates():
 counts=collections.Counter();out=set()
 for D in sorted(canD&C6):
  for i in range(6):
   d=compress(D,i,0);link=compress(D,i,1)
   for P0 in Pby[d]:
    A=P0>>32
    for m1,m2 in itertools.product(D6mods[D],D6mods[P0]):
     counts['module_pairs']+=1;free2=set(m2[2]);common=[G|(z<<6)for G in m1[2]for z in (0,1)if delete_mask(G|(z<<6),i)in free2]
     if any(not(G&64 and G>>i&1)for G in common):continue
     counts['no_guaranteed']+=1
     for B in subs(A&link):
      L=merge(A,B,i);assert L&D==L;F=D|(L<<64)
      if any(F>>G&1 for G in common):continue
      counts['candidate_links']+=1;out.add(can7(D,L))
 print('pair enumeration',counts,'unlabeled',len(out),file=sys.stderr)
 assert counts['module_pairs']==46958 and counts['no_guaranteed']==18 and counts['candidate_links']==370 and len(out)==66
 return sorted(out)
# Exact fractional and hole predicates.
ALL=(1<<128)-1;down=[sum(1<<t for t in range(128)if t&m==t)for m in range(128)];up=[sum(1<<t for t in range(128)if t&m==m)for m in range(128)]
names=['s']+[f'b{i}'for i in range(7)];tup='['+','.join(names)+']';cond=['s>=1']+[f'0<=b{i}<=s'for i in range(7)];domain=Set('{'+tup+': '+' and '.join(cond)+'}')
def localD(g,m):
 ii=[i for i in range(7)if m>>i&1];d=0
 for G in g:
  t=sum(1<<j for j,i in enumerate(ii)if G>>i&1);d|=down[t]
 return d,len(ii)
def maxgens(d,n):return [m for m in range(1<<n)if d>>m&1 and up[m]&d==1<<m]
def compact_names(n):return ['s']+[f'b{i}'for i in range(n)]
@functools.lru_cache(maxsize=4000)
def frac_compact(d,n):
 ns=compact_names(n);g=maxgens(d,n);xs=[f'x{i}'for i in range(len(g))];c=['s>=1']+[f'0<=b{i}<=s'for i in range(n)]+[f'{x}>=0'for x in xs]+['+'.join(xs)+'=s']
 for i in range(n):c.append(f'b{i}<='+('+'.join(x for x,q in zip(xs,g)if q>>i&1)or'0'))
 v=Set('{ rat: ['+','.join(ns+xs)+']: '+' and '.join(c)+'}').project(n+1,len(xs)).co();w=str(v);assert 'floor'not in w and 'mod'not in w
 return Set(w.replace('rat:',''))
@functools.lru_cache(maxsize=4000)
def modset(mod):
 s,b,g=mod;ns=compact_names(6);xs=[f'x{i}'for i in range(len(g))];c=[f'{x}>=0'for x in xs]+['s='+str(s)+('+'+'+'.join(xs)if xs else '')]
 for i in range(6):c.append(f'b{i}='+str(b[i])+''.join('+'+x for x,q in zip(xs,g)if q>>i&1))
 return Set('{['+','.join(ns)+']: '+('exists ('+','.join(xs)+' : '+' and '.join(c)+')'if xs else ' and '.join(c))+'}').co()
@functools.lru_cache(maxsize=1000)
def holes_compact(d):
 R=Set('{['+','.join(compact_names(6))+']:false}')
 for m in sorted(D6mods[d]):R=(R|modset(m)).co()
 return R
@functools.lru_cache(maxsize=4000)
def holeG(d,G):
 mods=[m for m in D6mods[d]if G in m[2]]
 if len(mods)==len(D6mods[d]):return holes_compact(d)
 R=Set('{['+','.join(compact_names(6))+']:false}')
 for m in sorted(mods):R=(R|modset(m)).co()
 return R
def lift(x,m):
 p=copy(x.p)
 for i in range(7):
  if not(m>>i&1):p=insert(p,DIM_SET,i+1,1)
 return Set(p)
# Partition exact residual by all remaining localization tests.
def patt(g,hs,X):
 p=n=0
 for i in hs:
  m=127^(1<<i);p|=down[m]^(1<<m);n|=up[m]
 assert not p&n;cache={}
 def rec(X,p,n):
  if X.is_empty():return
  unknown=ALL&~(p|n)
  if not unknown:yield p,X;return
  m=max((i for i in range(128)if unknown>>i&1),key=int.bit_count)
  if m not in cache:
   d,k=localD(g,m);cache[m]=lift(frac_compact(d,k),m)
  Y=cache[m];P0=(X&Y).co();N=(X-Y).co()
  if not P0.is_empty():yield from rec(P0,p|down[m],n)
  if not N.is_empty():yield from rec(N,p,n|up[m])
 yield from rec(X,p,n)
def check(D,L):
 A=D|(L<<64);g=maxgens(A,7);ds=[localD(g,127^(1<<i))[0]for i in range(7)];avail=[i for i in range(7)if ds[i]in C6];counts=collections.Counter();holes={i:lift(holes_compact(ds[i]),127^(1<<i))for i in range(7)if ds[i]in D6mods};free={i:{m for mod in D6mods[ds[i]]for m in mod[2]}for i in avail};pr=[[delete_mask(G,i)for G in range(128)]for i in range(7)];cache={};frac={}
 def HG(i,G):
  q=pr[i][G];key=(i,q)
  if key not in cache:cache[key]=lift(holeG(ds[i],q),127^(1<<i))
  return cache[key]
 def FP(m):
  if m not in frac:
   d,n=localD(g,m);frac[m]=lift(frac_compact(d,n),m)
  return frac[m]
 for hs in itertools.combinations(avail,2):
  counts['hole_sets']+=1;X=domain
  for i in hs:X=X&holes[i]
  for i,H in holes.items():
   if i not in hs:X=X-H
  if X.is_empty():counts['incompatible']+=1;continue
  dirs=[G for G in range(128)if all(pr[i][G]in free[i]for i in hs)]
  dirs.sort(key=lambda G:(bool(A>>G&1),sum(sum(pr[i][G]in m[2]for m in D6mods[ds[i]])for i in hs)),reverse=True)
  for G in dirs:
   Y=X
   for i in hs:Y=Y&HG(i,G)
   if Y.is_empty():continue
   if not A>>G&1:
    bad=[]
    for m in range(1,127):
     if A>>(G&m)&1 or any(u&m==u for u in bad):continue
     bad.append(m)
    for m in bad:
     assert all(m!=(127^(1<<i))for i in hs);Y=Y-FP(m)
     if Y.is_empty():break
   if Y.is_empty():continue
   X=(X-Y).co()
   if X.is_empty():break
  if X.is_empty():counts['direction_certified']+=1;continue
  counts['residual']+=1
  for p,W in patt(g,hs,X):
   counts['patterns']+=1
   if not eventual_tail(W):raise AssertionError(f'noncofinite residual {D:x} {L:x} {hs} {p:x}')
   counts['cofinite']+=1
 return counts
if __name__=='__main__':
 t=time.monotonic();counts=collections.Counter()
 for D,L in candidates():counts+=check(D,L)
 print('FINAL',counts,'seconds',time.monotonic()-t,file=sys.stderr)
 assert counts['hole_sets']==66 and counts['residual']==66 and counts['patterns']==counts['cofinite']==2110
