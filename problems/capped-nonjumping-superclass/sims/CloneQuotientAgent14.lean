import Std

namespace CloneQuotientAgent14

/-- Uniform discrete threshold layering has exactly the desired
numerator. Thresholds range from 0 to a-1; a type enters at u<c. -/
theorem threshold_count (a c : Nat) (hc : c ≤ a) :
    ((List.range a).filter (fun u => u < c)).length = c := by
  induction a generalizing c with
  | zero =>
    have he : c = 0 := by omega
    simp [he]
  | succ a ih =>
    rw [List.range_succ, List.filter_append, List.length_append]
    by_cases h : a < c
    · have he : c = a+1 := by omega
      have hp : ((List.range a).filter (fun u => u < c)).length = a := by
        rw [show (List.range a).filter (fun u => u < c) = List.range a from by
          apply List.filter_eq_self.mpr
          intro x hx
          exact decide_eq_true (by have := List.mem_range.mp hx; omega)]
        simp
      simp [h, hp]
      omega
    · have hca : c ≤ a := by omega
      simp [ih c hca, h]

/-- A common denominator D is represented by class size w times
its integer scaling factor k. Each threshold contributes the class weight. -/
structure LayerClass where
  w : Nat
  c : Nat
  k : Nat

def selectedMass (xs : List LayerClass) : Nat :=
  (xs.map (fun x => x.c)).sum

def layerMass (xs : List LayerClass) : Nat :=
  (xs.map (fun x => x.w * (x.c*x.k))).sum

theorem total_layer_mass (xs : List LayerClass) (D : Nat)
    (h : ∀ x ∈ xs, x.w*x.k = D) :
    layerMass xs = D*selectedMass xs := by
  induction xs with
  | nil => simp [layerMass, selectedMass]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [layerMass, selectedMass, List.map_cons, List.sum_cons, Nat.mul_add] at *
    have he : x.w*(x.c*x.k) = D*x.c := by
      calc
        x.w*(x.c*x.k) = (x.w*x.k)*x.c := by ac_rfl
        _ = D*x.c := by rw [hx]
    omega

/-- Independent threshold choices give product coverage numerators. -/
theorem joint_threshold_mass (D E c d : Nat) (hc : c ≤ D) (hd : d ≤ E) :
    ((List.range D).filter (fun u => u < c)).length *
      ((List.range E).filter (fun v => v < d)).length = c*d := by
  rw [threshold_count D c hc, threshold_count E d hd]

/-- Discarding empty opposite-side layers cannot increase row membership.
The symmetric statement follows by exchanging the two denominators. -/
theorem suppressed_layer_cost (w c k D E b : Nat)
    (hD : w*k = D) (hb : b ≤ E) :
    w*(c*k)*b ≤ D*E*c := by
  calc
    w*(c*k)*b = D*c*b := by rw [← hD]; ac_rfl
    _ ≤ D*c*E := Nat.mul_le_mul_left _ hb
    _ = D*E*c := by ac_rfl

/-- Repeating each type floor(p/m) times loses fewer than m labels. -/
theorem padding_loss (p m : Nat) (hm : 0 < m) :
    p-m ≤ (p/m)*m ∧ (p/m)*m ≤ p := by
  have h := Nat.mod_add_div p m
  have hlt := Nat.mod_lt p hm
  rw [Nat.mul_comm m (p/m)] at h
  omega

/-- In particular, if m<=p then retained uniform clones are at least half. -/
theorem retained_half (p m : Nat) (hm : 0 < m) (hmp : m ≤ p) :
    p ≤ 2*((p/m)*m) := by
  have h := Nat.mod_add_div p m
  have hlt := Nat.mod_lt p hm
  have hq : 1 ≤ p/m := (Nat.le_div_iff_mul_le hm).2 (by simpa using hmp)
  have hx : m ≤ (p/m)*m := by
    simpa using Nat.mul_le_mul_right m hq
  rw [Nat.mul_comm m (p/m)] at h
  omega

/-- Averaged regularity suffices: two sets each of density at least 3/4
have intersection of density at least 1/2, given inclusion-exclusion. -/
theorem regular_low_intersection (N R L I : Nat)
    (hR : 3*N ≤ 4*R) (hL : 3*N ≤ 4*L) (hI : R+L ≤ N+I) :
    N ≤ 2*I := by omega

