#!/usr/bin/env python3
"""Independent checker for the restricted Z3 QF_LIA proof trace.
The structural rules are checked here; arithmetic/Boolean rewrites and theory
lemmas are exported as standalone Lean omega obligations. Floating-point LP only proposes supports; exact rational
Farkas identities or Lean must certify all arithmetic. The final conclusion must be false with no open hypotheses.
"""
import re,sys,itertools,collections,json,math
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from functools import lru_cache
sys.setrecursionlimit(50000)

def parse(s):
    stack=[[]]
    for t in re.findall(r'\(|\)|[^\s()]+',s):
        if t=='(':stack.append([])
        elif t==')':
            v=tuple(stack.pop());stack[-1].append(v)
        else:stack[-1].append(t)
    assert len(stack)==1
    return tuple(stack[0])

smt=open('slack_check.smt2').read()
cmds=parse(smt);defs={};variables=set();assertions=set()

def expand(x,env):
    if isinstance(x,str):return env.get(x,x)
    return tuple(expand(y,env) for y in x)
for cmd in cmds:
    if cmd[0]=='declare-const':variables.add(cmd[1]);assert cmd[2]=='Int'
    elif cmd[0]=='define-fun':assert cmd[2]==() and cmd[3]=='Int';defs[cmd[1]]=expand(cmd[4],defs)
    elif cmd[0]=='assert':assertions.add(expand(cmd[1],defs))

p=parse(open('slack_unsat_proof.txt').read());print('top',len(p),p[0][0],len(p[0]),flush=True)
# Z3 emits ((set-logic QF_LIA) (proof ...))
if len(p)==1 and p[0][0][0]=='set-logic':p=p[0]
assert p[1][0]=='proof';p=p[1][1]
# Separate proof environments and formula definitions. Terms are immutable tuples.
env={};proofs={};stats=collections.Counter();obligations=[];seen_obligations=set();asserted_seen=set()

@lru_cache(None)
def is_bool(x):
    if isinstance(x,str):return x in ('true','false')
    return x[0] in ('and','or','not','=>','=','<=','>=','<','>','distinct')
def neg(x):
    return x[1] if isinstance(x,tuple) and x[0]=='not' else ('not',x)
def lits(x):
    if x=='false':return set()
    if isinstance(x,tuple) and x[0]=='or':return set(x[1:])
    return {x}
def iseq(x):return isinstance(x,tuple) and len(x)==3 and x[0]=='='

# Check propositional tautologies independently, treating arithmetic atomic
# comparisons as propositional atoms. Use short-circuit three-valued DPLL.
def bool_atoms(x):
    if x in ('true','false'):return set()
    if isinstance(x,tuple):
        op=x[0]
        if op in ('and','or','not','=>') or (op=='=' and is_bool(x[1]) and is_bool(x[2])):
            return set().union(*(bool_atoms(y) for y in x[1:]))
    return {x}
def propval(x,assn):
    if x=='true':return True
    if x=='false':return False
    if isinstance(x,tuple):
        op=x[0]
        if op=='not':
            v=propval(x[1],assn);return None if v is None else not v
        if op in ('and','or'):
            target=op=='or';unknown=False
            for y in x[1:]:
                v=propval(y,assn)
                if v is target:return target
                if v is None:unknown=True
            return None if unknown else not target
        if op=='=' and is_bool(x[1]) and is_bool(x[2]):
            a=propval(x[1],assn);b=propval(x[2],assn)
            if x[1]==x[2]:return True
            return None if a is None or b is None else a==b
        if op=='=>':return propval(('or',neg(x[1]),x[2]),assn)
    return assn.get(x)
