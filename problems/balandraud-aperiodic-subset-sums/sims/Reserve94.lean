import Lean

/- Arithmetic and exact finite-list formulation for BGGH Conjecture 1.6.
   No mathematical external theorem (Kneser, restricted sumsets, etc.) is
   asserted as an axiom. These are the literal statement and scalar lemmas,
   not a formalization of the full analytic proof. -/
namespace Reserve94

def target (m : Nat) : Nat := ((m+1)*(m+1))/4+1

theorem target_even (k : Nat) : target (2*k) = k*k+k+1 := by
  unfold target
  have h : (2*k+1)*(2*k+1) = 4*(k*k+k)+1 := by grind
  rw [h]
  omega

theorem target_odd (k : Nat) : target (2*k+1) = (k+1)*(k+1)+1 := by
  unfold target
  have h : (2*k+1+1)*(2*k+1+1) = 4*((k+1)*(k+1)) := by grind
  rw [h]
  omega

theorem target_exact (m z : Nat) :
    target m ≤ z ↔ m*(m+2)+4 ≤ 4*z := by
  have h := Nat.mod_add_div m 2
  have hm : m%2 = 0 ∨ m%2 = 1 := by omega
  rcases hm with he | ho
  · have eq : m = 2*(m/2) := by omega
    generalize hk : m/2 = k at eq
    subst m
    rw [target_even]
    have he : (2*k)*(2*k+2) = 4*(k*k+k) := by grind
    rw [he]
    omega
  · have eq : m = 2*(m/2)+1 := by omega
    generalize hk : m/2 = k at eq
    subst m
    rw [target_odd]
    have he : (2*k+1)*(2*k+1+2) = 4*((k+1)*(k+1))-1 := by grind
    have hpos : 1 ≤ (k+1)*(k+1) := by
      exact Nat.mul_pos (by omega) (by omega)
    rw [he]
    omega

-- A finite abelian group with an explicit enumeration and equality.
structure FAbelian (α : Type) [Add α] [Zero α] [Neg α] where
  all : List α
  all_nodup : all.Nodup
  complete : ∀ x : α, x ∈ all
  add_assoc : ∀ x y z : α, (x+y)+z = x+(y+z)
  add_comm : ∀ x y : α, x+y = y+x
  zero_add : ∀ x : α, 0+x = x
  neg_add : ∀ x : α, (-x)+x = 0

def rawSums {α : Type} [Add α] [Zero α] : List α → List α
  | [] => [0]
  | x :: xs => let r := rawSums xs; r ++ r.map (fun y => x+y)

def subsetSums {α : Type} [Add α] [Zero α] [BEq α] (S : List α) : List α :=
  (rawSums S).eraseDups

theorem mem_rawSums {α : Type} [Add α] [Zero α] (x : α) (S : List α) :
    x ∈ rawSums S ↔ ∃ T : List α, T.Sublist S ∧ T.sum = x := by
  induction S generalizing x with
  | nil => simp [rawSums, List.sublist_nil, eq_comm]
  | cons a S ih =>
    simp only [rawSums, List.mem_append, List.mem_map, ih]
    constructor
    · intro h
      rcases h with ⟨T, hT, hs⟩ | ⟨y, ⟨T, hT, hs⟩, hy⟩
      · exact ⟨T, hT.cons a, hs⟩
      · exact ⟨a::T, hT.cons_cons a, by simpa [List.sum_cons, hs] using hy⟩
    · rintro ⟨T, hT, hs⟩
      rw [List.sublist_cons_iff] at hT
      rcases hT with hT | ⟨U, hU, hT⟩
      · exact Or.inl ⟨T, hT, hs⟩
      · subst T
        exact Or.inr ⟨U.sum, ⟨U, hT, rfl⟩, by simpa [List.sum_cons] using hs⟩

theorem mem_subsetSums {α : Type} [Add α] [Zero α] [BEq α] [LawfulBEq α]
    (x : α) (S : List α) :
    x ∈ subsetSums S ↔ ∃ T : List α, T.Sublist S ∧ T.sum = x := by
  rw [subsetSums, List.mem_eraseDups, mem_rawSums]

def Aperiodic {α : Type} [Add α] [Zero α] (B : List α) : Prop :=
  ∀ g : α, (∀ x : α, x ∈ B.map (fun b => b+g) ↔ x ∈ B) → g = 0

