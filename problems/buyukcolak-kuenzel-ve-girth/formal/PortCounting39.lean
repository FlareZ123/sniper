import Std

namespace PortRigidity39

/-- The two filter classes partition a finite list. -/
theorem filter_partition {α : Type} (L : List α) (p : α → Bool) :
    (L.filter p).length + (L.filter (fun x => !p x)).length = L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    cases h : p a <;> simp [h] at * <;> omega

/-- Each of the `ys` fibers holds at most k members of the duplicate-free list xs. -/
theorem bounded_fibers (xs ys : List Nat) (f : Nat → Nat) (k : Nat)
    (hn : xs.Nodup) (hm : ∀ x ∈ xs, f x ∈ ys)
    (hb : ∀ y ∈ ys, (xs.filter (fun x => f x == y)).length ≤ k) :
    xs.length ≤ k * ys.length := by
  induction ys generalizing xs with
  | nil =>
    have hx : xs = [] := by
      cases xs with
      | nil => rfl
      | cons x xs => exact False.elim (by simpa using hm x (by simp))
    simp [hx]
  | cons y ys ih =>
    let z := xs.filter (fun x => !(f x == y))
    have hzn : z.Nodup := hn.sublist List.filter_sublist
    have hzm : ∀ x ∈ z, f x ∈ ys := by
      intro x hx
      have hx' := List.mem_filter.mp hx
      have h := List.mem_cons.mp (hm x hx'.1)
      rcases h with he | he
      · simp [he] at hx'
      · exact he
    have hzb : ∀ v ∈ ys, (z.filter (fun x => f x == v)).length ≤ k := by
      intro v hv
      have hsub : z.filter (fun x => f x == v) ⊆ xs.filter (fun x => f x == v) := by
        intro x hx
        have hx' := List.mem_filter.mp hx
        exact List.mem_filter.mpr ⟨(List.mem_filter.mp hx'.1).1, hx'.2⟩
      have hn' := hzn.sublist (List.filter_sublist (p := fun x => f x == v))
      exact Nat.le_trans (hn'.length_le_of_subset hsub) (hb v (by simp [hv]))
    have hpart := filter_partition xs (fun x => f x == y)
    change (xs.filter (fun x => f x == y)).length + z.length = xs.length at hpart
    have h1 := hb y (by simp)
    have h2 := ih z hzn hzm hzb
    simp only [List.length_cons, Nat.mul_succ]
    omega

theorem headD_mem_of_nonempty {xs : List Nat} (h : xs ≠ []) (d : Nat) :
    xs.headD d ∈ xs := by
  cases xs with
  | nil => contradiction
  | cons x xs => simp

/-- A graph with maximum degree two, with marked vertices of degree one, and an
independent set I. Every marked vertex can be charged to an omitted vertex, at
most two per omitted vertex. This is the savings count used for each port color. -/
theorem degree_one_charge (C B I : List Nat) (E : Nat → Nat → Bool)
    (hBn : B.Nodup) (hIn : I.Nodup)
    (hB : B ⊆ C) (hI : I ⊆ C)
    (hSym : ∀ u v, E u v = E v u)
    (hInd : ∀ u ∈ I, ∀ v ∈ I, E u v = false)
    (hDeg : ∀ u ∈ C, (C.filter (E u)).length ≤ 2)
    (hOne : ∀ u ∈ B, (C.filter (E u)).length = 1) :
    B.length + 2 * I.length ≤ 2 * C.length := by
  let O := C.filter (fun x => !I.contains x)
  let f := fun u => if u ∈ I then (C.filter (E u)).headD u else u
  have hNbr : ∀ u ∈ B, u ∈ I → f u ∈ C ∧ E u (f u) = true := by
    intro u hu hi
    have hn : C.filter (E u) ≠ [] := by
      intro h
      have := hOne u hu
      rw [h] at this
      contradiction
    have hf : f u = (C.filter (E u)).headD u := ite_eq_left hi
    rw [hf]
    exact List.mem_filter.mp (headD_mem_of_nonempty hn u)
  have hMap : ∀ u ∈ B, f u ∈ O := by
    intro u hu
    by_cases hi : u ∈ I
    · have h := hNbr u hu hi
      have hn : f u ∉ I := by
        intro hf
        have := hInd u hi (f u) hf
        simp [this] at h
      exact List.mem_filter.mpr ⟨h.1, by simpa using hn⟩
    · have hf : f u = u := ite_eq_right hi
      rw [hf]
      exact List.mem_filter.mpr ⟨hB hu, by simpa using hi⟩
  have hFiber : ∀ v ∈ O, (B.filter (fun u => f u == v)).length ≤ 2 := by
    intro v hv
    let L := B.filter (fun u => f u == v)
    have hLn : L.Nodup := hBn.sublist List.filter_sublist
    have hLc : ∀ u ∈ L, u = v ∨ u ∈ C.filter (E v) := by
      intro u hu
      have hu' := List.mem_filter.mp hu
      have hf : f u = v := by simpa using hu'.2
      by_cases hi : u ∈ I
      · right
        have h := hNbr u hu'.1 hi
        rw [hf] at h
        exact List.mem_filter.mpr ⟨hB hu'.1, (hSym v u).trans h.2⟩
      · left
        exact (ite_eq_right hi : f u = u).symm.trans hf
    by_cases hvb : v ∈ B
    · have hs : L ⊆ v :: C.filter (E v) := by
        intro u hu
        exact List.mem_cons.mpr (hLc u hu)
      have h := hLn.length_le_of_subset hs
      simp only [List.length_cons, hOne v hvb] at h
      exact h
    · have hs : L ⊆ C.filter (E v) := by
        intro u hu
        rcases hLc u hu with he | he
        · subst u
          exact False.elim (hvb (List.mem_filter.mp hu).1)
        · exact he
      exact Nat.le_trans (hLn.length_le_of_subset hs) (hDeg v (List.mem_filter.mp hv).1)
  have hcharge := bounded_fibers B O f 2 hBn hMap hFiber
  have hPart := filter_partition C (fun x => I.contains x)
  change (C.filter (fun x => I.contains x)).length + O.length = C.length at hPart
  have hsub : I ⊆ C.filter (fun x => I.contains x) := by
    intro u hu
    exact List.mem_filter.mpr ⟨hI hu, by simpa using hu⟩
  have hlen := hIn.length_le_of_subset hsub
  omega

/-- Independent alternate-blocker images in the two colors together with the
cubic one-neighbor charging bound. -/
theorem two_color_savings (b0 b1 q0 q1 C0 C1 : Nat)
    (h0 : b0 + 2*q1 ≤ 2*C0) (h1 : b1 + 2*q0 ≤ 2*C1) :
    b0+b1+2*(q0+q1) ≤ 2*(C0+C1) := by omega

/-- The new sharper savings bound leaves exactly the stated numerical cases.
The last hypothesis is the previous noncubic port bound (c_f-2)p <= b. -/
theorem possible_parameters (p q b : Nat)
    (hp : 0 < p) (hpq : p ≤ q) (hp4 : p ≤ 4) (hbq : b ≤ q)
    (hb4 : b ≤ 4) (hs : b + 2*q ≤ 2*(p-1+b))
    (hn : b < q → p ≤ b) :
    (p=2 ∧ q=2 ∧ b=2) ∨ (p=3 ∧ q=3 ∧ b=3) ∨
    (p=3 ∧ q=4 ∧ b=4) ∨ (p=4 ∧ q=4 ∧ b=4) ∨
    (p=4 ∧ q=5 ∧ b=4) := by
  by_cases h : b < q
  · have := hn h
    omega
  · omega

/-- In the (3,3,3) and (3,4,4) cases every smaller-class cubic block
must be adjacent to every other cubic block. -/
theorem saturated_neighbors (p q b C : Nat)
    (h : (p=3 ∧ q=3 ∧ b=3) ∨ (p=3 ∧ q=4 ∧ b=4))
    (hs : b+2*q ≤ 2*C) (hc : C ≤ p-1+b) : C = p-1+b := by
  rcases h with h | h <;> omega

/-- On six complete cubic blocks, each vertex marks at least four triangles,
whereas there are only twenty triangles and each has at most one mark. -/
theorem repeated_pairs_five (a b : Nat) (h : a+b=5) :
    8 ≤ a*(a-1)+b*(b-1) := by
  have ha : a≤5 := by omega
  have hb : b≤5 := by omega
  have hcases : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
  have hboth : (a=0 ∧ b=5) ∨ (a=1 ∧ b=4) ∨ (a=2 ∧ b=3) ∨ (a=3 ∧ b=2) ∨ (a=4 ∧ b=1) ∨ (a=5 ∧ b=0) := by omega
  rcases hboth with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

#print axioms degree_one_charge
#print axioms two_color_savings
#print axioms possible_parameters
#print axioms saturated_neighbors
#print axioms repeated_pairs_five

end PortRigidity39