/-- Uniform repetition scales a bound on the number of good types. -/
theorem good_clone_bound (a b w : Nat) (h : a ≤ b) : w*a ≤ w*b :=
  Nat.mul_le_mul_left w h

/-- A deletion that changes the sample can be charged injectively to its
unique defining wire. This combinatorial bound allows repeated draws. -/
theorem unique_deletion_bound (f : Nat → Nat) (good defs : List Nat)
    (hn : good.Nodup)
    (hu : ∀ i ∈ good, ∀ j ∈ good, f i = f j → i = j)
    (hd : ∀ i ∈ good, f i ∈ defs) : good.length ≤ defs.length := by
  have hm : (good.map f).Nodup := by
    induction good with
    | nil => simp
    | cons a xs ih =>
      rw [List.nodup_cons] at hn
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hmem
        obtain ⟨j,hj,hf⟩ := List.mem_map.mp hmem
        have he := hu a (by simp) j (by simp [hj]) hf.symm
        exact hn.1 (he ▸ hj)
      · exact ih hn.2 (fun i hi j hj h => hu i (by simp [hi]) j (by simp [hj]) h)
          (fun i hi => hd i (by simp [hi]))
  have hs : good.map f ⊆ defs := by
    intro x hx
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hx
    rw [← he]
    exact hd i hi
  have h := hm.length_le_of_subset hs
  simpa using h

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

theorem ceilDiv_cap (a b c : Nat) (hb : 0 < b) (h : a ≤ b*c) :
    ceilDiv a b ≤ c := by
  unfold ceilDiv
  apply (Nat.div_le_iff_le_mul hb).2
  rw [Nat.mul_comm b c] at h
  omega

/-- The factor 1+n/b for replication by count-bounded blocks. -/
theorem ceilDiv_charge (a b : Nat) : b*ceilDiv a b ≤ a+b := by
  unfold ceilDiv
  have h := Nat.div_mul_le_self (a+b-1) b
  rw [Nat.mul_comm _ b] at h
  omega

def splitMass (xs : List (Nat × Nat)) (b : Nat) : Nat :=
  (xs.map (fun x => x.1*ceilDiv x.2 b)).sum

def originalMass (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum

def crossMass (xs : List (Nat × Nat)) : Nat := (xs.map (fun x => x.1*x.2)).sum

/-- Weighted membership replication is controlled by one cross-mass,
not by the product of both physical side masses. -/
theorem weighted_split_charge (xs : List (Nat × Nat)) (b : Nat) :
    b*splitMass xs b ≤ b*originalMass xs+crossMass xs := by
  induction xs with
  | nil => simp [splitMass, originalMass, crossMass]
  | cons a xs ih =>
    have h := Nat.mul_le_mul_left a.1 (ceilDiv_charge a.2 b)
    rw [Nat.mul_add] at h
    have he : a.1*(b*ceilDiv a.2 b)=b*(a.1*ceilDiv a.2 b) := by ac_rfl
    rw [he, Nat.mul_comm a.1 b] at h
    simp only [splitMass, originalMass, crossMass, List.map_cons,
      List.sum_cons, Nat.mul_add] at *
    omega

/-- Only the smaller original type side must shrink: the first stage
has cap ceil(t/r), the transposed second stage cap ceil(ceil(t/r)/r²). -/
theorem two_stage_small_type_cap (t r g : Nat) (hr : 0 < r)
    (h : t ≤ 8*r*r*r*g*g*g) :
    ceilDiv (ceilDiv t r) (r*r) ≤ 8*g*g*g := by
  apply ceilDiv_cap _ _ _ (Nat.mul_pos hr hr)
  apply ceilDiv_cap _ _ _ hr
  calc
    t ≤ 8*r*r*r*g*g*g := h
    _ = r*(r*r*(8*g*g*g)) := by ac_rfl

#print axioms threshold_count
#print axioms total_layer_mass
#print axioms joint_threshold_mass
#print axioms suppressed_layer_cost
#print axioms padding_loss
#print axioms retained_half
#print axioms regular_low_intersection
#print axioms good_clone_bound
#print axioms unique_deletion_bound
#print axioms ceilDiv_cap
#print axioms ceilDiv_charge
#print axioms weighted_split_charge
#print axioms two_stage_small_type_cap

end CloneQuotientAgent14
