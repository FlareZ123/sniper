import Std

/-! Agent 6, independent review of Anholcer--Cichacz P3.4.
A core-Lean development, with no imported mathematical axioms. The group
interface records ordinary additive Abelian group / integer-module laws.
Signed rows are *literal* differences of incident-edge label sums. -/
namespace PaletteAgent6

universe u v

structure Abelian (A : Type u) where
  zero : A
  add : A → A → A
  smul : Int → A → A
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  zero_smul : ∀ a, smul 0 a = zero
  one_smul : ∀ a, smul 1 a = a
  add_smul : ∀ n m a, smul (n+m) a = add (smul n a) (smul m a)
  mul_smul : ∀ n m a, smul (n*m) a = smul n (smul m a)
  smul_add : ∀ n a b, smul n (add a b) = add (smul n a) (smul n b)
  smul_zero : ∀ n, smul n zero = zero

variable {A : Type u} (G : Abelian A)

theorem add_zero (a : A) : G.add a G.zero = a := by
  rw [G.add_comm, G.zero_add]

theorem add_neg (a : A) : G.add a (G.smul (-1) a) = G.zero := by
  calc
    G.add a (G.smul (-1) a) = G.add (G.smul 1 a) (G.smul (-1) a) := congrArg (fun x => G.add x (G.smul (-1) a)) (G.one_smul a).symm
    _ = G.smul (1 + (-1)) a := (G.add_smul 1 (-1) a).symm
    _ = G.zero := by simp [G.zero_smul]

theorem add_neg_eq_zero_iff (a b : A) : G.add a (G.smul (-1) b) = G.zero ↔ a=b := by
  constructor
  · intro h
    have h' := congrArg (fun x => G.add x b) h
    rw [G.add_assoc, G.add_comm (G.smul (-1) b) b, add_neg G b, add_zero G, G.zero_add] at h'
    exact h'
  · intro h; subst b; exact add_neg G a

theorem add_shuffle (a b c d : A) :
    G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  rw [G.add_assoc, ← G.add_assoc b c d, G.add_comm b c, G.add_assoc c b d, ← G.add_assoc]

def sumFin : {k : Nat} → (Fin k → A) → A
  | 0, _ => G.zero
  | k+1, f => G.add (f 0) (sumFin (k:=k) (fun i => f i.succ))

theorem sumFin_zero (k : Nat) : sumFin G (k:=k) (fun _ => G.zero) = G.zero := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [sumFin, ih, G.zero_add]

theorem sumFin_add {k : Nat} (a b : Fin k → A) :
    sumFin G (fun i => G.add (a i) (b i)) = G.add (sumFin G a) (sumFin G b) := by
  induction k with
  | zero => simp [sumFin, G.zero_add]
  | succ k ih =>
    simp only [sumFin, ih]
    exact add_shuffle G _ _ _ _

theorem sumFin_single {k : Nat} (c : Fin k) (a : A) :
    sumFin G (fun i => if i=c then a else G.zero) = a := by
  induction k with
  | zero => exact Fin.elim0 c
  | succ k ih =>
    refine Fin.cases ?_ (fun j => ?_) c
    · simp [sumFin, Fin.succ_ne_zero, sumFin_zero, add_zero]
    · have h : (0 : Fin (k+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp only [sumFin, h, ite_false, Fin.succ_inj, G.zero_add]
      exact ih j

def eval {k : Nat} (x : Fin k → Int) (lab : Fin k → A) : A :=
  sumFin G (fun i => G.smul (x i) (lab i))

theorem eval_zero {k : Nat} (lab : Fin k → A) : eval G (fun _ => 0) lab = G.zero := by
  simp [eval, G.zero_smul, sumFin_zero]

theorem eval_add {k : Nat} (x y : Fin k → Int) (lab : Fin k → A) :
    eval G (fun i => x i + y i) lab = G.add (eval G x lab) (eval G y lab) := by
  simp only [eval, G.add_smul, sumFin_add]

theorem eval_single {k : Nat} (c : Fin k) (n : Int) (lab : Fin k → A) :
    eval G (fun i => if i=c then n else 0) lab = G.smul n (lab c) := by
  unfold eval
  have h : (fun i => G.smul (if i=c then n else 0) (lab i)) =
      (fun i => if i=c then G.smul n (lab c) else G.zero) := by
    funext i; by_cases hi : i=c
    · subst i; simp
    · simp [hi, G.zero_smul]
  rw [h, sumFin_single]

/-! The palette is literally a class assignment for each edge identifier;
coefficients are accumulated from signed incidence lists. -/
variable {E : Type v}
abbrev Row (E : Type v) := List (Int × E)

def counts {k : Nat} (color : E → Fin k) : Row E → Fin k → Int
  | [], _ => 0
  | (n,e)::rs, i => (if i=color e then n else 0) + counts color rs i

def rowEval (lab : E → A) : Row E → A
  | [] => G.zero
  | (n,e)::rs => G.add (G.smul n (lab e)) (rowEval lab rs)

theorem rowEval_counts {k : Nat} (color : E → Fin k) (lab : Fin k → A) (rs : Row E) :
    rowEval G (fun e => lab (color e)) rs = eval G (counts color rs) lab := by
  induction rs with
  | nil => simp [rowEval, counts, eval_zero]
  | cons a rs ih =>
    rcases a with ⟨n,e⟩
    simp only [rowEval, counts, eval_add, eval_single, ih]

def weight (lab : E → A) : List E → A
  | [] => G.zero
  | e::es => G.add (lab e) (weight lab es)

def diffRow (u v : List E) : Row E :=
  u.map (fun e => (1,e)) ++ v.map (fun e => (-1,e))

theorem rowEval_append (lab : E → A) (r s : Row E) :
    rowEval G lab (r++s) = G.add (rowEval G lab r) (rowEval G lab s) := by
  induction r with
  | nil => simp [rowEval, G.zero_add]
  | cons a r ih =>
    rcases a with ⟨n,e⟩
    simp [rowEval, ih, G.add_assoc]

theorem rowEval_const (lab : E → A) (n : Int) (es : List E) :
    rowEval G lab (es.map (fun e => (n,e))) = G.smul n (weight G lab es) := by
  induction es with
  | nil => simp [rowEval, weight, G.smul_zero]
  | cons e es ih => simp [rowEval, weight, ih, G.smul_add]

theorem literal_bridge {k : Nat} (color : E → Fin k) (lab : Fin k → A) (u v : List E) :
    weight G (fun e => lab (color e)) u ≠ weight G (fun e => lab (color e)) v ↔
    eval G (counts color (diffRow u v)) lab ≠ G.zero := by
  rw [← rowEval_counts, diffRow, rowEval_append, rowEval_const, rowEval_const, G.one_smul]
  exact not_congr (add_neg_eq_zero_iff G _ _).symm

/-! Modular transfer and the large-order encoding. -/
theorem small_multiple_zero {a p : Int} (hp : 0 < p) (ha : -p < a ∧ a < p) (h : a % p = 0) : a = 0 := by
  have hd := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero h)
  rcases Int.lt_trichotomy (a / p) 0 with hneg | heq | hpos
  · have hh : a/p ≤ -1 := by omega
    have hb := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt hp)
    rw [Int.mul_comm p (a/p), hd] at hb
    simp at hb
    omega
  · rw [heq, Int.zero_mul] at hd; exact hd.symm
  · have hh : 1 ≤ a/p := by omega
    have hb := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt hp)
    rw [Int.mul_comm p (a/p), hd] at hb
    simp at hb
    omega

