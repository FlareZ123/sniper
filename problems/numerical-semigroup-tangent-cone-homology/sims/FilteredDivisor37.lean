import Std

namespace FilteredDivisor37

/-- A face of weight `w` and cardinality `i` survives at filtration j iff
    the residual semigroup order plus i is at least j. -/
def Face (ord : Nat → Option Nat) (s w i j : Nat) : Prop :=
  w ≤ s ∧ ∃ q, ord (s-w) = some q ∧ j ≤ q+i

def Layer (ord : Nat → Option Nat) (s w i j : Nat) : Prop :=
  w ≤ s ∧ ∃ q, ord (s-w) = some q ∧ j = q+i

theorem layer_iff_relative (ord : Nat → Option Nat) (s w i j : Nat) :
    Layer ord s w i j ↔ Face ord s w i j ∧ ¬ Face ord s w i (j+1) := by
  constructor
  · rintro ⟨h, q, eq, hj⟩
    refine ⟨⟨h,q,eq,by omega⟩, ?_⟩
    rintro ⟨_,r,er,hr⟩
    rw [eq] at er
    injection er with he
    omega
  · rintro ⟨⟨h,q,eq,hj⟩, hn⟩
    refine ⟨h,q,eq,?_⟩
    by_cases hne : j = q+i
    · exact hne
    · exact False.elim (hn ⟨h,q,eq,by omega⟩)

theorem nested (ord : Nat → Option Nat) (s w i j : Nat) :
    Face ord s w i (j+1) → Face ord s w i j := by
  rintro ⟨h,q,eq,hq⟩
  exact ⟨h,q,eq,by omega⟩

/-- Removing a generator from a face adds it to the residual. -/
theorem residual_remove (s w g : Nat) (h : w+g ≤ s) :
    s-w = (s-(w+g))+g := by omega

theorem face_remove (ord : Nat → Option Nat) (s w g i j : Nat)
    (step : ∀ n q, ord n = some q → ∃ r, ord (n+g) = some r ∧ q+1 ≤ r)
    (h : Face ord s (w+g) (i+1) j) : Face ord s w i j := by
  rcases h with ⟨hw,q,eq,hj⟩
  obtain ⟨r,er,hr⟩ := step _ _ eq
  refine ⟨by omega,r,?_,by omega⟩
  rwa [residual_remove s w g hw]

/-- The deletion boundary survives in the relative chain complex exactly
    when multiplication by the removed generator is nonzero in gr_m. -/
theorem boundary_survives_iff (ord : Nat → Option Nat) (s w g i j q r : Nat)
    (hw : w+g ≤ s) (_hq : ord (s-(w+g)) = some q)
    (hr : ord (s-w) = some r) (hj : j = q+(i+1)) :
    Layer ord s w i j ↔ r = q+1 := by
  constructor
  · rintro ⟨_,a,ha,he⟩
    rw [hr] at ha
    injection ha with hh
    omega
  · intro he
    exact ⟨by omega,r,hr,by omega⟩

/-- A stabilization step for the smallest generator makes the filtration
    invariant under adding or deleting its vertex. -/
theorem cone_face_equiv (ord : Nat → Option Nat) (s w m i j : Nat)
    (hw : w+m ≤ s)
    (step : ∀ q, ord (s-w) = some q ↔ ∃ r,
      ord (s-(w+m)) = some r ∧ q = r+1) :
    Face ord s w i j ↔ Face ord s (w+m) (i+1) j := by
  constructor
  · rintro ⟨_,q,eq,hj⟩
    obtain ⟨r,er,he⟩ := (step q).mp eq
    exact ⟨hw,r,er,by omega⟩
  · rintro ⟨_,r,er,hj⟩
    exact ⟨by omega,r+1,(step (r+1)).mpr ⟨r,er,rfl⟩,by omega⟩

/-- Literal factorization semantics; no algebraic assumptions. -/
def Factorization (G : List Nat) (n : Nat) (xs : List Nat) : Prop :=
  (∀ a ∈ xs, a ∈ G) ∧ xs.sum = n

def MaxOrder (G : List Nat) (n q : Nat) : Prop :=
  (∃ xs, Factorization G n xs ∧ xs.length = q) ∧
  ∀ ys, Factorization G n ys → ys.length ≤ q

theorem factorization_add (G : List Nat) (n g : Nat) (xs : List Nat)
    (hg : g ∈ G) (hx : Factorization G n xs) :
    Factorization G (n+g) (g::xs) := by
  rcases hx with ⟨hm,hs⟩
  constructor
  · intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact hg
    · exact hm a ha
  · simp [hs, Nat.add_comm]

theorem maxorder_step (G : List Nat) (n g q r : Nat)
    (hg : g ∈ G) (hq : MaxOrder G n q) (hr : MaxOrder G (n+g) r) : q+1 ≤ r := by
  obtain ⟨⟨xs,hx,hlen⟩,_⟩ := hq
  have h := hr.2 (g::xs) (factorization_add G n g xs hg hx)
  simpa [hlen] using h

/-- The exact one-step condition when a longest factorization begins with m. -/
theorem maxorder_strip (G : List Nat) (n m q : Nat) (xs : List Nat)
    (hm : m ∈ G) (h : MaxOrder G (n+m) (q+1))
    (hx : Factorization G n xs) (hl : xs.length = q) : MaxOrder G n q := by
  refine ⟨⟨xs,hx,hl⟩,?_⟩
  intro ys hy
  have hh := h.2 (m::ys) (factorization_add G n m ys hm hy)
  simp only [List.length_cons] at hh
  omega

theorem length_bound (xs : List Nat) (M : Nat) (h : ∀ a ∈ xs, a ≤ M) :
    xs.sum ≤ xs.length * M := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem positive_weight_bound (xs : List Nat) (m : Nat) (h : ∀ a ∈ xs, m ≤ a) :
    xs.length * m ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem long_contains_min (xs : List Nat) (m M : Nat)
    (hbig : (m-1)*M < xs.sum)
    (hmax : ∀ a ∈ xs, a ≤ M)
    (hshort : m ∉ xs → xs.length ≤ m-1) : m ∈ xs := by
  by_cases hn : m ∈ xs
  · exact hn
  · have hle := Nat.mul_le_mul_right M (hshort hn)
    have hs := length_bound xs M hmax
    omega

end FilteredDivisor37

#print axioms FilteredDivisor37.layer_iff_relative
#print axioms FilteredDivisor37.nested
#print axioms FilteredDivisor37.residual_remove
#print axioms FilteredDivisor37.face_remove
#print axioms FilteredDivisor37.boundary_survives_iff
#print axioms FilteredDivisor37.cone_face_equiv
#print axioms FilteredDivisor37.factorization_add
#print axioms FilteredDivisor37.maxorder_step
#print axioms FilteredDivisor37.maxorder_strip
#print axioms FilteredDivisor37.length_bound
#print axioms FilteredDivisor37.positive_weight_bound
#print axioms FilteredDivisor37.long_contains_min
