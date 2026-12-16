import Std

/-! Shift-loss lemma for the improved dense cyclic reset threshold.
    Uses arbitrary finite lists and counts genuinely missing ordered pairs.
    The graph-to-list and SCC arguments are in the manuscript. -/
namespace DenseCyclicShift8

def loss (H : List Nat) (j : Nat) : List Nat :=
  H.filter (fun x => !(H.contains (x+j)))

-- A block of j consecutive points represents all residues modulo j.
theorem block_residue (H : List Nat) (a j : Nat) (hj : 0 < j)
    (hb : ∀ t, t < j → a+t ∈ H) :
    ∀ r, r < j → ∃ x ∈ H, x % j = r := by
  intro r hr
  have ha := Nat.mod_lt a hj
  by_cases he : a%j ≤ r
  · let t := r-a%j
    have ht : t < j := by dsimp [t]; omega
    refine ⟨a+t, hb t ht, ?_⟩
    rw [Nat.add_mod a t j, Nat.mod_eq_of_lt ht]
    have heq : a%j+t = r := by dsimp [t]; omega
    rw [heq,Nat.mod_eq_of_lt hr]
  · let t := r+j-a%j
    have ht : t < j := by dsimp [t]; omega
    refine ⟨a+t, hb t ht, ?_⟩
    rw [Nat.add_mod a t j,Nat.mod_eq_of_lt ht]
    have heq : a%j+t = r+j := by dsimp [t]; omega
    rw [heq,Nat.add_mod r j j,Nat.mod_self,Nat.add_zero,Nat.mod_eq_of_lt hr,Nat.mod_eq_of_lt hr]

-- Each represented residue has a greatest point, hence a lost target.
theorem loss_residue (H : List Nat) (j r : Nat) (hj : 0 < j)
    (hr : ∃ x ∈ H, x%j = r) :
    ∃ x ∈ loss H j, x%j = r := by
  let Q := H.filter (fun x => x%j == r)
  obtain ⟨w, hw, hwr⟩ := hr
  have hwq : w∈Q := by simp [Q,hw,hwr]
  have hne : Q.max? ≠ none := by
    intro he
    have eq := List.max?_eq_none_iff.mp he
    rw [eq] at hwq
    simp at hwq
  cases hq : Q.max? with
  | none => exact (hne hq).elim
  | some z =>
    have hz := List.max?_eq_some_iff.mp hq
    have hzm : z∈H ∧ z%j=r := by simpa [Q] using hz.1
    have hnot : z+j ∉ H := by
      intro hmem
      have hm : (z+j)%j = r := by
        rw [Nat.add_mod z j j,Nat.mod_self,Nat.add_zero,Nat.mod_mod,hzm.2]
      have hqmem : z+j∈Q := by simp [Q,hmem,hm]
      have hle := hz.2 (z+j) hqmem
      omega
    exact ⟨z,by simp [loss,hzm.1,hnot],hzm.2⟩

-- No wrap is needed here; it is supplied by the complement gap in the proof.
theorem shift_loss_bound (H : List Nat) (a j : Nat) (hj : 0 < j)
    (hb : ∀ t, t < j → a+t ∈ H) : j ≤ (loss H j).length := by
  have hsub : List.range j ⊆ (loss H j).map (fun x => x%j) := by
    intro r hr
    obtain ⟨x,hx,he⟩ := loss_residue H j r hj (block_residue H a j hj hb r (List.mem_range.mp hr))
    exact List.mem_map.mpr ⟨x,hx,he⟩
  simpa using List.Nodup.length_le_of_subset List.nodup_range hsub

def phaseRows (H : List Nat) (x : Nat) (js : List Nat) : List (Nat × Nat) :=
  js.flatMap (fun j => (loss H j).map (fun w => (x-j,w)))

theorem map_pair_nodup (a : Nat) (xs : List Nat) (hd : xs.Nodup) :
    (xs.map (fun x => (a,x))).Nodup := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have h := List.nodup_cons.mp hd
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨w,hw,he⟩ := List.mem_map.mp hm
    exact h.1 (by simpa using (Prod.mk.inj he).2 ▸ hw)

theorem loss_nodup (H : List Nat) (j : Nat) (h : H.Nodup) : (loss H j).Nodup := by
  unfold loss
  exact h.sublist (List.filter_sublist ..)

-- Distinct phases give distinct rows, provided no subtraction is truncated.
theorem phase_rows_nodup (H : List Nat) (x : Nat) (js : List Nat)
    (hH : H.Nodup) (hd : js.Nodup) (hr : ∀ j ∈ js, j ≤ x) :
    (phaseRows H x js).Nodup := by
  induction js with
  | nil => simp [phaseRows]
  | cons j ks ih =>
    have h := List.nodup_cons.mp hd
    have hj := hr j (by simp)
    unfold phaseRows
    simp only [List.flatMap_cons,List.nodup_append]
    refine ⟨map_pair_nodup _ _ (loss_nodup _ _ hH),ih h.2 (fun k hk => hr k (by simp [hk])),?_⟩
    intro p hp q hq he
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hp
    obtain ⟨k,hk,hq'⟩ := List.mem_flatMap.mp hq
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hq'
    have hrow := (Prod.mk.inj he).1
    have hkx := hr k (by simp [hk])
    have hkj : k = j := by omega
    exact h.1 (hkj ▸ hk)

