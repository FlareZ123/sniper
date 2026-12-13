import Std

/-! Exact finite arithmetic for the genuine orbit-UUA sibling queue bound.
The probabilistic uniformization, branching domination and infinite tail
bound are proved in the accompanying manuscript, not asserted by Lean. -/
namespace OrbitQueue27

-- Backward weighted path counts, with self-loop on a blocked down/service.
-- All paths of length < N from either initial state have j+q <= N+1.
def base (side : Nat) : Array Nat := Id.run do
  let mut a := #[]
  for _j in [0:side] do
    for q in [0:side] do
      a := a.push (if q == 0 then 0 else 1)
  return a

def step (side : Nat) (a : Array Nat) : Array Nat := Id.run do
  let get (j q : Nat) := a[j*side+q]!
  let mut b := #[]
  for j in [0:side] do
    for q in [0:side] do
      let up := if j+1 < side then get (j+1) q else 0
      let down := if j == 0 then get 0 q else if q+1 < side then get (j-1) (q+1) else 0
      let service := get j (q-1)
      b := b.push (up + down + 2*service)
  return b

def counts (N : Nat) : Array Nat := Id.run do
  let side := N+3
  let mut a := base side
  let mut d := #[]
  for _ in [0:N] do
    d := d.push (a[2*side]! + a[1]!)
    a := step side a
  return d

def boundNumerator (N p q : Nat) (d : Array Nat) : Nat := Id.run do
  -- lambda=p/q; denominator p*(4*q+p)^N.
  let den := 4*q+p
  let mut sum := 0
  for n in [0:N] do
    sum := sum + d[n]! * q^(n+1) * den^(N-n-1)
  return p*sum + 2*q*(4*q)^N

-- Independent backward dynamic-program replay (native #eval, not a theorem).
-- The exact finite recurrence is also checked with Python integers.
def certCounts : Array Nat := #[1, 3, 9, 37, 159, 643, 2613, 10729, 43635, 177127, 720249, 2920069, 11821487, 47857899, 193476509, 781418945, 3154977131, 12727731919, 51312086817, 206792280957, 832936199079, 3353400900499, 13496607081989, 54299383368057, 218381008943395, 878058198006903, 3529441348602633, 14183202567118069, 56983805396543775, 228892625551993147, 919227500120805869, 3690962212111358769, 14817666647196961499, 59477002782368126879, 238702460787903725681, 957862663829902772077, 3843192133005742830999, 15418067730461084014947, 61846837323641418340437, 248060576636060263805161, 994844697055424977212563, 3989432124382805894594631, 15996591650766057440734041, 64136868133690236175831781, 257130129943248617628501775, 1030777583771969681186424331, 4131865864763810748421487421, 16561424520875750930679065761, 66377497170460625671197124683, 266022059521249736212259916911]
#eval counts 50 == certCounts
#eval boundNumerator 50 89 125 certCounts
-- Kernel-check only the final explicit arithmetic inequality.
-- No claim of formalization of the dynamic program or stochastic theorem.
theorem exact_queue_bound : 285177564132672539009904670050379874510833326843811127707733084649742335443457026252632128260386783800745989338360049718224844859435908359500 < 285203431145771436510812811891846446998750197499549172318878919720098416593471850002726600933806568822605818347696849862442682358163972377089 := by decide
#print axioms exact_queue_bound
end OrbitQueue27
