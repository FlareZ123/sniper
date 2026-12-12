import Std

namespace Rationalize36

/- The set-incidence interface for simultaneous change of charts.  A
   homeomorphism also preserves the analytic simple-PL-arc predicate;
   this module formalizes the equality, vertex and incidence obligations. -/
structure Graph (V E : Type) where
  src : E → V
  dst : E → V

abbrev Drawing (E P : Type) := E → P → Prop

def incident {V E : Type} (G : Graph V E) (e : E) (v : V) : Prop :=
  v = G.src e ∨ v = G.dst e

def Valid {V E P : Type} (G : Graph V E) (pos : V → P) (D : Drawing E P) : Prop :=
  (∀ e v, D e (pos v) ↔ incident G e v) ∧
  ∀ e f p, e ≠ f → D e p → D f p →
    ∃ v, p = pos v ∧ incident G e v ∧ incident G f v

def image {P Q : Type} (h : P → Q) (S : P → Prop) (q : Q) : Prop :=
  ∃ p, S p ∧ h p = q

def transport {E P Q : Type} (h : P → Q) (D : Drawing E P) : Drawing E Q :=
  fun e => image h (D e)

def Injective {P Q : Type} (h : P → Q) : Prop := ∀ ⦃p q⦄, h p = h q → p = q

theorem image_at {P Q : Type} {h : P → Q} (hi : Injective h) (S : P → Prop) (p : P) :
    image h S (h p) ↔ S p := by
  constructor
  · rintro ⟨q,hq,he⟩
    have hp : q = p := hi he
    exact hp ▸ hq
  · intro hp
    exact ⟨p,hp,rfl⟩

theorem image_eq_iff {P Q : Type} {h : P → Q} (hi : Injective h) (S T : P → Prop) :
    image h S = image h T ↔ S = T := by
  constructor
  · intro he
    funext p
    apply propext
    rw [← image_at hi S p, ← image_at hi T p, he]
  · intro he
    rw [he]

theorem valid_transport {V E P Q : Type} (G : Graph V E) (pos : V → P)
    {h : P → Q} (hi : Injective h) {D : Drawing E P} (hd : Valid G pos D) :
    Valid G (h ∘ pos) (transport h D) := by
  constructor
  · intro e v
    exact (image_at hi (D e) (pos v)).trans (hd.1 e v)
  · intro e f z hef he hf
    obtain ⟨p,hp,hpz⟩ := he
    obtain ⟨q,hq,hqz⟩ := hf
    have hpq : p = q := hi (hpz.trans hqz.symm)
    subst q
    obtain ⟨v,hv,he',hf'⟩ := hd.2 e f p hef hp hq
    exact ⟨v, hpz.symm.trans (congrArg h hv), he', hf'⟩

def Move {E P : Type} (D D' : Drawing E P) : Prop :=
  ∃ e, D e ≠ D' e ∧ ∀ f, f ≠ e → D f = D' f

theorem move_transport {E P Q : Type} {h : P → Q} (hi : Injective h)
    {D D' : Drawing E P} (hm : Move D D') : Move (transport h D) (transport h D') := by
  obtain ⟨e,he,hf⟩ := hm
  refine ⟨e, ?_, ?_⟩
  · intro ht
    exact he ((image_eq_iff hi (D e) (D' e)).mp ht)
  · intro f hfe
    exact (image_eq_iff hi (D f) (D' f)).mpr (hf f hfe)

inductive Path {E P : Type} : Nat → Drawing E P → Drawing E P → Prop where
  | zero (D : Drawing E P) : Path 0 D D
  | next {n : Nat} {D D' D'' : Drawing E P} :
      Path n D D' → Move D' D'' → Path (n+1) D D''

theorem exact_path_transport {E P Q : Type} {h : P → Q} (hi : Injective h)
    {n : Nat} {D D' : Drawing E P} (hp : Path n D D') :
    Path n (transport h D) (transport h D') := by
  induction hp with
  | zero D => exact Path.zero _
  | next _ hm ih => exact Path.next ih (move_transport hi hm)

/- Integer magnitude bounds for the Cramer determinants in barycentric
   coordinates.  This uses the literal signed-product sum, independent
   of numerical conditioning and with no imported determinant axioms. -/
theorem product_abs_bound (B : Nat) (xs : List Int)
    (h : ∀ x ∈ xs, x.natAbs ≤ B) : xs.prod.natAbs ≤ B^xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ x ∈ xs, x.natAbs ≤ B := fun x hx => h x (by simp [hx])
    simp only [List.prod_cons, Int.natAbs_mul, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (B^xs.length) B]
    exact Nat.mul_le_mul ha (ih hx)

theorem sum_abs_bound (B : Nat) (xs : List Int)
    (h : ∀ x ∈ xs, x.natAbs ≤ B) : xs.sum.natAbs ≤ xs.length*B := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ x ∈ xs, x.natAbs ≤ B := fun x hx => h x (by simp [hx])
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    calc
      _ ≤ a.natAbs + xs.sum.natAbs := Int.natAbs_add_le _ _
      _ ≤ B + xs.length * B := Nat.add_le_add ha (ih hx)
      _ = xs.length * B + B := Nat.add_comm _ _

theorem signed_products_bound (B n : Nat) (ts : List (Int × List Int))
    (hlen : ∀ t ∈ ts, t.2.length = n)
    (hsgn : ∀ t ∈ ts, t.1.natAbs ≤ 1)
    (habs : ∀ t ∈ ts, ∀ x ∈ t.2, x.natAbs ≤ B) :
    (ts.map (fun (t : Int × List Int) => t.1 * t.2.prod)).sum.natAbs ≤ ts.length * B^n := by
  have hh : ∀ x ∈ ts.map (fun (t : Int × List Int) => t.1 * t.2.prod), x.natAbs ≤ B^n := by
    intro x hx
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hx
    have hp := product_abs_bound B t.2 (habs t ht)
    rw [hlen t ht] at hp
    rw [Int.natAbs_mul]
    simpa using Nat.mul_le_mul (hsgn t ht) hp
  simpa using sum_abs_bound (B^n) _ hh

theorem self_le_two_pow (n : Nat) : n ≤ 2^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp : 0 < 2^n := Nat.pow_pos (by decide)
    rw [Nat.pow_succ]
    omega

theorem determinant_bit_bound (B b n : Nat) (ts : List (Int × List Int))
    (hB : B ≤ 2^b) (hcount : ts.length ≤ n^n)
    (hlen : ∀ t ∈ ts, t.2.length = n)
    (hsgn : ∀ t ∈ ts, t.1.natAbs ≤ 1)
    (habs : ∀ t ∈ ts, ∀ x ∈ t.2, x.natAbs ≤ B) :
    (ts.map (fun (t : Int × List Int) => t.1 * t.2.prod)).sum.natAbs ≤ 2^(n*n+b*n) := by
  calc
    _ ≤ ts.length * B^n := signed_products_bound B n ts hlen hsgn habs
    _ ≤ n^n * (2^b)^n := Nat.mul_le_mul hcount (Nat.pow_le_pow_left hB n)
    _ ≤ (2^n)^n * (2^b)^n := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (self_le_two_pow n) n)
    _ = 2^(n*n+b*n) := by simp only [Nat.pow_add, Nat.pow_mul]

#print axioms image_at
#print axioms image_eq_iff
#print axioms valid_transport
#print axioms move_transport
#print axioms exact_path_transport
#print axioms product_abs_bound
#print axioms sum_abs_bound
#print axioms signed_products_bound
#print axioms determinant_bit_bound
end Rationalize36
