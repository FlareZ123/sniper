import Std

namespace PaletteEvenLow36

-- The integer version of the parity-factor slack lemma. eta is even.
theorem even_deficit_nonnegative (eta : Int) (hpar : eta % 2 = 0)
    (hbound : 2 * eta >= -2) : eta >= 0 := by omega

theorem small_pin_reserve (eta e delta tau C : Int)
    (hpar : eta % 2 = 0) (he : e >= 0)
    (hcut : delta - 2*tau >= 2) (hc : C >= -4)
    (heq : 2*eta = 2*e + delta - 2*tau + C) : eta >= 0 := by omega

theorem full_class_reserve (eta e delta tau Cpin Cfree : Int)
    (hpar : eta % 2 = 0) (he : e >= 0)
    (hcut : delta - 2*tau >= 0) (hp : Cpin >= -4) (hf : Cfree >= 2)
    (heq : 2*eta = 2*e + delta - 2*tau + Cpin + Cfree) : eta >= 0 := by omega

-- a,b count red incidences at the first endpoint in positive and negative
-- edge groups. Adding 2 to either count toggles the high bit at both ends.
theorem parallel_pair_flex (p q t : Nat) (hn : p+q >= 3) (ht : t < 2) :
    ∃ a b a' b' : Nat,
      a ≤ p ∧ b ≤ q ∧ a' ≤ p ∧ b' ≤ q ∧
      (a+b)%2 = t ∧ (a'+b')%2 = t ∧
      ((a'=a+2 ∧ b'=b) ∨ (a'=a ∧ b'=b+2)) := by
  by_cases hp : p >= 3
  · exact ⟨t,0,t+2,0,by omega,by omega,by omega,by omega,by omega,by omega,Or.inl ⟨rfl,rfl⟩⟩
  by_cases hq : q >= 3
  · exact ⟨0,t,0,t+2,by omega,by omega,by omega,by omega,by omega,by omega,Or.inr ⟨rfl,rfl⟩⟩
  by_cases hp2 : p >= 2
  · exact ⟨0,t,2,t,by omega,by omega,by omega,by omega,by omega,by omega,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨t,0,t,2,by omega,by omega,by omega,by omega,by omega,by omega,Or.inr ⟨rfl,rfl⟩⟩

theorem pair_high_flip_pos (a b q : Int) :
    (a+2+b) % 4 = ((a+b)%4+2)%4 ∧
    (a+2+q-b)%4 = ((a+q-b)%4+2)%4 := by omega

theorem pair_high_flip_neg (a b q : Int) :
    (a+(b+2)) % 4 = ((a+b)%4+2)%4 ∧
    (a+q-(b+2))%4 = ((a+q-b)%4+2)%4 := by omega

-- A positive loop contributes 0 or 2 red incidences. A negative loop
-- contributes exactly one. Arbitrary loop multiplicities reduce to three
-- positive categories (zero, odd, positive even) and two negative parities.
def posCat (n : Nat) : Nat := if n=0 then 0 else if n%2=1 then 1 else 2

theorem posCat_properties (n : Nat) :
    posCat n ≤ 2 ∧ posCat n % 2 = n % 2 ∧ (posCat n = 0 ↔ n = 0) := by
  unfold posCat
  split <;> rename_i h
  · simp [h]
  · split <;> rename_i hh <;> omega

theorem loop_offset_reduction (p q : Nat) :
    (2+p+2*q)%4 = (2+posCat p+2*(q%2)+2*((p-posCat p)/2%2))%4 := by
  unfold posCat
  split <;> rename_i h
  · simp [h]; omega
  · split <;> rename_i hh <;> omega

-- Counts of negative edges m on each of the three double-edge groups.
-- The first two groups contain a real positive edge, so m <= 1.
-- All loops are compressed as above. x,y,z are the numbers of red bits on
-- the positive part of each pair; u,v,w on its negative part.
def contrib (m a b : Nat) : Nat × Nat := (a+b, a+m-b)

def loopChoices (p : Nat) : List Nat := if p=0 then [0] else [0,2]

def counts (m : Nat) : List (Nat × Nat) :=
    (List.range (3-m)).flatMap fun a => (List.range (m+1)).map fun b => (a,b)

def goodTriple (r0 r1 r2 : Nat) : Bool :=
  (r0%2 == 0) && (r1%2 == 0) && (r2%2 == 0) &&
  (r0%4 != r1%4) && (r0%4 != r2%4)

def triFeasible (m01 m02 m12 p0 p1 p2 q0 q1 q2 : Nat) : Bool :=
    (counts m01).any fun (a,b) =>
    (counts m02).any fun (c,d) =>
    (counts m12).any fun (e,f) =>
    (loopChoices p0).any fun u =>
    (loopChoices p1).any fun v =>
    (loopChoices p2).any fun w =>
      let (x0,x1) := contrib m01 a b
      let (y0,y2) := contrib m02 c d
      let (z1,z2) := contrib m12 e f
      goodTriple (2+p0+2*q0+x0+y0+u) (2+p1+2*q1+x1+z1+v)
        (2+p2+2*q2+y2+z2+w)