# Canonicalize integer affine atoms exactly. A term with a fixed div/mod
# is an integer-valued opaque symbol (this only weakens propositional checks).
# Primitive inequalities divide by gcd using floor, and negative leading
# coefficients are converted to complements by integral order.
def lin(x):
    if isinstance(x,str):
        if re.fullmatch(r'\d+',x):return {},int(x)
        assert x in variables,('unexpected integer atom',x)
        return {x:1},0
    op=x[0];a=x[1:]
    if op in ('+','-'):
        out={};b=0
        for k,y in enumerate(a):
            v,c=lin(y);sign=-1 if op=='-' and (k or len(a)==1) else 1
            b+=sign*c
            for u,z in v.items():out[u]=out.get(u,0)+sign*z
        return {u:z for u,z in out.items() if z},b
    if op=='*':
        coeff=1;term=None
        for y in a:
            v,c=lin(y)
            if v:
                assert term is None,('nonlinear arithmetic',x);term=(v,c)
            else:coeff*=c
        if term is None:return {},coeff
        return {u:z*coeff for u,z in term[0].items() if z*coeff},term[1]*coeff
    if op in ('div','mod'):
        assert len(a)==2 and re.fullmatch(r'\d+',a[1]) and int(a[1])>0
        v,c=lin(a[0]);den=int(a[1])
        if not v:return {},c//den if op=='div' else c%den
        key=(op,tuple(sorted(v.items(),key=lambda z:repr(z[0]))),c,den)
        return {key:1},0
    raise AssertionError(('integer term',x))

