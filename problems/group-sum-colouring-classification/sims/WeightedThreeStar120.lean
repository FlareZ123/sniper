import Std

namespace WeightedThreeStar120

/-- The arithmetic consequence of the rank-one crossing: two large parts
already force the first differing index into the dense half. -/
theorem first_index_dense (s j h : Nat) (hh : 2 ≤ h) (hd : h*j ≤ s) :
    j ≤ s/2 := by
  have hz : 2*j ≤ h*j := Nat.mul_le_mul_right j hh
  omega

/-- When the first positive difference is near the dense/sparse boundary,
there can be only two parts continuing beyond the first differing level. -/
theorem late_rank_two (s t j h : Nat) (hs : s = 2*t ∨ s = 2*t+1)
    (ht : 5 ≤ t) (hj : t-1 ≤ j) (hh : 2 ≤ h) (hd : h*j ≤ s) : h = 2 := by
  by_cases hh3 : 3 ≤ h
  · have hz : 3*j ≤ h*j := Nat.mul_le_mul_right j hh3
    omega
  · omega

/-- Late crossing: the scaled positive rank gap is bounded by the number
of steps since the crossing, minus one.  This is the pointwise inequality
used for the exponentially small sparse tail. -/
theorem gap_bound (i j k t H K u : Nat) (hi : j ≤ i)
    (hH : H ≤ u + 2*(i-j)) (hK : K = u+1+(i-j))
    (hj : t-1 ≤ j) (hik : i=t+k) : H-K ≤ k := by omega

/-- A modular step for a true binomial recurrence.  The integer identity
`k*b=d*a` holds for consecutive binomial coefficients.  No primality
hypothesis is needed if the inverse witness is checked. -/
theorem modular_step (a b k d P v : Nat) (h : k*b=d*a)
    (hv : (k*v)%P=1) : b%P = (((a%P)*d)%P*v)%P := by
  calc
    b%P = (b*((k*v)%P))%P := by simp [hv]
    _ = (b*(k*v))%P := Nat.mul_mod_mod b (k*v) P
    _ = ((k*b)*v)%P := by rw [← Nat.mul_assoc, Nat.mul_comm b k]
    _ = ((d*a)*v)%P := by rw [h]
    _ = ((a*d)*v)%P := by rw [Nat.mul_comm d a]
    _ = (((a*d)%P)*v)%P := by
      rw [Nat.mul_comm ((a*d)%P) v, Nat.mul_mod_mod, Nat.mul_comm v (a*d)]
    _ = (((a%P)*d)%P*v)%P := by
      rw [Nat.mul_comm (a%P) d, Nat.mul_mod_mod, Nat.mul_comm d a]

/-- The relaxed rank enumeration contains every nonincreasing bounded
rank sequence of the specified length. -/
def descSeq : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, b => (List.range (b+1)).flatMap fun a => (descSeq n a).map (a::·)

def BoundedDesc : Nat → List Nat → Prop
  | _, [] => True
  | b, a::as => a ≤ b ∧ BoundedDesc a as

theorem desc_complete (xs : List Nat) (b : Nat) (h : BoundedDesc b xs) :
    xs ∈ descSeq xs.length b := by
  induction xs generalizing b with
  | nil => simp [descSeq]
  | cons a xs ih =>
    simp only [BoundedDesc] at h
    simp only [List.length_cons, descSeq, List.mem_flatMap, List.mem_range, List.mem_map]
    exact ⟨a, by omega, xs, ih a h.2, rfl⟩

/-- For finite base cases we check congruences mod 100003.  All inverses
are verified by the explicit recurrence checker, not by an assumed prime. -/
def P : Nat := 100003

def invAux : Nat → Nat → Nat
  | 0, _ => 0
  | fuel+1, k => if k ≤ 1 then 1 else
      (P - ((P/k) * invAux fuel (P%k))%P)%P

def inv (k : Nat) : Nat := invAux 32 k

def vp3 : Nat → Nat → Nat
  | 0, _ => 0
  | fuel+1, d => if d=0 ∨ d%3≠0 then 0 else 1+vp3 fuel (d/3)

abbrev State := Nat × List Nat × Bool

