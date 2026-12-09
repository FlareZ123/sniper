#!/usr/bin/env python3
"""Exact RUP exclusion of a labelled triple layer on ten exterior points.

python palette12_agent13.py prove /tmp/palette12  # libz3.so.4 required
python palette12_agent13.py check /tmp/palette12.rup  # standard library only
The SAT solver is only an untrusted proof producer; check() independently
reconstructs the mathematical CNF and verifies every RUP addition.
"""
import ctypes
import hashlib
import itertools as I
import sys
from pathlib import Path

V=tuple(range(10))
C={k:list(I.combinations(V,k)) for k in (3,4,5)}
sub=I.combinations
names=[(c,S) for c in ('r','b','g') for S in C[4 if c=='g' else 3]]
index={key:i+1 for i,key in enumerate(names)}

def formula():
    v=lambda c,S:index[c,S]
    sort=lambda S:tuple(sorted(S))
    clauses=[]
    def add(*ls):
        c=tuple(dict.fromkeys(ls))
        if not any(-l in c for l in c): clauses.append(c)
    for S in C[3]:
        R,B=v('r',S),v('b',S)
        add(-R,-B)
        gs=[v('g',sort(S+(x,))) for x in V if x not in S]
        for c in (R,B):
            for T in sub(gs,3): add(-c,*T)
            for T in sub(gs,6): add(-c,*(-x for x in T))
    for Q in C[4]:
        R=[v('r',S) for S in sub(Q,3)]
        B=[v('b',S) for S in sub(Q,3)]
        g=v('g',Q)
        add(-g,*R);add(-g,*B)
        for r in R:
            for b in B: add(-r,-b,g)
        for L in (R,B):
            for x,y in sub(L,2): add(-g,-x,-y)
    for U in C[5]:
        T=list(sub(U,3))
        add(*(v(c,S) for c in ('r','b') for S in T))
        for S in T:
            q1,q2=(v('g',sort(S+(x,))) for x in U if x not in S)
            for c,d in (('r','b'),('b','r')):
                for T0 in T: add(-v(c,S),q1,q2,-v(d,T0))
    # Any nonempty equality layer has a red core with two bad extensions.
    # Relabel its triple and bad points as 012,3,4, a good point as 5,
    # and its unique adjacent blue core as 015.
    add(v('r',(0,1,2)))
    add(-v('g',(0,1,2,3)))
    add(-v('g',(0,1,2,4)))
    add(v('b',(0,1,5)))
    return list(dict.fromkeys(clauses))

def dimacs(F):
    return 'p cnf %d %d\n'%(len(names),len(F))+''.join(' '.join(map(str,c))+' 0\n' for c in F)

def digest(s): return hashlib.sha256(s.encode('ascii')).hexdigest()

def parse_clause(tokens):
    ints=list(map(int,tokens))
    if not ints or ints[-1]!=0 or any(x==0 for x in ints[:-1]):
        raise ValueError('invalid clause')
    return ints[:-1]

def convert_trace(F,trace):
    # Confirm that every input clause is exactly our formula after a single
    # bijective variable renaming. Never accept extra solver input clauses.
    lines=trace.splitlines()
    inp=[parse_clause(l.split()[1:]) for l in lines if l.startswith('i ')]
    if len(inp)!=len(F): raise ValueError('different input clause count')
    m={};seen=set()
    for c,d in zip(F,inp):
        a1=[x for x in c if abs(x) not in m]
        a2=[x for x in d if abs(x) not in seen]
        known={m[abs(x)]*(1 if x>0 else -1) for x in c if abs(x) in m}
        known2={x for x in d if abs(x) in seen}
        if known!=known2 or len(a1)!=len(a2): raise ValueError('input mapping mismatch')
        for a,b in zip(a1,a2):
            if a*b<0 or abs(b) in seen: raise ValueError('input mapping sign/bijection')
            m[abs(a)]=abs(b);seen.add(abs(b))
    if len(m)!=len(names): raise ValueError('incomplete input mapping')
    inv={v:k for k,v in m.items()}
    for c,d in zip(F,inp):
        if {m[abs(x)]*(1 if x>0 else -1) for x in c}!=set(d):
            raise ValueError('input mapping final check')
    out=[]
    for line in lines:
        if not line or line.startswith(('i ','d ')): continue
        c=parse_clause(line.split())
        out.append(' '.join([str(inv[abs(x)]*(1 if x>0 else -1)) for x in c]+['0']))
        if not c: break
    return '\n'.join(out)+'\n'

