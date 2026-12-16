import itertools
from itertools import combinations

def bad_masks(k):
    N=(1<<k)-1
    types=[x for x in range(1,N) if x.bit_count()>=2]
    bad=set()
    for size in range(2,k+1):
        for ix in combinations(range(len(types)),size):
            mask=sum(1<<i for i in ix)
            if any(mask&b==b for b in bad):continue
            fam=[types[i] for i in ix]
            if not all(x&y for x,y in combinations(fam,2)):continue
            common=N
            for x in fam:common&=x
            if common==0:bad.add(mask)
    return sorted(bad)

lines=['import Std.Tactic.BVDecide','set_option maxHeartbeats 0','set_option maxRecDepth 8192','namespace GoldenFacet66','']
for k in (4,5):
 N=(1<<k)-1
 types=[x for x in range(1,N) if x.bit_count()>=2];M=len(types)
 bad=bad_masks(k)
 lines+=[f'-- Label masks 1 through {N}; proper nonsingleton types in ascending order.',f'def types{k} : List Nat := {types}',f'def bads{k} : List Nat := {bad}',f'def badFree{k} (m : BitVec {M}) : Bool :=', '  '+' &&\n  '.join(f'((m &&& {b}) != {b})' for b in bad),'']
 # 3+ or all? For local sign extra include all |C|>=2; optimize known 2,3 analytically
 lines+=[f'def extra{k} (m : BitVec {M}) : BitVec 6 :=']
 for J in range(1,N+1):
  if J.bit_count()<2:continue
  terms=[f'(if m.getLsbD {i} then ({t} : BitVec {k}) else {N})' for i,t in enumerate(types) if (t&J)==J]
  expr=' &&& '.join(terms) or f'({N} : BitVec {k})'
  lines.append(f'  let cl{J} : BitVec {k} := {expr}')
 Cs=[C for C in range(1,N+1) if C.bit_count()>=4]
 for C in Cs:
  # include J subsets C with |J|>=2
  terms=[f'(if cl{J} == {C} then ({1 if J.bit_count()%2 else 63} : BitVec 6) else 0)' for J in range(1,N+1) if J.bit_count()>=2 and J&C==J]
  lines.append(f'  let mu{C} : BitVec 6 := '+' + '.join(terms))
 lines.append('  '+' + '.join(f'(if mu{C}.msb then 0 else mu{C})' for C in Cs))
 lines+=['',f'theorem local_extra{k} (m : BitVec {M}) (h : badFree{k} m = true) : extra{k} m ≤ ({1 if k==4 else 2} : BitVec 6) := by',f'  unfold badFree{k} at h',f'  unfold extra{k}', '  bv_decide','']
 if k==4:
  cycles=[]
  for es in itertools.combinations([t for t in types if t.bit_count()==2],4):
   if all(sum(bool(t&1<<i) for t in es)==2 for i in range(4)):
    cycles.append(sum(1<<types.index(t) for t in es))
  lines+=[f'theorem positive_four_cycle (m : BitVec {M}) (h : badFree{k} m = true) (hp : extra{k} m != 0) : '+ ' ∨ '.join(f'm = {z}' for z in cycles)+' := by',f'  unfold badFree{k} at h',f'  unfold extra{k} at hp','  bv_decide','']
print('\n'.join(lines+['end GoldenFacet66','#print axioms GoldenFacet66.local_extra4','#print axioms GoldenFacet66.positive_four_cycle','#print axioms GoldenFacet66.local_extra5']))
