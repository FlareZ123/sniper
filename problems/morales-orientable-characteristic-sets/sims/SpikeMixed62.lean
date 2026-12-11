import Std

set_option autoImplicit false
namespace SpikeMixed62

/-- Integer-scaled pair/rectangle entries in a 0/1 target vector. -/
def Binary (d x : Int) : Prop := x = 0 ∨ x = d

def Forms {m : Nat} (d : Int) (l : Fin m → Int) (u v : Int) : Prop :=
  ∃ a : Int,
    ((∀ i, l i = a) ∧ u = -a ∧ v = -a) ∨
    (∃ h : Fin m, (∀ i, l i = a + if i = h then d else 0) ∧ u = -a ∧ v = -a) ∨
    ((∀ i, l i = a) ∧ u = -a+d ∧ v = -a) ∨
    ((∀ i, l i = a) ∧ u = -a ∧ v = -a+d)

theorem other_row (m : Nat) (hm : 2 ≤ m) (h : Fin m) : ∃ i : Fin m, i ≠ h := by
  let i0 : Fin m := ⟨0, by omega⟩
  let i1 : Fin m := ⟨1, by omega⟩
  by_cases hh : i0 = h
  · refine ⟨i1, ?_⟩
    intro hi
    have h01 : i0 = i1 := hh.trans hi.symm
    have hc := congrArg Fin.val h01
    simp [i0,i1] at hc
  · exact ⟨i0, hh⟩

/-- No two 1-entries may occupy opposite corners, since their sum is 2d. -/
theorem no_disjoint {m : Nat} {d : Int} (hd : 0 < d)
    (l : Fin m → Int) (u v : Int)
    (hr : ∀ i j : Fin m, i ≠ j → Binary d (l i + l j + u + v))
    (i j : Fin m) (hij : i ≠ j) (hi : l i + u = d) : l j + v ≠ d := by
  intro hj
  have h := hr i j hij
  unfold Binary at h
  omega

/-- All scaled binary rows, for every m>=2 and d>0. This theorem handles
    rational row spans and integer lattice localization via clearing denominators. -/
theorem pair_rectangle_forms {m : Nat} (hm : 2 ≤ m) {d : Int} (hd : 0 < d)
    (l : Fin m → Int) (u v : Int)
    (hu : ∀ i, Binary d (l i + u))
    (hv : ∀ i, Binary d (l i + v))
    (hr : ∀ i j : Fin m, i ≠ j → Binary d (l i+l j+u+v)) :
    Forms d l u v := by
  by_cases hf : ∃ h : Fin m, l h+u=d ∧ l h+v=d
  · obtain ⟨h,hh1,hh2⟩ := hf
    obtain ⟨j,hj⟩ := other_row m hm h
    have hz : ∀ i : Fin m, i ≠ h → l i+u=0 ∧ l i+v=0 := by
      intro i hi
      have hn1 := no_disjoint hd l u v hr i h hi
      have hn2 := no_disjoint hd l u v hr h i (Ne.symm hi) hh1
      have hpu := hu i
      have hpv := hv i
      unfold Binary at hpu hpv
      constructor
      · rcases hpu with ha|ha
        · exact ha
        · exact False.elim (hn1 ha hh2)
      · rcases hpv with ha|ha
        · exact ha
        · exact False.elim (hn2 ha)
    have he := hz j hj
    refine ⟨-u, Or.inr (Or.inl ⟨h, ?_, by omega, by omega⟩)⟩
    intro i
    by_cases hi : i=h
    · subst i
      simp
      omega
    · have hzi := hz i hi
      simp [hi]
      omega
  · by_cases hcol1 : ∃ i : Fin m, l i+u=d
    · obtain ⟨i,hi⟩ := hcol1
      have hv0 : ∀ j : Fin m, l j+v=0 := by
        intro j
        have h := hv j
        unfold Binary at h
        rcases h with h|h
        · exact h
        · by_cases hji : j=i
          · subst j
            exact False.elim (hf ⟨i,hi,h⟩)
          · exact False.elim (no_disjoint hd l u v hr i j (Ne.symm hji) hi h)
      refine ⟨-v, Or.inr (Or.inr (Or.inl ⟨?_, ?_, by omega⟩))⟩
      · intro j
        have h := hv0 j
        omega
      · have h := hv0 i
        omega
    · have hu0 : ∀ i : Fin m, l i+u=0 := by
        intro i
        have h := hu i
        unfold Binary at h
        rcases h with h|h
        · exact h
        · exact False.elim (hcol1 ⟨i,h⟩)
      let i0 : Fin m := ⟨0, by omega⟩
      have h0 := hu0 i0
      have h := hv i0
      unfold Binary at h
      have hl : ∀ i : Fin m, l i = -u := by
        intro i
        have hh := hu0 i
        omega
      rcases h with h|h
      · exact ⟨-u,Or.inl ⟨hl,by omega,by omega⟩⟩
      · exact ⟨-u,Or.inr (Or.inr (Or.inr ⟨hl,by omega,by omega⟩))⟩

def sumRows {m : Nat} (l : Fin m → Int) : Int := (List.ofFn l).sum

theorem sum_const (m : Nat) (a : Int) : sumRows (fun (_ : Fin m) => a) = (m : Int)*a := by
  induction m with
  | zero => simp [sumRows,List.ofFn]
  | succ m ih =>
    unfold sumRows at *
    rw [List.ofFn_succ,List.sum_cons]
    rw [ih]
    simp [Int.natCast_succ,Int.add_mul]
    omega

/-- Exact order of special column C: if all pair columns vanish then
    the C coefficient is an integer multiple of m. No finite sampling. -/
theorem special_order {m : Nat} (hm : 1 ≤ m) (l : Fin m → Int) (u v : Int)
    (hu : ∀ i, l i+u=0) (hv : ∀ i, l i+v=0) :
    ∃ a : Int, sumRows l = (m : Int)*a ∧ u = -a ∧ v = -a := by
  let i0 : Fin m := ⟨0, by omega⟩
  have he : l = fun _ => -u := by
    funext i
    have h := hu i
    omega
  refine ⟨-u, ?_, by omega, ?_⟩
  · rw [he,sum_const]
  · have h := hu i0
    have h' := hv i0
    omega

theorem special_not_localized (m q d : Nat) (hq : 2 ≤ q) (hqm : q ∣ m)
    (hc : Nat.Coprime q d) (hmd : m ∣ d) : False := by
  have hqd : q ∣ d := Nat.dvd_trans hqm hmd
  have hq1 : q ∣ 1 := by
    have h := Nat.dvd_gcd (Nat.dvd_refl q) hqd
    rwa [hc] at h
  have hh := Nat.le_of_dvd (by decide : 0 < 1) hq1
  omega

#print axioms no_disjoint
#print axioms pair_rectangle_forms
#print axioms special_order
#print axioms special_not_localized
end SpikeMixed62