def init (s : Nat) : State := (1, List.replicate (s+1) 0, true)

def rowStep (s k : Nat) (x : State) : State :=
    let (b,c,ok) := x
    let m := 3^s+1
    let v := inv (k+1)
    let b' := ((b*(m-k))%P*v)%P
    let ok' := ok && ((k+1)*v)%P==1
    if k>0 ∧ k%3=0 then
      let i := vp3 s k
      let w := if k%2=0 then 2 else 1
      (b', c.set i ((c[i]!+w*b')%P),ok')
    else (b',c,ok')

/-- Exact, non-modular accumulation of the chosen coefficient. -/
def exactAdd (s k b : Nat) (c : List Nat) : List Nat :=
    if k>0 ∧ k%3=0 then
      let i := vp3 s k
      let w := if k%2=0 then 2 else 1
      c.set i (c[i]!+w*b)
    else c

theorem get_mod (c : List Nat) (i : Nat) :
    (c.map (·%P))[i]! = c[i]! % P := by
  simp only [List.getElem!_eq_getElem?_getD, List.getElem?_map]
  cases c[i]? <;> rfl

/-- The residue row agrees with the exact binomial coefficient recurrence,
including the weighted binomial filter update. -/
theorem rowStep_sound (s k a b : Nat) (c : List Nat)
    (hrec : (k+1)*b = (3^s+1-k)*a)
    (hv : ((k+1)*inv (k+1))%P = 1) :
    rowStep s k (a%P, c.map (·%P), true) =
      (b%P, (exactAdd s k b c).map (·%P), true) := by
  have hm := modular_step a b (k+1) (3^s+1-k) P (inv (k+1)) hrec hv
  simp only [rowStep, exactAdd, hv, beq_self_eq_true, Bool.and_true]
  rw [← hm]
  split
  · simp only [List.map_set, get_mod, Prod.mk.injEq, true_and, and_true]
    congr 1
    rw [Nat.mod_add_mod]
    rw [← Nat.add_mod_mod, Nat.mul_mod_mod, Nat.add_mod_mod]
  · rfl

def advance (s : Nat) : Nat → Nat → State → State
  | _, 0, x => x
  | k, n+1, x => advance s (k+1) n (rowStep s k x)

theorem advance_add (s k n l : Nat) (x : State) :
    advance s k (n+l) x = advance s (k+n) l (advance s k n x) := by
  induction n generalizing k x with
  | zero => simp [advance]
  | succ n ih =>
    rw [Nat.succ_add]
    simp only [advance]
    rw [ih]
    congr 1
    omega

def exactAdvance (s : Nat) (b : Nat → Nat) : Nat → Nat → List Nat → List Nat
  | _, 0, c => c
  | k, n+1, c => exactAdvance s b (k+1) n (exactAdd s k (b (k+1)) c)

theorem rowStep_false (s k : Nat) (x : State) (h : x.2.2 = false) :
    (rowStep s k x).2.2 = false := by
  rcases x with ⟨b,c,ok⟩
  change ok = false at h
  subst ok
  simp only [rowStep, Bool.false_and]
  split <;> rfl

theorem advance_false (s k n : Nat) (x : State) (h : x.2.2 = false) :
    (advance s k n x).2.2 = false := by
  induction n generalizing k x with
  | zero => exact h
  | succ n ih => exact ih _ _ (rowStep_false s k x h)

/-- The checked final Boolean implies every modular inverse on the path
was valid, and the complete row is the residue of exact accumulation.
The input b can be any exact binomial row with its defining recurrence. -/
theorem advance_sound (s k n : Nat) (b : Nat → Nat) (c : List Nat)
    (hrec : ∀ i, k ≤ i → i<k+n → (i+1)*b (i+1)=(3^s+1-i)*b i)
    (hok : (advance s k n (b k%P,c.map (·%P),true)).2.2 = true) :
    advance s k n (b k%P,c.map (·%P),true) =
      (b (k+n)%P,(exactAdvance s b k n c).map (·%P),true) := by
  induction n generalizing k c with
  | zero => simp [advance,exactAdvance]
  | succ n ih =>
    have hv : ((k+1)*inv (k+1))%P = 1 := by
      by_cases h : ((k+1)*inv (k+1))%P = 1
      · exact h
      · have hf : (rowStep s k (b k%P,c.map (·%P),true)).2.2 = false := by
          simp [rowStep]
          split <;> simpa using h
        have hbad := advance_false s (k+1) n _ hf
        simp only [advance] at hok
        rw [hbad] at hok
        contradiction
    have hh := rowStep_sound s k (b k) (b (k+1)) c (hrec k (by omega) (by omega)) hv
    simp only [advance,exactAdvance,hh] at hok ⊢
    have hnext := ih (k+1) (exactAdd s k (b (k+1)) c)
      (fun i hi hlt => hrec i (by omega) (by omega)) hok
    rw [hnext, show k+1+n = k+(n+1) by omega]