-- All compressed profiles in which the sum of red parity targets matches
-- the signed incidence parity, for the c'=0 orientation.
def triCertificate : Bool :=
    (List.range 2).all fun m01 =>
    (List.range 2).all fun m02 =>
    (List.range 3).all fun m12 =>
    (List.range 3).all fun p0 =>
    (List.range 3).all fun p1 =>
    (List.range 3).all fun p2 =>
    (List.range 2).all fun q0 =>
    (List.range 2).all fun q1 =>
    (List.range 2).all fun q2 =>
      if (m01+m02+m12+p0+p1+p2)%2=0 then
        triFeasible m01 m02 m12 p0 p1 p2 q0 q1 q2 else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem double_triangle_c0 : triCertificate = true := by decide

theorem counts_bounds (m a b : Nat) (hm : m ≤ 2) :
    (a,b) ∈ counts m ↔ a ≤ 2-m ∧ b ≤ m := by
  unfold counts
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨x,hx,hmem⟩
    rw [List.mem_map] at hmem
    obtain ⟨y,hy,hxy⟩ := hmem
    rw [List.mem_range] at hx hy
    cases hxy
    omega
  · rintro ⟨ha,hb⟩
    refine ⟨a,List.mem_range.mpr (by omega),?_⟩
    exact List.mem_map.mpr ⟨b,List.mem_range.mpr (by omega),rfl⟩

theorem loopChoices_bounds (p u : Nat) :
    u ∈ loopChoices p ↔ u=0 ∨ (p ≠ 0 ∧ u=2) := by
  unfold loopChoices
  split <;> simp_all

theorem goodTriple_iff (r0 r1 r2 : Nat) :
    goodTriple r0 r1 r2 = true ↔
    r0%2=0 ∧ r1%2=0 ∧ r2%2=0 ∧ r0%4≠r1%4 ∧ r0%4≠r2%4 := by
  simp [goodTriple, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, and_assoc]

-- A literal quantified version of the finite certificate, with actual
-- integer counts of red incidences, not just a truth-value assertion.
theorem double_triangle_literal
    (m01 m02 m12 p0 p1 p2 q0 q1 q2 : Nat)
    (hm01 : m01<2) (hm02 : m02<2) (hm12 : m12<3)
    (hp0 : p0<3) (hp1 : p1<3) (hp2 : p2<3)
    (hq0 : q0<2) (hq1 : q1<2) (hq2 : q2<2)
    (hpar : (m01+m02+m12+p0+p1+p2)%2=0) :
    ∃ a b c d e f u v w : Nat,
      a ≤ 2-m01 ∧ b ≤ m01 ∧ c ≤ 2-m02 ∧ d ≤ m02 ∧
      e ≤ 2-m12 ∧ f ≤ m12 ∧
      (u=0 ∨ (p0≠0 ∧ u=2)) ∧ (v=0 ∨ (p1≠0 ∧ v=2)) ∧
      (w=0 ∨ (p2≠0 ∧ w=2)) ∧
      let r0 := 2+p0+2*q0+a+b+c+d+u
      let r1 := 2+p1+2*q1+a+m01-b+e+f+v
      let r2 := 2+p2+2*q2+c+m02-d+e+m12-f+w
      r0%2=0 ∧ r1%2=0 ∧ r2%2=0 ∧ r0%4≠r1%4 ∧ r0%4≠r2%4 := by
  have h := double_triangle_c0
  simp only [triCertificate, List.all_eq_true, List.mem_range] at h
  have h1 := h m01 hm01 m02 hm02 m12 hm12 p0 hp0 p1 hp1 p2 hp2 q0 hq0 q1 hq1 q2 hq2
  simp only [if_pos hpar] at h1
  simp only [triFeasible, List.any_eq_true] at h1
  obtain ⟨⟨a,b⟩,hab,⟨c,d⟩,hcd,⟨e,f⟩,hef,u,hu,v,hv,w,hw,hgood⟩ := h1
  have ⟨ha,hb⟩ := (counts_bounds m01 a b (by omega)).mp hab
  have ⟨hc,hd⟩ := (counts_bounds m02 c d (by omega)).mp hcd
  have ⟨he,hf⟩ := (counts_bounds m12 e f (by omega)).mp hef
  have hu' := (loopChoices_bounds p0 u).mp hu
  have hv' := (loopChoices_bounds p1 v).mp hv
  have hw' := (loopChoices_bounds p2 w).mp hw
  simp only [contrib] at hgood
  have hgood' := (goodTriple_iff _ _ _).mp hgood
  refine ⟨a,b,c,d,e,f,u,v,w,ha,hb,hc,hd,he,hf,hu',hv',hw',?_⟩
  rcases hgood' with ⟨h0,h1,h2,h01,h02⟩
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

#print axioms even_deficit_nonnegative
#print axioms small_pin_reserve
#print axioms full_class_reserve
#print axioms parallel_pair_flex
#print axioms pair_high_flip_pos
#print axioms pair_high_flip_neg
#print axioms posCat_properties
#print axioms loop_offset_reduction
#print axioms double_triangle_c0
#print axioms double_triangle_literal
end PaletteEvenLow36
