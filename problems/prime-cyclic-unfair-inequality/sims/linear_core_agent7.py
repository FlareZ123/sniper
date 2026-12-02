"""Independent exact checker for small Boolean/linear rational UNSAT cores.
Uses a complete Boolean tableau plus Fourier-Motzkin elimination with strict
inequalities. No solver or floating-point arithmetic is used by verify().
"""
from fractions import Fraction
from functools import lru_cache
from math import gcd,lcm
from collections import Counter
import re

def primitive(row,sign=False):
    ds=lcm(*(x.denominator for x in row));vv=tuple(int(x*ds) for x in row)
    gg=gcd(*vv)
    if gg:vv=tuple(x//gg for x in vv)
    if sign and any(vv) and next(x for x in vv if x)<0:vv=tuple(-x for x in vv)
    return vv

def parse(s):
    tokens=re.findall(r'\(|\)|[^\s()]+',s);i=0
    def one():
        nonlocal i
        t=tokens[i];i+=1
        if t!='(':return t
        out=[]
        while tokens[i]!=')':out.append(one())
        i+=1;return tuple(out)
    ans=one();assert i==len(tokens);return ans

def affine(node,N):
    if isinstance(node,str):
        if node.startswith('p') and node[1:].isdigit():
            i=int(node[1:]);assert 1<=i<=N
            return tuple(Fraction(int(j==i)) for j in range(N+1))
        return (Fraction(node),)+(Fraction(0),)*N
    op,*args=node;rows=[affine(a,N) for a in args]
    if op=='+':return tuple(sum(row[i] for row in rows) for i in range(N+1))
    if op=='-':
        if len(rows)==1:return tuple(-v for v in rows[0])
        assert len(rows)==2;return tuple(a-b for a,b in zip(*rows))
    if op=='*':
        assert len(rows)==2
        a,b=rows
        if not any(a[1:]):return tuple(a[0]*x for x in b)
        assert not any(b[1:]);return tuple(b[0]*x for x in a)
    if op=='/':
        assert len(rows)==2 and not any(rows[1][1:]) and rows[1][0]
        return tuple(v/rows[1][0] for v in rows[0])
    raise ValueError(node)

def boolean(node):
    if isinstance(node,str):return node in ('true','false') or bool(re.fullmatch(r'[uv]\d+',node))
    return node[0] in ('and','or','not','=>','=','>=','>')

def connective(op,children):
    flat=[]
    for child in children:
        if child==(op=='or'):return child
        if child==(op=='and'):continue
        if child[0]==op:flat.extend(child[1])
        else:flat.append(child)
    unique=tuple(dict.fromkeys(flat))
    if not unique:return op=='and'
    if len(unique)==1:return unique[0]
    return (op,unique)

def nnf(node,N,pol=True):
    if isinstance(node,str):
        if node in ('true','false'):return (node=='true')==pol
        assert boolean(node),node
        return ('lit',('bool',node),pol)
    op,*args=node
    if op=='assert':assert len(args)==1;return nnf(args[0],N,pol)
    if op=='not':assert len(args)==1;return nnf(args[0],N,not pol)
    if op=='=>':assert len(args)==2;return nnf(('or',('not',args[0]),args[1]),N,pol)
    if op in ('and','or'):
        op2=op if pol else ('or' if op=='and' else 'and')
        return connective(op2,[nnf(a,N,pol) for a in args])
    assert op in ('=','>=','>') and len(args)==2,node
    if op=='=' and boolean(args[0]):
        assert boolean(args[1]);a,b=args
        return nnf(('or',('and',a,b),('and',('not',a),('not',b))),N,pol)
    a,b=map(lambda x:affine(x,N),args);row=primitive(tuple(i-j for i,j in zip(a,b)),sign=op=='=')
    if not any(row[1:]):
        val={'=':row[0]==0,'>':row[0]>0,'>=':row[0]>=0}[op]
        return val==pol
    return ('lit',(op,row),pol)

def normalize_rows(rows):
    out={}
    for row,strict in rows:
        row=primitive(tuple(map(Fraction,row)))
        if not any(row[1:]):
            if row[0]<0 or (row[0]==0 and strict):return None
        else:out[row]=out.get(row,False) or strict
    return tuple(sorted(out.items()))

@lru_cache(maxsize=200000)
def fm(rows):
    """Feasibility of rows c0+c.x>=0 (strict flag means >0)."""
    if rows is None:return False
    if not rows:return True
    dim=len(rows[0][0])-1
    if dim==0:return True
    # Eliminate a coordinate with the smallest positive/negative product.
    k=min(range(1,dim+1),key=lambda j:sum(row[j]>0 for row,s in rows)*sum(row[j]<0 for row,s in rows))
    pos=[(r,s) for r,s in rows if r[k]>0];neg=[(r,s) for r,s in rows if r[k]<0]
    new=[(r[:k]+r[k+1:],s) for r,s in rows if not r[k]]
    for p,ps in pos:
        for n,ns in neg:
            new.append((tuple((-n[k])*p[i]+p[k]*n[i] for i in range(dim+1) if i!=k),ps or ns))
    return fm(normalize_rows(new))

@lru_cache(maxsize=200000)
def theory(lits):
    eqs=[];rows=[];neq=[]
    for (op,row),truth in lits:
        if op=='=':
            (eqs if truth else neq).append(tuple(map(Fraction,row)))
        elif op=='>=':rows.append((tuple(map(Fraction,row if truth else tuple(-x for x in row))),not truth))
        else:assert op=='>';rows.append((tuple(map(Fraction,row if truth else tuple(-x for x in row))),truth))
    # Eliminate equality pivots exactly before inequality elimination.
    while eqs:
        p=eqs.pop();k=next((i for i in range(1,len(p)) if p[i]),None)
        if k is None:
            if p[0]:return False
            continue
        def elim(r):
            z=r[k]/p[k]
            return tuple(r[i]-z*p[i] for i in range(len(r)) if i!=k)
        eqs=[elim(r) for r in eqs];neq=[elim(r) for r in neq];rows=[(elim(r),s) for r,s in rows]
    base=normalize_rows(rows)
    if not fm(base):return False
    # A convex nonempty feasible set is not covered by finitely many affine
    # hyperplanes unless it is contained in at least one of them. Check each.
    for r in neq:
        if not any(r[1:]):
            if not r[0]:return False
            continue
        if not fm(normalize_rows([*base,(r,True)])) and not fm(normalize_rows([*base,(tuple(-x for x in r),True)])):
            return False
    return True

def simplify(f,assign):
    if isinstance(f,bool):return f
    if f[0]=='lit':return assign[f[1]]==f[2] if f[1] in assign else f
    return connective(f[0],[simplify(g,assign) for g in f[1]])
def cost(f):
    if isinstance(f,bool) or f[0]=='lit':return 1
    return 1+sum(map(cost,f[1]))

def verify(assertions,N):
    fs=[nnf(parse(s),N) for s in assertions];stats=Counter();seen=set()
    def visit(pending,assign):
        stats['nodes']+=1
        assign=dict(assign);todo=list(pending)
        while True:
            nexttodo=[];changed=False
            while todo:
                f=simplify(todo.pop(),assign)
                if f is False:stats['boolean contradiction']+=1;return False
                if f is True:continue
                if f[0]=='and':todo.extend(f[1]);changed=True;continue
                if f[0]=='lit':
                    _,a,v=f
                    if a in assign and assign[a]!=v:stats['boolean contradiction']+=1;return False
                    if a not in assign:assign[a]=v;changed=True
                else:nexttodo.append(f)
            lits=frozenset((a,v) for a,v in assign.items() if a[0]!='bool')
            if not theory(lits):stats['linear contradiction']+=1;return False
            todo=nexttodo
            if not changed:break
        if not todo:return True
        key=(frozenset(todo),frozenset(assign.items()))
        if key in seen:stats['memo']+=1;return False
        choice=min(todo,key=lambda f:(len(f[1]),cost(f)));todo.remove(choice)
        for g in choice[1]:
            if visit([*todo,g],assign):return True
        seen.add(key);return False
    sat=visit(fs,{})
    return not sat,dict(stats)

if __name__=='__main__':
    examples=[(['(assert (> p1 0))','(assert (>= (- p1) 0))'],1),(['(assert (>= p1 0))','(assert (>= (- p1) 0))','(assert (not (= p1 0)))'],1),(['(assert (or u1 u2))','(assert (not u1))','(assert (not u2))'],1)]
    for a,N in examples:assert verify(a,N)[0]
    assert not verify(['(assert (> p1 0))','(assert (not (= p1 1)))'],1)[0]
    print('self-tests pass')
