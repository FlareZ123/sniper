"""Unbounded necessary interval model for A105's one-core residual.
Shapes: 322, 332, 333 (swap B/C to cover 323).
All integers are symbolic; no finite t census.
"""
from itertools import product, combinations

def op(o,*x): return '('+' '.join([o,*map(str,x)])+')'
def add(*x):
    if len(x)==0:return '0'
    if len(x)==1:return str(x[0])
    return op('+',*x)
def sub(a,b):return op('-',a,b)
def neg(a):return op('-',a)
def mul(a,b):return op('*',a,b)
def le(a,b):return op('<=',a,b)
def lt(a,b):return op('<',a,b)
def ge(a,b):return op('>=',a,b)
def gt(a,b):return op('>',a,b)
def eq(a,b):return op('=',a,b)
def AND(*x):return op('and',*x) if len(x)>1 else str(x[0]) if x else 'true'
def OR(*x):return op('or',*x) if len(x)>1 else str(x[0]) if x else 'false'
def NOT(x):return op('not',x)
def IMP(a,b):return op('=>',a,b)
def mn(a,b):return op("mn",a,b)
def mx(a,b):return op("mx",a,b)
def interval_len(L,U):return mx(0,add(sub(U,L),1))
def inter(I,J):return mx(I[0],J[0]),mn(I[1],J[1])
def reflected(I,a):return sub(neg(a),I[1]),sub(neg(a),I[0])
def shift(I,d):return add(I[0],d),add(I[1],d)

def preamble(timeout):
 return ['(set-logic QF_LIA)',f'(set-option :timeout {timeout})','(define-fun mn ((aa Int) (bb Int)) Int (ite (<= aa bb) aa bb))','(define-fun mx ((aa Int) (bb Int)) Int (ite (>= aa bb) aa bb))']
class Model:
 def __init__(self):self.defs=[];self.constraints=[];self.i=0;self.vars=[]
 def var(self,x,sort='Int'):self.defs.append(f'(declare-const {x} {sort})');self.vars.append(x);return x
 def df(self,x,name=None,sort='Int'):
    if name is None:name=f'v{self.i}';self.i+=1
    self.defs.append(f'(define-fun {name} () {sort} {x})');return name
 def assert_(self,x,label=''):self.constraints.append((x,label))
 def length(self,I):return self.df(interval_len(*I))
 def intersect(self,I,J):return self.df(mx(I[0],J[0])),self.df(mn(I[1],J[1]))
 def window(self,I,J,a):
    L,U=self.intersect(I,reflected(J,a));return L,U,self.length((L,U))
 def script(self,timeout=20000,inds=None):
    if inds is None:inds=range(len(self.constraints))
    return '\n'.join([*preamble(timeout),*self.defs,*[f'(assert {self.constraints[i][0]})' for i in inds], '(check-sat)'])
 def certificate_input(self,inds):
    return dict(decs=[s for s in self.defs if s.startswith('(declare-const ')],defs=[s for s in self.defs if s.startswith('(define-fun ')],asserts=[x for x,l in self.constraints],core=inds)

