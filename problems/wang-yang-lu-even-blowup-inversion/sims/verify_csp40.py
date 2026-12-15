#!/usr/bin/env python3
from itertools import product
import random, subprocess, sys
random.seed(40)
cases=[];expected=[]
for i in range(150):
    n=random.choice([1,2,3,4]);N=1<<n
    A=[set()]+[{x for x in range(N) if random.random()<random.uniform(.25,.95)} for _ in range(15)]
    ok=False
    for xs in product(*(A[l] for l in (1,2,4,8))):
        y=[0]*16
        for l in range(1,16):y[l]=y[l&(l-1)]^xs[(l&-l).bit_length()-1]
        if all(y[l] in A[l] for l in range(1,16)):ok=True;break
    cases.append(f'{i} {n}\n'+'\n'.join(' '.join(map(str,[len(a),*sorted(a)])) for a in A[1:])+'\n')
    expected.append(10 if ok else 20)
r=subprocess.run([sys.argv[1],'10'],input=''.join(cases),text=True,capture_output=True,check=True)
actual=[int(s.split()[1]) for s in r.stdout.splitlines()]
assert actual==expected
print('PASS',len(actual),'independent exhaustive CSP regressions',actual.count(10),'SAT',actual.count(20),'UNSAT')
