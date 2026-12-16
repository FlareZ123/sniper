#!/usr/bin/env python3
"""Independent exact check of Agent 4's original 28-profile data.
Read the DATA literal by AST, never import or execute the original checker.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import ast, importlib.util
here=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('newcheck',here/'check-2tree-agent47.py')
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)

def check(path=here/'check-certificate.py'):
    tree=ast.parse(path.read_text())
    data=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign)
              and any(isinstance(t,ast.Name) and t.id=='DATA' for t in n.targets))
    A=[]
    for line in data.strip().splitlines():
        d,i,p=line.split(); d=int(d)
        A.append(tuple(None if c=='.' else -int(c) for c in i)+
                 tuple(None if c=='.' else d-int(c) for c in p))
    T=[]
    for l,r in product(range(16),repeat=2):
        for off,fun in [(0,m.iso),(16,m.pack)]:
            v=fun(l,r,False)
            if v is not None:T.append((off+l,off+r,off+v[0],v[1]))
    B=[None]*32
    for a,b in product(range(3),repeat=2):
        if a or b:
            aa=m.code(*m.flags(a)[:2],m.flags(a)[2] or b==1)
            bb=m.code(*m.flags(b)[:2],m.flags(b)[2] or a==1)
            B[m.idx(aa,bb)]=0
    for k in (1,4,15):B[k+16]=0
    assert len(A)==28 and all(len(a)==32 for a in A)
    assert all(v is None or m.valid(*divmod(i,4)) for a in A for i,v in enumerate(a[16:]))
    assert [(i,m.implies(a,B)) for i,a in enumerate(A) if m.implies(a,B) is not None]==[(0,0)]
    assert all(m.root_margin(a)>=0 for a in A)
    print('Original root margins:',dict(Counter(map(m.root_margin,A))))
    shifts=Counter(); counts=Counter()
    for i,j in product(range(len(A)),repeat=2):
        raw=m.merge(A[i],A[j],T)
        W=[(k,m.implies(a,raw)) for k,a in enumerate(A) if m.implies(a,raw) is not None]
        assert W,(i,j)
        shifts[W[0][1]]+=1; counts[len(W)]+=1
    print('Original 784 ordered closures; shifts:',dict(sorted(shifts.items())),'multiplicity:',dict(sorted(counts.items())))
    print('PASS: independent review of original certificate')
if __name__=='__main__':check()