def build(shape,stage=0,ratio=True,force_t=None):
 m=Model();A=m.assert_;df=m.df;V=m.var
 t=V('t');c=V('c');r=df(add(mul(2,t),c),'r');s=df(add(t,mul(2,c)),'s');q=df(sub(t,c),'q');D=df(sub(mul(2,c),2),'D')
 A(ge(t,1000));A(gt(mul(9,c),add(mul(2,t),9)));A(le(mul(3,c),t))
 if ratio:A(ge(mul(9,c),add(mul(2,t),18)));A(le(mul(9,c),add(mul(2,t),26)))
 if force_t:A(eq(t,force_t))
 d=V('d');A(ge(d,add(c,1)));A(le(mul(2,sub(d,1)),t))
 I=[];H=[];fixed=[];E=[];L=[];U=[];a=[];b=[];x=[];p=[]
 for i,k in enumerate(shape):
    li=V(f'l{i}');ai=V(f'a{i}');bi=V(f'b{i}');ui=V(f'u{i}');L.append(li);U.append(ui);a.append(ai);b.append(bi)
    A(ge(li,neg(r)));A(le(ui,r));A(le(li,ai));A(le(bi,s));A(ge(sub(bi,ai),add(D,1)));A(ge(sub(bi,ai),d));E.append(df(sub(bi,ai),f'e{i}'))
    fix=[(neg(r),sub(li,1)),(add(ui,1),r),(add(ai,1),sub(bi,1))]
    if k==3:
      xi=V(f'x{i}');pi=V(f'p{i}');x.append(xi);p.append(pi);A(le(bi,xi));A(ge(sub(pi,xi),d));A(gt(pi,s));A(le(pi,ui));fix.append((add(xi,1),sub(pi,1)));I.append([(li,ai),(bi,xi),(pi,ui)])
    else:
      x.append(None);p.append(None);A(le(bi,ui));I.append([(li,ai),(bi,ui)])
    fixed.append(fix);h=[]
    for j,(lo,hi) in enumerate(I[i]):
       h.append(V(f'hole{i}{j}'));A(ge(h[-1],0));A(le(h[-1],mx(0,sub(sub(hi,lo),1))))
    H.append(h);A(le(add(*h,*[m.length(v) for v in fix]),t))
 A(eq(sub(p[0],x[0]),d));A(gt(x[0],q))
 R=df(sub(r,p[0]),'R');N=df(add(r,R,1),'N');A(ge(R,0));A(le(add(R,d),s))
 for i,j in [(1,2),(2,1)]:
    A(le(b[i],add(R,d)))
    A(le(add(R,c,1),add(d,1)))
    # Residue paths: one usable bad gap; remove blocked residues through mandatory holes.
    window=reflected((a[i],sub(b[i],1)),p[0])
    for J in fixed[j]:
      overlap=m.length(m.intersect(window,J));A(le(add(R,c,1,mn(d,overlap)),add(d,1)))
 # A isolation: actual outside-domain holes dominate mandatory ones.
 for i,j in [(1,2),(2,1)]:
    oi=df(add(*[m.length(m.intersect(J,(add(R,d,1),r))) for J in fixed[i]]),f'O{i}')
    oj=df(add(*[m.length(m.intersect(J,(add(R,1),r))) for J in fixed[j]]))
    A(le(add(N,mul(2,oi),oj),mul(3,t)))
    save=df(add(*[m.length(m.intersect(m.intersect(J,shift(J,neg(d))),(neg(r),R))) for J in fixed[i]]))
    A(le(add(N,mul(2,oi),oj,save),mul(3,t)))
 # Negative midpoint bound; h=floor(d/2).
 h=V('half');A(le(mul(2,h),d));A(le(d,add(mul(2,h),1)));ell=df(sub(d,h),'ell')
 for i in [1,2]:
    P=df(add(*[m.length(m.intersect(J,(ell,r))) for J in fixed[i]]),f'P{i}')
    save=df(add(*[m.length(m.intersect(m.intersect(J,shift(J,neg(d))),(neg(r),sub(neg(h),1)))) for J in fixed[i]]))
    A(le(add(mul(2,P),save),add(q,h)))
 # Boolean compatibility is actual group equality. Adjacent blocks differ.
 C={};eq02={}
 for i,k in enumerate(shape):
    if k==3:eq02[i]=V(f'eq{i}02','Bool')
 for k in product(*[range(n) for n in shape]):C[k]=V('ok'+''.join(map(str,k)),'Bool')
 for i,k in enumerate(shape):
    others=[j for j in range(3) if j!=i]
    for jk in product(*[range(shape[j]) for j in others]):
      v=[0,0,0];v[others[0]],v[others[1]]=jk;vals=[]
      for z in range(k):v[i]=z;vals.append(C[tuple(v)])
      for aa,bb in zip(vals,vals[1:]):A(NOT(AND(aa,bb)))
      if k==3:
        A(IMP(eq02[i],eq(vals[0],vals[2])));A(IMP(NOT(eq02[i]),NOT(AND(vals[0],vals[2]))))
    # Every block is nonempty and every retained label participates in a triple.
    for z in range(k):A(OR(*[c for key,c in C.items() if key[i]==z]))
 windows=[]
 for key,ok in C.items():
    for i in range(3):
      j,k=[a for a in range(3) if a!=i];Bi=I[i][key[i]];Bj=I[j][key[j]];Bk=I[k][key[k]]
      J=reflected((add(Bj[0],Bk[0]),add(Bj[1],Bk[1])),0)
      n=m.length(m.intersect(Bi,J));A(IMP(NOT(ok),le(n,add(*[H[z][key[z]] for z in range(3)]))))
      for ai in dict.fromkeys(Bi):
        lo,hi,n=m.window(Bj,Bk,ai)
        A(IMP(NOT(ok),le(n,add(H[j][key[j]],H[k][key[k]]))))
        if stage>=1:
         c1=m.length(m.intersect((lo,hi),(add(Bj[0],1),sub(Bj[1],1))))
         c2=m.length(m.intersect(reflected((lo,hi),ai),(add(Bk[0],1),sub(Bk[1],1))))
         A(IMP(NOT(ok),le(n,add(mn(c1,H[j][key[j]]),mn(c2,H[k][key[k]])))))
        windows.append((ok,n,{(j,key[j]):(lo,hi),(k,key[k]):reflected((lo,hi),ai)}))
 if stage>=2:
   for w1,w2 in combinations(windows,2):
    ok1,n1,m1=w1;ok2,n2,m2=w2
    overlap=m1.keys()&m2.keys()
    if not overlap:continue
    counts=[]
    for z in sorted(m1.keys()|m2.keys()):
      h=H[z[0]][z[1]];counts.append(h)
      if z in overlap:
        counts.append(mn(h,m.length(m.intersect(m1[z],m2[z]))))
    A(IMP(AND(NOT(ok1),NOT(ok2)),le(add(n1,n2),add(*counts))))
 return m
