"""Produce explicit certificate masks from an independent literal greedy loop.
The Lean checker verifies each expanded membership and restricted sum mask,
then verifies each recurrence. The producer is not trusted by Lean.
"""
CASES=[(1,2,3,3),(1,4,12,9),(1,6,9,13),(2,4,3,5),(2,5,15,11),(2,6,21,15),(2,7,19,12),(2,8,7,14),(2,11,31,20),(2,12,33,22),(3,6,14,9),(3,7,16,10),(3,9,13,16),(3,10,7,17),(3,11,15,18),(3,12,16,77),(3,13,17,82),(3,16,46,29),(3,18,122,169),(3,24,96,405),(4,8,19,12),(4,9,7,13),(4,16,43,47),(4,24,67,547),(4,32,91,549),(4,40,23,961)]

def greedy(f,g,N):
    seen=[f,g]; forbidden={f+g}
    for n in range(g+1,N):
        if n not in forbidden:
            forbidden.update(n+a for a in seen)
            seen.append(n)
    return set(seen)

def encode(values):return sum(1<<n for n in values)

print('import FiniteGreedy118\n\nnamespace FiniteCases118\nopen GreedyPeriodic118 FiniteGreedy118\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option exponentiation.threshold 5000\n')
for f,g,p,t in CASES:
    N=max(g+1,2*t+3*p)+p
    prefix=greedy(f,g,t+p)
    expanded={n for n in range(N) if (n if n<t else t+(n-t)%p) in prefix}
    sums={a+b for a in expanded for b in expanded if a<b}
    assert expanded==greedy(f,g,N)
    assert all((n in expanded)!=(n in sums) for n in range(g+1,N))
    code=hex(encode(prefix)); bits=hex(encode(expanded)); sm=hex(encode(sums))
    print(f'private def seed_{f}_{g} : Nat := {code}')
    print(f'private def bits_{f}_{g} : Nat := {bits}')
    print(f'private def sums_{f}_{g} : Nat := {sm}')
    print(f'theorem case_{f}_{g} : Greedy {f} {g} (member seed_{f}_{g} {t} {p}) := by')
    print(f'  apply checked_greedy {f} {g} {p} {t} seed_{f}_{g} bits_{f}_{g} sums_{f}_{g} (by decide) <;> decide')
    print(f'theorem periodic_{f}_{g} : ∀ S : Nat → Prop, Greedy {f} {g} S → EventuallyPeriodic S := by')
    print(f'  intro S hs\n  exact certified_periodic (p:={p}) (t:={t}) (by decide) (by decide) (by decide) hs case_{f}_{g} (member_periodic seed_{f}_{g} {t} {p})')
    print(f'#print axioms periodic_{f}_{g}\n')
print('end FiniteCases118')
