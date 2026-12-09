# Rebuild the cyclic reflection case, emit exact CNF, optionally generate proof hints.
# Python 3; trace generation uses libz3.so.4 (tested Z3 4.13.3).
# Usage: python mixed_cyclic_cnf_agent11.py [--trace]
import itertools as it
import ctypes as C
import sys
import re
p=list(it.permutations(range(5))); e=tuple(range(5)); g=(1,0,3,2,4)
h=(2,3,1,0,4); rel=[e,h,g,tuple(h[g[a]] for a in range(5))]
rev=[0,1,0,1]; flip=[0,1,0,1]
def act(v,k):
    v=tuple(rel[k][x] if x<5 else 5 for x in v)
    return v[::-1] if rev[k] else v
raw=[list(zip((5,)+s[:-1],s,s[1:]+(5,))) for s in p]
views=sorted(set(it.chain.from_iterable(raw)))
reps=sorted({min(act(v,k) for k in range(4)) for v in views})
ix={v:i for i,v in enumerate(reps)}
cv={v:min((ix[act(v,k)],flip[k]) for k in range(4) if act(v,k) in ix) for v in views}
doms=[(2,) if any(act(v,k)==v and flip[k] for k in range(4)) else (0,1,2) for v in reps]
assert len(views)==100 and len(reps)==25 and all(len(d)==3 for d in doms)
doms[0]=(0,2)
w=[1,6,36]; cs=set(); pairs=0
for i,j in it.combinations(range(120),2):
    if not set(raw[i])&set(raw[j]):continue
    pairs+=1; t={}
    for sign,seat in ((1,i),(-1,j)):
        for v in raw[seat]:
            x,f=cv[v]; tab=t.setdefault(x,[0,0,0])
            for a in range(3):tab[a]+=sign*w[1-a if f and a<2 else a]
    a=tuple((x,tuple(t[x])) for x in sorted(t) if any(t[x]))
    b=tuple((x,tuple(-v for v in tab)) for x,tab in a);cs.add(min(a,b))
assert pairs==1260 and len(cs)==580
clauses=set()
for cs0 in cs:
    const=0; terms=[]
    for x,t in cs0:
        if len({t[a] for a in doms[x]})==1: const+=t[doms[x][0]]
        else:terms.append((x,t))
    for ass in it.product(*(doms[x] for x,_ in terms)):
        if const+sum(t[a] for (x,t),a in zip(terms,ass))==0:
            clauses.add(tuple((x,a) for (x,t),a in zip(terms,ass)))
assert len(clauses)==88826
lines=['(set-option :sat.drat.file "slip.drat")','(set-option :sat.drat.binary false)','(set-option :sat.drat.check_unsat true)','(set-option :timeout 120000)','(set-logic QF_FD)']
for i,d in enumerate(doms):
    for a in d:lines.append(f'(declare-const x{i}_{a} Bool)')
    lines.append('(assert (or '+ ' '.join(f'x{i}_{a}' for a in d)+'))')
    for a,b in it.combinations(d,2):lines.append(f'(assert (or (not x{i}_{a}) (not x{i}_{b})))')
for c in sorted(clauses):
    lines.append('(assert '+('(or '+' '.join(f'(not x{x}_{a})' for x,a in c)+')' if c else 'false')+')')
lines.append('(check-sat)')
variables={};cnf=[]
for l in lines:
    if l.startswith('(declare-const '):variables[l.split()[1]]=len(variables)+1
    if l.startswith('(assert '):
        terms=re.findall(r'\(not (x\d+_\d+)\)|(x\d+_\d+)',l)
        cnf.append(tuple(-variables[a] if a else variables[b] for a,b in terms))
assert len(variables)==74 and len(cnf)==88924
with open('slip.cnf','w') as f:
    print('p cnf',len(variables),len(cnf),file=f)
    for c in cnf:print(*c,0,file=f)
print('25 ternary representatives, 580 inequalities, 74 Boolean variables, 88924 clauses',flush=True)
if '--trace' in sys.argv:
    z=C.CDLL('libz3.so.4')
    z.Z3_mk_config.restype=C.c_void_p
    z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
    z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
    ctx=z.Z3_mk_context(z.Z3_mk_config())
    out=z.Z3_eval_smtlib2_string(ctx,'\n'.join(lines).encode()).decode()
    print(out,flush=True)
    assert out.strip()=='unsat'
