import Std

/- The exact local exchange argument for the first unsolved degree-bound
   boundary.  The analytic manuscript supplies the bridge from a nonsaturated
   polynomial span to the exchange system below.  No finite graph is assumed
   in these lemmas; all index and vertex types are arbitrary. -/
namespace DunklBoundaryCritic

def One (p q r s : Bool) : Prop :=
  (p = true ∧ q = false ∧ r = false ∧ s = false) ∨
  (p = false ∧ q = true ∧ r = false ∧ s = false) ∨
  (p = false ∧ q = false ∧ r = true ∧ s = false) ∨
  (p = false ∧ q = false ∧ r = false ∧ s = true)

theorem one_first {p q r s : Bool} (h : One p q r s) (hp : p = true) :
    q = false ∧ r = false ∧ s = false := by simp_all [One]

theorem one_third {p q r s : Bool} (h : One p q r s) (hr : r = true) :
    p = false ∧ q = false ∧ s = false := by simp_all [One]

theorem one_none {p q r s : Bool} (h : One p q r s)
    (hp : p = false) (hq : q = false) (hr : r = false) : s = true := by
  simp_all [One]

theorem one_left_none {p q r s : Bool} (h : One p q r s)
    (hp : p = false) (hq : q = false) :
    (r = true ∧ s = false) ∨ (r = false ∧ s = true) := by simp_all [One]

def repl {V I : Type} [DecidableEq I] (P : I → V × V) (i : I) (x : V × V) : I → V × V :=
  fun j => if j = i then x else P j

@[simp] theorem repl_same {V I : Type} [DecidableEq I] (P : I → V × V) (i : I) (x : V × V) :
    repl P i x i = x := by simp [repl]

theorem repl_other {V I : Type} [DecidableEq I] (P : I → V × V) (i j : I) (x : V × V)
    (h : j ≠ i) : repl P i x j = P j := by simp [repl, h]

structure System (V I : Type) [DecidableEq I] where
  adj : V → V → Bool
  sym : ∀ a b, adj a b = adj b a
  bad : V → V → (I → V × V) → Prop
  defect : ∀ a b P, bad a b P → adj a b = true
  pairGood : ∀ a b P, bad a b P → ∀ i, adj (P i).1 (P i).2 = false
  unique : ∀ a b P, bad a b P → ∀ i,
    One (adj a (P i).1) (adj a (P i).2) (adj b (P i).1) (adj b (P i).2)
  leftFirst : ∀ a b P i, bad a b P → adj a (P i).1 = true →
    bad a (P i).1 (repl P i (b, (P i).2))
  rightFirst : ∀ a b P i, bad a b P → adj b (P i).1 = true →
    bad b (P i).1 (repl P i (a, (P i).2))
  rightSecond : ∀ a b P i, bad a b P → adj b (P i).2 = true →
    bad b (P i).2 (repl P i (a, (P i).1))

variable {V I : Type} [DecidableEq I] (S : System V I)

-- Between an A-slot and a B-slot, an A-first endpoint sees exactly one B endpoint.
theorem row {a b : V} {P : I → V × V} {i j : I}
    (hb : S.bad a b P) (hij : i ≠ j)
    (ha : S.adj a (P i).1 = true) (hc : S.adj b (P j).1 = true) :
    (S.adj (P i).1 (P j).1 = true ∧ S.adj (P i).1 (P j).2 = false) ∨
    (S.adj (P i).1 (P j).1 = false ∧ S.adj (P i).1 (P j).2 = true) := by
  have h0 := one_third (S.unique a b P hb j) hc
  have h1 := S.leftFirst a b P i hb ha
  have h2 := S.unique a (P i).1 (repl P i (b,(P i).2)) h1 j
  rw [repl_other P i j _ (Ne.symm hij)] at h2
  exact one_left_none h2 h0.1 h0.2.1

-- The corresponding column alternative.
theorem col {a b : V} {P : I → V × V} {i j : I}
    (hb : S.bad a b P) (hij : i ≠ j)
    (ha : S.adj a (P i).1 = true) (hc : S.adj b (P j).1 = true) :
    (S.adj (P j).1 (P i).1 = true ∧ S.adj (P j).1 (P i).2 = false) ∨
    (S.adj (P j).1 (P i).1 = false ∧ S.adj (P j).1 (P i).2 = true) := by
  have h0 := one_first (S.unique a b P hb i) ha
  have h1 := S.rightFirst a b P j hb hc
  have h2 := S.unique b (P j).1 (repl P j (a,(P j).2)) h1 i
  rw [repl_other P j i _ hij] at h2
  exact one_left_none h2 h0.2.1 h0.2.2

