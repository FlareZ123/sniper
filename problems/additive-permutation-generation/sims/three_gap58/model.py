"""Necessary linear/Boolean conditions for the three-core-gap obstruction."""
import itertools as it
def op(o,*x): return '('+' '.join([o]+[str(y) for y in x])+')'
def add(*x):return op('+',*x) if len(x)>1 else str(x[0]) if x else '0'
def sub(x,y=None):return op('-',x) if y is None else op('-',x,y)
def mul(x,y):return op('*',x,y)
def le(x,y):return op('<=',x,y)
def lt(x,y):return op('<',x,y)
def eq(x,y):return op('=',x,y)
def AND(*x):return op('and',*x) if len(x)>1 else x[0] if x else 'true'
def OR(*x):return op('or',*x) if len(x)>1 else x[0] if x else 'false'
def NOT(x):return op('not',x)
def imp(x,y):return op('=>',x,y)
def mn(*x):return x[0] if len(x)==1 else op('mn',x[0],mn(*x[1:]))
def mx(*x):return x[0] if len(x)==1 else op('mx',x[0],mx(*x[1:]))

class Smt:
 def __init__(self):self.d=[];self.a=[];self.n=0;self.windows=[];self.defs=[];self.memo={}
 def var(self,n,sort='Int'):self.d.append(f'(declare-const {n} {sort})');return n
 def define(self,x):
  if x in self.memo:return self.memo[x]
  self.n+=1;n=f'z{self.n}';self.defs.append(f'(define-fun {n} () Int {x})');self.memo[x]=n;return n
 def A(self,e):self.a.append(e)
 def inrange(self,x,l,u):self.A(AND(le(l,x),le(x,u)))
 def pair(self,ok,a,j,J,k,K,lab=''):
  # J=(block index, lo, hi, holes), K likewise
  bj,l,u,h=J;bk,m,v,g=K
  L=self.define(mx(l,sub(sub(a),v)));U=self.define(mn(u,sub(sub(a),m)))
  L2=self.define(sub(sub(a),U));U2=self.define(sub(sub(a),L))
  N=self.define(mx(0,add(sub(U,L),1)))
  self.A(imp(NOT(ok),le(N,add(h,g))))
  self.windows.append((ok,N,{j:(bj,L,U,h),k:(bk,L2,U2,g)},lab))
 def triple(self,ok,pat,blocks,ends):
  BB=[blocks[i][pat[i]] for i in range(3)]
  for i in range(3):
   j,k=[v for v in range(3) if v!=i]
   a=ends[i][pat[i]]
   self.pair(ok,a,j,BB[j],k,BB[k],f'{i}{pat}')
   _,l,u,h=BB[i];_,m,v,g=BB[j];_,n,w,f=BB[k]
   # full block sumset misses at most g+f integers, since nonempty
   L=self.define(mx(l,sub(add(v,w))));U=self.define(mn(u,sub(add(m,n))))
   self.A(imp(NOT(ok),le(mx(0,add(sub(U,L),1)),add(h,g,f))))
 def raw(self,timeout=30000):
  return '\n'.join(['(set-option :timeout %d)'%timeout,'(set-option :produce-models true)','(define-fun mn ((x Int)(y Int)) Int (ite (<= x y) x y))','(define-fun mx ((x Int)(y Int)) Int (ite (>= x y) x y))']+self.d+self.defs+['(assert '+x+')' for x in self.a]+['(check-sat)'])

