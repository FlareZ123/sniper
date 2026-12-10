import Std

namespace SparsePivot3

abbrev Vec (d : Nat) := Fin d → Bool

def zero (d : Nat) : Vec d := fun _ => false

def add {d : Nat} (x y : Vec d) : Vec d := fun j => xor (x j) (y j)
def scale {d : Nat} (b : Bool) (x : Vec d) : Vec d := fun j => b && x j

inductive Span {d : Nat} (xs : List (Vec d)) : Vec d → Prop where
  | z : Span xs (zero d)
  | gen {x} : x ∈ xs → Span xs x
  | plus {x y} : Span xs x → Span xs y → Span xs (add x y)

def Independent {d : Nat} : List (Vec d) → Prop
  | [] => True
  | x :: xs => ¬ Span xs x ∧ Independent xs

theorem spanMono {d : Nat} {xs ys : List (Vec d)}
    (h : ∀ x ∈ xs, x ∈ ys) {v : Vec d} (hv : Span xs v) : Span ys v := by
  induction hv with
  | z => exact .z
  | gen hm => exact .gen (h _ hm)
  | plus _ _ ih ih' => exact .plus ih ih'

theorem spanCons {d : Nat} {xs : List (Vec d)} {f v : Vec d}
    (h : Span xs f) (hv : Span (f::xs) v) : Span xs v := by
  induction hv with
  | z => exact .z
  | gen hm =>
    rcases List.mem_cons.mp hm with he | ht
    · simpa [he] using h
    · exact .gen ht
  | plus _ _ ih ih' => exact .plus ih ih'

structure Cert {d : Nat} (xs : List (Vec d)) where
  rows : List (Fin d)
  nodup : rows.Nodup
  proj : Vec d → Vec d
  map_zero : proj (zero d) = zero d
  map_add : ∀ x y, proj (add x y) = add (proj x) (proj y)
  range : ∀ x, Span xs (proj x)
  fixes : ∀ x, Span xs x → proj x = x
  agree : ∀ x i, i ∈ rows → proj x i = x i
  kernel : ∀ x, (∀ i ∈ rows, x i = false) → proj x = zero d

private theorem xor_zero_left (x : Bool) : xor false x = x := by cases x <;> rfl
private theorem xor_zero_right (x : Bool) : xor x false = x := by cases x <;> rfl
private theorem xor_self (x : Bool) : xor x x = false := by cases x <;> rfl
private theorem xor_cancel (x y : Bool) : xor y (xor x y) = x := by cases x <;> cases y <;> rfl
private theorem xor_eq_false (x y : Bool) (h : xor x y = false) : x = y := by
  cases x <;> cases y <;> simp_all
