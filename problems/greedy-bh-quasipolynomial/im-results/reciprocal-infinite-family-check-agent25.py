"""Exact infinite reciprocal-nonoptimality family h=300n+5, n>=200.
Python 3 without -O, libz3.so.4, sixth/seventh-term checker modules alongside.
Z3 generates proof objects; exact rational replay checks all lower-cover lemmas.
"""
from importlib import import_module
from fractions import Fraction as F
from math import factorial
U=import_module('seventh-term-affine-digit-check-agent25')
C=U.C
add,sub,mul,const,interval=U.add,U.sub,U.mul,U.const,U.interval
polyadd,polymul,substitute=U.polyadd,U.polymul,U.substitute
h,c=U.param(5)
g6=c[-1]
g7=((0,1),(5,2),(105,2),(175,2),(80,0),(115,2))
a6=tuple(add(x,const(1)) if i==3 else x for i,x in enumerate(g6))
a7=((0,1),(5,1),(105,1),(175,2),(80,2),(115,1))
a8=tuple((a,0) for a in (232,257,8,105,132,67))+((135,2),)
N0=200

def upper(h,c,d,n0):
 D=len(d)
 assert interval([sub(mul(3,d[-1]),h)],n0) is None
 qmax=1 if interval([sub(mul(2,d[-1]),h)],n0) is None else 2
 assert len(c)==D-1
 B=tuple((qmax+2)*2**(D-2-j) for j in range(D-1))
 for row in c:assert interval([add(sub(mul(3,row[-1]),h),const(1))],n0) is None
 for j,row in enumerate(c,1):
  eq=[]
  for i in range(j-1,-1,-1):
   dif=sub(d[i],row[i]);assert interval(eq+[add(mul(-1,dif),const(1))],n0) is None
   eq += [dif,mul(-1,dif)]
  assert interval(eq,n0) is None
 assert all(interval([add(v,const(1))],n0) is None for v in d)
 assert interval([sub(d[-1],const(1))],n0) is None
 count=0
 for q in range(1,qmax+1):
  def rec(j,s,es,lim):
   nonlocal count
   if j<0:
    e=add(mul(q,d[0]),*(mul(-z,c[l][0]) for l,z in enumerate(s)))
    all_e=(e,)+es;count+=1
    pqs=[]
    for mask in range(1,1<<D):
     v=add(*(all_e[i] for i in range(D) if mask>>i&1));pqs+=[sub(v,h),sub(mul(-1,v),sub(h,const(q)))]
    assert interval(pqs,*lim) is None,('collision',q,s)
    return
   for z in range(-B[j],B[j]+1):
    ee=add(mul(q,d[j+1]),const(z),*(mul(-a,c[l][j+1]) for l,a in zip(range(j+1,D-1),s)))
    new=(ee,)+es;cond=[]
    for mask in range(1,1<<len(new)):
     v=add(*(a for i,a in enumerate(new) if mask>>i&1));cond+=[sub(v,h),sub(mul(-1,v),sub(h,const(q)))]
    test=interval(cond,*lim)
    if test is None:continue
    p=add(mul(q,d[j]),*(mul(-a,c[l][j]) for l,a in zip(range(j,D-1),(z,)+s)))
    w=B[j-1] if j else 0
    test=interval([sub(add(p,const(-w)),h),sub(add(mul(-1,p),const(-w)),sub(h,const(q)))],*test)
    if test is not None:rec(j-1,(z,)+s,new,test)
  rec(D-2,(),(),(n0,None))
 return count