def model(case,pattern=None,extra=1,fix_t=None,ext=None):
 S=Smt();t,c,r,q,s,d,p,x,ell,h,S0=[S.var(z) for z in ['t','c','r','q','s','d','p','x','ell','h','S']]
 S.A(le(1000,t));S.A(le(add(t,80),mul(4,c)));S.A(lt(c,t));S.A(eq(r,add(mul(2,t),c)));S.A(eq(s,add(t,mul(2,c))));S.A(eq(q,sub(t,c)))
 if fix_t:S.A(eq(t,fix_t))
 S.inrange(d,1,sub(add(t,3),mul(2,c)));S.inrange(p,add(s,1),r);S.A(eq(x,sub(p,d)));S.A(lt(0,x));S.A(eq(add(ell,h),d));S.A(le(h,ell));S.A(le(ell,add(h,1)))
 S.A(le(x,s) if case==0 else lt(s,x));S.A(eq(S0,x if case==0 else s))
 # S0 truncates original A gap completely. A/B/C block holes split by their long gaps.
 blocks=[];ends=[];E=[];A=[];B=[];P={};H={};V=[]
 for i in range(3):
  a=S.var(f'a{i}');b=S.var(f'b{i}');e=S.var(f'e{i}');f=S.var(f'fm{i}');g=S.var(f'fp{i}');v=S.var(f'v{i}')
  S.A(eq(e,sub(b,a)));S.inrange(e,sub(mul(2,c),1),add(t,1));S.A(le(d,e));S.A(le(sub(r),a));S.A(le(b,S0 if i==0 else s));S.A(eq(v,sub(add(t,2 if i==0 else 1),add(e,d if i==0 else 0))));S.A(le(0,f));S.A(le(0,g));S.A(le(add(f,g),v));S.A(le(f,add(a,r)))
  top=S0 if i==0 else s
  if i==0 and case==1 and ext is not None:
   S.A(lt(add(v,1),d) if ext[0] else le(d,add(v,1)))
   if ext[0]:top=x
  if i:
   pp=S.var(f'P{i}');P[i]=pp;S.A(le(0,pp));S.A(le(a,sub(ell,1)));S.A(le(mul(2,pp),add(q,h)))
   # Actual positive hole count includes gap part at >=ell; at most v nongap + gap part
   gap_pos=S.define(mx(0,sub(b,mx(ell,add(a,1)))))
   S.A(le(gap_pos,pp));S.A(le(pp,add(v,gap_pos)))
   saving=S.define(mx(0,mn(sub(sub(e,d),1),sub(sub(sub(h),1),a))))
   S.A(le(add(mul(2,pp),saving),add(q,h)))
   # global isolation long gap overlap in B endpoints, no clipping needed for saving if gap negative? raw window [-r,r-p]; a<ell; b-d-1<=? may be above r-p
   savingfull=S.define(mx(0,add(sub(mn(sub(sub(b,d),1),sub(r,p)),add(a,1)),1)))
   S.A(le(add(sub(mul(2,r),p),1,savingfull),mul(3,t)))
   # B upper hole distribution: positive below ell irrelevant; some P may be outside s; lower holes all below ell, so P + lower <= total nongap + gap_pos
   S.A(le(add(pp,f),add(v,gap_pos)))
   if ext is not None:
    extend=OR(lt(add(pp,1),d),lt(add(v,1),d))
    S.A(extend if ext[i] else NOT(extend))
    if ext[i]:top=r;S.A(le(sub(pp,gap_pos),g))
  S.A(le(g,sub(top,b)))
  blocks.append([(0,sub(r),a,f),(1,b,top,g)]);ends.append([a,b]);E.append(e);A.append(a);B.append(b);V.append(v)
 # Actual compatibility patterns (value equation, not just witnessed). 
 pats=list(it.product([0,1],repeat=3));oks={p:S.var('ok'+''.join(map(str,p)),'Bool') for p in pats}
 for pat,pat2 in it.combinations(pats,2):
  if sum(a!=b for a,b in zip(pat,pat2))==1:S.A(NOT(AND(oks[pat],oks[pat2])))
 if pattern is not None:
  for pat in pats:
   if pat not in pattern:S.A(NOT(oks[pat]))
 S.A(OR(*oks.values()))
 for pat,ok in oks.items():S.triple(ok,pat,blocks,ends)
 # positive gap x,p pair pattern compatibility with B/C core values
 pairs=list(it.product([0,1],repeat=2));xp={}
 for name,a in [('x',x),('p',p)]:
  for j,k in pairs:xp[name,j,k]=S.var(f'ok{name}{j}{k}','Bool')
  for P1,P2 in it.combinations(pairs,2):
   if sum(a!=b for a,b in zip(P1,P2))==1:S.A(NOT(AND(xp[(name,*P1)],xp[(name,*P2)])))
  S.A(OR(*[xp[(name,*P1)] for P1 in pairs]))
  for j,k in pairs:S.pair(xp[name,j,k],a,1,blocks[1][j],2,blocks[2][k],name+str(j)+str(k))
 for j,k in pairs:
  S.A(NOT(AND(xp['x',j,k],xp['p',j,k])))
  if case==0 or (ext is not None and ext[0]):S.A(eq(xp['x',j,k],oks[1,j,k]))
 rows=[[oks[(i,j,k)] for j,k in pairs] for i in [0,1]]+[[xp[name,j,k] for j,k in pairs] for name in ['x','p']]
 for u,v in it.combinations(rows,2):S.A(imp(OR(*[AND(a,b) for a,b in zip(u,v)]),AND(*[eq(a,b) for a,b in zip(u,v)])))
 # add per-window sign bounds, and pairwise disjoint interval hole economy
 for ok,N,win,lab in S.windows:
  cap=[]
  for i,(bi,L,U,hi) in win.items():
   cap0=mn(hi,N)
   if i:
    # at most P positive holes plus number of positions below ell; also at most t-P negative plus positive positions.
    positive=mx(0,add(sub(U,mx(L,ell)),1));negative=mx(0,add(sub(mn(U,sub(ell,1)),L),1))
    cap0=mn(cap0,add(P[i],negative),add(sub(t,P[i]),positive))
   cap.append(cap0)
  S.A(imp(NOT(ok),le(N,add(*cap))))
 if extra:
  for (ok,N,win,lab),(ok2,N2,win2,lab2) in it.combinations(S.windows,2):
   shared=set(win)&set(win2)
   if not shared:continue
   caps=[]
   for i in set(win)|set(win2):
    if i not in shared:caps.append((win if i in win else win2)[i][3]);continue
    bi,L,U,hi=win[i];bj,L2,U2,hj=win2[i]
    if bi!=bj:caps.append(add(hi,hj));continue
    overlap=mx(0,add(sub(mn(U,U2),mx(L,L2)),1))
    # same block: each hole may be counted twice, but overlap bounded by its length
    caps.append(add(hi,mn(hi,overlap)))
   S.A(imp(AND(NOT(ok),NOT(ok2)),le(add(N,N2),add(*caps))))
 return S

