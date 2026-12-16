import Std

namespace MatchingStar62

inductive Color where
  | background | red | green
  deriving DecidableEq, Repr

structure Profile where
  z : Nat
  r : Nat
  g : Nat
  deriving DecidableEq, Repr

def one : Color → Profile
  | .background => ⟨1,0,0⟩
  | .red => ⟨0,1,0⟩
  | .green => ⟨0,0,1⟩

def add (p q : Profile) : Profile := ⟨p.z+q.z,p.r+q.r,p.g+q.g⟩
def gap (x y : Nat) : Nat := x-y+(y-x)
def unit (p q : Profile) : Prop := gap p.z q.z = 1 ∨ gap p.r q.r = 1 ∨ gap p.g q.g = 1
def robust (p q : Profile) : Prop := Nat.gcd (Nat.gcd (gap p.z q.z) (gap p.r q.r)) (gap p.g q.g) = 1

theorem gap_cancel (x y k : Nat) : gap (x+k) (y+k) = gap x y := by unfold gap; omega

theorem unit_cancel (p q t : Profile) : unit (add p t) (add q t) ↔ unit p q := by
  simp [unit, add, gap_cancel]

theorem robust_cancel (p q t : Profile) : robust (add p t) (add q t) ↔ robust p q := by
  simp [robust, add, gap_cancel]

theorem unit_robust {p q : Profile} (h : unit p q) : robust p q := by
  unfold unit at h
  unfold robust
  rcases h with h | h | h <;> simp [h]

theorem unit_symm {p q : Profile} (h : unit p q) : unit q p := by
  have symm (x y : Nat) : gap x y = gap y x := by unfold gap; omega
  unfold unit at *
  simpa only [symm q.z p.z, symm q.r p.r, symm q.g p.g] using h

theorem robust_symm {p q : Profile} (h : robust p q) : robust q p := by
  have symm (x y : Nat) : gap x y = gap y x := by unfold gap; omega
  unfold robust at *
  simpa only [symm q.z p.z, symm q.r p.r, symm q.g p.g] using h

def firstA (matched : Bool) : Color := if matched then .background else .green
def firstB (matched : Bool) : Color := if matched then .green else .background
def firstC (hasB matched red : Bool) : Color :=
  if !hasB then .red else if !matched then .green else if red then .background else .red

def bit (b : Bool) : Nat := if b then 1 else 0

def coreA (z : Nat) (matched : Bool) : Profile := ⟨z,0,bit matched⟩
def coreB (z r : Nat) (matched : Bool) : Profile := ⟨z,r,bit matched⟩
def coreC (z : Nat) (matched red : Bool) : Profile := ⟨z,bit red,bit matched⟩

def finalA (z : Nat) (m : Bool) := add (coreA z m) (one (firstA m))
def finalB (z r : Nat) (m : Bool) := add (coreB z r m) (one (firstB m))
def finalC (z : Nat) (h m r : Bool) := add (coreC z m r) (one (firstC h m r))

def validC (hasB matched red : Bool) : Prop :=
  (hasB = false → red = false) ∧ (hasB = true → matched = true ∨ red = true)

theorem a_profile (z : Nat) (m : Bool) : (finalA z m).g = 1 ∧ (finalA z m).r = 0 := by
  cases m <;> simp [finalA, coreA, firstA, one, add, bit]

theorem b_profile (z r : Nat) (m : Bool) : (finalB z r m).g = 2*bit m := by
  cases m <;> simp [finalB, coreB, firstB, one, add, bit]

theorem c_profile (z : Nat) (h m r : Bool) (hc : validC h m r) :
    (finalC z h m r).r = 1 ∧ (h = true → (finalC z h m r).g = 1) := by
  cases h <;> cases m <;> cases r <;> simp_all [validC, finalC, coreC, firstC, one, add, bit]

theorem AB (za zb rb : Nat) (ma mb : Bool) : unit (finalA za ma) (finalB zb rb mb) := by
  right; right
  rw [(a_profile za ma).1, b_profile zb rb mb]
  cases mb <;> decide

