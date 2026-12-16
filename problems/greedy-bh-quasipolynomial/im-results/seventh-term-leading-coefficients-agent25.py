"""Exact leading coefficients for all 30 residues of gamma_7.
Run Python 3 (no -O), libz3.so.4, next to the sixth-term and asymptotic-separation
certificates. Z3 only produces proof objects; exact rational checking is mandatory.
"""
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path
import sys

PTH=Path(__file__).parent
C=run_path(str(PTH/'sixth-term-certificate-agent25.py'))
D=run_path(str(PTH/'seventh-term-asymptotic-separation-agent25.py'))
B=D['B']; shifts=D['shifts']
V='nabcd'
TYPES=[(0,(1,23,7,6,16)),(1,(24,18,6,8,16)),(0,(23,7,1,6,16)),
       (1,(7,23,7,6,16)),(1,(7,23,1,6,16))]
R=(0,1,2,3,0,1,2,3,2,3,0,1,0,4,2,1,0,3,2,3,2,1,0,3,2,4,2,3,0,3)
T=(F(28,75),F(23,60),F(28,75),F(28,75),F(28,75))
DELTA=F(1,1000)
# Each pair of rows specifies the two endpoints of a rational segment:
# (x0,t_i), (x1,t_i+DELTA). All coordinates are exact.
ENDS=[(('53/5','58/5','11/5','76/5','33/5'),('1061/100','1159/100','219/100','759/50','33/5')),
      (('21/88','23/88','851/88','1471/88','773/88'),('49/100','1/150','749/75','17','849/100')),
      (('58/5','11/5','53/5','76/5','33/5'),('1159/100','219/100','53/5','1519/100','33/5')),
      (('13/5','58/5','11/5','76/5','33/5'),('3377/1300','7531/650','1427/650','19739/1300','8577/1300')),
      (('13/5','58/5','53/5','76/5','33/5'),('3377/1300','7531/650','3448/325','19739/1300','8577/1300'))]

def kernel(i):
    p,K=TYPES[i]
    return ((30,0,0,0,0),(0,30,0,0,0),(15,15,15,0,0),
            (25 if p else 5,5,5,20,0),K)

def W(i):
    for q in (1,2):
        P=30*(1-q*T[i])
        for s,v in shifts(kernel(i),q,P,30):yield q,s,v

def failures(q,v,t):
    for mask in range(1,32):
        f=tuple(int(mask>>j&1) for j in range(5));sv=sum(v[j]*f[j] for j in range(5))
        yield tuple(-q*x for x in f),sv+30*(1-q*t),True
        yield tuple(q*x for x in f),30-sv,False

def value(f,b,x):return sum(a*y for a,y in zip(f,x))+b

def upper(i):
    x0,x1=[tuple(map(F,a)) for a in ENDS[i]]
    assert all(0<a<b for x in (x0,x1) for a,b in zip(x,B))
    count=0
    for q,s,v in W(i):
        # A common failure inequality is weak at endpoint 0, strict at endpoint 1.
        assert any(value(f,b,x0)<=0 and value(g,c,x1)<0
                   for (f,b,_),(g,c,_) in zip(failures(q,v,T[i]),failures(q,v,T[i]+DELTA)))
        count+=1
    assert count==(605,657,609,630,615)[i],count
    return count

def clauses(i):
    cl=[]
    for j,b in enumerate(B):
        f=tuple(int(j==k) for k in range(5));cl.append(((f,F(-b),False),))
        cl.append(((tuple(-x for x in f),F(0),False),))
    for q,s,v in W(i):
        if s[-1]<-q:continue
        cs=[]
        for f,b,st in failures(q,v,T[i]):
            # Negative coordinates of f minimize the expression at the upper corner;
            # nonnegative coordinates at zero. Omit impossible failure disjuncts.
            minimum=b+sum(min(0,a)*z for a,z in zip(f,B))
            if minimum<0 or (minimum==0 and not st):cs.append((f,b,st))
        cl.append(tuple(cs))
    return cl

def format_le(coef,bound,strict=False):
    terms=[]
    for x,c in zip(V,coef):
        if c==1:terms.append(x)
        elif c==-1:terms.append(f'(- {x})')
        elif c:terms.append(f'(* {c} {x})')
    e=terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
    def rat(x):
        x=F(x);return str(x.numerator) if x.denominator==1 else f'(/ {x.numerator} {x.denominator})'
    return f'({"<" if strict else "<="} {e} {rat(bound)})'

def make(cl):
    Q=['(set-option :produce-proofs true)','(set-option :timeout 30000)','(set-logic QF_LRA)']
    Q+=['(declare-const '+v+' Real)' for v in V]
    for c in cl:
        cc=[format_le(f,-b,st) for f,b,st in c]
        Q.append('(assert '+('false' if not cc else cc[0] if len(cc)==1 else '(or '+' '.join(cc)+')')+')')
    return '\n'.join(Q+['(check-sat)','(get-proof)'])

Proof=C['Proof']; clause=C['clause']; neg=C['neg']; infeasible=C['infeasible']
class Checker(C['Checker']):
    def val(self,x):
        # In a mixed strict/weak formula, a tautological disjunction can be
        # normalized to True before unit resolution. Retain the old syntactic
        # check, with an exact implication fallback for that situation.
        if isinstance(x,list) and x[0]=='unit-resolution':
            a=[self.val(v) for v in x[1:]];ps=a[:-1];c=a[-1]
            C['stats']['unit-resolution']+=1
            assert all(isinstance(p,Proof) for p in ps)
            left=set(clause(ps[0].conclusion))
            for p in ps[1:]:
                unit=p.conclusion;assert len(clause(unit))==1
                left.discard(neg(unit))
            if not left<=clause(c):
                assert all(infeasible([u,*[p.conclusion for p in ps[1:]],
                                       *[neg(v) for v in clause(c)]])
                           for u in clause(ps[0].conclusion))
            return Proof(c,frozenset().union(*(p.hypotheses for p in ps)))
        return super().val(x)

def lower(i):
    cl=clauses(i);C['stats'].clear()
    assertions=[C['disj'](*(C['lit'](f+(b,),st) for f,b,st in c)) for c in cl]
    p=C['run'](make(cl));assert Checker(assertions).check(p)
    return [C['stats'][x] for x in ('th-lemma','unit-resolution','lemma')]

if __name__=='__main__':
    for i in (list(map(int,sys.argv[1:])) or range(5)):
        print(i,'PASS',upper(i),lower(i),flush=True)
