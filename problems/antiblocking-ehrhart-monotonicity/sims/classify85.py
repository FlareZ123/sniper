"""Exact polynomial classification of the cube-census output.
Uses only integer polynomial operations and exact finite differences.
"""
from math import factorial
from collections import Counter
from pathlib import Path

def add(a,b):
    n=max(len(a),len(b)); return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n)]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def scale(a,c): return [c*x for x in a]
def powpoly(a,n):
    p=[1]
    for _ in range(n): p=mul(p,a)
    return p
def shift(a,n):
    p=[0]
    for x in reversed(a): p=add(mul(p,[n,1]),[x])
    return p
def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a
def val(a,x):
    r=0
    for y in reversed(a):r=r*x+y
    return r
def interp(L):
    d=len(L)-1; p=[0]; basis=[1]; a=list(L)
    for k in range(d+1):
        p=add(p,scale(basis,a[0]*(factorial(d)//factorial(k))))
        basis=mul(basis,[-k,1]); a=[a[i+1]-a[i] for i in range(len(a)-1)]
    assert all(val(p,i)==factorial(d)*x for i,x in enumerate(L))
    return p

def classify(p,d):
    # Positive means normalized Ehrhart count increases from u+1 to u+2.
    G=trim(add(mul(shift(p,1),powpoly([1,1],d)),scale(mul(p,powpoly([2,1],d)),-1)))
    if G==[0]:return 'constant',None,G,0
    sign=1 if G[-1]>0 else -1
    N=0
    while not all(sign*x>=0 for x in shift(G,N)):
        N=1 if N==0 else N*2
    pos=[u for u in range(N+1) if val(G,u)>0]
    if sign>0:return 'eventual-increase',pos[0] if pos else N+1,G,N
    if pos:return 'transient-increase',pos[0],G,N
    return 'decreasing',None,G,N

if __name__=='__main__':
    totals=Counter(); maxshift=Counter(); bad=[]
    for line in Path('counts.txt').read_text().splitlines():
        d,F,k,*L=map(int,line.split());p=interp(L)
        status,first,G,N=classify(p,d);totals[d,status]+=1;maxshift[d]=max(maxshift[d],N)
        D=trim(add(mul([i*p[i] for i in range(1,len(p))],[1,1]),scale(p,-d)))
        if status=='decreasing': assert all(x<=0 for x in D) and D[0]<0
        if status=='constant': assert D==[0]
        if 'increase' in status:
            bad.append((d,F,L,p,status,first,G,N))
    for key,n in sorted(totals.items()):print(*key,n)
    print('MAX SHIFT',dict(maxshift))
    for row in bad:print('BAD',*row)

# Generate the kernel arithmetic certificate directly from the exact census.
# Usage: python classify85.py > classification.txt; python classify85.py --lean
if __name__=='__main__':
    import sys
    if '--lean' in sys.argv:
        out=['import CubeArithmetic85','open CubeArithmetic85','namespace CubeData85','def cases : List Case := [']
        rows=[]
        for line in Path('counts.txt').read_text().splitlines():
            d,F,n,*L=map(int,line.split());p=interp(L);status,first,G,N=classify(p,d)
            k=-2 if status=='constant' else -1 if status=='decreasing' else first
            assert k is not None and status!='transient-increase'
            rows.append(f'  ⟨{d}, {F}, {L}, {p}, {k}⟩')
        out += [',\n'.join(rows),']','set_option maxHeartbeats 0 in','set_option maxRecDepth 20000 in','theorem all_cases_checked : ∀ r ∈ cases, Check r := by decide','set_option maxHeartbeats 0 in','set_option maxRecDepth 20000 in','theorem case_counts : (cases.filter (fun r => r.d == 5)).length = 180 ∧ (cases.filter (fun r => r.d == 5 && r.k >= 0)).length = 9 := by decide','#print axioms all_cases_checked','#print axioms case_counts','end CubeData85']
        Path('CubeData85.lean').write_text('\n'.join(out)+'\n')
