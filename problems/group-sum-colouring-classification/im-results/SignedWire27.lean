import Std
set_option linter.unusedSectionVars false

/-! Conditional path kernel identities for nowhere-zero sum-colouring.
    Integer weighted sums are exact.  The alphabet is a duplicate-free list of
    all nonzero group elements.  No finite group enumeration is assumed. -/
namespace SignedWire27

variable {A : Type} [DecidableEq A]

def eqI (a b : A) : Int := if a = b then 1 else 0
def neI (a b : A) : Int := 1 - eqI a b

def sumI (xs : List A) (f : A → Int) : Int :=
  match xs with
  | [] => 0
  | x :: ys => f x + sumI ys f

def sizeI (xs : List A) : Int := xs.length

def cnt (xs : List A) (a : A) : Int := sumI xs (fun x => eqI x a)
def avoid (xs : List A) (q : A) : Int := sumI xs (fun x => neI x q)
def both (xs : List A) (q r : A) : Int :=
  sumI xs (fun x => neI x q * neI x r)
def pairs (xs : List A) (q r : A) : Int :=
  sumI xs (fun x => sumI xs (fun y => neI x q * neI y r * neI x y))

theorem sum_congr (xs : List A) (f g : A → Int)
    (h : ∀ x ∈ xs, f x = g x) : sumI xs f = sumI xs g := by
  induction xs with
  | nil => rfl
  | cons x ys ih =>
    simp only [sumI]
    rw [h x (by simp), ih (fun z hz => h z (by simp [hz]))]

theorem sum_add (xs : List A) (f g : A → Int) :
    sumI xs (fun x => f x + g x) = sumI xs f + sumI xs g := by
  induction xs with
  | nil => simp [sumI]
  | cons x ys ih => simp only [sumI, ih]; grind

theorem sum_sub (xs : List A) (f g : A → Int) :
    sumI xs (fun x => f x - g x) = sumI xs f - sumI xs g := by
  induction xs with
  | nil => simp [sumI]
  | cons x ys ih => simp only [sumI, ih]; grind

theorem sum_mul_left (xs : List A) (c : Int) (f : A → Int) :
    sumI xs (fun x => c * f x) = c * sumI xs f := by
  induction xs with
  | nil => simp [sumI]
  | cons x ys ih => simp only [sumI, ih]; grind

theorem sum_mul_right (xs : List A) (c : Int) (f : A → Int) :
    sumI xs (fun x => f x * c) = sumI xs f * c := by
  induction xs with
  | nil => simp [sumI]
  | cons x ys ih => simp only [sumI, ih]; grind

theorem sum_const (xs : List A) (c : Int) :
    sumI xs (fun _ => c) = sizeI xs * c := by
  induction xs with
  | nil => simp [sumI, sizeI]
  | cons x ys ih => simp only [sumI, ih, sizeI, List.length_cons, Int.natCast_add]; grind

theorem eqI_symm (a b : A) : eqI a b = eqI b a := by
  by_cases h : a = b
  · simp [eqI, h]
  · simp [eqI, h, Ne.symm h]

theorem neI_symm (a b : A) : neI a b = neI b a := by
  simp [neI, eqI_symm a b]

theorem eqI_mul_eval (x a : A) (f : A → Int) :
    eqI x a * f x = eqI x a * f a := by
  by_cases h : x = a <;> simp [eqI, h]

theorem sum_eq_eval (xs : List A) (a : A) (f : A → Int) :
    sumI xs (fun x => eqI x a * f x) = cnt xs a * f a := by
  calc
    _ = sumI xs (fun x => eqI x a * f a) := sum_congr _ _ _ (fun x _ => eqI_mul_eval x a f)
    _ = _ := sum_mul_right _ _ _

theorem cnt_absent (xs : List A) (a : A) (h : a ∉ xs) : cnt xs a = 0 := by
  induction xs with
  | nil => rfl
  | cons x ys ih =>
    have hx : x ≠ a := by intro e; apply h; simp [e]
    have hy : a ∉ ys := by intro hm; apply h; simp [hm]
    change eqI x a + cnt ys a = 0
    rw [ih hy]
    simp [eqI, hx]

theorem cnt_nodup (xs : List A) (a : A) (h : xs.Nodup) :
    cnt xs a = if a ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp [cnt, sumI]
  | cons x ys ih =>
    have hn : x ∉ ys ∧ ys.Nodup := List.nodup_cons.mp h
    by_cases e : x = a
    · subst a
      have hz := cnt_absent ys x hn.1
      change eqI x x + cnt ys x = (if x ∈ x :: ys then 1 else 0)
      rw [hz]
      simp [eqI]
    · have hnot : a ≠ x := Ne.symm e
      change eqI x a + cnt ys a = (if a ∈ x :: ys then 1 else 0)
      rw [ih hn.2]
      simp [eqI, e, hnot]