private theorem xor_linear (a b c d u v t : Bool) :
    xor (xor u v) ((xor (xor a b) (xor c d)) && t) =
    xor (xor u ((xor a c) && t)) (xor v ((xor b d) && t)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases u <;> cases v <;> cases t <;> rfl

private theorem spanNil {d : Nat} {v : Vec d} (hv : Span [] v) : v = zero d := by
  induction hv with
  | z => rfl
  | gen hm => simp at hm
  | plus _ _ ih ih' =>
    rw [ih, ih']
    funext j
    rfl

private def emptyCert (d : Nat) : Cert ([] : List (Vec d)) where
  rows := []
  nodup := by simp
  proj := fun _ => zero d
  map_zero := rfl
  map_add := by intro x y; funext j; rfl
  range := fun _ => .z
  fixes := by intro x h; exact (spanNil h).symm
  agree := by intro x i hi; simp at hi
  kernel := by intro x hx; rfl

private def dependentCert {d : Nat} {xs : List (Vec d)}
    (c : Cert xs) (f : Vec d) (hf : Span xs f) : Cert (f :: xs) where
  rows := c.rows
  nodup := c.nodup
  proj := c.proj
  map_zero := c.map_zero
  map_add := c.map_add
  range := fun x => spanMono (by intro a ha; simp [ha]) (c.range x)
  fixes := fun x hx => c.fixes x (spanCons hf hx)
  agree := c.agree
  kernel := c.kernel

-- The actual new row is an original coordinate of the nonzero residual.
private def extendCert {d : Nat} {xs : List (Vec d)} (c : Cert xs)
    (f : Vec d) (i : Fin d) (hi : xor (f i) (c.proj f i) = true) : Cert (f :: xs) := by
  let r := add f (c.proj f)
  let p := fun x : Vec d => add (c.proj x) (scale (xor (x i) (c.proj x i)) r)
  have hnot : i ∉ c.rows := by
    intro h
    rw [c.agree f i h, xor_self] at hi
    contradiction
  have hr : r i = true := hi
  have hrold : ∀ j ∈ c.rows, r j = false := by
    intro j hj
    simp [r, add, c.agree f j hj]
  have hzero : p (zero d) = zero d := by
    funext j
    simp [p, add, scale, c.map_zero, zero]
  have hadd : ∀ x y, p (add x y) = add (p x) (p y) := by
    intro x y
    funext j
    unfold p
    rw [c.map_add]
    simp only [add, scale]
    exact xor_linear (x i) (y i) (c.proj x i) (c.proj y i) (c.proj x j) (c.proj y j) (r j)
  exact ⟨i::c.rows, List.nodup_cons.mpr ⟨hnot,c.nodup⟩, p, hzero, hadd,
    by
      intro x
      apply Span.plus
      · exact spanMono (by intro a ha; simp [ha]) (c.range x)
      · cases hb : xor (x i) (c.proj x i)
        · have hz : scale false r = zero d := by funext j; rfl
          rw [hz]
          exact .z
        · have h1 : scale true r = r := by funext j; rfl
          rw [h1]
          exact .plus (.gen (by simp)) (spanMono (by intro a ha; simp [ha]) (c.range f)),
    by
      intro x hx
      induction hx with
      | z => exact hzero
      | @gen z hm =>
        rcases List.mem_cons.mp hm with he | ht
        · rw [he]
          funext j
          simp [p, hi, scale, r, add, xor_cancel]
        · have hf := c.fixes z (.gen ht)
          funext j
          simp [p, hf, add, scale]
      | plus _ _ ih ih' => rw [hadd, ih, ih'],
    by
      intro x j hj
      rcases List.mem_cons.mp hj with he | ht
      · subst j
        simp [p, add, scale, hr, xor_cancel]
      · simp [p, add, scale, c.agree x j ht, hrold j ht],
    by
      intro x hx
      have hx' : ∀ j ∈ c.rows, x j = false := fun j hj => hx j (by simp [hj])
      have hp := c.kernel x hx'
      have hxi := hx i (by simp)
      funext j
      simp [p, hp, hxi, zero, add, scale]⟩

-- Existence of pivot coordinates for an arbitrary GF(2) vector family,
-- with exactly one coordinate for each independent basis vector.
theorem pivotExists {d : Nat} (xs : List (Vec d)) :
    ∃ c : Cert xs, c.rows.length ≤ xs.length ∧
      (Independent xs → c.rows.length = xs.length) := by
  classical
  induction xs with
  | nil => exact ⟨emptyCert d, by simp [emptyCert], fun _ => rfl⟩
  | cons f xs ih =>
    obtain ⟨c,hc,hci⟩ := ih
    by_cases hf : Span xs f
    · exact ⟨dependentCert c f hf, by simpa [dependentCert] using Nat.le_succ_of_le hc,
        fun h => False.elim (h.1 hf)⟩
    · have hne : c.proj f ≠ f := by
        intro he
        exact hf (he ▸ c.range f)
      have hex : ∃ i, xor (f i) (c.proj f i) = true := by
        by_cases h : ∃ i, xor (f i) (c.proj f i) = true
        · exact h
        · exfalso
          apply hne
          funext i
          cases he : xor (f i) (c.proj f i)
          · exact (xor_eq_false _ _ he).symm
          · exact False.elim (h ⟨i,he⟩)
      obtain ⟨i,hi⟩ := hex
      let c' := extendCert c f i hi
      have hlen : c'.rows.length = c.rows.length + 1 := rfl
      exact ⟨c', by simp only [hlen,List.length_cons]; omega,
        fun h => by simp [hlen, hci h.2]⟩

-- Pivot-coordinate projection is injective on the entire discovered span.
theorem span_zero_on_pivots {d : Nat} {xs : List (Vec d)} (c : Cert xs)
    {v : Vec d} (hv : Span xs v) (hz : ∀ i ∈ c.rows, v i = false) : v = zero d := by
  exact (c.fixes v hv).symm.trans (c.kernel v hz)

-- The remainder of every vector after subtracting its projection is zero
-- on the selected coordinates. This is the complement used in the proof.
theorem residual_zero {d : Nat} {xs : List (Vec d)} (c : Cert xs)
    (v : Vec d) : ∀ i ∈ c.rows, add v (c.proj v) i = false := by
  intro i hi
  simp [add,c.agree v i hi]

-- Every span of columns zero in the selected rows intersects the discovered
-- span trivially. This is exactly the pivot exploration stopping condition.
theorem disjoint_unseen_span {d : Nat} {xs ys : List (Vec d)} (c : Cert xs)
    (h : ∀ v ∈ ys, ∀ i ∈ c.rows, v i = false)
    {v : Vec d} (hx : Span xs v) (hy : Span ys v) : v = zero d := by
  apply span_zero_on_pivots c hx
  clear hx
  induction hy with
  | z => intro i hi; rfl
  | gen hm => exact h _ hm
  | plus _ _ ih ih' =>
    intro i hi
    simp [add,ih i hi,ih' i hi]

-- Complement projection: its kernel is exactly the test span and it acts
-- identically on every untouched column (one zero on all pivot rows).
def residual {d : Nat} {xs : List (Vec d)} (c : Cert xs) (v : Vec d) : Vec d :=
  add v (c.proj v)

theorem residual_add {d : Nat} {xs : List (Vec d)} (c : Cert xs) (x y : Vec d) :
    residual c (add x y) = add (residual c x) (residual c y) := by
  funext j
  unfold residual
  rw [c.map_add]
  simp only [add]
  cases x j <;> cases y j <;> cases c.proj x j <;> cases c.proj y j <;> rfl

theorem residual_fixes_untouched {d : Nat} {xs : List (Vec d)} (c : Cert xs)
    (v : Vec d) (h : ∀ i ∈ c.rows, v i = false) : residual c v = v := by
  unfold residual
  rw [c.kernel v h]
  funext j
  exact xor_zero_right _

theorem residual_kernel {d : Nat} {xs : List (Vec d)} (c : Cert xs) (v : Vec d) :
    residual c v = zero d ↔ Span xs v := by
  constructor
  · intro h
    have he : c.proj v = v := by
      funext j
      have hh := congrFun h j
      exact (xor_eq_false _ _ hh).symm
    exact he ▸ c.range v
  · intro h
    unfold residual
    rw [c.fixes v h]
    funext j
    exact xor_self _

-- Exact quotient-span equivalence, not a finite test. Together with the
-- complementary-coordinate certificate this is the rank-nullity bridge.
theorem quotient_span_iff {d : Nat} {xs : List (Vec d)} (c : Cert xs)
    (ys : List (Vec d)) (v : Vec d) :
    Span (xs ++ ys) v ↔ Span (ys.map (residual c)) (residual c v) := by
  constructor
  · intro h
    induction h with
    | z =>
      have hz := (residual_kernel c (zero d)).mpr Span.z
      rw [hz]
      exact Span.z
    | @gen a hm =>
      rcases List.mem_append.mp hm with hl | hr
      · rw [(residual_kernel c a).mpr (.gen hl)]
        exact Span.z
      · exact .gen (List.mem_map.mpr ⟨a,hr,rfl⟩)
    | plus _ _ ih ih' =>
      rw [residual_add]
      exact .plus ih ih'
  · intro h
    have hu : ∀ u, Span (ys.map (residual c)) u → Span (xs ++ ys) u := by
      intro u hu
      induction hu with
      | z => exact .z
      | @gen a hm =>
        obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
        rw [← he]
        unfold residual
        exact .plus (.gen (List.mem_append.mpr (Or.inr hb)))
          (spanMono (by intro w hw; exact List.mem_append.mpr (Or.inl hw)) (c.range b))
      | plus _ _ ih ih' => exact .plus ih ih'
    have hp : Span (xs ++ ys) (c.proj v) := spanMono (by intro w hw; exact List.mem_append.mpr (Or.inl hw)) (c.range v)
    have hsum : Span (xs ++ ys) (add (c.proj v) (residual c v)) := .plus hp (hu _ h)
    have he : add (c.proj v) (residual c v) = v := by
      funext j
      exact xor_cancel _ _
    exact he ▸ hsum

#print axioms pivotExists
#print axioms span_zero_on_pivots
#print axioms residual_zero
#print axioms disjoint_unseen_span
#print axioms residual_add
#print axioms residual_fixes_untouched
#print axioms residual_kernel
#print axioms quotient_span_iff
end SparsePivot3
