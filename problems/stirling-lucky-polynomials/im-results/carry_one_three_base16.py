#!/usr/bin/env python3
"""Finite certificate for the carry-one J<=3 base replacement, Agent16.

Read low_h_base_removal_note.md for the model-to-certificate proof.
This program imports no F_p table and assumes no target bound on descendants.
Analytic premises: A17 parity injection/hooks; A29 virtual projection and
unique tail per chain; A45 m<=1; A67 odd-chain reserve; unit-chain order.

Run without -O: python carry_one_three_base16.py --output receipt.json
The default run checks every occupied carry-one-feasible state through p14
for J2/J3, all required h8..14 chain profiles, fixed-pattern blocker bounds,
and every one of267 remaining p16 states, with arbitrary displacement sizes.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, permutations
from math import factorial, comb
import argparse, json, time

# Literal transitions and analytic caps.
def moves(c):
 n=len(c);q=0;qs=[]
 for x in c:q=max(0,q+x-1);qs.append(q)
 qs += list(range(q-1,-1,-1))
 top=max((i for i,x in enumerate(c) if x==1),default=-1)
 for j,x in enumerate(c):
  if x==0 or (x==1 and j!=top) or (x==2 and j<top):continue
  b=j
  while qs[b]:b+=1
  d=b-j
  child=c[:j]+(x-1,)+c[j+1:]
  yield d,j,qs[j],child

@lru_cache(None)
def cap(c,J):
 q=0;t=0;p=0;ss=[[],[]];L=[]
 for i,x in enumerate(c):
  p+=(q+x>0)
  q=max(0,q+x-1)
  if x==2:t+=1;L.append(i)
  elif x==1:
   if q%2 and q>1:return 0
   ss[q%2].append((i,t))
   if q%2:L.append(i)
 l=t+len(ss[1])
 if l<J:return 0
 vals=[]
 for pi in range(2):
  den=1
  for a,(i,below) in enumerate(ss[pi],1):den*=below+a
  vals.append(factorial(t+len(ss[pi]))//den)
 if J>=1:vals.append(factorial(max(0,l-1)))
 else:
  den=1;k=0;last=None
  for j in L:
   if last is not None and j==last+1 and c[j]==2:k+=1
   else:den*=factorial(k);k=1
   last=j
  den*=factorial(k)
  vals.append(factorial(l)//den)
 k0=p+(bool(c) and len(c)-1 in L)-l
 if k0+J>=0:vals.append(factorial(k0+J))
 if k0<=2:vals.append(factorial((p+1)//2))
 return min(vals)

@lru_cache(None)
def tmoves(c):return tuple(moves(c))

def check(c,h,Jstart=3,limit=200000):
 target=factorial(h);root=((tuple(c),1),);stack=[(root,Jstart,())];seen={(root,Jstart)};expanded=0;pruned=0;maxsize=1;depth=0;terminal=0
 while stack:
  pp,J,word=stack.pop();depth=max(depth,len(word))
  upper=sum(mult*cap(s,J) for s,mult in pp)
  if upper<=target:pruned+=1;continue
  if not any(any(s) for s,mult in pp):return {'PASS':False,'word':word,'count':sum(mult for s,mult in pp),'expanded':expanded}
  expanded+=1;nxt=defaultdict(lambda:defaultdict(int))
  for s,mult in pp:
   if cap(s,J)==0:continue
   for d,j,q,child in tmoves(s):
    if d%2:
     if q!=1 or (d>1 and J==0):continue
    if cap(child,J-(d%2==1 and d>1))==0:continue
    nxt[d][child]+=mult
  for d,qq in nxt.items():
   child=tuple(sorted(qq.items()));jnext=J-(d%2==1 and d>1);key=(child,jnext)
   if key not in seen:
    seen.add(key);stack.append((child,jnext,word+(d,)));maxsize=max(maxsize,len(child))
  if len(seen)>limit:raise RuntimeError(('limit',len(seen),h,c))
 return {'PASS':True,'profiles':len(seen),'expanded':expanded,'pruned':pruned,'max_profile':maxsize,'depth':depth,'target':target}

# Occupied-state and final-family generators.
def occupied_states(n,prefix=(),q=0):
 if not n:yield prefix;return
 yield from occupied_states(n-1,prefix+(2,),q+1)
 if q%2==0 or q==1:yield from occupied_states(n-1,prefix+(1,),q)
 if q:yield from occupied_states(n-1,prefix+(0,),q-1)

def compositions(n,k):
 if k==1:yield(n,);return
 for i in range(n+1):
  for t in compositions(n-i,k-1):yield(i,)+t

def pair_states(h,profile,pure=False):
 C=len(profile);spare=h-2-(C-1)
 for runs in sorted(set(permutations(profile))):
  for ex in compositions(spare,C):
   gaps=[ex[0]]+[x+1 for x in ex[1:]]
   for flat in product((0,) if pure else (0,1),repeat=sum(gaps)):
    c=[];at=0
    for k,g in zip(runs,gaps):c+=flat[at:at+g];c += [2]*k;at+=g
    q=0;ok=True
    for x in c:
     if q+x==0 or (x==1 and q%2):ok=False;break
     q=max(0,q+x-1)
    if ok:yield tuple(c)

# Complete candidate-map coefficients.
def cp_profiles(cap,minpart=2,prefix=()):
 yield prefix
 for k in range(minpart,cap+1):yield from cp_profiles(cap-k,k,prefix+(k,))

def cp_univariate(p):
 coeff=[F(1),F(0),F(0),F(0)]
 for k in p:
  local=[]
  for s in range(4):
   if s>k-1:local.append(F(0));continue
   a,b=divmod(k-s,s+1)
   local.append(F(1,factorial(s)*factorial(a)**(s+1-b)*factorial(a+1)**b))
  coeff=[sum((coeff[i]*local[j-i] for i in range(j+1)),F(0)) for j in range(4)]
 return 6*coeff[3]

@lru_cache(None)
def cp_localmaps(k):
 out=set()
 for pos in product(range(k-1),repeat=3):
  v=[]
  for mask in range(8):
   marks=sorted(pos[j] for j in range(3) if mask>>j&1)
   if len(marks)!=len(set(marks)):v.append(F(0));continue
   den=1;last=-1
   for j in marks:den*=factorial(j-last-1);last=j
   den*=factorial(k-last-1);v.append(F(1,den))
  out.add(tuple(v))
 return tuple(out)

def cp_mul(v,w):
 return tuple(sum((v[s]*w[mask^s] for s in range(8) if s&mask==s),F(0)) for mask in range(8))

def cp_exact(p):
 best=F(0);count=0
 for maps in product(*(cp_localmaps(k) for k in p)):
  acc=(F(1),)+(F(0),)*7
  for v in maps:acc=cp_mul(acc,v)
  count+=1;best=max(best,acc[7])
 return best,count

# First-mark prefix weights.
def fm_polyprod(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def fm_pieces(k,marks):
 if not marks:return [(F(1,factorial(i)*factorial(k-i))) for i in range(k+1)]
 ms=sorted(marks);runs=[];last=-1
 for p in ms:runs.append(p-last-1);last=p
 terminal=k-last-1
 den=1
 for r in runs:den*=factorial(r)
 return [F(1,den*factorial(i)*factorial(terminal-i)) for i in range(terminal)]

def fm_assignment(p,iso,cands,alloc):
 by=[[] for _ in p]
 for token,ci in enumerate(alloc):by[ci].append((token,cands[ci][token]))
 for arr in by:
  poss=[pos for token,pos in arr]
  if len(set(poss))<len(poss):return None
  # Consecutive marked edges must agree with chronology.
  for t,pos in arr:
   for s,other in arr:
    if other==pos+1 and s<t:return None
 ps=[fm_pieces(k,[v for t,v in arr]) for k,arr in zip(p,by)]+[[F(1),F(1)]]*iso
 total=[F(1)]
 for poly in ps:total=fm_polyprod(total,poly)
 roots=[]
 for i,(k,arr) in enumerate(zip(p,by)):
  if not arr:roots.append((i,k))
 roots += [(len(p)+i,1) for i in range(iso)]
 charged=[F(0)]*len(total)
 for index,k in roots:
  forced=[F(0)]*k+[F(1,factorial(k))]
  ans=[F(1)]
  for j,poly in enumerate(ps):ans=fm_polyprod(ans,forced if j==index else poly)
  for a,v in enumerate(ans):charged[a]=max(charged[a],v)
 return total,charged

def fm_bound(p,iso):
 u=sum(p)+iso-3;C=len(p);D=sum(k-1 for k in p);q=max(0,C-D+2)
 best=F(0);witness=None;worst_by_a={}
 for cands in product(*(tuple(product(range(k-1),repeat=3)) for k in p)):
  plain=[[F(0)]*(u+1) for _ in p];charged=[[F(0)]*(u+1) for _ in p]
  for alloc in product(range(C),repeat=3):
   ans=fm_assignment(p,iso,cands,alloc)
   if ans is None:continue
   for a,v in enumerate(ans[0]):plain[alloc[0]][a]+=v/F(comb(u,a))
   for a,v in enumerate(ans[1]):charged[alloc[0]][a]+=v/F(comb(u,a))
  for a in range(u+1):
   losses=sorted(plain[i][a]-charged[i][a] for i in range(C))
   cap=sum(row[a] for row in plain)-sum(losses[:q])
   worst_by_a[a]=max(worst_by_a.get(a,F(0)),cap)
   if cap>best:best=cap;witness=(cands,a)
 return {'profile':p,'isolated':iso,'q':q,'cap':str(best),'witness':witness,'by_a':{a:str(v) for a,v in worst_by_a.items()}}

# Exact common odd-token pattern counts.
@lru_cache(None)
def ob_shuffle(a,b):
 if not a:return ((b,1),)
 if not b:return ((a,1),)
 out=Counter()
 for tail,n in ob_shuffle(a[1:],b):out[(a[0],)+tail]+=n
 for tail,n in ob_shuffle(a,b[1:]):out[(b[0],)+tail]+=n
 # Marks in each eventual global word must be increasing.
 return tuple((w,n) for w,n in out.items() if [x for x in w if x]==sorted(x for x in w if x))

@lru_cache(None)
def ob_component(lengths,marks,block):
 # Marks: each ob_component's sorted (position,token) tuple, token1..3.
 offsets=[];n=0
 for k in lengths:offsets.append(n);n+=k
 labels=[0]*n;pred=[0]*n
 for k,off,mm in zip(lengths,offsets,marks):
  md=dict(mm)
  for pos,t in mm:labels[off+pos]=t
  for pos in range(k-1):
   low,high=off+pos,off+pos+1
   if pos in md:pred[high]|=1<<low
   else:pred[low]|=1<<high
 if block:
  # component0 below; root of component1 inherited odd and blocks all of0.
  s=offsets[1]
  for j in range(lengths[0]):pred[j]|=1<<s
 out=Counter()
 def go(mask,word,lastmark):
  if mask==(1<<n)-1:out[word]+=1;return
  for j in range(n):
   if mask>>j&1 or pred[j]&~mask:continue
   token=labels[j]
   if token and token<lastmark:continue
   go(mask|(1<<j),word+(token,),token or lastmark)
 go(0,(),0)
 return tuple(out.items())

def ob_combine(a,b):
 out=Counter()
 for x,m in a:
  for y,n in b:
   for z,ways in ob_shuffle(x,y):out[z]+=m*n*ways
 return tuple(out.items())

def ob_bound(profile,iso,stype,ltype,one_charge=False):
 lengths=list(profile)+[1]*iso
 s=lengths.index(stype);lower=next(i for i,k in enumerate(lengths) if i!=s and k==ltype)
 # Move the singled-out lower and inherited components to the first two positions.
 lengths=[lengths[lower],lengths[s]]+[k for i,k in enumerate(lengths) if i not in (lower,s)]
 C=len(lengths);choices=[i for i,k in enumerate(lengths) if k>=2]
 candchoices=[tuple(product(range(k-1),repeat=3)) if k>=2 else ((-1,-1,-1),) for k in lengths]
 best=0;bestword=None;bestcand=None
 for cands in product(*candchoices):
  total=Counter();first=[Counter() for _ in lengths]
  for alloc in product(choices,repeat=3):
   marks=[[] for _ in lengths]
   for t,ci in enumerate(alloc,1):marks[ci].append((cands[ci][t-1],t))
   if any(len({p for p,t in mm})<len(mm) for mm in marks):continue
   marks=[tuple(sorted(mm)) for mm in marks]
   paths=ob_component(tuple(lengths[:2]),tuple(marks[:2]),True)
   for k,mm in zip(lengths[2:],marks[2:]):
    paths=ob_combine(paths,ob_component((k,),(mm,),False))
    if not paths:break
   total.update(dict(paths));first[alloc[0]].update(dict(paths))
  if total:
   q=max(0,len(choices)-sum(k-1 for k in lengths)+1) if one_charge else 0
   adjusted={w:n-(sum(sorted(first[i][w] for i in choices)[:q]) if w[0]==1 else 0) for w,n in total.items()}
   w,n=max(adjusted.items(),key=lambda z:z[1])
   if n>best:best=n;bestword=w;bestcand=cands
 return {'s_type':stype,'lower_type':ltype,'cap':str(F(best,factorial(sum(lengths)-3))),'pattern':bestword,'candidates':bestcand}


def main(output):
 if not __debug__:raise RuntimeError('Assertions must be enabled; do not run with -O.')
 started=time.monotonic();receipt={'scope':'fixed-state, common complete word, carry-one, J<=3','small_base':[],'chain_profiles':[],'low_profile_refinements':[]}
 # The p<=14 theorem independently discharges dual multiplicity's small cases.
 for n in range(1,15):
  h=(n+1)//2;target=factorial(h)
  row={'p':n,'states':0,'analytic_seeds':0,'searched_seeds':0,'profiles':0,'expanded':0,'max_support':0}
  for c in occupied_states(n):
   row['states']+=1
   for J in (2,3):
    if cap.__wrapped__(c,J)<=target:row['analytic_seeds']+=1;continue
    r=check(c,h,J);assert r['PASS'],(c,J,r)
    row['searched_seeds']+=1;row['profiles']+=r['profiles'];row['expanded']+=r['expanded'];row['max_support']=max(row['max_support'],r['max_profile'])
  receipt['small_base'].append(row)
  print('p',n,'states',row['states'],'searched',row['searched_seeds'],'PASS',flush=True)
 # Direct candidate-map envelopes: no symmetry or Pareto quotient.
 expected={8:[((2,2,2,2),2),((2,2,2,2,2),0),((2,2,2,3),1)],9:[((2,2,2,2),3),((2,2,2,2,2),1),((2,2,2,2,3),0),((2,2,2,3),2)],10:[((2,2,2,2),4),((2,2,2,2,2),2),((2,2,2,2,2,2),0),((2,2,2,2,3),1)],11:[((2,2,2,2),5),((2,2,2,2,2),3),((2,2,2,2,2,2),1)],12:[((2,2,2,2,2),4),((2,2,2,2,2,2),2),((2,2,2,2,2,2,2),0)],13:[((2,2,2,2,2),5),((2,2,2,2,2,2),3),((2,2,2,2,2,2,2),1)],14:[((2,2,2,2,2),6),((2,2,2,2,2,2),4)]}
 for h in range(8,15):
  remains=[];analytic=0;direct=0;choices=0
  for p in cp_profiles(h+2):
   if cp_univariate(p)<=h:analytic+=1;continue
   value,count=cp_exact(p);direct+=1;choices+=count
   if value>h:remains.append({'chains':p,'isolates':h+2-sum(p),'cap':str(value)})
  assert [(tuple(x['chains']),x['isolates']) for x in remains]==expected[h]
  receipt['chain_profiles'].append({'h':h,'analytic_profiles':analytic,'direct_profiles':direct,'candidate_combinations':choices,'remaining':remains})
  if h>=12:continue # These eight profiles are closed analytically in the main manuscript.
  for p,iso in expected[h]:
   first=fm_bound(p,iso);firstcap=F(first['cap'])
   if firstcap>h:assert (h,p,iso)==(8,(2,2,2,2,2),0)
   lengths=list(p)+[1]*iso;types=sorted(set(lengths));cases=[];bad=[]
   for st in types:
    for lt in types:
     if st==lt and lengths.count(st)<2:continue
     case=ob_bound(p,iso,st,lt);cases.append(case)
     if F(case['cap'])>h:bad.append((st,lt))
   assert all(pair==(2,1) for pair in bad)
   charged=None
   if bad:
    # r1>=2: either select a non-size2 inherited component (already paid),
    # or the higher inherited size2 root with the lower full size2 component.
    two_type=next(x for x in cases if x['s_type']==2 and x['lower_type']==2)
    assert F(two_type['cap'])<=h
    # r1=1: two clean exterior rows imply one charged candidate at a0.
    charged=ob_bound(p,iso,2,1,True);assert F(charged['cap'])<=h
   receipt['low_profile_refinements'].append({'h':h,'chains':p,'isolates':iso,'no_inherited_odd':first,'one_blocker_cases':cases,'single_inherited_charge':charged})
 print('Fourteen low profiles PASS except the named p16 family',flush=True)
 # The one unpaid r1=0 coefficient cell, without restricting its word further.
 special={'p':16,'chains':[2]*5,'states':0,'profiles':0,'expanded':0,'max_support':0}
 for c in pair_states(8,(2,2,2,2,2),False):
  r=check(c,8,3);assert r['PASS'],(c,r)
  special['states']+=1;special['profiles']+=r['profiles'];special['expanded']+=r['expanded'];special['max_support']=max(special['max_support'],r['max_profile'])
 assert special['states']==267
 receipt['special_family']=special;receipt['PASS']=True;receipt['seconds']=time.monotonic()-started
 with open(output,'w') as stream:json.dump(receipt,stream,indent=2);stream.write('\n')
 print('PASS: independent carry-one J2/J3 base and all low-h J3 residuals;',round(receipt['seconds'],3),'seconds',flush=True)

if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--output',default='carry_one_three_base16.json');args=parser.parse_args();main(args.output)