theorem mod_zero_annihilates {a p : Int} (h : a%p=0) (g : A) (hg : G.smul p g = G.zero) :
    G.smul a g = G.zero := by
  have hd := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero h)
  rw [← hd, G.mul_smul, hg, G.smul_zero]

theorem eval_mod_zero {k : Nat} (a : Fin k → Int) (lab : Fin k → A) (p : Int)
    (ha : ∀ i, a i % p = 0) (hl : ∀ i, G.smul p (lab i) = G.zero) :
    eval G a lab = G.zero := by
  unfold eval
  have h : (fun i => G.smul (a i) (lab i)) = fun _ => G.zero := by
    funext i; exact mod_zero_annihilates G (ha i) (lab i) (hl i)
  rw [h, sumFin_zero]

def encode (B : Int) : {k : Nat} → (Fin k → Int) → Int
  | 0, _ => 0
  | k+1, a => a 0 + B * encode B (k:=k) (fun i => a i.succ)

theorem encode_zero {k : Nat} (B : Int) (hB : 0 < B) (a : Fin k → Int)
    (ha : ∀ i, -B < a i ∧ a i < B) (hz : encode B a = 0) : ∀ i, a i=0 := by
  induction k with
  | zero => intro i; exact Fin.elim0 i
  | succ k ih =>
    simp only [encode] at hz
    have hdiv : B ∣ a 0 := by
      refine ⟨-encode B (fun i => a i.succ), ?_⟩
      rw [Int.mul_neg]
      omega
    have h0 := small_multiple_zero hB (ha 0) (Int.emod_eq_zero_of_dvd hdiv)
    rw [h0, Int.zero_add] at hz
    have ht : encode B (fun i => a i.succ) = 0 := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
    intro i
    refine Fin.cases h0 (fun j => ?_) i
    exact ih (fun i => a i.succ) (fun i => ha i.succ) ht j