theorem cnt_alphabet (xs : List A) (z a : A) (nd : xs.Nodup)
    (mem : ∀ x : A, x ∈ xs ↔ x ≠ z) : cnt xs a = neI a z := by
  rw [cnt_nodup xs a nd]
  by_cases h : a = z <;> simp [neI, eqI, mem, h]

theorem avoid_formula (xs : List A) (q : A) :
    avoid xs q = sizeI xs - cnt xs q := by
  unfold avoid neI
  rw [sum_sub, sum_const]
  simp [cnt]

theorem both_formula (xs : List A) (q r : A) :
    both xs q r = sizeI xs - cnt xs q - cnt xs r + eqI q r * cnt xs q := by
  have h : ∀ x : A, neI x q * neI x r =
      (1 - eqI x q - eqI x r) + eqI x q * eqI x r := by
    intro x; unfold neI; grind
  calc
    _ = sumI xs (fun x => (1 - eqI x q - eqI x r) + eqI x q * eqI x r) :=
      sum_congr _ _ _ (fun x _ => h x)
    _ = _ := by
      rw [sum_add, sum_sub, sum_sub, sum_const, sum_eq_eval]
      simp only [cnt]
      grind

theorem pairs_formula (xs : List A) (q r : A) (nd : xs.Nodup) :
    pairs xs q r = avoid xs q * avoid xs r - both xs q r := by
  have inner (x : A) : sumI xs (fun y => neI x q * neI y r * neI x y) =
      neI x q * avoid xs r - cnt xs x * (neI x q * neI x r) := by
    calc
      _ = sumI xs (fun y => neI x q * neI y r - eqI y x * (neI x q * neI y r)) := by
        apply sum_congr; intro y _; rw [eqI_symm y x]; unfold neI; grind
      _ = _ := by
        rw [sum_sub, sum_mul_left, sum_eq_eval]
        rfl
  calc
    _ = sumI xs (fun x => neI x q * avoid xs r - cnt xs x * (neI x q * neI x r)) :=
      sum_congr _ _ _ (fun x _ => inner x)
    _ = _ := by
      rw [sum_sub, sum_mul_right]
      have h : sumI xs (fun x => cnt xs x * (neI x q * neI x r)) = both xs q r := by
        apply sum_congr; intro x hx
        rw [cnt_nodup xs x nd, if_pos hx]
        simp
      rw [h]
      rfl


/-- Actual ordinary paths, terminal labels a,b and other-label sums q,r.
    Interior constraints are the comparisons two edge-label positions apart. -/
def path3 (xs : List A) (a b q r : A) : Int :=
  sumI xs (fun c => neI a b * (neI c q * neI c r))

def path5 (xs : List A) (a b q r : A) : Int :=
  sumI xs (fun c => sumI xs (fun d => sumI xs (fun e =>
    neI c q * neI a d * neI c e * neI d b * neI e r)))

theorem path3_formula (xs : List A) (a b q r : A) :
    path3 xs a b q r = neI a b * both xs q r := by
  unfold path3 both
  exact sum_mul_left _ _ _

theorem path5_formula (xs : List A) (a b q r : A) :
    path5 xs a b q r = both xs a b * pairs xs q r := by
  unfold path5
  have inner (c d : A) : sumI xs (fun e => neI c q * neI a d * neI c e * neI d b * neI e r) =
      (neI d a * neI d b) * sumI xs (fun e => neI c q * neI e r * neI c e) := by
    rw [← sum_mul_left]
    apply sum_congr; intro e _; rw [neI_symm a d]; grind
  have mid (c : A) : sumI xs (fun d => sumI xs (fun e =>
      neI c q * neI a d * neI c e * neI d b * neI e r)) =
      both xs a b * sumI xs (fun e => neI c q * neI e r * neI c e) := by
    calc
      _ = sumI xs (fun d => (neI d a * neI d b) * sumI xs (fun e => neI c q * neI e r * neI c e)) :=
        sum_congr _ _ _ (fun d _ => inner c d)
      _ = _ := sum_mul_right _ _ _
  calc
    _ = sumI xs (fun c => both xs a b * sumI xs (fun e => neI c q * neI e r * neI c e)) :=
      sum_congr _ _ _ (fun c _ => mid c)
    _ = _ := sum_mul_left _ _ _