def le_atom(x,y,strict=False):
    v,b=lin(('-',x,y));bound=-b-int(strict)
    if not v:return 'true' if bound>=0 else 'false'
    g=math.gcd(*v.values());assert g>0
    v=tuple(sorted(((u,z//g) for u,z in v.items()),key=lambda z:repr(z[0])))
    bound//=g
    if v[0][1]<0:
        return ('not',('lin_le',tuple((u,-z) for u,z in v),-bound-1))
    return ('lin_le',v,bound)

def connective(op,items):
    flat=[]
    for y in items:
        if y==('false' if op=='and' else 'true'):return y
        if y==('true' if op=='and' else 'false'):continue
        if isinstance(y,tuple) and y[0]==op:flat.extend(y[1:])
        else:flat.append(y)
    ss=set(flat)
    if any(neg(y) in ss for y in ss):return 'false' if op=='and' else 'true'
    if not ss:return 'true' if op=='and' else 'false'
    if len(ss)==1:return next(iter(ss))
    return (op,*sorted(ss,key=repr))

def negate(x):
    if x=='true':return 'false'
    if x=='false':return 'true'
    if isinstance(x,tuple):
        if x[0]=='not':return x[1]
        if x[0] in ('and','or'):return connective('or' if x[0]=='and' else 'and',[negate(y) for y in x[1:]])
    return ('not',x)

@lru_cache(None)
def canonical(x):
    if x in ('true','false'):return x
    assert isinstance(x,tuple),('Boolean atom',x)
    op=x[0];a=x[1:]
    if op in ('and','or'):return connective(op,[canonical(y) for y in a])
    if op=='not':assert len(a)==1;return negate(canonical(a[0]))
    if op=='=>':assert len(a)==2;return connective('or',[negate(canonical(a[0])),canonical(a[1])])
    if op=='=':
        assert len(a)==2 and is_bool(a[0])==is_bool(a[1])
        if is_bool(a[0]):
            p,q=map(canonical,a)
            if p==q:return 'true'
            return connective('and',[connective('or',[negate(p),q]),connective('or',[p,negate(q)])])
        return connective('and',[le_atom(a[0],a[1]),le_atom(a[1],a[0])])
    if op in ('<=','>=','<','>'):
        assert len(a)==2
        return le_atom(a[0],a[1],op=='<') if op in ('<=','<') else le_atom(a[1],a[0],op=='>')
    raise AssertionError(('Boolean operator',op))

def taut(x):
    x=canonical(x)
    if x=='true':return True
    if x=='false':return False
    atoms=sorted(bool_atoms(x),key=repr);assn={}
    budget=20000
    def rec():
        nonlocal budget
        budget-=1
        if budget<0:return False
        v=propval(x,assn)
        if v is not None:return v
        a=next(a for a in atoms if a not in assn)
        assn[a]=False
        if not rec():assn.pop(a);return False
        assn[a]=True;z=rec();assn.pop(a);return z
    return rec()

# Exact rational Farkas replay. HiGHS merely suggests a sparse support;
# all multipliers are reconstructed over Fraction and checked exactly.
farkas_count=0;farkas_calls=0

def branches(x,limit=128):
    if x=='false':return []
    if x=='true':return [[]]
    if x[0]=='and':
        out=[[]]
        for y in x[1:]:
            b=branches(y,limit)
            if b is None or len(out)*len(b)>limit:return None
            out=[a+c for a in out for c in b]
        return out
    if x[0]=='or':
        out=[]
        for y in x[1:]:
            b=branches(y,limit)
            if b is None:return None
            out+=b
            if len(out)>limit:return None
        return out
    assert x[0]=='lin_le' or (x[0]=='not' and x[1][0]=='lin_le')
    return [[x]]

def exact_support(A,b,support):
    # Solve A^T*y=0, sum y=1 on the proposed support.
    k=len(support)
    if not k:return False
    M=[[Fraction(row[i]) for i in support]+[Fraction(0)] for row in zip(*A)]
    M.append([Fraction(1)]*k+[Fraction(1)])
    p=0;cols=[]
    for c in range(k):
        r=next((r for r in range(p,len(M)) if M[r][c]),None)
        if r is None:continue
        M[p],M[r]=M[r],M[p];z=M[p][c];M[p]=[x/z for x in M[p]]
        for r in range(len(M)):
            if r==p or not M[r][c]:continue
            z=M[r][c];M[r]=[a-z*q for a,q in zip(M[r],M[p])]
        cols.append(c);p+=1
    if any(not any(row[:-1]) and row[-1] for row in M):return False
    if p!=k:return False
    y=[Fraction(0)]*k
    for r,c in enumerate(cols):y[c]=M[r][-1]
    if any(z<0 for z in y):return False
    if sum(y)!=1:return False
    if any(sum(y[t]*A[i][c] for t,i in enumerate(support))!=0 for c in range(len(A[0]))):return False
    return sum(y[t]*b[i] for t,i in enumerate(support))<0

def farkas_clause(cl):
    # Literal and complement in the same branch is already contradictory.
    cl=set(cl)
    if any(neg(x) in cl for x in cl):return True
    rows=[]
    for x in sorted(cl,key=repr):
        sign=1
        if x[0]=='not':sign=-1;x=x[1]
        assert x[0]=='lin_le';v=dict(x[1]);bound=x[2]
        rows.append(({u:sign*z for u,z in v.items()},bound if sign==1 else -bound-1))
    # Add valid integer quotient/remainder bounds for any opaque div/mod term.
    todo=set().union(*(set(v) for v,b in rows));seen=set()
    while todo:
        u=min(todo,key=repr);todo.remove(u)
        if u in seen or isinstance(u,str):continue
        seen.add(u);op,terms,c,d=u;assert op in ('div','mod') and d>0
        v=dict(terms);todo.update(set(v)-seen)
        if op=='div':
            # d*q <= n <= d*q+d-1
            rows.append(({**{x:-z for x,z in v.items()},u:d},c))
            rows.append(({**v,u:-d},d-1-c))
        else:
            q=('div',terms,c,d);todo.add(q)
            # r = n-d*q, 0 <= r <= d-1
            rows.append(({u:1},d-1));rows.append(({u:-1},0))
            rows.append(({**{x:-z for x,z in v.items()},q:d,u:1},c))
            rows.append(({**v,q:-d,u:-1},-c))
    cols=sorted(set().union(*(set(v) for v,b in rows)),key=repr)
    if not rows:return False
    if not cols:return any(b<0 for v,b in rows)
    A=[[v.get(c,0) for c in cols] for v,b in rows];b=[b for v,b in rows]
    nr=len(A)
    mat=np.vstack([np.asarray(A,dtype=float).T,np.ones(nr)])
    res=linprog(np.asarray(b,dtype=float),A_eq=mat,b_eq=np.r_[np.zeros(len(cols)),1.],bounds=(0,None),method='highs')
    if not res.success or res.fun>=-1e-8:return False
    support=[i for i,y in enumerate(res.x) if y>1e-9]
    return exact_support(A,b,support)

def farkas(P,z):
    global farkas_count,farkas_calls
    C=connective('and',[*(canonical(x) for x in P),negate(canonical(z))])
    br=branches(C)
    if br is None:return False
    farkas_calls+=1
    if all(farkas_clause(c) for c in br):farkas_count+=1;return True
    return False

# Lean obligations are exact formula implications. If the checker doesn't
# recognize a structural rule, it may instead export its complete validity
# obligation (but only for the rule's explicit premises, not assumptions
# silently accepted). This is safe because Lean must prove the implication.
def obligation(premises,conclusion,kind):
    key=(tuple(premises),conclusion)
    if key not in seen_obligations:
        seen_obligations.add(key)
        if not farkas(premises,conclusion):obligations.append((key,kind))

def f(x):
    if isinstance(x,str):return env.get(x,x)
    return tuple(f(y) for y in x)

def proof(x):
    if isinstance(x,str):return proofs[x]
    rule=x[0];args=x[1:]
    if isinstance(rule,tuple):
        assert rule[0]=='_' and rule[1]=='th-lemma',rule;rule='th-lemma'
    stats[rule]+=1
    if rule=="true-axiom":assert args==("true",);return "true",frozenset()
    if rule=='asserted':
        assert len(args)==1;z=f(args[0]);assert z in assertions,('unknown assertion',z)
        asserted_seen.add(z);return z,frozenset()
    if rule=='hypothesis':
        assert len(args)==1;z=f(args[0]);return z,frozenset([z])
    if rule in ('rewrite','def-axiom'):
        assert len(args)==1;z=f(args[0]);
        if not taut(z):obligation([],z,rule)
        return z,frozenset()
    if rule=='lemma':
        assert len(args)==2;a,H=proof(args[0]);z=f(args[1]);assert a=='false',('lemma not false',a)
        if not ({neg(y) for y in H}<=lits(z) or taut(('=>',('or',*(neg(y) for y in H)),z))):
            obligation([('or',*(neg(y) for y in H))],z,'lemma-discharge')
        return z,frozenset()
    # All other rules end in explicit conclusion, except and-elim? handled below.
    if rule in ('and-elim','not-or-elim','mp','trans','monotonicity','unit-resolution','th-lemma'):
        z=f(args[-1]);ps=[proof(y) for y in args[:-1]];P=[a for a,H in ps];H=frozenset().union(*(h for a,h in ps))
        ok=False
        if rule=='mp':ok=len(P)==2 and iseq(P[1]) and P[1][1]==P[0] and P[1][2]==z
        elif rule=='and-elim':ok=len(P)==1 and isinstance(P[0],tuple) and P[0][0]=='and' and z in P[0][1:]
        elif rule=='not-or-elim':ok=len(P)==1 and isinstance(P[0],tuple) and P[0][0]=='not' and isinstance(P[0][1],tuple) and P[0][1][0]=='or' and neg(z) in P[0][1][1:]
        elif rule=='trans':ok=bool(P) and all(iseq(x) for x in P) and iseq(z) and P[0][1]==z[1] and P[-1][2]==z[2] and all(a[2]==b[1] for a,b in zip(P,P[1:]))
        elif rule=='monotonicity':
            if all(iseq(x) for x in P) and iseq(z):
                pairs={(x[1],x[2]) for x in P};pairs|={(b,a) for a,b in pairs}
                def cong(a,b):
                    if a==b or (a,b) in pairs:return True
                    return isinstance(a,tuple) and isinstance(b,tuple) and len(a)==len(b) and a[0]==b[0] and all(cong(c,d) for c,d in zip(a[1:],b[1:]))
                ok=cong(z[1],z[2])
        elif rule=='unit-resolution':
            if P:
                C=lits(P[0]);units={neg(x) for x in P[1:]}
                rem=C-units
                ok=rem<=lits(z) or rem=={z}
                if not ok:
                    # Flatten OR in the remaining literals only. A unit premise
                    # can itself be a compound formula, used atomically.
                    flat=set().union(*(lits(y) for y in rem))
                    ok=flat<=lits(z)
        if not ok:
            # For a theory lemma, or a structural step not matching the
            # fast syntactic rule, prove the explicit implication independently.
            imp=('or',*(neg(y) for y in P),z)
            if not taut(imp):obligation(P,z,rule)
        return z,H
    raise AssertionError(('unhandled rule',rule))

n=0
while isinstance(p,tuple) and p[0]=='let':
    assert len(p)==3 and len(p[1])==1
    name,val=p[1][0];assert name not in env and name not in proofs
    if name.startswith('@'):proofs[name]=proof(val)
    else:env[name]=f(val)
    p=p[2];n+=1
    if n%1000==0:print('parsed',n,'obligations',len(obligations),'Farkas',farkas_count,flush=True)
z,H=proof(p);assert z=='false' and not H,(z,H)
print('checked structural proof',n,'bindings; rules',stats,'assertions',len(asserted_seen),'obligations',len(obligations),'Farkas',farkas_count,flush=True)

# Translate integer/Boolean SMT terms to Lean. The only integer division is by
# a positive literal, matching Lean Int.ediv. Bool equality is iff; Int equality
# is equality. All declared arithmetic symbols are Int.
def lean(x):
    if isinstance(x,str):
        if x=='true':return 'True'
        if x=='false':return 'False'
        if x in variables:return 'v_'+x
        assert re.fullmatch(r'\d+',x),('atom',x)
        return f'({x} : Int)'
    op=x[0];a=x[1:]
    if op=='not':assert len(a)==1;return f'(¬ {lean(a[0])})'
    if op in ('and','or'):
        if not a:return 'True' if op=='and' else 'False'
        return '('+(' ∧ ' if op=='and' else ' ∨ ').join(lean(y) for y in a)+')'
    if op=='=':
        assert len(a)==2;assert is_bool(a[0])==is_bool(a[1]);return '('+lean(a[0])+(' ↔ ' if is_bool(a[0]) else ' = ')+lean(a[1])+')'
    if op=='-':
        if len(a)==1:return f'(- {lean(a[0])})'
        return '('+' - '.join(lean(y) for y in a)+')'
    if op in ('+','*','<=','>=','<','>','div','mod'):
        s={'<=':'≤','>=':'≥','div':'/','mod':'%'}.get(op,op)
        return '('+(' '+s+' ').join(lean(y) for y in a)+')'
    if op=='=>':return '('+' → '.join(lean(y) for y in a)+')'
    raise AssertionError(('unsupported op',op))
def free(x):
    if isinstance(x,str):return {x} if x in variables else set()
    return set().union(*(free(y) for y in x[1:]))

with open('SlackGapObligations.lean','w') as out:
    out.write('import Std.Tactic\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\nset_option linter.unusedVariables false\n\n')
    for k,((P,z),kind) in enumerate(obligations):
        V=sorted(set().union(free(z),*(free(y) for y in P)))
        out.write(f'-- {kind}\ntheorem check_{k} ')
        if V:out.write('('+' '.join('v_'+x for x in V)+' : Int) ')
        for i,y in enumerate(P):out.write(f'(h{i} : {lean(y)}) ')
        out.write(f': {lean(z)} := by omega\n')
print('wrote obligations')