class RUP:
    def __init__(self,n,F):
        self.n=n;self.clauses=[];self.watch=[[] for _ in range(2*n+2)]
        self.units=[];self.empty=False
        for c in F:self.add(c)
    def idx(self,l):return 2*abs(l)+(l<0)
    def add(self,c):
        if any(not 1<=abs(l)<=self.n for l in c):raise ValueError('literal out of range')
        c=list(dict.fromkeys(c))
        if any(-l in c for l in c):return # tautology is redundant
        if not c:self.empty=True;return
        if len(c)==1:self.units.append(c[0]);return
        i=len(self.clauses);self.clauses.append(c)
        self.watch[self.idx(c[0])].append(i);self.watch[self.idx(c[1])].append(i)
    def rup(self,c):
        if self.empty:return True
        n=self.n;val=[0]*(n+1);trail=[]
        def get(l):return val[abs(l)] if l>0 else -val[-l]
        def put(l):
            if get(l):return get(l)>0
            val[abs(l)]=1 if l>0 else -1;trail.append(l);return True
        for l in c:
            if not 1<=abs(l)<=n:raise ValueError('literal out of range')
        for l in self.units:
            if not put(l):return True
        for l in c:
            if not put(-l):return True
        for x in trail:
            l=-x;w=self.watch[self.idx(l)];j=0
            while j<len(w):
                k=w[j];a=self.clauses[k]
                if a[1]!=l:a[0],a[1]=a[1],a[0]
                if a[1]!=l:raise RuntimeError('invalid watch invariant')
                if get(a[0])>0:j+=1;continue
                q=2
                while q<len(a) and get(a[q])<0:q+=1
                if q<len(a):
                    a[q],a[1]=a[1],a[q]
                    self.watch[self.idx(a[1])].append(k)
                    w[j]=w[-1];w.pop();continue
                if not put(a[0]):return True
                j+=1
        return False

def check(proof):
    F=formula();cnf=dimacs(F);solver=RUP(len(names),F)
    steps=0
    for line in proof.splitlines():
        c=parse_clause(line.split());steps+=1
        if not solver.rup(c):raise ValueError('non-RUP addition %d: %s'%(steps,line))
        solver.add(c)
        if not c:
            print('CNF:',len(names),'variables,',len(F),'clauses, SHA256',digest(cnf))
            print('RUP:',steps,'additions, SHA256',digest(proof),'PASS')
            return
    raise ValueError('proof never derives empty clause')

def prove(prefix):
    F=formula();p=Path(prefix).resolve()
    p.with_suffix('.cnf').write_text(dimacs(F),encoding='ascii')
    trace=p.with_suffix('.drat');trace.unlink(missing_ok=True)
    a=['(set-option :timeout 180000)',
       '(set-option :sat.drat.file "'+str(trace)+'")',
       '(set-option :sat.drat.check_unsat true)']
    for i in range(1,len(names)+1):a.append('(declare-const x%d Bool)'%i)
    def atom(l):return 'x%d'%l if l>0 else '(not x%d)'%-l
    for c in F:a.append('(assert '+(atom(c[0]) if len(c)==1 else '(or '+' '.join(map(atom,c))+')')+')')
    a.append('(check-sat-using sat)');s='\n'.join(a)
    z=ctypes.CDLL('libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]
    z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    ctx=z.Z3_mk_context(z.Z3_mk_config())
    result=z.Z3_eval_smtlib2_string(ctx,s.encode()).decode().strip()
    if result!='unsat':raise ValueError('solver did not produce UNSAT: '+result)
    proof=convert_trace(F,trace.read_text(encoding='ascii'))
    p.with_suffix('.rup').write_text(proof,encoding='ascii')
    check(proof)

if __name__=='__main__':
    if len(sys.argv)!=3 or sys.argv[1] not in ('prove','check'):
        raise SystemExit(__doc__)
    if sys.argv[1]=='prove':prove(sys.argv[2])
    else:check(Path(sys.argv[2]).read_text(encoding='ascii'))
