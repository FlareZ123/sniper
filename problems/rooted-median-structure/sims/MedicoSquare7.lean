import Std
namespace MedicoSquare7

abbrev Bits (n : Nat) := Fin n → Bool

def flip {n : Nat} (x : Bits n) (i : Fin n) : Bits n :=
  fun j => if j = i then !x j else x j

def med {n : Nat} (r x y : Bits n) : Bits n :=
  fun j => if x j = y j then x j else r j

def ham {n : Nat} (L : List (Fin n)) (x y : Bits n) : Nat :=
  match L with
  | [] => 0
  | j :: t => (if x j = y j then 0 else 1) + ham t x y

def FirstStep {n : Nat} (F : Bits n → Prop) : Prop :=
  ∀ x y, F x → F y → x ≠ y →
    ∃ i, x i ≠ y i ∧ F (flip x i)

def Local {n : Nat} (F : Bits n → Prop) (r : Bits n) : Prop :=
  ∀ v i j, i ≠ j → F v → F (flip v i) → F (flip v j) →
    r i ≠ v i → r j ≠ v j → F (flip (flip v i) j)

def Viable {n : Nat} (F : Bits n → Prop) (r : Bits n) : Prop :=
  ∀ i, ∃ x, F x ∧ x i = r i

theorem flip_at {n} (x : Bits n) (i : Fin n) :
    flip x i i = !x i := by simp [flip]

theorem flip_other {n} (x : Bits n) (i j : Fin n) (h : j ≠ i) :
    flip x i j = x j := by simp [flip, h]

theorem flip_twice {n} (x : Bits n) (i : Fin n) :
    flip (flip x i) i = x := by
  funext k
  by_cases h : k = i
  · subst k; simp [flip]
  · simp [flip, h]

theorem flip_comm {n} (x : Bits n) (i j : Fin n) (h : i ≠ j) :
    flip (flip x i) j = flip (flip x j) i := by
  funext k
  by_cases hki : k = i
  · subst k; simp [flip, h]
  · by_cases hkj : k = j
    · subst k; simp [flip, hki]
    · simp [flip, hki, hkj]

theorem bool_eq_not_of_ne (a b : Bool) (h : a ≠ b) : (!a) = b := by
  cases a <;> cases b <;> simp_all

theorem ham_symm {n} (L : List (Fin n)) (x y : Bits n) :
    ham L x y = ham L y x := by
  induction L with
  | nil => rfl
  | cons j t ih =>
    simp only [ham, ih]
    cases hx : x j <;> cases hy : y j <;> simp [hx, hy]

theorem ham_flip_le {n} (L : List (Fin n)) (x y : Bits n)
    (i : Fin n) (h : x i ≠ y i) : ham L (flip x i) y ≤ ham L x y := by
  induction L with
  | nil => simp [ham]
  | cons j t ih =>
    by_cases hj : j = i
    · subst j
      cases hx : x i <;> cases hy : y i <;> simp_all [ham, flip] <;> omega
    · simp [ham, flip, hj]
      omega

theorem ham_flip_lt {n} (L : List (Fin n)) (x y : Bits n)
    (i : Fin n) (hi : i ∈ L) (h : x i ≠ y i) :
    ham L (flip x i) y < ham L x y := by
  induction L with
  | nil => simp at hi
  | cons j t ih =>
    by_cases hj : j = i
    · subst j
      have hl := ham_flip_le t x y i h
      cases hx : x i <;> cases hy : y i <;> simp_all [ham, flip] <;> omega
    · have ht : i ∈ t := by
        simpa [List.mem_cons, Ne.symm hj] using hi
      have hl := ih ht
      simp [ham, flip, hj]
      omega

theorem med_symm {n} (r x y : Bits n) : med r x y = med r y x := by
  funext k
  simp only [med]
  cases hx : x k <;> cases hy : y k <;> simp [hx, hy]