-- A crossed entry forces the missing edge between the two partner vertices.
theorem crossed_partner {a b : V} {P : I → V × V} {i j : I}
    (hb : S.bad a b P) (hij : i ≠ j)
    (ha : S.adj a (P i).1 = true) (hc : S.adj b (P j).1 = true)
    (hx : S.adj (P i).1 (P j).1 = false) :
    S.adj (P j).2 (P i).2 = true := by
  have hrow := row S hb hij ha hc
  have hcross : S.adj (P i).1 (P j).2 = true := by
    rcases hrow with h | h
    · simp_all
    · exact h.2
  let P1 := repl P i (b,(P i).2)
  have h1 : S.bad a (P i).1 P1 := S.leftFirst a b P i hb ha
  have hp1j : P1 j = P j := repl_other P i j _ (Ne.symm hij)
  have hp1i : P1 i = (b,(P i).2) := repl_same P i _
  have h1cross : S.adj (P i).1 (P1 j).2 = true := by rw [hp1j]; exact hcross
  have h2 := S.rightSecond a (P i).1 P1 j h1 h1cross
  have hu := S.unique (P i).1 (P1 j).2 (repl P1 j (a,(P1 j).1)) h2 i
  rw [repl_other P1 j i _ hij, hp1i, hp1j] at hu
  have h0 := one_first (S.unique a b P hb i) ha
  have h00 := one_third (S.unique a b P hb j) hc
  have hxb : S.adj (P i).1 b = false := (S.sym _ _).trans h0.2.1
  have hxy := S.pairGood a b P hb i
  have hwb : S.adj (P j).2 b = false := (S.sym _ _).trans h00.2.2
  exact one_none hu hxb hxy hwb

-- The core new result: with a second A-slot, a crossed entry is impossible.
theorem no_cross_entry {a b : V} {P : I → V × V} {i j h : I}
    (hb : S.bad a b P) (hij : i ≠ j) (hhi : h ≠ i) (hhj : h ≠ j)
    (ha : S.adj a (P i).1 = true) (hc : S.adj b (P j).1 = true)
    (hh : S.adj a (P h).1 = true) : S.adj (P i).1 (P j).1 = true := by
  cases hx : S.adj (P i).1 (P j).1 with
  | true => rfl
  | false =>
    have hrow := row S hb hij ha hc
    have hcross : S.adj (P i).1 (P j).2 = true := by
      rcases hrow with hr | hr
      · simp_all
      · exact hr.2
    let P1 := repl P i (b,(P i).2)
    have h1 : S.bad a (P i).1 P1 := S.leftFirst a b P i hb ha
    have hp1j : P1 j = P j := repl_other P i j _ (Ne.symm hij)
    have hp1h : P1 h = P h := repl_other P i h _ hhi
    have h1cross : S.adj (P i).1 (P1 j).2 = true := by rw [hp1j]; exact hcross
    have h1h := S.unique a (P i).1 P1 h1 h
    rw [hp1h] at h1h
    have hxx := one_first h1h hh
    let P2 := repl P1 j (a,(P1 j).1)
    have h2raw := S.rightSecond a (P i).1 P1 j h1 h1cross
    have h2 : S.bad (P i).1 (P j).2 P2 := by
      rw [← hp1j]; exact h2raw
    have hp2h : P2 h = P h := (repl_other P1 j h _ hhj).trans hp1h
    have hp2j : P2 j = (a,(P j).1) := by
      change repl P1 j (a,(P1 j).1) j = _
      rw [repl_same, hp1j]
    have hu := S.unique (P i).1 (P j).2 P2 h2 h
    rw [hp2h] at hu
    have hwxh : S.adj (P j).2 (P h).1 = false := by
      cases hwh : S.adj (P j).2 (P h).1 with
      | false => rfl
      | true =>
        have hwh' : S.adj (P h).1 (P j).2 = true := (S.sym _ _).trans hwh
        have hr := row S hb hhj hh hc
        have hhz : S.adj (P h).1 (P j).1 = false := by
          rcases hr with hr | hr
          · simp_all
          · exact hr.1
        have hp := crossed_partner S hb hhj hh hc hhz
        have hbad := one_third hu hwh
        simp_all
    have hw_yh := one_none hu hxx.2.1 hxx.2.2 hwxh
    have hhz : S.adj (P h).1 (P j).1 = true := by
      have hwxh' : S.adj (P h).1 (P j).2 = false := (S.sym _ _).trans hwxh
      rcases row S hb hhj hh hc with hr | hr
      · exact hr.1
      · simp_all
    have hzh : S.adj (P j).1 (P h).1 = true := (S.sym _ _).trans hhz
    have hzy : S.adj (P j).1 (P h).2 = false := by
      rcases col S hb hhj hh hc with hr | hr
      · exact hr.2
      · simp_all
    have h2cross : S.adj (P j).2 (P2 h).2 = true := by rw [hp2h]; exact hw_yh
    let P3 := repl P2 h ((P i).1,(P2 h).1)
    have h3raw := S.rightSecond (P i).1 (P j).2 P2 h h2 h2cross
    have h3 : S.bad (P j).2 (P h).2 P3 := by rw [← hp2h]; exact h3raw
    have hp3j : P3 j = (a,(P j).1) := (repl_other P2 h j _ (Ne.symm hhj)).trans hp2j
    have hclean := S.unique (P j).2 (P h).2 P3 h3 j
    rw [hp3j] at hclean
    have h0j := one_third (S.unique a b P hb j) hc
    have h0h := one_first (S.unique a b P hb h) hh
    have hwa : S.adj (P j).2 a = false := (S.sym _ _).trans h0j.2.1
    have hwz : S.adj (P j).2 (P j).1 = false := (S.sym _ _).trans (S.pairGood a b P hb j)
    have hya : S.adj (P h).2 a = false := (S.sym _ _).trans h0h.1
    have hyz : S.adj (P h).2 (P j).1 = false := (S.sym _ _).trans hzy
    simp [One, hwa, hwz, hya, hyz] at hclean