theorem encode_bound {k : Nat} (B : Int) (hB : 0 < B) (a : Fin k → Int)
    (ha : ∀ i, -B < a i ∧ a i < B) : -B^k < encode B a ∧ encode B a < B^k := by
  induction k with
  | zero => simp [encode]
  | succ k ih =>
    have hb := ih (fun i => a i.succ) (fun i => ha i.succ)
    let t := encode B (fun i => a i.succ)
    change -B^k < t ∧ t < B^k at hb
    have hL : -B^k + 1 ≤ t := by omega
    have hU : t ≤ B^k - 1 := by omega
    have l := Int.mul_le_mul_of_nonneg_left hL (Int.le_of_lt hB)
    have u := Int.mul_le_mul_of_nonneg_left hU (Int.le_of_lt hB)
    rw [Int.mul_add, Int.mul_neg, Int.mul_one] at l
    rw [Int.mul_sub, Int.mul_one] at u
    have h0 := ha 0
    change -B^(k+1) < a 0 + B*t ∧ a 0 + B*t < B^(k+1)
    rw [Int.pow_succ']
    omega

theorem eval_powers {k : Nat} (B : Int) (a : Fin k → Int) (g : A) :
    eval G a (fun i => G.smul (B^i.val) g) = G.smul (encode B a) g := by
  induction k with
  | zero => simp [eval, sumFin, encode, G.zero_smul]
  | succ k ih =>
    -- Move one common B scalar out of the tail sum.
    have h : ∀ {j : Nat} (f : Fin j → A),
        sumFin G (fun i => G.smul B (f i)) = G.smul B (sumFin G f) := by
      intro j f
      induction j with
      | zero => simp [sumFin, G.smul_zero]
      | succ j hrec => simp [sumFin, G.smul_add, hrec]
    have htail : (fun i : Fin k => G.smul (a i.succ) (G.smul (B^i.succ.val) g)) =
        (fun i => G.smul B (G.smul (a i.succ) (G.smul (B^i.val) g))) := by
      funext i
      simp only [Fin.val_succ, Int.pow_succ', ← G.mul_smul]
      rw [← Int.mul_assoc, Int.mul_comm (a i.succ) B, Int.mul_assoc]
    simp only [eval, sumFin, encode]
    rw [htail, h]
    change G.add (G.smul (a 0) (G.smul (B^(0 : Nat)) g))
      (G.smul B (eval G (fun i => a i.succ) (fun i => G.smul (B^i.val) g))) = _
    rw [Int.pow_zero, G.one_smul, ih, ← G.mul_smul, ← G.add_smul]

/-! A class assignment works simultaneously on every listed comparison iff
all corresponding signed row evaluations are nonzero. The two sufficient
large-group cases are expressed explicitly, not assumed as a palette axiom. -/
def GoodMod {k : Nat} (rows : List (Row E)) (p : Int) (color : E → Fin k) : Prop :=
  ∀ r ∈ rows, ∃ i, counts color r i % p ≠ 0

def GoodInt {k : Nat} (rows : List (Row E)) (color : E → Fin k) : Prop :=
  ∀ r ∈ rows, ∃ i, counts color r i ≠ 0

def GoodGroup {k : Nat} (rows : List (Row E)) (color : E → Fin k) (lab : Fin k → A) : Prop :=
  ∀ r ∈ rows, rowEval G (fun e => lab (color e)) r ≠ G.zero

theorem group_to_mod {k : Nat} (rows : List (Row E)) (p : Int) (color : E → Fin k)
    (lab : Fin k → A) (hl : ∀ i, G.smul p (lab i) = G.zero)
    (hg : GoodGroup G rows color lab) : GoodMod rows p color := by
  intro r hr
  classical
  by_cases hn : ∃ i, counts color r i % p ≠ 0
  · exact hn
  · have hz : ∀ i, counts color r i % p = 0 := fun i => Classical.byContradiction (fun hi => hn ⟨i,hi⟩)
    exact False.elim (hg r hr (by rw [rowEval_counts]; exact eval_mod_zero G _ _ p hz hl))

theorem mod_to_int {k : Nat} (rows : List (Row E)) (p : Int) (color : E → Fin k)
    (h : GoodMod rows p color) : GoodInt rows color := by
  intro r hr
  obtain ⟨i, hi⟩ := h r hr
  exact ⟨i, fun hz => hi (by simp [hz])⟩

theorem int_to_large_mod {k : Nat} (rows : List (Row E)) (p : Int) (hp : 0 < p)
    (color : E → Fin k) (hb : ∀ r ∈ rows, ∀ i, -p < counts color r i ∧ counts color r i < p)
    (h : GoodInt rows color) : GoodMod rows p color := by
  intro r hr
  obtain ⟨i, hi⟩ := h r hr
  exact ⟨i, fun hz => hi (small_multiple_zero hp (hb r hr i) hz)⟩

theorem mod_to_independent {k : Nat} (rows : List (Row E)) (p : Int) (color : E → Fin k)
    (lab : Fin k → A) (hl : ∀ a : Fin k → Int, (∃ i, a i % p ≠ 0) → eval G a lab ≠ G.zero)
    (h : GoodMod rows p color) : GoodGroup G rows color lab := by
  intro r hr
  rw [rowEval_counts]
  exact hl _ (h r hr)

theorem int_to_large_order {k : Nat} (rows : List (Row E)) (B : Int) (hB : 0 < B)
    (color : E → Fin k) (hb : ∀ r ∈ rows, ∀ i, -B < counts color r i ∧ counts color r i < B)
    (g : A) (hg : ∀ z : Int, -B^k < z → z < B^k → z ≠ 0 → G.smul z g ≠ G.zero)
    (h : GoodInt rows color) : GoodGroup G rows color (fun i => G.smul (B^i.val) g) := by
  intro r hr
  change rowEval G (fun e => G.smul (B^(color e).val) g) r ≠ G.zero
  have heval := rowEval_counts G color (fun i => G.smul (B^i.val) g) r
  rw [heval, eval_powers]
  have he := encode_bound B hB (counts color r) (hb r hr)
  apply hg _ he.1 he.2
  intro hz
  obtain ⟨i, hi⟩ := h r hr
  exact hi (encode_zero B hB (counts color r) (hb r hr) hz i)

/-- The finite cutoff theorem, with a chosen small modulus (2 in the graph
application). Primality is irrelevant to the arithmetic cutoff itself. -/
theorem cutoff {k : Nat} (rows : List (Row E)) (D : Int) (_hD : 0 < D)
    (isPrime : Int → Prop) (p0 : Int) (hp0 : isPrime p0) (hp0' : 0 < p0) (hp0D : p0 ≤ D)
    (hb : ∀ color : E → Fin k, ∀ r ∈ rows, ∀ i, -D ≤ counts color r i ∧ counts color r i ≤ D)
    (h : ∀ p, isPrime p → 0 < p → p ≤ D → ∃ color : E → Fin k, GoodMod rows p color) :
    ∀ p, isPrime p → 0 < p → ∃ color : E → Fin k, GoodMod rows p color := by
  intro p hp hpos
  by_cases hsmall : p ≤ D
  · exact h p hp hpos hsmall
  · obtain ⟨color,hc⟩ := h p0 hp0 hp0' hp0D
    refine ⟨color, int_to_large_mod rows p hpos color ?_ (mod_to_int rows p0 color hc)⟩
    intro r hr i
    have hh := hb color r hr i
    omega

/-! Elementary infinite-group structure: all finiteness is witnessed by an
explicit finite list cover. No Mathlib classification theorem is imported. -/

def Covered {X : Type u} (P : X → Prop) : Prop := ∃ xs : List X, ∀ x, P x → x ∈ xs

def InfinitelyMany {X : Type u} (P : X → Prop) : Prop := ¬ Covered P

def Kernel (n : Int) (a : A) : Prop := G.smul n a = G.zero

-- The elementary factorization definition of a positive prime.
def PrimeNat (p : Nat) : Prop := 1 < p ∧ ∀ a b : Nat, a*b=p → a=1 ∨ b=1

theorem covered_union {X : Type u} {Y : Type v} (ys : List Y) (P : Y → X → Prop)
    (hf : ∀ y ∈ ys, Covered (P y)) : Covered (fun x => ∃ y ∈ ys, P y x) := by
  induction ys with
  | nil => exact ⟨[], fun x ⟨y,hy,_⟩ => False.elim (List.not_mem_nil hy)⟩
  | cons y ys ih =>
    obtain ⟨xs,hxs⟩ := hf y (by simp)
    obtain ⟨zs,hzs⟩ := ih (fun z hz => hf z (List.mem_cons.mpr (Or.inr hz)))
    refine ⟨xs++zs, ?_⟩
    intro x ⟨z,hz,hp⟩
    rw [List.mem_append]
    rcases List.mem_cons.mp hz with heq | hm
    · subst z; exact Or.inl (hxs x hp)
    · exact Or.inr (hzs x ⟨z,hm,hp⟩)

theorem covered_mono {X : Type u} {P Q : X → Prop} (h : ∀ x, P x → Q x)
    (hq : Covered Q) : Covered P := by
  obtain ⟨xs,hxs⟩ := hq
  exact ⟨xs,fun x hx => hxs x (h x hx)⟩

theorem covered_fibers {X : Type u} {Y : Type v} (f : X → Y) (P : X → Prop)
    (ys : List Y) (hy : ∀ x, P x → f x ∈ ys)
    (hf : ∀ y ∈ ys, Covered (fun x => P x ∧ f x=y)) : Covered P := by
  apply covered_mono (Q := fun x => ∃ y ∈ ys, P x ∧ f x=y) (fun x hx => ⟨f x,hy x hx,hx,rfl⟩)
  exact covered_union ys _ hf

theorem fiber_covered (n : Int) (y : A) (h : Covered (Kernel G n)) :
    Covered (fun x => G.smul n x=y) := by
  classical
  by_cases hne : ∃ a : A, G.smul n a=y
  · obtain ⟨a,ha⟩ := hne
    obtain ⟨xs,hxs⟩ := h
    refine ⟨xs.map (fun d => G.add d a), ?_⟩
    intro x hx
    let d := G.add x (G.smul (-1) a)
    have hd : Kernel G n d := by
      unfold Kernel d
      rw [G.smul_add, ← G.mul_smul, Int.mul_comm n (-1), G.mul_smul, hx, ha, add_neg]
    apply List.mem_map.mpr
    refine ⟨d,hxs d hd,?_⟩
    unfold d
    rw [G.add_assoc, G.add_comm (G.smul (-1) a) a, add_neg, add_zero]
  · exact ⟨[], fun x hx => False.elim (hne ⟨x,hx⟩)⟩

theorem covered_mul_kernel (n m : Int) (hn : Covered (Kernel G n)) (hm : Covered (Kernel G m)) :
    Covered (Kernel G (m*n)) := by
  obtain ⟨ys,hys⟩ := hm
  apply covered_fibers (fun x => G.smul n x) (Kernel G (m*n)) ys
  · intro x hx; apply hys
    unfold Kernel at *
    rw [← G.mul_smul]; exact hx
  · intro y _
    exact covered_mono (fun x hx => hx.2) (fiber_covered G n y hn)

theorem all_kernels_covered (h : ∀ p : Nat, PrimeNat p → Covered (Kernel G (p : Int))) :
    ∀ n : Nat, 0<n → Covered (Kernel G (n : Int)) := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    classical
    by_cases h1 : n=1
    · subst n; refine ⟨[G.zero], ?_⟩
      intro x hx; unfold Kernel at hx
      change G.smul 1 x = G.zero at hx
      rw [G.one_smul] at hx
      simp [hx]
    · by_cases hp : PrimeNat n
      · exact h n hp
      · have hfac : ∃ a b : Nat, a*b=n ∧ a≠1 ∧ b≠1 := by
          by_cases h' : ∃ a b : Nat, a*b=n ∧ a≠1 ∧ b≠1
          · exact h'
          · exfalso; apply hp
            refine ⟨by omega,?_⟩
            intro a b hab
            by_cases ha : a=1
            · exact Or.inl ha
            · by_cases hb : b=1
              · exact Or.inr hb
              · exact False.elim (h' ⟨a,b,hab,ha,hb⟩)
        obtain ⟨a,b,hab,ha,hb⟩ := hfac
        have ha0 : 0<a := by
          by_cases hz : a=0
          · simp [hz] at hab; omega
          · omega
        have hb0 : 0<b := by
          by_cases hz : b=0
          · simp [hz] at hab; omega
          · omega
        have hal : a<n := hab ▸ (Nat.lt_mul_iff_one_lt_right ha0).mpr (by omega)
        have hbl : b<n := hab ▸ (Nat.lt_mul_iff_one_lt_left hb0).mpr (by omega)
        have hc := covered_mul_kernel G (b : Int) (a : Int) (ih b hbl hb0) (ih a hal ha0)
        rw [← Int.natCast_mul,hab] at hc
        exact hc

theorem negative_smul_zero (a : A) (n : Int) (h : G.smul n a=G.zero) : G.smul (-n) a=G.zero := by
  rw [← Int.neg_one_mul, G.mul_smul, h, G.smul_zero]

theorem order_dichotomy (M : Nat) (hinf : InfinitelyMany (fun _ : A => True)) :
    (∃ g : A, ∀ z : Int, 0<z.natAbs → z.natAbs≤M → G.smul z g ≠ G.zero) ∨
    (∃ p : Nat, PrimeNat p ∧ InfinitelyMany (Kernel G (p : Int))) := by
  classical
  by_cases hbig : ∃ g : A, ∀ z : Int, 0<z.natAbs → z.natAbs≤M → G.smul z g ≠ G.zero
  · exact Or.inl hbig
  · apply Or.inr
    by_cases hprime : ∃ p : Nat, PrimeNat p ∧ InfinitelyMany (Kernel G (p : Int))
    · exact hprime
    · exfalso; apply hinf
      have hc : ∀ p : Nat, PrimeNat p → Covered (Kernel G (p : Int)) := by
        intro p hp
        exact Classical.byContradiction (fun h => hprime ⟨p,hp,h⟩)
      have hn := all_kernels_covered G hc
      have heach : ∀ g : A, ∃ n : Nat, 0<n ∧ n≤M ∧ Kernel G (n : Int) g := by
        intro g
        by_cases h : ∃ z : Int, 0<z.natAbs ∧ z.natAbs≤M ∧ G.smul z g=G.zero
        · obtain ⟨z,hz,hm,hk⟩ := h
          refine ⟨z.natAbs,hz,hm,?_⟩
          unfold Kernel
          by_cases hpos : 0≤z
          · rw [Int.natAbs_of_nonneg hpos]; exact hk
          · have hh := Int.natAbs_of_nonneg (a := -z) (by omega)
            rw [Int.natAbs_neg] at hh
            rw [hh]
            exact negative_smul_zero G g z hk
        · exfalso; apply hbig; refine ⟨g,?_⟩
          intro z hz hm hk; exact h ⟨z,hz,hm,hk⟩
      apply covered_mono (Q := fun g => ∃ n ∈ (List.range M).map (fun n : Nat => n+1), Kernel G (n : Int) g)
      · intro g _
        obtain ⟨n,hp,hm,hk⟩ := heach g
        exact ⟨n,List.mem_map.mpr ⟨n-1,List.mem_range.mpr (by omega),by omega⟩,hk⟩
      · apply covered_union
        intro n hn'
        obtain ⟨m,_,he⟩ := List.mem_map.mp hn'
        exact hn n (by omega)


theorem exists_least_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, m<n → ¬ P m := by
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    classical
    by_cases hsm : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hp⟩ := hsm; exact ih m hm hp
    · exact ⟨n,hn,fun m hm hp => hsm ⟨m,hm,hp⟩⟩

theorem mod_smul (a : A) (z p : Int) (hp : G.smul p a=G.zero) :
    G.smul (z%p) a = G.smul z a := by
  have hz : z%p + p*(z/p)=z := Int.emod_add_mul_ediv z p
  have he : G.smul (p*(z/p)) a=G.zero := by
    rw [Int.mul_comm, G.mul_smul, hp, G.smul_zero]
  have he' := congrArg (fun t => G.smul t a) hz
  rw [G.add_smul,he,add_zero] at he'
  exact he'

theorem prime_torsion_nonzero_scalar (p : Nat) (hp : PrimeNat p) (a : A)
    (ha : Kernel G (p : Int) a) (hn : a ≠ G.zero) (z : Int) (hz : z % (p:Int) ≠ 0) :
    G.smul z a ≠ G.zero := by
  intro hza
  obtain ⟨q,hq,hmin⟩ := exists_least_nat (fun n => 0<n ∧ Kernel G (n:Int) a) ⟨p,by have := hp.1; omega,ha⟩
  have hdiv : ∀ s : Int, G.smul s a=G.zero → (q:Int) ∣ s := by
    intro s hs
    have hmod : G.smul (s%(q:Int)) a=G.zero := (mod_smul G a s (q:Int) hq.2).trans hs
    have hnon := Int.emod_nonneg s (b := (q:Int)) (by have := hq.1; omega)
    have hlt := Int.emod_lt_of_pos s (b := (q:Int)) (by have := hq.1; omega)
    by_cases hzero : s%(q:Int)=0
    · exact Int.dvd_of_emod_eq_zero hzero
    · exfalso
      let r := (s%(q:Int)).toNat
      have hr : (r:Int)=s%(q:Int) := Int.toNat_of_nonneg hnon
      have hr0 : 0<r := by omega
      have hrl : r<q := by omega
      apply hmin r hrl
      refine ⟨hr0,?_⟩
      unfold Kernel; rw [hr]; exact hmod
  have hdp : q ∣ p := by
    have hh := Int.natAbs_dvd_natAbs.mpr (hdiv (p:Int) ha)
    simpa using hh
  obtain ⟨b,hb⟩ := hdp
  rcases hp.2 q b hb.symm with h1 | h2
  · have hh := hq.2
    rw [h1] at hh
    change G.smul 1 a=G.zero at hh
    rw [G.one_smul] at hh
    exact hn hh
  · have hqp : q=p := by simp [h2] at hb; exact hb.symm
    apply hz
    exact Int.emod_eq_zero_of_dvd (hqp ▸ hdiv z hza)

theorem torsion_sub (p : Int) (a b : A) (ha : Kernel G p a) (hb : Kernel G p b) :
    Kernel G p (G.add a (G.smul (-1) b)) := by
  unfold Kernel at *
  rw [G.smul_add, ← G.mul_smul, Int.mul_comm p (-1), G.mul_smul, ha, hb, G.smul_zero, G.zero_add]

theorem torsion_scalar_injective (p : Nat) (hp : PrimeNat p) (z : Int) (hz : z%(p:Int) ≠ 0)
    (a b : A) (ha : Kernel G (p:Int) a) (hb : Kernel G (p:Int) b)
    (he : G.smul z a=G.smul z b) : a=b := by
  classical
  by_cases hab : a=b
  · exact hab
  · exfalso
    let d := G.add a (G.smul (-1) b)
    have hd : Kernel G (p:Int) d := torsion_sub G (p:Int) a b ha hb
    have hdne : d≠G.zero := fun h => hab ((add_neg_eq_zero_iff G a b).mp h)
    apply prime_torsion_nonzero_scalar G p hp d hd hdne z hz
    unfold d
    rw [G.smul_add, ← G.mul_smul, Int.mul_comm z (-1), G.mul_smul, he, add_neg]

theorem eval_reduce_mod {k : Nat} (p : Int) (a : Fin k → Int) (lab : Fin k → A)
    (hl : ∀ i, Kernel G p (lab i)) : eval G a lab = eval G (fun i => a i%p) lab := by
  unfold eval
  congr 1
  funext i
  exact (mod_smul G (lab i) (a i) p (hl i)).symm

def spanList (p : Nat) : {k : Nat} → (Fin k → A) → List A
  | 0, _ => [G.zero]
  | k+1, lab => (List.range p).flatMap (fun n : Nat =>
      (spanList p (fun i : Fin k => lab i.succ)).map (fun x => G.add (G.smul (n:Int) (lab 0)) x))

theorem eval_mem_span {k : Nat} (p : Nat) (hp : 0<p) (a : Fin k → Int) (lab : Fin k → A)
    (hl : ∀ i, Kernel G (p:Int) (lab i)) : eval G a lab ∈ spanList G p lab := by
  induction k with
  | zero => simp [eval,sumFin,spanList]
  | succ k ih =>
    have hrec := ih (fun i => a i.succ) (fun i => lab i.succ) (fun i => hl i.succ)
    have hmod0 := Int.emod_nonneg (a 0) (b := (p:Int)) (by omega)
    have hmodl := Int.emod_lt_of_pos (a 0) (b := (p:Int)) (by omega)
    let n := (a 0%(p:Int)).toNat
    have hn : (n:Int)=a 0%(p:Int) := Int.toNat_of_nonneg hmod0
    have hnr : n<p := by omega
    simp only [spanList,List.mem_flatMap,List.mem_range,List.mem_map]
    refine ⟨n,hnr,eval G (fun i => a i.succ) (fun i => lab i.succ),hrec,?_⟩
    rw [hn,mod_smul G (lab 0) (a 0) (p:Int) (hl 0)]
    rfl

theorem bad_scalar_fiber_covered (p : Nat) (hp : PrimeNat p) (z : Int) (hz : z%(p:Int) ≠ 0) (x : A) :
    Covered (fun g => Kernel G (p:Int) g ∧ G.smul z g=x) := by
  classical
  by_cases h : ∃ g, Kernel G (p:Int) g ∧ G.smul z g=x
  · obtain ⟨g,hg,hx⟩ := h
    refine ⟨[g],?_⟩
    intro a ha
    have he : a=g := torsion_scalar_injective G p hp z hz a g ha.1 hg (ha.2.trans hx.symm)
    simp [he]
  · exact ⟨[],fun g hg => False.elim (h ⟨g,hg⟩)⟩

theorem exists_independent (p : Nat) (hp : PrimeNat p) (hinf : InfinitelyMany (Kernel G (p:Int))) (k : Nat) :
    ∃ lab : Fin k → A, (∀ i, Kernel G (p:Int) (lab i)) ∧
      (∀ a : Fin k → Int, (∃ i, a i%(p:Int)≠0) → eval G a lab≠G.zero) := by
  induction k with
  | zero => exact ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun a ⟨i,_⟩ => Fin.elim0 i⟩
  | succ k ih =>
    obtain ⟨old,hold,hind⟩ := ih
    let bad : A → Prop := fun g => ∃ z ∈ (List.range p).filter (fun n => n≠0),
      ∃ x ∈ (spanList G p old).map (fun x => G.smul (-1) x), Kernel G (p:Int) g ∧ G.smul (z:Int) g=x
    have hc : Covered bad := by
      unfold bad
      apply covered_union
      intro z hz
      apply covered_union
      intro x hx
      have hzr : z<p := List.mem_range.mp (List.mem_filter.mp hz).1
      have hz0 : z≠0 := by simpa using (List.mem_filter.mp hz).2
      have hzn : (z:Int)%(p:Int)≠0 := by
        rw [Int.emod_eq_of_lt (by omega) (by omega)]; omega
      exact bad_scalar_fiber_covered G p hp (z:Int) hzn x
    have hg : ∃ g, Kernel G (p:Int) g ∧ ¬ bad g := by
      classical
      by_cases h : ∃ g, Kernel G (p:Int) g ∧ ¬ bad g
      · exact h
      · exfalso; apply hinf
        exact covered_mono (fun g hg => Classical.byContradiction (fun hb => h ⟨g,hg,hb⟩)) hc
    obtain ⟨g,hg,hnb⟩ := hg
    let lab : Fin (k+1) → A := Fin.cases g old
    have hl : ∀ i, Kernel G (p:Int) (lab i) := fun i => Fin.cases hg (fun j => hold j) i
    refine ⟨lab,hl,?_⟩
    intro a ha hz
    have htail : eval G a lab = G.add (G.smul (a 0) g) (eval G (fun i => a i.succ) old) := by
      simp [eval,sumFin,lab]
    rw [htail] at hz
    classical
    by_cases hn : a 0%(p:Int)=0
    · rw [mod_zero_annihilates G hn g hg,G.zero_add] at hz
      apply hind _ _ hz
      obtain ⟨i,hi⟩ := ha
      refine Fin.cases ?_ (fun j hj => ⟨j,hj⟩) i hi
      intro h; exact False.elim (h hn)
    · apply hnb
      let z := (a 0%(p:Int)).toNat
      have hnon := Int.emod_nonneg (a 0) (b := (p:Int)) (by have := hp.1; omega)
      have hlt := Int.emod_lt_of_pos (a 0) (b := (p:Int)) (by have := hp.1; omega)
      have hzcast : (z:Int)=a 0%(p:Int) := Int.toNat_of_nonneg hnon
      have hzr : z<p := by omega
      have hz0 : z≠0 := by omega
      let t := eval G (fun i => a i.succ) old
      have ht : t ∈ spanList G p old := eval_mem_span G p (by have := hp.1; omega) _ old hold
      refine ⟨z,List.mem_filter.mpr ⟨List.mem_range.mpr hzr,by simp [hz0]⟩,
        G.smul (-1) t,List.mem_map.mpr ⟨t,ht,rfl⟩,hg,?_⟩
      rw [hzcast, mod_smul G g (a 0) (p:Int) hg]
      have hz' := congrArg (fun x => G.add x (G.smul (-1) t)) hz
      change G.add (G.add (G.smul (a 0) g) t) (G.smul (-1) t) = G.add G.zero (G.smul (-1) t) at hz'
      rw [G.add_assoc, add_neg,add_zero,G.zero_add] at hz'
      exact hz'


/-- Concrete infinite elementary p-group: all sequences of normalized residues.
The direct product (rather than the countable direct sum) is sufficient. -/
abbrev Residue (p : Int) := {x : Int // 0 ≤ x ∧ x < p}

def res (p : Int) (hp : 0<p) (x : Int) : Residue p :=
  ⟨x%p,Int.emod_nonneg x (by omega),Int.emod_lt_of_pos x hp⟩

theorem res_self (p : Int) (hp : 0<p) (x : Residue p) : res p hp x.val=x := by
  apply Subtype.ext; exact Int.emod_eq_of_lt x.property.1 x.property.2

theorem mul_mod_right (a b p : Int) : (a*(b%p))%p=(a*b)%p := by
  rw [Int.mul_emod a (b%p) p,Int.emod_emod,← Int.mul_emod]

def residueGroup (p : Int) (hp : 0<p) : Abelian (Residue p) where
  zero := res p hp 0
  add := fun a b => res p hp (a.val+b.val)
  smul := fun n a => res p hp (n*a.val)
  add_assoc := by
    intro a b c; apply Subtype.ext; change ((a.val+b.val)%p+c.val)%p = (a.val+(b.val+c.val)%p)%p
    rw [Int.emod_add_emod,Int.add_emod_emod,Int.add_assoc]
  add_comm := by intro a b; apply Subtype.ext; change (a.val+b.val)%p=(b.val+a.val)%p; rw [Int.add_comm]
  zero_add := by intro a; apply Subtype.ext; change (0%p+a.val)%p=a.val; rw [Int.zero_emod,Int.zero_add]; exact Int.emod_eq_of_lt a.property.1 a.property.2
  zero_smul := by intro a; apply Subtype.ext; change (0*a.val)%p=0%p; rw [Int.zero_mul]
  one_smul := by intro a; apply Subtype.ext; change (1*a.val)%p=a.val; rw [Int.one_mul]; exact Int.emod_eq_of_lt a.property.1 a.property.2
  add_smul := by
    intro n m a; apply Subtype.ext; change ((n+m)*a.val)%p=(n*a.val%p+m*a.val%p)%p
    rw [Int.add_mul,← Int.add_emod]
  mul_smul := by
    intro n m a; apply Subtype.ext; change ((n*m)*a.val)%p=(n*(m*a.val%p))%p
    rw [mul_mod_right,Int.mul_assoc]
  smul_add := by
    intro n a b; apply Subtype.ext; change (n*((a.val+b.val)%p))%p=(n*a.val%p+n*b.val%p)%p
    rw [mul_mod_right,Int.mul_add,← Int.add_emod]
  smul_zero := by intro n; apply Subtype.ext; change (n*(0%p))%p=0%p; rw [Int.zero_emod,Int.mul_zero,Int.zero_emod]

def sequenceGroup (p : Int) (hp : 0<p) : Abelian (Nat → Residue p) where
  zero := fun _ => (residueGroup p hp).zero
  add := fun a b i => (residueGroup p hp).add (a i) (b i)
  smul := fun n a i => (residueGroup p hp).smul n (a i)
  add_assoc := by intro a b c; funext i; exact (residueGroup p hp).add_assoc _ _ _
  add_comm := by intro a b; funext i; exact (residueGroup p hp).add_comm _ _
  zero_add := by intro a; funext i; exact (residueGroup p hp).zero_add _
  zero_smul := by intro a; funext i; exact (residueGroup p hp).zero_smul _
  one_smul := by intro a; funext i; exact (residueGroup p hp).one_smul _
  add_smul := by intro n m a; funext i; exact (residueGroup p hp).add_smul _ _ _
  mul_smul := by intro n m a; funext i; exact (residueGroup p hp).mul_smul _ _ _
  smul_add := by intro n a b; funext i; exact (residueGroup p hp).smul_add _ _ _
  smul_zero := by intro n; funext i; exact (residueGroup p hp).smul_zero _

theorem sequence_killed (p : Int) (hp : 0<p) (a : Nat → Residue p) : Kernel (sequenceGroup p hp) p a := by
  funext i
  apply Subtype.ext
  change (p*(a i).val)%p=0%p
  rw [Int.mul_comm]
  simp

theorem sequence_infinite (p : Int) (hp : 1<p) : InfinitelyMany (fun _ : Nat → Residue p => True) := by
  intro h
  obtain ⟨xs,hxs⟩ := h
  let r0 := res p (by omega) 0
  let r1 := res p (by omega) 1
  have hne : r1≠r0 := by
    intro he
    have hv := congrArg Subtype.val he
    change 1%p=0%p at hv
    rw [Int.emod_eq_of_lt (by omega) hp,Int.zero_emod] at hv
    omega
  let f : Nat → Residue p := fun i => if hi : i<xs.length then
    if (xs[i] i).val=0 then r1 else r0
    else r0
  have hmem := hxs f trivial
  obtain ⟨i,hi⟩ := List.get_of_mem hmem
  have hv := congrFun hi i.val
  have hil := i.isLt
  change xs[i.val] i.val = f i.val at hv
  unfold f at hv
  rw [dite_eq_left hil] at hv
  by_cases hz : (xs[i.val] i.val).val=0
  · rw [ite_eq_left hz] at hv
    have hc : xs[i.val] i.val = r0 := by apply Subtype.ext; change (xs[i.val] i.val).val=0%p; simpa using hz
    exact hne (hv.symm.trans hc)
  · rw [ite_eq_right hz] at hv
    apply hz
    rw [hv]
    exact Int.zero_emod p

/-- All groups of arbitrary element universe are covered by the structural
argument; the finite-prime hypotheses may use different edge partitions. -/
theorem finite_primes_suffice {k : Nat} (rows : List (Row E)) (D : Nat) (hD : 2≤D)
    (hb : ∀ color : E → Fin k, ∀ r ∈ rows, ∀ i, -(D:Int) < counts color r i ∧ counts color r i < (D:Int))
    (h : ∀ p : Nat, PrimeNat p → p≤D → ∃ color : E → Fin k, GoodMod rows (p:Int) color)
    (hinf : InfinitelyMany (fun _ : A => True)) :
    ∃ (color : E → Fin k) (lab : Fin k → A), GoodGroup G rows color lab := by
  have hp2 : PrimeNat 2 := by
    refine ⟨by omega,?_⟩
    intro a b hab
    by_cases ha : a=1
    · exact Or.inl ha
    · apply Or.inr
      have ha0 : 0<a := by
        by_cases hz : a=0
        · simp [hz] at hab
        · omega
      have hb0 : 0<b := by
        by_cases hz : b=0
        · simp [hz] at hab
        · omega
      by_cases h1 : b=1
      · exact h1
      · have hh : 4≤a*b := Nat.mul_le_mul (n₁:=2) (n₂:=a) (m₁:=2) (m₂:=b) (by omega) (by omega)
        omega
  obtain ⟨c2,hc2⟩ := h 2 hp2 hD
  let B : Int := (D:Int)+1
  have hB : 0<B := by unfold B; omega
  have hlarge : ∀ color : E → Fin k, ∀ r ∈ rows, ∀ i, -B < counts color r i ∧ counts color r i < B := by
    intro color r hr i; have hh := hb color r hr i; unfold B; omega
  rcases order_dichotomy G (B^k).natAbs hinf with ⟨g,hg⟩ | ⟨p,hp,hpin⟩
  · refine ⟨c2,fun i => G.smul (B^i.val) g,?_⟩
    apply int_to_large_order G rows B hB c2 (hlarge c2) g _ (mod_to_int rows 2 c2 hc2)
    intro z hL hU hn
    apply hg z (Int.natAbs_pos.mpr hn)
    have hpB : 0≤B^k := Int.pow_nonneg (by omega)
    have hcast : ((B^k).natAbs:Int)=B^k := Int.natAbs_of_nonneg hpB
    by_cases hz : 0≤z
    · have hzc : (z.natAbs:Int)=z := Int.natAbs_of_nonneg hz
      omega
    · have hzc := Int.natAbs_of_nonneg (a := -z) (by omega)
      rw [Int.natAbs_neg] at hzc
      omega
  · have hc : ∃ color : E → Fin k, GoodMod rows (p:Int) color := by
      by_cases hpd : p≤D
      · exact h p hp hpd
      · refine ⟨c2,int_to_large_mod rows (p:Int) (by have := hp.1; omega) c2 ?_ (mod_to_int rows 2 c2 hc2)⟩
        intro r hr i
        have hh := hb c2 r hr i
        omega
    obtain ⟨color,hcolor⟩ := hc
    obtain ⟨lab,_,hind⟩ := exists_independent G p hp hpin k
    exact ⟨color,lab,mod_to_independent G rows (p:Int) color lab hind hcolor⟩

/-- Exact finite-prime characterization for arbitrary signed finite rows.
Specialize each row to the two incident-edge lists of a required vertex pair.
This includes local edge-adjacency and global irregularity problems. -/
theorem universal_iff {k : Nat} (rows : List (Row E)) (D : Nat) (hD : 2≤D)
    (hb : ∀ color : E → Fin k, ∀ r ∈ rows, ∀ i, -(D:Int) < counts color r i ∧ counts color r i < (D:Int)) :
    (∀ (A : Type) (G : Abelian A), InfinitelyMany (fun _ : A => True) →
       ∃ (color : E → Fin k) (lab : Fin k → A), GoodGroup G rows color lab) ↔
    (∀ p : Nat, PrimeNat p → p≤D → ∃ color : E → Fin k, GoodMod rows (p:Int) color) := by
  constructor
  · intro h p hp _
    have hpp : 1 < (p:Int) := by have := hp.1; omega
    obtain ⟨color,lab,hg⟩ := h _ (sequenceGroup (p:Int) (by omega)) (sequence_infinite (p:Int) hpp)
    exact ⟨color,group_to_mod (sequenceGroup (p:Int) (by omega)) rows (p:Int) color lab (fun i => sequence_killed (p:Int) (by omega) (lab i)) hg⟩
  · intro h A G hinf
    exact finite_primes_suffice G rows D hD hb h hinf


/-! Literal graph specialization. An edge identifier has exactly two distinct
endpoints; unordered endpoint pairs are unique (simple graph). The vertex
weight is defined by the incident-edge list, and adjacency is exactly an
edge of the graph. The common edge provides the sharp strict degree bound. -/
structure SimpleGraphData (n m : Nat) where
  ends : Fin m → Fin n × Fin n
  loopless : ∀ e, (ends e).1 ≠ (ends e).2
  simple : ∀ e f, (ends e = ends f ∨ (ends e).1=(ends f).2 ∧ (ends e).2=(ends f).1) → e=f

def incident {n m : Nat} (H : SimpleGraphData n m) (v : Fin n) : List (Fin m) :=
  (List.ofFn (fun e : Fin m => e)).filter (fun e => v=(H.ends e).1 ∨ v=(H.ends e).2)

def graphRows {n m : Nat} (H : SimpleGraphData n m) : List (Row (Fin m)) :=
  List.ofFn (fun e => diffRow (incident H (H.ends e).1) (incident H (H.ends e).2))

def AdjacentDistinct {n m k : Nat} (H : SimpleGraphData n m)
    (color : Fin m → Fin k) (lab : Fin k → A) : Prop :=
  ∀ e, weight G (fun f => lab (color f)) (incident H (H.ends e).1) ≠
       weight G (fun f => lab (color f)) (incident H (H.ends e).2)

def degree {n m : Nat} (H : SimpleGraphData n m) (v : Fin n) : Nat := (incident H v).length

theorem edge_in_incident {n m : Nat} (H : SimpleGraphData n m) (e : Fin m) :
    e ∈ incident H (H.ends e).1 ∧ e ∈ incident H (H.ends e).2 := by
  have hm : e ∈ List.ofFn (fun f : Fin m => f) := List.mem_ofFn.mpr ⟨e,rfl⟩
  constructor <;> unfold incident <;> apply List.mem_filter.mpr <;> simp [hm]

def tally {k : Nat} (color : E → Fin k) (i : Fin k) : List E → Nat
  | [] => 0
  | e::es => (if i=color e then 1 else 0)+tally color i es

theorem tally_le_length {k : Nat} (color : E → Fin k) (i : Fin k) (es : List E) :
    tally color i es ≤ es.length := by
  induction es with
  | nil => simp [tally]
  | cons e es ih => simp only [tally,List.length_cons]; split <;> omega

theorem tally_has {k : Nat} (color : E → Fin k) (i : Fin k) (es : List E) (e : E)
    (he : e ∈ es) :
    (if i=color e then 1 else 0) ≤ tally color i es ∧
    tally color i es ≤ es.length - (if i=color e then 0 else 1) := by
  induction es with
  | nil => simp at he
  | cons f es ih =>
    rcases List.mem_cons.mp he with h | h
    · subst f
      have hl := tally_le_length color i es
      simp only [tally,List.length_cons]
      split <;> simp_all <;> omega
    · have hrec := ih h
      have hlen : 0<es.length := by
        by_cases hnil : es=[]
        · simp [hnil] at h
        · cases es with
          | nil => exact False.elim (hnil rfl)
          | cons z zs => simp
      simp only [tally,List.length_cons]
      by_cases heq : i=color e <;> by_cases hfq : i=color f <;> simp_all <;> omega

theorem counts_append {k : Nat} (color : E → Fin k) (r s : Row E) (i : Fin k) :
    counts color (r++s) i = counts color r i + counts color s i := by
  induction r with
  | nil => simp [counts]
  | cons a r ih => rcases a with ⟨z,e⟩; simp [counts,ih,Int.add_assoc]

theorem counts_const {k : Nat} (color : E → Fin k) (es : List E) (i : Fin k) (z : Int) :
    counts color (es.map (fun e => (z,e))) i = z * (tally color i es : Int) := by
  induction es with
  | nil => simp [counts,tally]
  | cons e es ih =>
    simp only [List.map_cons,counts,tally,ih,Int.natCast_add,Int.mul_add]
    split <;> simp

theorem counts_diff {k : Nat} (color : E → Fin k) (u v : List E) (i : Fin k) :
    counts color (diffRow u v) i = (tally color i u : Int) - (tally color i v : Int) := by
  rw [diffRow,counts_append,counts_const,counts_const,Int.one_mul,Int.neg_one_mul,Int.sub_eq_add_neg]

theorem common_edge_bound {k : Nat} (color : E → Fin k) (u v : List E) (e : E) (i : Fin k)
    (hu : e ∈ u) (hv : e ∈ v) (D : Nat) (hdu : u.length ≤ D) (hdv : v.length ≤ D) :
    -(D:Int)<counts color (diffRow u v) i ∧ counts color (diffRow u v) i<(D:Int) := by
  rw [counts_diff]
  have h1 := tally_has color i u e hu
  have h2 := tally_has color i v e hv
  have hl1 : 0<u.length := by cases u <;> simp_all
  have hl2 : 0<v.length := by cases v <;> simp_all
  by_cases heq : i=color e
  · subst i; simp at h1 h2; omega
  · simp [heq] at h1 h2; omega

theorem literal_graph_rows {n m k : Nat} (H : SimpleGraphData n m) (color : Fin m → Fin k) (lab : Fin k → A) :
    AdjacentDistinct G H color lab ↔ GoodGroup G (graphRows H) color lab := by
  constructor
  · intro h r hr
    obtain ⟨e,he⟩ := List.mem_ofFn.mp hr
    change diffRow (incident H (H.ends e).1) (incident H (H.ends e).2)=r at he
    rw [← he,rowEval_counts]
    exact (literal_bridge G color lab _ _).mp (h e)
  · intro h e
    have hr : diffRow (incident H (H.ends e).1) (incident H (H.ends e).2) ∈ graphRows H := List.mem_ofFn.mpr ⟨e,rfl⟩
    have he := h _ hr
    rw [rowEval_counts] at he
    exact (literal_bridge G color lab _ _).mpr he

def GraphMod {n m k : Nat} (H : SimpleGraphData n m) (p : Int) (color : Fin m → Fin k) : Prop :=
  ∀ e, ∃ i, ((tally color i (incident H (H.ends e).1) : Int) -
               (tally color i (incident H (H.ends e).2) : Int)) % p ≠ 0

theorem literal_graph_mod {n m k : Nat} (H : SimpleGraphData n m) (p : Int) (color : Fin m → Fin k) :
    GraphMod H p color ↔ GoodMod (graphRows H) p color := by
  constructor
  · intro h r hr
    obtain ⟨e,he⟩ := List.mem_ofFn.mp hr
    change diffRow (incident H (H.ends e).1) (incident H (H.ends e).2)=r at he
    rw [← he]
    obtain ⟨i,hi⟩ := h e
    exact ⟨i,by rw [counts_diff]; exact hi⟩
  · intro h e
    obtain ⟨i,hi⟩ := h _ (List.mem_ofFn.mpr ⟨e,rfl⟩)
    rw [counts_diff] at hi
    exact ⟨i,hi⟩

/-- The literal palette-threshold theorem for finite simple graphs. Unused
palette slots are allowed, hence the formulation is "at most k labels". -/
theorem graph_palette_iff {n m k : Nat} (H : SimpleGraphData n m) (D : Nat) (hD : 2≤D)
    (hd : ∀ v, degree H v ≤ D) :
    (∀ (A : Type) (G : Abelian A), InfinitelyMany (fun _ : A => True) →
       ∃ (color : Fin m → Fin k) (lab : Fin k → A), AdjacentDistinct G H color lab) ↔
    (∀ p : Nat, PrimeNat p → p≤D → ∃ color : Fin m → Fin k, GraphMod H (p:Int) color) := by
  have hb : ∀ color : Fin m → Fin k, ∀ r ∈ graphRows H, ∀ i,
      -(D:Int)<counts color r i ∧ counts color r i<(D:Int) := by
    intro color r hr i
    obtain ⟨e,he⟩ := List.mem_ofFn.mp hr
    change diffRow (incident H (H.ends e).1) (incident H (H.ends e).2)=r at he
    rw [← he]
    exact common_edge_bound color _ _ e i (edge_in_incident H e).1 (edge_in_incident H e).2 D (hd _) (hd _)
  have hu := universal_iff (k:=k) (graphRows H) D hD hb
  constructor
  · intro h p hp hpd
    have hr : ∀ (A : Type) (G : Abelian A), InfinitelyMany (fun _ : A => True) →
      ∃ (color : Fin m → Fin k) (lab : Fin k → A), GoodGroup G (graphRows H) color lab := by
      intro A G hi
      obtain ⟨color,lab,hg⟩ := h A G hi
      exact ⟨color,lab,(literal_graph_rows G H color lab).mp hg⟩
    obtain ⟨color,hc⟩ := hu.mp hr p hp hpd
    exact ⟨color,(literal_graph_mod H (p:Int) color).mpr hc⟩
  · intro h A G hi
    have hr : ∀ p : Nat, PrimeNat p → p≤D → ∃ color : Fin m → Fin k, GoodMod (graphRows H) (p:Int) color := by
      intro p hp hpd
      obtain ⟨color,hc⟩ := h p hp hpd
      exact ⟨color,(literal_graph_mod H (p:Int) color).mp hc⟩
    obtain ⟨color,lab,hg⟩ := hu.mpr hr A G hi
    exact ⟨color,lab,(literal_graph_rows G H color lab).mpr hg⟩

#print axioms graph_palette_iff
#print axioms universal_iff
#print axioms finite_primes_suffice
#print axioms exists_independent
#print axioms order_dichotomy
#print axioms literal_bridge
#print axioms group_to_mod
#print axioms mod_to_independent
#print axioms int_to_large_order
#print axioms cutoff
end PaletteAgent6
