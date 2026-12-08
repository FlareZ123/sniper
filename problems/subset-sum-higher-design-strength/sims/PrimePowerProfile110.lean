import FourierDiagonal45

namespace PrimePowerProfile110
open FourierDiagonal45

-- Extend the finite certificate to every admissible scale in a residue class.
-- The imported file is A45's exact pinned FourierDiagonal45.lean.

theorem weighted_congr (lo hi b lo' hi' b' x : Int)
    (hl : lo' % 27 = lo % 27) (hh : hi' % 27 = hi % 27)
    (hb : b' % 9 = b % 9) (ho : hi' < lo' ↔ hi < lo) :
    weighted lo' hi' b' x = weighted lo hi b x := by
  have el : lo' = lo + 27*((lo'-lo)/27) := by omega
  have eh : hi' = hi + 27*((hi'-hi)/27) := by omega
  have eb : b' = b + 9*((b'-b)/9) := by omega
  calc
    weighted lo' hi' b' x = weighted (lo+27*((lo'-lo)/27)) (hi+27*((hi'-hi)/27)) (b+9*((b'-b)/9)) x := by
      rw [← el, ← eh, ← eb]
    _ = weighted lo hi b x := weighted_shift lo hi b x _ _ _ (by rw [← el, ← eh]; exact ho)