-- The six-vertex case: a crossed entry forces both cross edges and partner edge.
theorem six_cycle_edges {a b : V} {P : I → V × V} {i j : I}
    (hb : S.bad a b P) (hij : i ≠ j)
    (ha : S.adj a (P i).1 = true) (hc : S.adj b (P j).1 = true)
    (hx : S.adj (P i).1 (P j).1 = false) :
    S.adj a b = true ∧ S.adj b (P j).1 = true ∧
    S.adj (P j).1 (P i).2 = true ∧ S.adj (P i).2 (P j).2 = true ∧
    S.adj (P j).2 (P i).1 = true ∧ S.adj (P i).1 a = true := by
  have hz : S.adj (P j).1 (P i).1 = false := (S.sym _ _).trans hx
  have hy : S.adj (P j).1 (P i).2 = true := by
    rcases col S hb hij ha hc with hr | hr
    · simp_all
    · exact hr.2
  have hw : S.adj (P i).1 (P j).2 = true := by
    rcases row S hb hij ha hc with hr | hr
    · simp_all
    · exact hr.2
  exact ⟨S.defect a b P hb, hc, hy, (S.sym _ _).trans (crossed_partner S hb hij ha hc hx),
    (S.sym _ _).trans hw, (S.sym _ _).trans ha⟩

-- The block-count bridge: no zero block plus an upper bound by the number
-- of blocks forces exactly one forbidden incidence in every block.
theorem sum_ge_length (L : List Nat) (h : ∀ x ∈ L, 1 ≤ x) :
    L.length ≤ L.sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem sum_eq_length_forces_one (L : List Nat) (h : ∀ x ∈ L, 1 ≤ x)
    (hs : L.sum ≤ L.length) : ∀ x ∈ L, x = 1 := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ t, 1 ≤ x := fun x hx => h x (by simp [hx])
    have hsum := sum_ge_length t ht
    simp only [List.length_cons, List.sum_cons] at hs
    have ha1 : a = 1 := by omega
    have ht1 := ih ht (by omega)
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using ha1
    · exact ht1 x hx

-- Scalar reduction to a perfect matching using n-2k universal vertices.
theorem dummy_arithmetic (n k d : Nat) (hk : 2*k ≤ n)
    (he : n-k = 2*d-1) (hd : 1 ≤ d) :
    n + (n-2*k) = 4*d-2 ∧ k+(n-2*k) = 2*d-1 := by omega

#print axioms row
#print axioms col
#print axioms crossed_partner
#print axioms no_cross_entry
#print axioms six_cycle_edges
#print axioms sum_eq_length_forces_one
#print axioms dummy_arithmetic
end DunklBoundaryCritic