-- The actual ordered-pair list is at least as large as the phase index sum.
theorem sum_le_phase_length (H : List Nat) (x a R : Nat) (js : List Nat)
    (hr : ∀ j ∈ js, j ≤ R) (hb : ∀ t, t < R → a+t ∈ H) :
    js.sum ≤ (phaseRows H x js).length := by
  induction js with
  | nil => simp [phaseRows]
  | cons j ks ih =>
    have hj := hr j (by simp)
    have htail := ih (fun k hk => hr k (by simp [hk]))
    have hhead : j ≤ (loss H j).length := by
      by_cases h : j=0
      · omega
      · exact shift_loss_bound H a j (by omega) (fun t ht => hb t (by omega))
    simp [phaseRows,List.flatMap_cons,List.length_append,List.length_map,List.sum_cons] at *
    omega

theorem twice_range_sum (R : Nat) : 2 * (List.range R).sum = R*(R-1) := by
  induction R with
  | zero => simp
  | succ R ih =>
    rw [List.range_succ,List.sum_append]
    simp only [List.sum_cons,List.sum_nil,Nat.add_zero,Nat.succ_sub_one,Nat.mul_add,Nat.add_mul,Nat.one_mul]
    by_cases h : R=0
    · simp [h]
    · have hR : R=R-1+1 := by omega
      have he : R*R = R*(R-1)+R := by
        calc
          R*R = R*(R-1+1) := congrArg (fun z => R*z) hR
          _ = R*(R-1)+R := by simp [Nat.mul_add]
      omega

-- Main checked counting step: all phase losses are distinct missing arcs.
theorem missing_pair_bound (H : List Nat) (a x R : Nat)
    (hH : H.Nodup) (hx : R ≤ x+1) (hb : ∀ t, t<R → a+t ∈ H)
    (missing : List (Nat × Nat))
    (hmiss : ∀ j, j<R → ∀ w ∈ loss H j, (x-j,w) ∈ missing) :
    R*(R-1) ≤ 2*missing.length := by
  let js := List.range R
  have hn := phase_rows_nodup H x js hH List.nodup_range (fun j hj => by
    have h := List.mem_range.mp hj; omega)
  have hs : phaseRows H x js ⊆ missing := by
    intro p hp
    obtain ⟨j,hj,hp'⟩ := List.mem_flatMap.mp hp
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hp'
    exact hmiss j (List.mem_range.mp hj) w hw
  have hlen := hn.length_le_of_subset hs
  have hslen := sum_le_phase_length H x a R js (fun j hj => Nat.le_of_lt (List.mem_range.mp hj)) hb
  have he := twice_range_sum R
  dsimp [js] at hslen hlen
  omega

-- Scalar density gates for n >= floor(R²/4) + ceil(7R/2) + 4.
theorem square_remainder (R : Nat) : R*R ≤ 4*(R*R/4)+1 := by
  have hr := Nat.mod_lt R (by decide : 0<4)
  have hor : R%4=0 ∨ R%4=1 ∨ R%4=2 ∨ R%4=3 := by omega
  have hh := Nat.mul_mod R R 4
  rcases hor with h|h|h|h <;> rw [h] at hh <;> omega

theorem f_lower (R f : Nat) (hR : 4≤R) (hf : R*R≤4*f+1) : 2*R≤f+4 := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hR
  simp only [Nat.add_mul,Nat.mul_add] at hf ⊢
  omega

theorem core_gate (n R f : Nat) (hR : 4≤R) (hn : 2*f+7*R+8≤2*n)
    (hf : R*R≤4*f+1) :
    (R+1)*n+(R+4)*(R+4) < (R+4)*n+(R+1)+f := by
  simp only [Nat.add_mul,Nat.mul_add] at *
  omega

theorem gap_gate (n R f : Nat) (hR : 4≤R) (hn : 2*f+7*R+8≤2*n)
    (hf : R*R≤4*f+1) : 5*R < n+5 ∧ 2*(R+4) < n := by
  have h := f_lower R f hR hf
  omega

theorem extra_one_gate (n R f : Nat) (hR : 4≤R) (hn : 2*f+7*R+8≤2*n)
    (hf : R*R≤4*f+1) :
    2*((R+2)*(R+1))+2 < R*(R-1)+2*f+2*n := by
  have h := Nat.le_mul_of_pos_right R (by omega : 0<R)
  rw [Nat.mul_sub_left_distrib,Nat.mul_one]
  simp only [Nat.add_mul,Nat.mul_add] at *
  omega

theorem extra_two_gate (n R f : Nat) (hR : 4≤R) (hn : 2*f+7*R+8≤2*n)
    (hf : R*R≤4*f+1) :
    2*((R+3)*(R+2))+4 < R*(R-1)+2*f+4*n := by
  have h := Nat.le_mul_of_pos_right R (by omega : 0<R)
  rw [Nat.mul_sub_left_distrib,Nat.mul_one]
  simp only [Nat.add_mul,Nat.mul_add] at *
  omega

theorem mixed_gate (n R f : Nat) (hR : 4≤R) (hn : 2*f+7*R+8≤2*n)
    (hf : R*R≤4*f+1) :
    2*((R+1)*R)+2*(R+3) < R*(R-1)+2*f+2*n := by
  have h := Nat.le_mul_of_pos_right R (by omega : 0<R)
  rw [Nat.mul_sub_left_distrib,Nat.mul_one]
  simp only [Nat.add_mul,Nat.mul_add] at *
  omega

#print axioms block_residue
#print axioms loss_residue
#print axioms shift_loss_bound
#print axioms phase_rows_nodup
#print axioms missing_pair_bound
#print axioms square_remainder
#print axioms core_gate
#print axioms gap_gate
#print axioms extra_one_gate
#print axioms extra_two_gate
#print axioms mixed_gate
end DenseCyclicShift8