theorem med_left_preferred {n} (r x y : Bits n) (i : Fin n)
    (hxy : x i ≠ y i) (hr : y i = r i) :
    med r (flip x i) y = med r x y := by
  funext k
  by_cases hk : k = i
  · subst k
    cases hx : x i <;> cases hy : y i <;> cases hh : r i <;> simp_all [med, flip]
  · simp [med, flip, hk]

theorem med_left_unpreferred {n} (r x y : Bits n) (i : Fin n)
    (hxy : x i ≠ y i) (hr : x i = r i) :
    med r (flip x i) y = flip (med r x y) i := by
  funext k
  by_cases hk : k = i
  · subst k
    cases hx : x i <;> cases hy : y i <;> cases hh : r i <;> simp_all [med, flip]
  · simp [med, flip, hk]

theorem med_at_preferred {n} (r x y : Bits n) (i : Fin n)
    (h : x i = r i ∨ y i = r i) : med r x y i = r i := by
  simp only [med]
  split <;> simp_all

theorem med_at_ne {n} (r x y : Bits n) (i : Fin n)
    (h : x i ≠ y i) : med r x y i = r i := by simp [med, h]

theorem med_same {n} (r x : Bits n) : med r x x = x := by
  funext k; simp [med]

theorem wedge_med {n} (r v : Bits n) (i j : Fin n) (hij : i ≠ j)
    (hi : r i ≠ v i) (hj : r j ≠ v j) :
    med r (flip v i) (flip v j) = flip (flip v i) j := by
  funext k
  by_cases hki : k = i
  · subst k
    cases hv : v i <;> cases hr : r i <;> simp_all [med, flip]
  · by_cases hkj : k = j
    · subst k
      cases hv : v j <;> cases hr : r j <;> simp_all [med, flip]
    · simp [med, flip, hki, hkj]

theorem local_of_closed {n} (F : Bits n → Prop) (r : Bits n)
    (h : ∀ x y, F x → F y → F (med r x y)) : Local F r := by
  intro v i j hij hv hvi hvj hi hj
  rw [← wedge_med r v i j hij hi hj]
  exact h _ _ hvi hvj

theorem finish_two {n} (F : Bits n → Prop) (r z : Bits n)
    (step : FirstStep F) (loc : Local F r)
    (i j : Fin n) (hij : i ≠ j)
    (hi : z i = r i) (hj : z j = r j)
    (hfi : F (flip z i)) (hfj : F (flip z j)) : F z := by
  classical
  by_cases hz : F z
  · exact hz
  exfalso
  have hneq : flip z i ≠ flip z j := by
    intro he
    have hh := congrFun he i
    simp [flip, hij] at hh
  obtain ⟨k, hk, hfk⟩ := step _ _ hfi hfj hneq
  have hor : k = i ∨ k = j := by
    by_cases hki : k = i
    · exact Or.inl hki
    by_cases hkj : k = j
    · exact Or.inr hkj
    exact False.elim (hk (by simp [flip, hki, hkj]))
  rcases hor with hki | hkj
  · subst k
    rw [flip_twice] at hfk
    exact hz hfk
  · subst k
    let v := flip (flip z i) j
    have hv : F v := hfk
    have hvi : flip v i = flip z j := by
      dsimp [v]
      rw [flip_comm z i j hij, flip_twice]
    have hvj : flip v j = flip z i := by
      dsimp [v]; rw [flip_twice]
    have hri : r i ≠ v i := by
      simp [v, flip, hij, hi]
    have hrj : r j ≠ v j := by
      simp [v, flip, Ne.symm hij, hj]
    have hout := loc v i j hij hv (hvi ▸ hfj) (hvj ▸ hfi) hri hrj
    rw [hvi, flip_twice] at hout
    exact hz hout