theorem clip_congr (lo hi b lo' hi' b' x : Int)
    (hl : lo' % 27 = lo % 27) (hh : hi' % 27 = hi % 27)
    (hb : b' % 27 = b % 27) (hc : hi' ≤ b' ↔ hi ≤ b)
    (ho : min hi' b' < lo' ↔ min hi b < lo) :
    weighted lo' (min hi' b') b' x = weighted lo (min hi b) b x := by
  apply weighted_congr _ _ _ _ _ _ _ hl ?_ (by omega) ho
  by_cases h : hi ≤ b
  · rw [Int.min_eq_left (hc.mpr h), Int.min_eq_left h]; exact hh
  · have h' : ¬ hi' ≤ b' := fun hh' => h (hc.mp hh')
    rw [Int.min_eq_right (by omega : b' ≤ hi'), Int.min_eq_right (by omega : b ≤ hi)]
    exact hb

inductive Shape where
  | low (i : Int)
  | mid (i : Int)
  | high (i : Int)
  deriving DecidableEq

def value (h : Int) : Shape → Int
  | .low i => i
  | .mid i => (h-i)/2
  | .high i => h-i

def valid : Shape → Prop
  | .low i => 0 ≤ i ∧ i ≤ 3
  | .mid i => i=1 ∨ i=3
  | .high i => 1 ≤ i ∧ i ≤ 5

def shapeList (x : Int) : List Shape :=
  if x=0 then [.low 0,.low 1,.low 2,.low 3,.mid 1,.high 4,.high 3,.high 2,.high 1]
  else if x=1 then [.low 0,.low 1,.mid 3,.mid 1,.high 3,.high 2,.high 1]
  else [.low 0,.low 1,.low 2,.mid 3,.high 5,.high 4,.high 3,.high 2,.high 1]

theorem profile_map (h x : Int) : profiles h x = (shapeList x).map (value h) := by
  by_cases h0 : x=0
  · simp [profiles,shapeList,h0,value]
  · by_cases h1 : x=1 <;> simp [profiles,shapeList,h0,h1,value]

theorem shape_valid (x : Int) (s : Shape) (hs : s ∈ shapeList x) : valid s := by
  by_cases h0 : x=0
  · simp [shapeList,h0] at hs
    rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [valid]
  · by_cases h1 : x=1
    · simp [shapeList,h0,h1] at hs
      rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [valid]
    · simp [shapeList,h0,h1] at hs
      rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [valid]

theorem value_bounds (h : Int) (hh : 27 ≤ h) (s : Shape) (hs : valid s) : 0 ≤ value h s ∧ value h s < h := by
  cases s <;> simp [valid,value] at * <;> omega

theorem value_congr (H z : Int) (s : Shape) :
    value (H+540*z) s % 27 = value H s % 27 := by
  cases s <;> simp [value] <;> omega

-- The endpoint residue shifts are exact even for negative z, provided scales stay >=27.
theorem full_carries_congr (H z b b' x a : Int)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hb : b' % 27 = b % 27) :
    carries (H+540*z) a b' x = carries H a b x := by
  have h25 : 2*(H+540*z)/5=2*H/5+216*z := by omega
  have h35 : 3*(H+540*z)/5=3*H/5+324*z := by omega
  have h34 : 3*(H+540*z)/4=3*H/4+405*z := by omega
  have h45 : 4*(H+540*z)/5=4*H/5+432*z := by omega
  unfold carries intervals
  by_cases ha : a=2
  · simp only [ha, ite_true, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    apply weighted_congr <;> omega
  · simp only [ha, ite_false, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    have w1 : weighted (0) ((H+540*z)/5) b' x = weighted (0) (H/5) b x := by
      apply weighted_congr <;> omega
    have w2 : weighted ((H+540*z)/4) (2*(H+540*z)/5) b' x = weighted (H/4) (2*H/5) b x := by
      apply weighted_congr <;> omega
    have w3 : weighted ((H+540*z)/2) (3*(H+540*z)/5) b' x = weighted (H/2) (3*H/5) b x := by
      apply weighted_congr <;> omega
    have w4 : weighted (3*(H+540*z)/4) (4*(H+540*z)/5) b' x = weighted (3*H/4) (4*H/5) b x := by
      apply weighted_congr <;> omega
    rw [w1,w2,w3,w4]

-- Region order comparisons are the missing universal bridge in A45's table proof.
-- We check each interval type with Presburger arithmetic, not sampled h.
theorem prefix_carries_congr (H z x a : Int) (s : Shape)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hs : valid s) :
    prefixCarries (H+540*z) a (value (H+540*z) s) x = prefixCarries H a (value H s) x := by
  have hb := value_congr H z s
  have h25 : 2*(H+540*z)/5=2*H/5+216*z := by omega
  have h35 : 3*(H+540*z)/5=3*H/5+324*z := by omega
  have h34 : 3*(H+540*z)/4=3*H/4+405*z := by omega
  have h45 : 4*(H+540*z)/5=4*H/5+432*z := by omega
  unfold prefixCarries intervals
  by_cases ha : a=2
  · simp only [ha, ite_true, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    apply clip_congr <;> try omega
    all_goals cases s <;> simp [value,valid] at * <;> omega
  · simp only [ha, ite_false, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    have w1 : weighted (0) (min ((H+540*z)/5) (value (H+540*z) s)) (value (H+540*z) s) x = weighted (0) (min (H/5) (value H s)) (value H s) x := by
      apply clip_congr <;> try omega
      all_goals cases s <;> simp [value,valid] at * <;> omega
    have w2 : weighted ((H+540*z)/4) (min (2*(H+540*z)/5) (value (H+540*z) s)) (value (H+540*z) s) x = weighted (H/4) (min (2*H/5) (value H s)) (value H s) x := by
      apply clip_congr <;> try omega
      all_goals cases s <;> simp [value,valid] at * <;> omega
    have w3 : weighted ((H+540*z)/2) (min (3*(H+540*z)/5) (value (H+540*z) s)) (value (H+540*z) s) x = weighted (H/2) (min (3*H/5) (value H s)) (value H s) x := by
      apply clip_congr <;> try omega
      all_goals cases s <;> simp [value,valid] at * <;> omega
    have w4 : weighted (3*(H+540*z)/4) (min (4*(H+540*z)/5) (value (H+540*z) s)) (value (H+540*z) s) x = weighted (3*H/4) (min (4*H/5) (value H s)) (value H s) x := by
      apply clip_congr <;> try omega
      all_goals cases s <;> simp [value,valid] at * <;> omega
    rw [w1,w2,w3,w4]

theorem filtered_congr (H z q a x : Int) (s : Shape)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hs : valid s) :
    filteredFast (H+540*z) q (value (H+540*z) s) a x =
      filteredFast H q (value H s) a x := by
  have hb := value_congr H z s
  have hB := value_bounds H hH s hs
  have hB' := value_bounds (H+540*z) hh s hs
  have hW : weighted 0 (H+540*z-1) (value (H+540*z) s) x = weighted 0 (H-1) (value H s) x := by
    apply weighted_congr <;> omega
  have hP : weighted 0 (value (H+540*z) s) (value (H+540*z) s) x = weighted 0 (value H s) (value H s) x := by
    apply weighted_congr <;> omega
  simp only [filteredFast,hW,hP,full_carries_congr H z _ _ x a hH hh hb,prefix_carries_congr H z x a s hH hh hs]

theorem axis_congr (H z q x : Int) (s : Shape) :
    axis q (value (H+540*z) s) x = axis q (value H s) x := by
  have hb := value_congr H z s
  have eq : value (H+540*z) s = value H s + 9*((value (H+540*z) s-value H s)/9) := by omega
  by_cases hq : q=0
  · simp [axis,hq]
  simp only [axis,hq,ite_false]
  have h1 := axisPart_shift (value H s) x 1 ((value (H+540*z) s-value H s)/9)
  have h2 := axisPart_shift (value H s) x 2 ((value (H+540*z) s-value H s)/9)
  rw [← eq] at h1 h2
  rw [Int.add_emod, h1, h2, ← Int.add_emod]

-- Equality at a scale >=27 identifies the affine profile, not just its sample value.
theorem lift_value_transport (H z q : Int) (s t : Shape)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hs : valid s) (ht : valid t)
    (hq : q=0 ∨ q=1 ∨ q=2)
    (he : q*H+value H s = value (3*H) t) :
    q*(H+540*z)+value (H+540*z) s = value (3*(H+540*z)) t := by
  rcases hq with rfl|rfl|rfl <;> cases s <;> cases t <;> simp [value,valid] at * <;> omega

theorem terminal_range_transport (H z q : Int) (s : Shape)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hs : valid s) (hq : q=0 ∨ q=1) :
    (2 ≤ q*(H+540*z)+value (H+540*z) s ∧ q*(H+540*z)+value (H+540*z) s ≤ (3*(H+540*z)-3)/2) ↔
    (2 ≤ q*H+value H s ∧ q*H+value H s ≤ (3*H-3)/2) := by
  rcases hq with rfl|rfl <;> cases s <;> simp [value,valid] at * <;> omega

theorem terminal_value_transport (H z q k : Int) (s : Shape)
    (hH : H ≥ 27) (hh : H+540*z ≥ 27) (hs : valid s) (hq : q=0 ∨ q=1)
    (hk : k=2 ∨ k=3) (he : q*H+value H s=k) :
    q*(H+540*z)+value (H+540*z) s=k := by
  rcases hq with rfl|rfl <;> cases s <;> simp [value,valid] at * <;> omega

def rep (i : Fin 4) : Int := ([27,81,243,729] : List Int)[i.val]!

theorem rep_ge : ∀ i : Fin 4, rep i ≥ 27 := by decide

theorem power_rep (j : Nat) : ∃ i : Fin 4, ∃ z : Int, 27*(3:Int)^j = rep i+540*z := by
  induction j with
  | zero => exact ⟨0,0,by decide⟩
  | succ j ih =>
    rcases ih with ⟨i,z,hi⟩
    have he : 27*(3:Int)^(j+1) = (rep i+540*z)*3 := by
      rw [Int.pow_succ,← Int.mul_assoc,hi]
    have hcycle : ∀ i : Fin 4, ∃ j : Fin 4, ∃ a : Fin 5, rep i*3=rep j+540*(Int.ofNat a.val) := by decide
    rcases hcycle i with ⟨i',a,ha⟩
    refine ⟨i',3*z+Int.ofNat a.val,?_⟩
    omega

theorem universal_lift (i : Fin 4) (x : Fin 3) (z q b : Int)
    (hH : rep i+540*z ≥ 27) (hq : q=0 ∨ q=1 ∨ q=2)
    (hb : b ∈ profiles (rep i+540*z) (Int.ofNat x.val))
    (hf2 : filteredFast (rep i+540*z) q b 2 (Int.ofNat x.val)=0)
    (hf5 : filteredFast (rep i+540*z) q b 5 (Int.ofNat x.val)=0) :
    q*(rep i+540*z)+b ∈ profiles (3*(rep i+540*z)) (Int.ofNat x.val) := by
  rw [profile_map] at hb
  rcases List.mem_map.mp hb with ⟨s,hs,rfl⟩
  have hv := shape_valid _ _ hs
  rw [filtered_congr _ _ _ _ _ _ (rep_ge i) hH hv] at hf2 hf5
  have hbase : q*rep i+value (rep i) s ∈ liftSurvivors (rep i) (Int.ofNat x.val) := by
    unfold liftSurvivors
    apply List.mem_flatMap.mpr
    refine ⟨q, by simp [hq], ?_⟩
    apply List.mem_map.mpr
    refine ⟨value (rep i) s, List.mem_filter.mpr ⟨?_, ?_⟩,rfl⟩
    · rw [profile_map]; exact List.mem_map.mpr ⟨s,hs,rfl⟩
    · simp only [Bool.and_eq_true, beq_iff_eq]
      exact ⟨hf2,hf5⟩
  have ht := all_lift_tables i x
  change liftSurvivors (rep i) (Int.ofNat x.val)=profiles (3*rep i) (Int.ofNat x.val) at ht
  rw [ht,profile_map] at hbase
  rcases List.mem_map.mp hbase with ⟨t,ht,he⟩
  rw [profile_map]
  refine List.mem_map.mpr ⟨t,ht,?_⟩
  exact (lift_value_transport _ _ _ _ _ (rep_ge i) hH hv (shape_valid _ _ ht) hq he.symm).symm

theorem universal_terminal (i : Fin 4) (x : Fin 3) (z q b : Int)
    (hH : rep i+540*z ≥ 27) (hq : q=0 ∨ q=1)
    (hb : b ∈ profiles (rep i+540*z) (Int.ofNat x.val))
    (hk : 2 ≤ q*(rep i+540*z)+b ∧ q*(rep i+540*z)+b ≤ (3*(rep i+540*z)-3)/2)
    (hf2 : filteredFast (rep i+540*z) q b 2 (Int.ofNat x.val)=axis q b (Int.ofNat x.val))
    (hf5 : filteredFast (rep i+540*z) q b 5 (Int.ofNat x.val)=axis q b (Int.ofNat x.val)) :
    q*(rep i+540*z)+b ∈ terminalExpected (Int.ofNat x.val) := by
  rw [profile_map] at hb
  rcases List.mem_map.mp hb with ⟨s,hs,rfl⟩
  have hv := shape_valid _ _ hs
  rw [filtered_congr _ _ _ _ _ _ (rep_ge i) hH hv,axis_congr] at hf2 hf5
  have hkbase := (terminal_range_transport _ _ _ _ (rep_ge i) hH hv hq).mp hk
  have hbase : q*rep i+value (rep i) s ∈ terminalSurvivors (rep i) (Int.ofNat x.val) := by
    unfold terminalSurvivors
    apply List.mem_flatMap.mpr
    refine ⟨q, by simp [hq], ?_⟩
    apply List.mem_map.mpr
    refine ⟨value (rep i) s, List.mem_filter.mpr ⟨?_, ?_⟩,rfl⟩
    · rw [profile_map]; exact List.mem_map.mpr ⟨s,hs,rfl⟩
    · simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
      exact ⟨⟨hkbase,hf2⟩,hf5⟩
  have ht := all_terminal_tables i x
  change terminalSurvivors (rep i) (Int.ofNat x.val)=terminalExpected (Int.ofNat x.val) at ht
  rw [ht] at hbase
  have hval : q*rep i+value (rep i) s=2 ∨ q*rep i+value (rep i) s=3 := by
    by_cases h0 : Int.ofNat x.val=0
    · have hm : q*rep i+value (rep i) s ∈ ([2,3] : List Int) := by simpa only [terminalExpected,h0,ite_true] using hbase
      rcases List.mem_cons.mp hm with hm|hm
      · exact Or.inl hm
      · rcases List.mem_cons.mp hm with hm|hm
        · exact Or.inr hm
        · exact False.elim (List.not_mem_nil hm)
    · by_cases h1 : Int.ofNat x.val=1
      · have hte : terminalExpected (Int.ofNat x.val) = [] := by
          unfold terminalExpected
          rw [if_neg h0,if_pos h1]
        rw [hte] at hbase
        exact False.elim (List.not_mem_nil hbase)
      · have hm : q*rep i+value (rep i) s ∈ ([2] : List Int) := by simpa only [terminalExpected,h0,h1,ite_false] using hbase
        rcases List.mem_cons.mp hm with hm|hm
        · exact Or.inl hm
        · exact False.elim (List.not_mem_nil hm)
  have he := terminal_value_transport _ _ _ _ _ (rep_ge i) hH hv hq hval rfl
  rw [he]
  exact hbase

-- Direct all-power formulations of the two arithmetic gates.
theorem power_lift (j : Nat) (x : Fin 3) (q b : Int)
    (hH : 27 ≤ 27*(3:Int)^j) (hq : q=0 ∨ q=1 ∨ q=2)
    (hb : b ∈ profiles (27*(3:Int)^j) (Int.ofNat x.val))
    (hf2 : filteredFast (27*(3:Int)^j) q b 2 (Int.ofNat x.val)=0)
    (hf5 : filteredFast (27*(3:Int)^j) q b 5 (Int.ofNat x.val)=0) :
    q*(27*(3:Int)^j)+b ∈ profiles (3*(27*(3:Int)^j)) (Int.ofNat x.val) := by
  rcases power_rep j with ⟨i,z,he⟩
  rw [he] at hH hb hf2 hf5 ⊢
  exact universal_lift i x z q b hH hq hb hf2 hf5

theorem power_terminal (j : Nat) (x : Fin 3) (q b : Int)
    (hH : 27 ≤ 27*(3:Int)^j) (hq : q=0 ∨ q=1)
    (hb : b ∈ profiles (27*(3:Int)^j) (Int.ofNat x.val))
    (hk : 2 ≤ q*(27*(3:Int)^j)+b ∧ q*(27*(3:Int)^j)+b ≤ (3*(27*(3:Int)^j)-3)/2)
    (hf2 : filteredFast (27*(3:Int)^j) q b 2 (Int.ofNat x.val)=axis q b (Int.ofNat x.val))
    (hf5 : filteredFast (27*(3:Int)^j) q b 5 (Int.ofNat x.val)=axis q b (Int.ofNat x.val)) :
    q*(27*(3:Int)^j)+b ∈ terminalExpected (Int.ofNat x.val) := by
  rcases power_rep j with ⟨i,z,he⟩
  rw [he] at hH hb hk hf2 hf5 ⊢
  exact universal_terminal i x z q b hH hq hb hk hf2 hf5

-- The inclusive terminal interval for C_27 is 2 <= k <= 12, not <= 11.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem inclusive_terminal_27 : ∀ x : Fin 3,
    (((List.range 13).filter (fun k => decide (2≤k) && filterDirect 3 k 2 x.val == 0 &&
       Int.ofNat (filterDirect 9 k 2 x.val) == axis (Int.ofNat (k/9)) (Int.ofNat (k%9)) (Int.ofNat x.val) &&
       Int.ofNat (filterDirect 9 k 5 x.val) == axis (Int.ofNat (k/9)) (Int.ofNat (k%9)) (Int.ofNat x.val))).map Int.ofNat)
        = (if x.val=0 then [2,3] else if x.val=1 then [11] else [2]) := by decide +kernel

#print axioms inclusive_terminal_27
#print axioms weighted_congr
#print axioms clip_congr
#print axioms profile_map
#print axioms shape_valid
#print axioms value_bounds
#print axioms value_congr
#print axioms full_carries_congr
#print axioms prefix_carries_congr
#print axioms filtered_congr
#print axioms axis_congr
#print axioms lift_value_transport
#print axioms terminal_range_transport
#print axioms terminal_value_transport
#print axioms power_rep
#print axioms universal_lift
#print axioms universal_terminal
#print axioms power_lift
#print axioms power_terminal
end PrimePowerProfile110