/-- Once alternating path labels are forced by tester stubs, the internal
    vertex weights form a walk through the nonzero alphabet. -/
def walk3 (xs : List A) (x w : A) : Int :=
  sumI xs (fun y => sumI xs (fun z => neI x y * neI y z * neI z w))

theorem walk3_formula (xs : List A) (x w : A) (nd : xs.Nodup)
    (hx : x ∈ xs) (hw : w ∈ xs) :
    walk3 xs x w = (sizeI xs - 2) * (sizeI xs - 1) + 1 - eqI x w := by
  have inner (y : A) (hy : y ∈ xs) :
      sumI xs (fun z => neI x y * neI y z * neI z w) =
      neI x y * (sizeI xs - 2 + eqI y w) := by
    calc
      _ = sumI xs (fun z => neI x y * (neI z y * neI z w)) := by
        apply sum_congr; intro z _; rw [neI_symm y z]; grind
      _ = neI x y * both xs y w := sum_mul_left _ _ _
      _ = _ := by
        rw [both_formula, cnt_nodup xs y nd, cnt_nodup xs w nd]
        simp [hy, hw]; grind
  unfold walk3
  calc
    _ = sumI xs (fun y => neI x y * (sizeI xs - 2 + eqI y w)) :=
      sum_congr _ _ _ inner
    _ = sumI xs (fun y => (sizeI xs - 2) * neI y x + eqI y w * neI x y) := by
      apply sum_congr; intro y _; rw [neI_symm y x]; grind
    _ = _ := by
      rw [sum_add, sum_mul_left, sum_eq_eval]
      change (sizeI xs - 2) * avoid xs x + cnt xs w * neI x w = _
      rw [avoid_formula, cnt_nodup xs x nd, cnt_nodup xs w nd]
      simp [hx, hw, neI]; grind

def tested3 (xs : List A) (a b U V : A) : Int :=
  eqI a b * pairs xs U V

def tested5 (xs : List A) (a b U V : A) : Int :=
  eqI a b * sumI xs (fun x => sumI xs (fun w => neI x U * neI w V * walk3 xs x w))

theorem tested3_formula (xs : List A) (a b U V : A) (nd : xs.Nodup) :
    tested3 xs a b U V = eqI a b * (avoid xs U * avoid xs V - both xs U V) := by
  rw [tested3, pairs_formula xs U V nd]

theorem tested5_formula (xs : List A) (a b U V : A) (nd : xs.Nodup) :
    tested5 xs a b U V = eqI a b *
      (((sizeI xs - 2) * (sizeI xs - 1) + 1) * (avoid xs U * avoid xs V) - both xs U V) := by
  let T := (sizeI xs - 2) * (sizeI xs - 1) + 1
  have inner (x : A) (hx : x ∈ xs) :
      sumI xs (fun w => neI x U * neI w V * walk3 xs x w) =
      T * (neI x U * avoid xs V) - cnt xs x * (neI x U * neI x V) := by
    calc
      _ = sumI xs (fun w => T * (neI x U * neI w V) - eqI w x * (neI x U * neI w V)) := by
        apply sum_congr; intro w hw; rw [walk3_formula xs x w nd hx hw, eqI_symm w x]; unfold T; grind
      _ = _ := by
        rw [sum_sub, sum_mul_left, sum_mul_left, sum_eq_eval]; rfl
  unfold tested5
  congr 1
  calc
    _ = sumI xs (fun x => T * (neI x U * avoid xs V) - neI x U * neI x V) := by
      apply sum_congr; intro x hx
      rw [inner x hx, cnt_nodup xs x nd]
      simp [hx]
    _ = _ := by
      rw [sum_sub, sum_mul_left, sum_mul_right]; rfl

/-- Exact arithmetic identity for the four possible endpoint-zero/equality cases. -/
theorem endpoint_identity (xs : List A) (z q r : A) (nd : xs.Nodup)
    (mem : ∀ x : A, x ∈ xs ↔ x ≠ z) :
    avoid xs q * avoid xs r - (sizeI xs - 1) * (both xs q r + neI q r) =
      sizeI xs * (eqI q z * eqI r z) := by
  rw [avoid_formula, avoid_formula, both_formula, cnt_alphabet xs z q nd mem, cnt_alphabet xs z r nd mem]
  by_cases hq : q = z
  · subst q
    by_cases hr : r = z
    · subst r; simp [eqI, neI] <;> grind
    · simp [eqI, neI, hr, Ne.symm hr] <;> grind
  · by_cases hr : r = z
    · subst r; simp [eqI, neI, hq] <;> grind
    · by_cases hqr : q = r <;> simp [eqI, neI, hq, hr, hqr] <;> grind

