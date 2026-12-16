"""Generate literal Boolean/bitvector circuit for fixed low/high pair reduction.
All pair labels are explicit; low/high count uses 4-bit arithmetic (at most 9).
The theorem is universally quantified over every bit of the upper triangle not
fixed by the P4. Additional vertices are sorted by their four adjacency bits.
"""
from itertools import combinations
import sys
n=int(sys.argv[1]);k=n-4
pairs=list(combinations(range(n),2));base={(0,2),(1,3),(2,3)}
free=[(i,j) for i,j in pairs if j>=4]
w=max(1,len(free))
print('import Std.Tactic.BVDecide\n\nnamespace DDISat'+str(n)+'\n')
print('set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
print(f'def candidate ({"x" if free else "_x"} : BitVec {w}) : Bool :=')
for i,j in pairs:
    expr=(f'x.getLsbD {free.index((i,j))}' if (i,j) in free else ('true' if (i,j) in base else 'false'))
    print(f'  let e{i}_{j} := {expr}')
def e(i,j):return 'false' if i==j else f'e{min(i,j)}_{max(i,j)}'
def con(xs):return '('+' && '.join(xs)+')' if xs else 'true'
def dis(xs):return '('+' || '.join(xs)+')' if xs else 'false'
def cnt(xs):return '('+' + '.join(f'(bif {x} then 1#4 else 0#4)' for x in xs)+')' if xs else '0#4'
for j in range(4,n) if k>=2 else ():
    print(f'  let t{j} := '+' + '.join(f'(bif {e(i,j)} then {1<<i}#4 else 0#4)' for i in range(4)))
for i,j in pairs:
    print(f'  let lo{i}_{j} := !{e(i,j)} && !'+dis([f'({e(i,z)} && {e(j,z)})' for z in range(n) if z not in (i,j)]))
    print(f'  let hi{i}_{j} := {e(i,j)} && '+con([f'({e(i,z)} || {e(j,z)})' for z in range(n) if z not in (i,j)]))
for i in range(n):
    for tag in ['d','l','h']:
        terms=[e(i,j) if tag=='d' else ('lo' if tag=='l' else 'hi')+f'{min(i,j)}_{max(i,j)}' for j in range(n) if j!=i]
        print(f'  let {tag}{i} := '+cnt(terms))
conditions=[]
for j in range(4,n):conditions.extend([f'(!{e(0,j)} || !{e(1,j)})',f'({e(2,j)} || {e(3,j)})'])
for j in range(4,n-1):conditions.append(f'(t{j} ≤ t{j+1})')
for i,j in pairs:conditions.append(f'(d{i} != d{j} || (l{i} != l{j} && h{i} != h{j}))')
print('  '+(' &&\n  '.join(conditions) if conditions else 'true'))
print(f'\ntheorem no_candidate (x : BitVec {w}) : candidate x = false := by\n  unfold candidate\n  bv_decide (config := {{ timeout := 120, maxSteps := 10000000 }})\n\n#print axioms no_candidate\nend DDISat{n}')