-- All subsets, not multisets: S.Nodup and 0 ∉ S. The empty subset is included.
def BGGH {α : Type} [Add α] [Zero α] [Neg α] [BEq α] [LawfulBEq α]
    (_G : FAbelian α) : Prop :=
  ∀ S : List α, S.Nodup → 0 ∉ S → Aperiodic (subsetSums S) →
    S.length * (S.length+2)+4 ≤ 4*(subsetSums S).length

theorem bggh_target_iff {α : Type} [Add α] [Zero α] [Neg α] [BEq α] [LawfulBEq α]
    (G : FAbelian α) : BGGH G ↔
    ∀ S : List α, S.Nodup → 0 ∉ S → Aperiodic (subsetSums S) →
      target S.length ≤ (subsetSums S).length := by
  simp only [BGGH, target_exact]

-- All subsequent cardinalities are interpreted as nonnegative integers;
-- Int avoids accidental truncated subtractions at endpoints.
theorem square_mono (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  have hb : 0 ≤ b := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hab ha
  have h2 := Int.mul_le_mul_of_nonneg_right hab hb
  omega

theorem reserve_general_collision (c L h q M : Int)
    (hq : 0 < q) (hM : 0 < M) (hprod : h*q = M)
    (hcap : 50*L ≤ h) (hc : 10000*c*c ≥ 1089*M) :
    c*c > 4*L*q := by
  have hh := Int.mul_le_mul_of_nonneg_right hcap (show 0 ≤ q by omega)
  have he : (50*L)*q = 50*(L*q) := by grind
  rw [he,hprod] at hh
  have hc' : 10000*c*c = 10000*(c*c) := by grind
  have h4 : 4*L*q = 4*(L*q) := by grind
  rw [hc'] at hc
  rw [h4]
  omega

theorem reserve_pgroup_collision (c L h q M : Int)
    (hq : 0 < q) (hM : 0 < M) (hprod : h*q = M)
    (hcap : 500*L ≤ h) (hc : 10000*c*c ≥ 441*M) :
    c*c > 4*L*q := by
  have hh := Int.mul_le_mul_of_nonneg_right hcap (show 0 ≤ q by omega)
  have he : (500*L)*q = 500*(L*q) := by grind
  rw [he,hprod] at hh
  have hc' : 10000*c*c = 10000*(c*c) := by grind
  have h4 : 4*L*q = 4*(L*q) := by grind
  rw [hc'] at hc
  rw [h4]
  omega

theorem reserve_order_p2 (p r L : Int) (hp : 0 < p) (hL : 125*L ≤ 8*p)
    (hr : 51*p ≤ 100*r) : r*r > 4*L*p := by
  have h1 := square_mono (51*p) (100*r) (by omega) hr
  have h2 := Int.mul_le_mul_of_nonneg_right hL (show 0 ≤ p by omega)
  have e1 : (51*p)*(51*p) = 2601*(p*p) := by grind
  have e2 : (100*r)*(100*r) = 10000*(r*r) := by grind
  have e3 : (125*L)*p = 125*(L*p) := by grind
  have e4 : (8*p)*p = 8*(p*p) := by grind
  rw [e1,e2] at h1
  rw [e3,e4] at h2
  have hp2 := Int.mul_pos hp hp
  have e5 : 4*L*p = 4*(L*p) := by grind
  rw [e5]
  omega

-- Suppose D is the loss F(m)-F(t). Four D is at most
-- m^2-t^2+2(m-t)+4 by the elementary floor inequality.
theorem reserve_payment_general (m t M D : Int)
    (hm : 0 ≤ m) (_ht : 0 ≤ t) (hM : 40000 ≤ M)
    (hsmall : 100*m ≤ M) (hsq : m*m ≤ 4*M)
    (hkeep : 73*m ≤ 100*t)
    (hfloor : 4*D ≤ m*m-t*t+2*(m-t)+4) :
    100*D < 49*M := by
  have h1 := square_mono (73*m) (100*t) (by omega) hkeep
  have e1 : (73*m)*(73*m) = 5329*(m*m) := by grind
  have e2 : (100*t)*(100*t) = 10000*(t*t) := by grind
  rw [e1,e2] at h1
  omega

theorem reserve_payment_p2 (p m d D : Int)
    (hp : 1000 ≤ p) (hd : 0 ≤ d) (hm : m ≤ 2*p)
    (hcost : 40*d ≤ 23*p)
    (hfloor : 4*D ≤ 2*m*d-d*d+2*d+4) :
    2*D < p*p-2*p := by
  have h1 := Int.mul_le_mul_of_nonneg_right hm hd
  have h2 := Int.mul_nonneg (show 0 ≤ 23*p-40*d by omega)
    (show 0 ≤ 137*p-40*d by omega)
  have e1 : (2*p)*d = 2*(p*d) := by grind
  rw [e1] at h1
  have e2 : (23*p-40*d)*(137*p-40*d) =
      3151*(p*p)-6400*(p*d)+1600*(d*d) := by grind
  rw [e2] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hp (show 0 ≤ p by omega)
  have e3 : 2*m*d = 2*(m*d) := by grind
  rw [e3] at hfloor
  omega

-- Triangle and deletion boundary inequalities (twice cardinalities).
theorem triangle_below (s k M : Int) (hs : 0 ≤ s) (_hk : 1 ≤ k)
    (hsk : s+1 ≤ k) (hM : k*k ≤ M) :
    2*s*s+3*s ≤ 2*M+5 ∧ s*(s+1)+2 ≤ M+1 := by
  have h1 := square_mono (s+1) k (by omega) hsk
  have e1 : (s+1)*(s+1) = s*s+2*s+1 := by grind
  have e2 : 2*s*s = 2*(s*s) := by grind
  have e3 : s*(s+1) = s*s+s := by grind
  rw [e1] at h1
  rw [e2,e3]
  omega

theorem lower_endpoint_boundary (k M B : Int)
    (_hk : 3 ≤ k) (hM : k*k ≤ M)
    (hprev : k*(k-1)+2 ≤ 2*B) (hbad : 2*B < k*(k+1)) :
    k*(k-3) ≤ 2*B ∧ k*(k-3) ≤ 2*(M-B) := by
  have e1 : k*(k-1) = k*k-k := by grind
  have e2 : k*(k+1) = k*k+k := by grind
  have e3 : k*(k-3) = k*k-3*k := by grind
  rw [e1] at hprev
  rw [e2] at hbad
  rw [e3]
  omega

theorem upper_endpoint_boundary (s M B : Int)
    (_hs : 4 ≤ s) (hM : s*s-s+1 ≤ M)
    (hprev : s*(s-1) ≤ 2*B) (hbad : 2*B < s*(s+1)-2) :
    s*(s-3) ≤ 2*B ∧ s*(s-3) ≤ 2*(M-B) := by
  have e1 : s*(s-1) = s*s-s := by grind
  have e2 : s*(s+1) = s*s+s := by grind
  have e3 : s*(s-3) = s*s-3*s := by grind
  rw [e1] at hprev
  rw [e2] at hbad
  rw [e3]
  omega

theorem critical_lower_repair (s M B C lam : Int) (hs : 4 ≤ s)
    (hM : s*s ≤ M) (hB : 2*B = s*(s+1))
    (hC : s*(s-1)+2 ≤ 2*C) (hlam : C+lam ≤ B) :
    lam ≤ s-1 ∧ s ≤ B ∧ s ≤ M-B := by
  have e1 : s*(s+1) = s*s+s := by grind
  have e2 : s*(s-1) = s*s-s := by grind
  rw [e1] at hB
  rw [e2] at hC
  have hsq := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ s by omega)
  omega

theorem critical_upper_repair (s M B C lam : Int) (hs : 5 ≤ s)
    (hM : s*s-s+1 ≤ M) (hB : 2*B = s*(s+1)-2)
    (hC : s*(s-1) ≤ 2*C) (hlam : C+lam ≤ B) :
    lam ≤ s-1 ∧ s ≤ B ∧ s ≤ M-B := by
  have e1 : s*(s+1) = s*s+s := by grind
  have e2 : s*(s-1) = s*s-s := by grind
  rw [e1] at hB
  rw [e2] at hC
  have hsq := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ s by omega)
  omega

-- Each of the endpoint sums in the manuscript is twice the stated size.
theorem endpoint_identities (k : Int) :
    (k-1)*k+2 + k*(k+1) = 2*(k*k+1) ∧
    (k-1)*k+2 + (k+1)*(k+2)-2 = 2*(k*k+k+1) ∧
    k*(k+1) + (k+1)*(k+2)-2 = 2*(k*(k+2)) := by grind

#print axioms target_exact
#print axioms target_even
#print axioms target_odd
#print axioms mem_rawSums
#print axioms mem_subsetSums
#print axioms bggh_target_iff
#print axioms reserve_general_collision
#print axioms reserve_pgroup_collision
#print axioms reserve_order_p2
#print axioms reserve_payment_general
#print axioms reserve_payment_p2
#print axioms triangle_below
#print axioms lower_endpoint_boundary
#print axioms upper_endpoint_boundary
#print axioms critical_lower_repair
#print axioms critical_upper_repair
#print axioms endpoint_identities
end Reserve94