/-- Denominator-cleared two-sided cavity-zero identity. Every term is an
    actual path count or a product of the two independent pendant counts. -/
theorem cavity_zero (xs : List A) (z a b q r : A) (nd : xs.Nodup)
    (mem : ∀ x : A, x ∈ xs ↔ x ≠ z) (ha : a ≠ z) (hb : b ≠ z) :
    path5 xs a b q r + (sizeI xs - 2) * path3 xs a b q r -
      (sizeI xs - 1) * (eqI a b * neI q r) -
      (sizeI xs - 2) * (avoid xs q * avoid xs r) =
    sizeI xs * (eqI a b * eqI q z * eqI r z) := by
  rw [path5_formula, path3_formula, pairs_formula xs q r nd, both_formula xs a b,
    cnt_alphabet xs z a nd mem, cnt_alphabet xs z b nd mem]
  have ha1 : neI a z = 1 := by simp [neI, eqI, ha]
  have hb1 : neI b z = 1 := by simp [neI, eqI, hb]
  rw [ha1, hb1, show neI a b = 1 - eqI a b from rfl]
  have he := endpoint_identity xs z q r nd mem
  grind

/-- Denominator-cleared shared-label total-zero identity. -/
theorem total_zero (xs : List A) (z a b U V : A) (nd : xs.Nodup)
    (mem : ∀ x : A, x ∈ xs ↔ x ≠ z) :
    ((sizeI xs - 1) * (sizeI xs - 1) + 1) * tested3 xs a b U V -
      tested5 xs a b U V - (sizeI xs - 1) * (sizeI xs - 1) * (eqI a b * neI U V) =
    sizeI xs * (sizeI xs - 1) * (eqI a b * eqI U z * eqI V z) := by
  rw [tested3_formula xs a b U V nd, tested5_formula xs a b U V nd]
  have he := endpoint_identity xs z U V nd mem
  grind

/-- Pure kernel identity for the shared-label free wire, denominator QR. -/
theorem free_wire (xs : List A) (z a b U V : A) (nd : xs.Nodup)
    (mem : ∀ x : A, x ∈ xs ↔ x ≠ z) :
    eqI a b * (avoid xs U * avoid xs V) - sizeI xs * (eqI a b * eqI U z * eqI V z) +
      (sizeI xs - 1) * (eqI a b * neI U z * neI V z) =
    sizeI xs * (sizeI xs - 1) * eqI a b := by
  rw [avoid_formula, avoid_formula, cnt_alphabet xs z U nd mem, cnt_alphabet xs z V nd mem]
  by_cases hU : U = z <;> by_cases hV : V = z <;> simp [eqI, neI, hU, hV] <;> grind

end SignedWire27

namespace SignedWire27

/-- The only algebraic assumptions used to turn edge-sum comparisons
    and zero-sum tests into the counting constraints above. -/
