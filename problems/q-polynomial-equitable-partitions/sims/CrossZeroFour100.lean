import Std

namespace CrossZeroFour100

-- The actual squarefree CRT support of a character is encoded by four bits.
def masks : List Nat := [1,2,4,8,3,5,9,6,10,12]
def family (code : Nat) : List Nat :=
  (masks.zipIdx).filterMap fun (m,i) => if code.testBit i then some m else none

def valid (f : List Nat) : Bool :=
  (f.foldl (fun x y => x ||| y) 0 == 15) &&
    f.all (fun a => f.all (fun b => (a ||| b) != 15))

-- A coordinate occurring exactly once must be nonzero in the sum; a
-- coordinate occurring twice may be zero or nonzero (odd characteristic).
def possible (a b c : Nat) : Bool :=
  ((a ^^^ b) &&& c == (a ^^^ b)) && (c &&& (a ||| b) == c)

def next (f : List Nat) (r : Nat) : Nat :=
  (List.range 16).foldl (fun acc c =>
    if (List.range 16).any (fun a => r.testBit a && f.any (fun b => possible a b c))
      then acc ||| (1 <<< c) else acc) r

def reachable (f : List Nat) : Nat → Nat
  | 0 => 1
  | k+1 => next f (reachable f k)

def check (code : Nat) : Bool :=
  let f := family code
  if !valid f then true else
    let r2 := reachable f 2
    let r3 := next f r2
    let r4 := next f r3
    let is3 := fun m => r3.testBit m && !r2.testBit m
    let is4 := fun m => r4.testBit m && !r3.testBit m
    let gapEdge := fun a b => (is3 a && is4 b) || (is4 a && is3 b)
    let coords := [1,2,4,8]
    r4 == 65535 &&
      (r3 == 65535 ||
       ((coords.any fun p => gapEdge 15 (15 ^^^ p)) &&
        ((coords.filter fun p => (List.range 16).any fun m => gapEdge m (m ^^^ p)).length >= 3)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_mask_certificate : (List.range 1024).all check = true := by decide

-- Elementary final gap contradiction, phrased in natural absolute values.
theorem gap_impossible (d p q r k : Nat) (hp : 0 < p)
    (hq : 3 ≤ q) (hr : 5 ≤ r) (hk : 0 < k)
    (hd : d = p*q*r*k) (hbound : d ≤ 8*p) : False := by
  have hqr : 15 ≤ q*r := by
    calc 15 = 3*5 := by decide
      _ ≤ q*r := Nat.mul_le_mul hq hr
  have hk1 : 1 ≤ k := hk
  have h15 : 15*p ≤ d := by
    rw [hd]
    calc 15*p = p*15 := Nat.mul_comm ..
      _ ≤ p*(q*r) := Nat.mul_le_mul_left p hqr
      _ = p*q*r := (Nat.mul_assoc p q r).symm
      _ ≤ p*q*r*k := by simpa using Nat.mul_le_mul_left (p*q*r) hk1
  omega


-- This is the literal single-coordinate existence lemma used for the CRT
-- support transition, including target residue zero and the p=3 corner.
theorem two_nonzero_residues (p z : Nat) (hp : 3 ≤ p) (hz : z < p) :
    ∃ a b : Nat, 0 < a ∧ a < p ∧ 0 < b ∧ b < p ∧ (a+b)%p = z := by
  by_cases h0 : z = 0
  · subst z
    refine ⟨1,p-1,by omega,by omega,by omega,by omega,?_⟩
    have he : 1 + (p-1) = p := by omega
    rw [he, Nat.mod_self]
  by_cases h1 : z = 1
  · subst z
    refine ⟨2,p-1,by omega,by omega,by omega,by omega,?_⟩
    have he : 2 + (p-1) = 1+p := by omega
    rw [he, Nat.add_mod, Nat.mod_self, Nat.add_zero]
    rw [Nat.mod_eq_of_lt (by omega : 1 < p), Nat.mod_eq_of_lt (by omega : 1 < p)]
  · refine ⟨1,z-1,by omega,by omega,by omega,by omega,?_⟩
    have he : 1+(z-1)=z := by omega
    rw [he,Nat.mod_eq_of_lt hz]

-- All four input support types, for a *prescribed* target, not merely a
-- possible output representative.  This makes the reachability transition
-- faithful to each full Galois orbit over squarefree odd CRT factors.
theorem coordinate_sum_spec (p z : Nat) (hp : 3 ≤ p) (hz : z < p) (a b : Bool) :
    (∃ x y : Nat, x < p ∧ y < p ∧ (x ≠ 0 ↔ a = true) ∧
      (y ≠ 0 ↔ b = true) ∧ (x+y)%p=z) ↔
    ((a ≠ b → z ≠ 0) ∧ (a = false ∧ b = false → z = 0)) := by
  cases a <;> cases b
  · constructor
    · rintro ⟨x,y,hx,hy,hxa,hyb,hs⟩
      have hx0 : x=0 := by simpa using hxa
      have hy0 : y=0 := by simpa using hyb
      subst x; subst y
      simp at hs
      simp [← hs]
    · intro h
      have hz0 : z=0 := h.2 ⟨rfl,rfl⟩
      subst z
      exact ⟨0,0,by omega,by omega,by simp,by simp,by simp⟩
  · constructor
    · rintro ⟨x,y,hx,hy,hxa,hyb,hs⟩
      have hx0 : x=0 := by simpa using hxa
      subst x
      simp [Nat.mod_eq_of_lt hy] at hs
      subst z
      simp_all
    · intro h
      have hz0 : z≠0 := h.1 (by decide)
      exact ⟨0,z,by omega,hz,by simp,by simp [hz0],by simp [Nat.mod_eq_of_lt hz]⟩
  · constructor
    · rintro ⟨x,y,hx,hy,hxa,hyb,hs⟩
      have hy0 : y=0 := by simpa using hyb
      subst y
      simp [Nat.mod_eq_of_lt hx] at hs
      subst z
      simp_all
    · intro h
      have hz0 : z≠0 := h.1 (by decide)
      exact ⟨z,0,hz,by omega,by simp [hz0],by simp,by simp [Nat.mod_eq_of_lt hz]⟩
  · constructor
    · intro; simp
    · intro
      obtain ⟨x,y,hx,hxp,hy,hyp,hs⟩ := two_nonzero_residues p z hp hz
      exact ⟨x,y,hxp,hyp,by simp [Nat.ne_of_gt hx],by simp [Nat.ne_of_gt hy],hs⟩

#print axioms two_nonzero_residues
#print axioms coordinate_sum_spec

#print axioms four_mask_certificate
#print axioms gap_impossible
end CrossZeroFour100
