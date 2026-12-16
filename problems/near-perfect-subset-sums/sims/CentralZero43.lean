import Std
namespace CentralZero43

def digit (p r i : Nat) : Nat := (r / p^i) % p

def carry (p r i : Nat) : Bool := decide (p^(i+1) ≤ 2*(r % p^(i+1)))

def zero (p r i : Nat) : Bool := digit p r i == 0

def zeros (p r k : Nat) : Nat := (List.range k).countP (zero p r)
def carries (p r k : Nat) : Nat := (List.range k).countP (carry p r)

theorem noCarryAtZero (p r i : Nat) (hp : 2 ≤ p) (hz : zero p r i = true) :
    carry p r i = false := by
  have hd : (r / p^i) % p = 0 := by simpa [zero,digit] using hz
  have hpos : 0 < p^i := Nat.pow_pos (by omega)
  have he : (r % (p^i*p)) / p^i = 0 := by
    rw [Nat.mod_mul_right_div_self,hd]
  have hm := Nat.mod_add_div (r % (p^i*p)) (p^i)
  have hrem := Nat.mod_lt (r % (p^i*p)) hpos
  rw [he,Nat.mul_zero,Nat.add_zero] at hm
  have hlt : r % (p^i*p) < p^i := by omega
  have hprod : 2*(p^i) ≤ p^i*p := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left (p^i) hp
  have hn : ¬ p^(i+1) ≤ 2*(r % p^(i+1)) := by
    rw [Nat.pow_succ]
    omega
  simp [carry,hn]

theorem count_disjoint (f g : Nat → Bool) (xs : List Nat)
    (h : ∀ i, g i = true → f i = false) :
    xs.countP f + xs.countP g ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases hg : g a <;> cases hf : f a <;> simp_all <;> omega

theorem count_mono_range (f : Nat → Bool) (k d : Nat) (h : k ≤ d) :
    (List.range k).countP f ≤ (List.range d).countP f := by
  induction d with
  | zero =>
    have hk : k = 0 := by omega
    simp [hk]
  | succ d ih =>
    by_cases hkd : k ≤ d
    · have h' := ih hkd
      rw [List.range_succ,List.countP_append]
      omega
    · have he : k = d+1 := by omega
      simp [he]

theorem zeroCarryBound (p r d k : Nat) (hp : 2 ≤ p) (hk : k ≤ d) :
    carries p r d + zeros p r k ≤ d := by
  have h := count_disjoint (carry p r) (zero p r) (List.range d)
      (fun i hz => noCarryAtZero p r i hp hz)
  have h' := count_mono_range (zero p r) k d hk
  simp only [List.length_range] at h
  unfold carries zeros
  omega

-- All numbers in a closed interval with equal quotient have the same digit.
theorem stableDigit (p lo n hi h : Nat) (hl : lo ≤ n) (hu : n ≤ hi)
    (he : lo / p^h = hi / p^h) : digit p n h = digit p lo h := by
  have h1 := Nat.div_le_div_right (c := p^h) hl
  have h2 := Nat.div_le_div_right (c := p^h) hu
  have hq : n/p^h = lo/p^h := by omega
  simp [digit,hq]

-- If the digit criterion requires v >= h+1 at every digit 2, the entire
-- interval is rejected by a common digit 2 and a low-zero certificate.
theorem intervalReject (lo n hi d k h : Nat) (hl : lo ≤ n) (hu : n ≤ hi)
    (he : lo / 3^h = hi / 3^h) (hd : digit 3 lo h = 2)
    (hk : k ≤ d) (hh : h < d) (hz : d ≤ zeros 3 n k + h)
    (necessary : ∀ i < d, digit 3 n i = 2 → i+1 ≤ carries 3 n d) : False := by
  have hn := stableDigit 3 lo n hi h hl hu he
  have h1 := necessary h hh (hn.trans hd)
  have h2 := zeroCarryBound 3 n d k (by decide) hk
  omega

#print axioms noCarryAtZero
#print axioms zeroCarryBound
#print axioms stableDigit
#print axioms intervalReject

-- A finite number of base-p positions suffices when p^d exceeds n;
-- all following outgoing carries vanish.
theorem highCarryZero (p n d i : Nat) (hp : 2 ≤ p) (hn : n < p^d) (hi : d ≤ i) :
    carry p n i = false := by
  have hpow : p^d ≤ p^i := Nat.pow_le_pow_right (by omega) hi
  have hprod : 2*(p^i) ≤ p^(i+1) := by
    rw [Nat.pow_succ]
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left (p^i) hp
  have hle := Nat.mod_le n (p^(i+1))
  have hnot : ¬ p^(i+1) ≤ 2*(n % p^(i+1)) := by omega
  simp [carry,hnot]

def shape (l j : Nat) : Nat := 2^l+2^j-1

def primePass (r p d : Nat) : Bool :=
  let v := carries p r d
  (List.range d).all (fun i => (2*digit p r i < p) || (i+1 ≤ v))

def ternaryPass (r d : Nat) : Bool :=
  primePass r 3 d && (r%3 == 2 || (List.range d).all (fun i => digit 3 r i != 2))

def survivorPairs : List (Nat × Nat) := [(1,0),(1,1),(2,0),(2,1),(3,0),(3,1),(3,2),(4,1),(4,3),(4,4),(5,0),(5,2),(5,3),(5,4),(6,3),(6,5),(7,0),(7,2),(7,4),(7,7),(8,0),(8,1),(8,4),(8,5),(8,7),(9,8),(10,1),(10,5),(10,7),(11,8),(11,10),(12,1),(12,3),(12,5),(13,10),(14,5),(14,7),(15,0),(15,2),(15,4),(16,7),(16,14),(16,15),(18,9),(18,15),(19,8),(19,14),(20,7),(21,6),(21,16),(24,15),(27,0),(27,6),(28,27),(30,27),(53,18)]

def finalRadii : List Nat :=
  (survivorPairs.filter (fun (l,j) => [5,7,11,13].all (fun p => primePass (shape l j) p (l+2)))).map (fun (l,j) => shape l j)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem terminal56 : finalRadii = [2,3,4,5,8,9,11,23,32,39] := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ternary56 : survivorPairs.all (fun (l,j) => ternaryPass (shape l j) (l+2)) = true := by decide +kernel

#print axioms highCarryZero
#print axioms terminal56
#print axioms ternary56
end CentralZero43