theorem closed_of_local {n} (F : Bits n → Prop) (r : Bits n)
    (step : FirstStep F) (loc : Local F r) :
    ∀ x y, F x → F y → F (med r x y) := by
  classical
  let L := List.finRange n
  have H : ∀ t : Nat, ∀ x y : Bits n, ham L x y = t →
      F x → F y → F (med r x y) := by
    intro t
    induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x y he hx hy
      by_cases hxy : x = y
      · subst y; simpa [med_same] using hx
      obtain ⟨i, hi, hxi⟩ := step x y hx hy hxy
      have hmi : i ∈ L := by simp [L]
      have hlt : ham L (flip x i) y < t := by
        rw [← he]; exact ham_flip_lt L x y i hmi hi
      have hm1 := ih _ hlt (flip x i) y rfl hxi hy
      by_cases hry : y i = r i
      · rw [med_left_preferred r x y i hi hry] at hm1
        exact hm1
      have hrx : x i = r i := by
        cases hh : x i <;> cases hh' : y i <;> cases hh'' : r i <;> simp_all
      rw [med_left_unpreferred r x y i hi hrx] at hm1
      obtain ⟨j, hj, hyj⟩ := step y x hy hx (Ne.symm hxy)
      have hmj : j ∈ L := by simp [L]
      have hlt' : ham L (flip y j) x < t := by
        rw [← he, ham_symm L x y]; exact ham_flip_lt L y x j hmj hj
      have hm2 := ih _ hlt' (flip y j) x rfl hyj hx
      by_cases hrxj : x j = r j
      · rw [med_left_preferred r y x j hj hrxj, med_symm r y x] at hm2
        exact hm2
      have hryj : y j = r j := by
        cases hh : x j <;> cases hh' : y j <;> cases hh'' : r j <;> simp_all
      rw [med_left_unpreferred r y x j hj hryj, med_symm r y x] at hm2
      have hij : i ≠ j := by
        intro h; subst j; exact hry hryj
      exact finish_two F r (med r x y) step loc i j hij
        (med_at_ne r x y i hi) (med_at_ne r x y j (Ne.symm hj)) hm1 hm2
  intro x y hx hy
  exact H _ x y rfl hx hy

theorem present_of_closed {n} (F : Bits n → Prop) (r : Bits n)
    (hne : ∃ x, F x) (avail : Viable F r)
    (closed : ∀ x y, F x → F y → F (med r x y)) : F r := by
  classical
  have h : ∀ L : List (Fin n), ∃ x, F x ∧ ∀ i ∈ L, x i = r i := by
    intro L
    induction L with
    | nil =>
      obtain ⟨x,hx⟩ := hne
      exact ⟨x,hx,by simp⟩
    | cons i t ih =>
      obtain ⟨x,hx,hxt⟩ := ih
      obtain ⟨y,hy,hyi⟩ := avail i
      refine ⟨med r x y, closed x y hx hy, ?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with hji | hjt
      · subst j
        exact med_at_preferred r x y i (Or.inr hyi)
      · exact med_at_preferred r x y j (Or.inl (hxt j hjt))
  obtain ⟨x,hx,he⟩ := h (List.finRange n)
  have heq : x = r := by
    funext j
    exact he j (by simp)
  exact heq ▸ hx

theorem exact_local_formula {n} (F : Bits n → Prop) (r : Bits n)
    (hne : ∃ x, F x) (step : FirstStep F) :
    (F r ∧ ∀ x y, F x → F y → F (med r x y)) ↔
      (Viable F r ∧ Local F r) := by
  constructor
  · rintro ⟨hr, h⟩
    exact ⟨fun i => ⟨r, hr, rfl⟩, local_of_closed F r h⟩
  · rintro ⟨a,l⟩
    have h := closed_of_local F r step l
    exact ⟨present_of_closed F r hne a h, h⟩

#print axioms ham_flip_lt
#print axioms wedge_med
#print axioms finish_two
#print axioms closed_of_local
#print axioms present_of_closed
#print axioms exact_local_formula
end MedicoSquare7