theorem AC (za zc : Nat) (ma h mc rc : Bool) (hc : validC h mc rc) :
    unit (finalA za ma) (finalC zc h mc rc) := by
  right; left
  rw [(a_profile za ma).2, (c_profile zc h mc rc hc).1]
  decide

theorem BC (zb rb zc : Nat) (mb mc rc : Bool) (hc : validC true mc rc) :
    unit (finalB zb rb mb) (finalC zc true mc rc) := by
  right; right
  rw [b_profile zb rb mb, (c_profile zc true mc rc hc).2 rfl]
  cases mb <;> decide

def empty : Profile := ⟨0,0,0⟩

theorem direct_cancel (p : Profile) (c : Color) :
    robust (add p (one c)) (one c) ↔ robust p empty := by
  have h : add empty (one c) = one c := by cases c <;> rfl
  conv => lhs; rhs; rw [← h]
  exact robust_cancel p empty (one c)

theorem direct_primitive (p : Profile) : robust p empty ↔ Nat.gcd (Nat.gcd p.z p.r) p.g = 1 := by
  simp [robust, empty, gap]

theorem unmatched_B_direct (d r : Nat) (hr : r ≤ d) :
    robust (add (coreB (d-r) r false) (one (firstB false))) (one (firstB false)) ↔ Nat.gcd d r = 1 := by
  rw [direct_cancel, direct_primitive]
  simp [coreB, bit, Nat.gcd_sub_self_left hr]

theorem unmatched_bulk_direct (d : Nat) (c : Color) :
    robust (add ⟨d,0,0⟩ (one c)) (one c) ↔ d = 1 := by
  rw [direct_cancel, direct_primitive]
  simp

theorem matched_direct (p : Profile) (c : Color) (h : p.g = 1) : robust (add p (one c)) (one c) := by
  rw [direct_cancel, direct_primitive]
  simp [h]

theorem red_direct (p : Profile) (c : Color) (h : p.r = 1) : robust (add p (one c)) (one c) := by
  rw [direct_cancel, direct_primitive]
  simp [h]

theorem long_cancel (p : Profile) (c q : Color) :
    unit (add p (one c)) (add (one q) (one c)) ↔ unit p (one q) :=
  unit_cancel p (one q) (one c)

theorem long_green (p : Profile) (c : Color) (hg : p.g = 0 ∨ p.g = 1) :
    ∃ q : Color, unit (add p (one c)) (add (one q) (one c)) := by
  rcases hg with h | h
  · refine ⟨.green, (long_cancel p c .green).2 ?_⟩
    right; right; simp [h, one, gap]
  · refine ⟨.background, (long_cancel p c .background).2 ?_⟩
    right; right; simp [h, one, gap]

theorem one_unit {c q : Color} (h : c ≠ q) : unit (one c) (one q) := by
  cases c <;> cases q <;> simp_all [one, unit, gap]

theorem internal_edge (c mid q : Color) (h : c ≠ q) :
    unit (add (one c) (one mid)) (add (one q) (one mid)) :=
  (unit_cancel _ _ _).2 (one_unit h)

theorem last_edge (prev c : Color) : unit (add (one prev) (one c)) (one c) := by
  have h : add empty (one c) = one c := by cases c <;> rfl
  conv => rhs; rw [← h]
  apply (unit_cancel _ _ _).2
  cases prev <;> simp [one, empty, unit, gap]

#print axioms gap_cancel
#print axioms unit_cancel
#print axioms robust_cancel
#print axioms unit_robust
#print axioms robust_symm
#print axioms a_profile
#print axioms b_profile
#print axioms c_profile
#print axioms AB
#print axioms AC
#print axioms BC
#print axioms unmatched_B_direct
#print axioms unmatched_bulk_direct
#print axioms matched_direct
#print axioms red_direct
#print axioms long_green
#print axioms internal_edge
#print axioms last_edge

end MatchingStar62