def binomAcc (s n : Nat) : State := advance s 0 n (init s)
def coeffMod (s : Nat) : List Nat := (binomAcc s (3^s+1)).2.1
def inversesOK (s : Nat) : Bool := (binomAcc s (3^s+1)).2.2

/-- The shifted rank gap starts at zero (`a+1`), i.e. a=-1.
A positive terminal gap and all intervening nonnegative gaps are required.
Each term is precisely 3^(i-j+1) * C_i * (3^a-1)/2 mod P. -/
def rhsMod (c : List Nat) (j : Nat) : Nat → Nat → List Nat → Nat → Option Nat
  | _, u, [], z => if u≥2 then some z else none
  | i, u, r::rs, z =>
    if u+r≥2 then
      let u' := u+r-1
      let D := (3^(u'-1)-1)/2
      let z' := (z+3^(i-j+1)*c[i]!*D)%P
      rhsMod c j (i+1) u' rs z'
    else none

def rhsExact (c : List Nat) (j : Nat) : Nat → Nat → List Nat → Nat → Option Nat
  | _, u, [], z => if u≥2 then some z else none
  | i, u, r::rs, z =>
    if u+r≥2 then
      let u' := u+r-1
      let D := (3^(u'-1)-1)/2
      rhsExact c j (i+1) u' rs (z+3^(i-j+1)*c[i]!*D)
    else none

theorem rhs_mod_sound (c : List Nat) (j i u z : Nat) (rs : List Nat) :
    rhsMod (c.map (·%P)) j i u rs (z%P) =
      (rhsExact c j i u rs z).map (·%P) := by
  induction rs generalizing i u z with
  | nil => simp only [rhsMod,rhsExact]; split <;> rfl
  | cons r rs ih =>
    simp only [rhsMod,rhsExact]
    split
    · rw [get_mod]
      have hm (a b d : Nat) : (a*(b%P)*d)%P = (a*b*d)%P := by
        rw [Nat.mul_assoc a, Nat.mul_comm (b%P) d, ← Nat.mul_assoc a d,
          Nat.mul_mod_mod, Nat.mul_assoc a d, Nat.mul_comm d b, ← Nat.mul_assoc]
      have hz : (z%P+3^(i-j+1)*(c[i]!%P)*((3^(u+r-1-1)-1)/2))%P =
        (z+3^(i-j+1)*c[i]!* ((3^(u+r-1-1)-1)/2))%P := by
        rw [Nat.mod_add_mod, ← Nat.add_mod_mod, hm, Nat.add_mod_mod]
      rw [hz, ih]
    · rfl

def noCollision (c : List Nat) (s j : Nat) : Bool :=
  (descSeq (s-j) (s/j)).all fun rs =>
    match rhsMod c j (j+1) 0 rs 0 with
    | none => true
    | some z => c[j]! != z

/-- Soundness of the exhaustive list checker. -/
theorem noCollision_sound (c : List Nat) (s j z : Nat) (rs : List Nat)
    (hlen : rs.length = s-j) (hdesc : BoundedDesc (s/j) rs)
    (hcheck : noCollision c s j = true)
    (hrhs : rhsMod c j (j+1) 0 rs 0 = some z) : c[j]! ≠ z := by
  have hm := desc_complete rs (s/j) hdesc
  rw [hlen] at hm
  have h := List.all_eq_true.mp hcheck rs hm
  rw [hrhs] at h
  exact bne_iff_ne.mp h

/-- The same exhaustive test with early pruning and no materialized list. -/
def check (c : List Nat) (j : Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, u, _, z => if u≥2 then c[j]! != z else true
  | n+1, i, u, b, z => (List.range (b+1)).all fun r =>
    if u+r≥2 then
      let u' := u+r-1
      let D := (3^(u'-1)-1)/2
      let z' := (z+3^(i-j+1)*c[i]!*D)%P
      check c j n (i+1) u' r z'
    else true

theorem check_sound (c : List Nat) (j i u b z w : Nat) (rs : List Nat)
    (hdesc : BoundedDesc b rs) (hcheck : check c j rs.length i u b z = true)
    (hrhs : rhsMod c j i u rs z = some w) : c[j]! ≠ w := by
  induction rs generalizing i u b z with
  | nil =>
    by_cases h : u≥2
    · simp [rhsMod,h] at hrhs
      subst w
      exact bne_iff_ne.mp (by simpa [check,h] using hcheck)
    · simp [rhsMod,h] at hrhs
  | cons r rs ih =>
    have hb : r≤b := hdesc.1
    by_cases h : u+r≥2
    · simp only [List.length_cons, check] at hcheck
      have hx := List.all_eq_true.mp hcheck r (List.mem_range.mpr (by omega))
      simp only [h, ite_true] at hx
      simp only [rhsMod,h,ite_true] at hrhs
      exact ih _ _ _ _ hdesc.2 hx hrhs
    · simp [rhsMod,h] at hrhs

/-- Finite checker excludes exact equality, not merely equality of residues. -/
theorem exact_no_collision (c : List Nat) (s j w : Nat) (rs : List Nat)
    (hlen : rs.length = s-j) (hdesc : BoundedDesc (s/j) rs)
    (hcheck : check (c.map (·%P)) j (s-j) (j+1) 0 (s/j) 0 = true)
    (hrhs : rhsExact c j (j+1) 0 rs 0 = some w) : c[j]! ≠ w := by
  have hm := rhs_mod_sound c j (j+1) 0 0 rs
  rw [hrhs] at hm
  change rhsMod (c.map (·%P)) j (j+1) 0 rs 0 = some (w%P) at hm
  rw [← hlen] at hcheck
  have hn := check_sound (c.map (·%P)) j (j+1) 0 (s/j) 0 (w%P) rs hdesc hcheck hm
  rw [get_mod] at hn
  intro h
  exact hn (congrArg (·%P) h)

/-- Link the residue vector to any exact binomial row. -/
theorem coeff_sound (s : Nat) (b : Nat → Nat) (h0 : b 0 = 1)
    (hrec : ∀ i, i<3^s+1 → (i+1)*b (i+1)=(3^s+1-i)*b i)
    (hok : inversesOK s = true) :
    coeffMod s = (exactAdvance s b 0 (3^s+1) (List.replicate (s+1) 0)).map (·%P) := by
  have hi : (b 0%P, (List.replicate (s+1) 0).map (·%P), true) = init s := by
    simp [h0,init,P,List.map_replicate]
  have hs := advance_sound s 0 (3^s+1) b (List.replicate (s+1) 0)
    (fun i _ h => hrec i (by simpa using h)) (by rw [hi]; exact hok)
  rw [hi] at hs
  exact congrArg (fun x : State => x.2.1) hs

end WeightedThreeStar120

#print axioms WeightedThreeStar120.first_index_dense
#print axioms WeightedThreeStar120.late_rank_two
#print axioms WeightedThreeStar120.gap_bound
#print axioms WeightedThreeStar120.modular_step
#print axioms WeightedThreeStar120.desc_complete

#print axioms WeightedThreeStar120.advance_add
#print axioms WeightedThreeStar120.noCollision_sound
#print axioms WeightedThreeStar120.check_sound

#print axioms WeightedThreeStar120.rowStep_sound
#print axioms WeightedThreeStar120.advance_sound

#print axioms WeightedThreeStar120.rhs_mod_sound

#print axioms WeightedThreeStar120.exact_no_collision
#print axioms WeightedThreeStar120.coeff_sound