structure AddAbelian (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_neg : ∀ a, add a (neg a) = zero

namespace AddAbelian
variable {A : Type} (g : AddAbelian A)

theorem right_zero (a : A) : g.add a g.zero = a := by
  rw [g.comm, g.zero_add]

theorem neg_add (a : A) : g.add (g.neg a) a = g.zero := by
  rw [g.comm, g.add_neg]

theorem left_cancel (a b c : A) : g.add a b = g.add a c ↔ b = c := by
  constructor
  · intro h
    have h' := congrArg (g.add (g.neg a)) h
    rw [← g.assoc, ← g.assoc, g.neg_add, g.zero_add, g.zero_add] at h'
    exact h'
  · intro h; rw [h]

theorem zero_sum (a b : A) : g.add a b = g.zero ↔ b = g.neg a := by
  rw [← g.left_cancel a b (g.neg a), g.add_neg]

theorem neg_neg (a : A) : g.neg (g.neg a) = a := by
  exact ((g.zero_sum (g.neg a) a).mp (g.neg_add a)).symm

theorem neg_nonzero (a : A) (ha : a ≠ g.zero) : g.neg a ≠ g.zero := by
  intro h; have h' := g.add_neg a
  rw [h, g.right_zero] at h'; exact ha h'

/-- For an edge shared by two endpoint sums the common edge cancels. -/
theorem comparison (s a b : A) : g.add s a ≠ g.add s b ↔ a ≠ b := by
  rw [ne_eq, g.left_cancel]

/-- Alternation is forced, including involutions. -/
theorem alternating3 (a c b : A) :
    (g.add a c = g.zero ∧ g.add c b = g.zero) ↔
    (c = g.neg a ∧ b = a) := by
  rw [g.zero_sum a c, g.zero_sum c b]
  constructor
  · rintro ⟨rfl, hb⟩; rw [g.neg_neg] at hb; exact ⟨rfl, hb⟩
  · rintro ⟨hc, hb⟩; subst c; subst b; exact ⟨rfl, (g.neg_neg a).symm⟩

theorem alternating5 (a c d e b : A) :
    (g.add a c = g.zero ∧ g.add c d = g.zero ∧
      g.add d e = g.zero ∧ g.add e b = g.zero) ↔
    (c = g.neg a ∧ d = a ∧ e = g.neg a ∧ b = a) := by
  constructor
  · rintro ⟨h1,h2,h3,h4⟩
    obtain ⟨hc,hd⟩ := (g.alternating3 a c d).mp ⟨h1,h2⟩
    subst c; subst d
    obtain ⟨he,hb⟩ := (g.alternating3 a e b).mp ⟨h3,h4⟩
    subst e; subst b
    exact ⟨rfl,rfl,rfl,rfl⟩
  · rintro ⟨hc,hd,he,hb⟩
    subst c; subst d; subst e; subst b
    exact ⟨g.add_neg a,g.neg_add a,g.add_neg a,g.neg_add a⟩

/-- The two-sided cavity-zero wire followed by a tester stub uniquely
    determines the negative signal and the stub label. -/
theorem signed_copy_corner (a b c : A) :
    (g.add b c = g.zero ∧ g.add a b = g.zero) ↔
    (b = g.neg a ∧ c = a) := by
  rw [and_comm]
  exact g.alternating3 a b c

end AddAbelian
end SignedWire27

namespace SignedWire27
namespace AddAbelian
variable {A : Type} (g : AddAbelian A)

theorem copy_gate (a b c : A) :
    (g.add c a = g.zero ∧ g.add c b = g.zero) ↔
    (a = g.neg c ∧ b = g.neg c) := by
  rw [g.zero_sum c a, g.zero_sum c b]

theorem addition_gate (a b c : A) :
    g.add (g.add a b) c = g.zero ↔ c = g.neg (g.add a b) :=
  g.zero_sum (g.add a b) c

theorem signed_sum_corner (a b : A) : g.add a b = g.zero ↔ b = g.neg a :=
  g.zero_sum a b

end AddAbelian

/-- The denominator-cleared pendant tester. The leaf has count d,
    the two-edge path has count Q-d. -/
theorem pendant_tester (Q d : Int) : (Q-d)-(Q-1)*d = Q*(1-d) := by grind

/-- The two-sided gadget denominator is nonzero for group order >=4. -/
theorem denominators (Q : Int) (h : 3 ≤ Q) :
    Q ≠ 0 ∧ Q*(Q-1) ≠ 0 ∧ (Q-2)*(Q-1) ≠ 0 := by
  exact ⟨by omega, Int.mul_ne_zero (by omega) (by omega), Int.mul_ne_zero (by omega) (by omega)⟩

/-- Gate and expanded-wire count: m binary doublings, w additions of 1,
    eps is the final bit. The count includes the final tester stub. -/
theorem size_bound (m w eps : Int) (hw : w ≤ m) (he : 0 ≤ eps) :
    let l := m+w
    let n := 2*l+1 + 7*(2*l) + 14*w + 13*(l-1) + 14*(w-eps) + 2
    n = 29*l+28*w-14*eps-10 ∧ n ≤ 43*l-10 := by
  dsimp
  constructor <;> omega

end SignedWire27

#print axioms SignedWire27.path3_formula
#print axioms SignedWire27.path5_formula
#print axioms SignedWire27.tested3_formula
#print axioms SignedWire27.tested5_formula
#print axioms SignedWire27.cavity_zero
#print axioms SignedWire27.total_zero
#print axioms SignedWire27.free_wire
#print axioms SignedWire27.AddAbelian.comparison
#print axioms SignedWire27.AddAbelian.alternating3
#print axioms SignedWire27.AddAbelian.alternating5
#print axioms SignedWire27.AddAbelian.signed_copy_corner
#print axioms SignedWire27.AddAbelian.copy_gate
#print axioms SignedWire27.AddAbelian.addition_gate
#print axioms SignedWire27.pendant_tester
#print axioms SignedWire27.denominators
#print axioms SignedWire27.size_bound