# 123 sufficient q=1 witness shifts; six base-36 digits offset by 16,
# preceded by the multiplicity. Completeness of this family is not assumed.
ENC='1fgghhf1efhhhf1ffhhhf1eghhhf1fghhhf1efihhf1efgihf1eggihf1dfhihf1ffggif1efghif1gggggg1hggggg1ghgggg1hhgggg1gghggg1hghggg1ghhggg1ffiggg1gfiggg1fgiggg1ggiggg1ghfhgg1hhfhgg1gifhgg1fgghgg1ggghgg1fhghgg1ghghgg1ffhhgg1fghhgg1gghhgg1ffihgg1fgfigg1eggigg1fggigg1hggfhg1gfhfhg1hfhfhg1gghfhg1ggfghg1hgfghg1ghfghg1hhfghg1gfgghg1fggghg1gggghg1fhgghg1ghgghg1ffhghg1gfhghg1fghghg1fgfhhg1ggfhhg1fhfhhg1ffghhg1egghhg1fgghhg1efhhhg1gfgfig1gggfig1fgfgig1ggfgig1ffggig1hhggfh1ihggfh1higgfh1hghgfh1ghhgfh1hhhgfh1ggigfh1ghghfh1hhghfh1gghhfh1ihffgh1iiffgh1hggfgh1iggfgh1hhgfgh1ihgfgh1gghfgh1hghfgh1hhhfgh1ggifgh1hieggh1hhfggh1ihfggh1hifggh1gggggh1hggggh1ghgggh1hhgggh1gfhggh1fghggh1gghggh1ggfhgh1ghfhgh1fgghgh1hggehh1hghehh1hgffhh1hhffhh1gggfhh1hggfhh1gfhfhh1hheghh1ggfghh1ghfghh1fggghh1jhhefi1iifffi1jifffi1ihgffi1jhgffi1iigffi1ihfgfi1iifgfi1hhggfi1jhfegi1ihgegi1ihffgi1hggfgi1hhgfgi'
def cover():
 rows=[*c,g7];K=[tuple(a for a,b in row)+(0,)*(6-len(row)) for row in rows];B=tuple(row[j] for j,row in enumerate(K))
 assert B==(300,300,150,200,160,115)
 assert len(ENC)==7*123
 shifts=[tuple(U.ALPHABET.index(x)-16 for x in ENC[i+1:i+7]) for i in range(0,len(ENC),7)]
 assert all(ENC[i]=='1' for i in range(0,len(ENC),7))
 assert len(set(shifts))==123 and all(s[-1]>=-1 for s in shifts)
 # Uniform finite-n error: clip normalized digits d_i/n to the box,
 # add affine intercepts and the unit carry entries (including top).
 E=max(sum(max(0,row[-1][1]) for row in rows)+sum(abs(z)*(1+sum(abs(b) for a,b in row)) for z,row in zip(s,rows)) for s in shifts)
 assert E==114 and N0>=E
 P,N=209,299
 cl=[]
 for j,b in enumerate(B):
  f=tuple(int(j==k) for k in range(6))
  cl.append(((f,-b,False),));cl.append(((tuple(-x for x in f),0,False),))
 for s in shifts:
  v=tuple(sum(s[j]*K[j][i] for j in range(6)) for i in range(6));cc=[]
  for mask in range(1,64):
   f=tuple(int(mask>>j&1) for j in range(6));sv=sum(v[j]*f[j] for j in range(6))
   for g,b in ((tuple(-x for x in f),sv+P),(f,N-sv)):
    if b+sum(min(0,a)*z for a,z in zip(g,B))<0:cc.append((g,b,True))
  cl.append(tuple(cc))
 def smt(f,b,st):
  terms=[]
  for v,a in zip(U.NAMES,f):
   if a==1:terms.append(v)
   elif a==-1:terms.append(f'(- {v})')
   elif a:terms.append(f'(* {a} {v})')
  x='0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
  return f'({"<" if st else "<="} {x} {-b})'
 p=['(set-option :produce-proofs true)','(set-option :timeout 180000)','(set-logic QF_LRA)']+['(declare-const '+v+' Real)' for v in U.NAMES]
 for c0 in cl:
  a=[smt(f,b,st) for f,b,st in c0]
  p.append('(assert '+('false' if not a else a[0] if len(a)==1 else '(or '+' '.join(a)+')')+')')
 s=U.run_smt('\n'.join(p+['(check-sat)','(get-proof)']))
 assert s.startswith('unsat'),s[:300]
 C.D=6;C.Z=(0,)*7;C.feasible.cache_clear();C.stats.clear()
 assert U.Checker([C.disj(*(C.lit(f+(b,),st) for f,b,st in c0)) for c0 in cl]).check(s)
 print('PASS 123-shift rational lower cover; uniform error',E,dict(C.stats),flush=True)

def polynomial_check():
 def evalrow(row,w):
  p=[0]
  for (a,b),v in zip(row,w):p=polyadd(p,polymul([b,a],v))
  return p
 w=[[1]]
 for row in c:w.append(evalrow(row,w))
 G6=w[-1];G7=evalrow(g7,w);A6=evalrow(a6,w[:-1]);A7=evalrow(a7,[*w[:-1],A6]);A8=evalrow(a8,[*w[:-1],A6,A7])
 L8=polymul([1,90],G7)
 den=[polyadd(v,[1]) for v in (A6,A7,A8,G6,G7,L8)]
 Q=[1]
 for i in range(-1,9):Q=polymul(Q,[5+i,300])
 den.append(Q);num=[0]
 for i in range(7):
  p=[1] if i<3 else [-1] if i<6 else [-factorial(9)*x for x in polymul([5,300],[5,300])]
  for j,d in enumerate(den):
   if j!=i:p=polymul(p,d)
  num=polyadd(num,p)
 def trim(p):
  while len(p)>1 and not p[-1]:p.pop()
  return p
 coeff=trim(substitute(num,1,N0))
 assert len(coeff)==40 and all(x>0 for x in coeff)
 assert all(all(x>=0 for x in trim(substitute(d,1,N0))) and trim(substitute(d,1,N0))[0]>0 for d in den)
 print('PASS degree-39 positive numerator for all n>=',N0,flush=True)

if __name__=='__main__':
 assert upper(h,c[:-1],a6,10)==7
 assert upper(h,[*c[:-1],a6],a7,10)==15
 assert upper(h,[*c[:-1],a6,a7],a8,10)==10
 print('PASS all three perturbation upper exclusions n>=10',flush=True)
 polynomial_check()
 cover()
