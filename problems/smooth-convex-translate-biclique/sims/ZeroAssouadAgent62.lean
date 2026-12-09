import Std
import SmoothTranslateIncidenceAgent84

namespace SmoothTranslateAgent62

open SmoothTranslateIncidence

def width : List Nat → Nat
  | [] => 1
  | b :: bs => b * width bs

/-- All extremal-digit mixed-radix codes, in increasing order for bases >= 2. -/
def codes : List Nat → List Nat
  | [] => [0]
  | b :: bs => codes bs ++ (codes bs).map (fun a => (b-1)*width bs+a)

theorem nodup_map_inj {α β : Type} (xs : List α) (f : α → β)
    (hn : xs.Nodup) (hi : ∀ a b, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact h.1 ((hi b a he) ▸ hb)

theorem width_pos (bs : List Nat) (hb : ∀ b ∈ bs, 2 ≤ b) : 0 < width bs := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    unfold width
    exact Nat.mul_pos (by have := hb b (by simp); omega)
      (ih (fun c hc => hb c (List.mem_cons_of_mem _ hc)))

theorem codes_length (bs : List Nat) : (codes bs).length = 2^bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp only [codes,List.length_append,List.length_map,List.length_cons,ih,Nat.pow_succ]
    omega

theorem codes_bound (bs : List Nat) (hb : ∀ b ∈ bs, 2 ≤ b)
    (a : Nat) (ha : a ∈ codes bs) : a < width bs := by
  induction bs generalizing a with
  | nil => simpa [codes,width] using ha
  | cons b bs ih =>
    have hbb := hb b (by simp)
    have hbs : ∀ c ∈ bs, 2 ≤ c := fun c hc => hb c (List.mem_cons_of_mem _ hc)
    have hp := width_pos bs hbs
    have hm : (b-1)*width bs + width bs = b*width bs := by
      calc
        (b-1)*width bs + width bs = (b-1)*width bs + 1*width bs := by simp
        _ = ((b-1)+1)*width bs := by rw [Nat.add_mul]
        _ = b*width bs := by congr 1; omega
    unfold codes at ha
    unfold width
    rcases List.mem_append.mp ha with h | h
    · have hlt := ih hbs a h
      have hh : width bs ≤ b*width bs := by
        have := Nat.mul_le_mul_right (width bs) (show 1 ≤ b by omega)
        simpa using this
      omega
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp h
      have hlt := ih hbs c hc
      omega

theorem codes_nodup (bs : List Nat) (hb : ∀ b ∈ bs, 2 ≤ b) : (codes bs).Nodup := by
  induction bs with
  | nil => simp [codes]
  | cons b bs ih =>
    have hbb := hb b (by simp)
    have hbs : ∀ c ∈ bs, 2 ≤ c := fun c hc => hb c (List.mem_cons_of_mem _ hc)
    have hn := ih hbs
    unfold codes
    apply List.nodup_append.mpr
    refine ⟨hn,nodup_map_inj _ _ hn (by intro a c h; omega),?_⟩
    intro a ha c hc he
    have hlt := codes_bound bs hbs a ha
    obtain ⟨d,hd,hdc⟩ := List.mem_map.mp hc
    have hmul : width bs ≤ (b-1)*width bs := by
      have := Nat.mul_le_mul_right (width bs) (show 1 ≤ b-1 by omega)
      simpa using this
    omega

/-- A direct list Cartesian product, with all labels retained. -/
def cart {α β : Type} : List α → List β → List (α × β)
  | [], _ => []
  | a::as, bs => bs.map (fun b => (a,b)) ++ cart as bs

theorem mem_cart {α β : Type} (xs : List α) (ys : List β) (p : α × β) :
    p ∈ cart xs ys ↔ p.1 ∈ xs ∧ p.2 ∈ ys := by
  induction xs with
  | nil => simp [cart]
  | cons a xs ih =>
    rcases p with ⟨u,v⟩
    simp only [cart,List.mem_append,List.mem_map,ih,List.mem_cons,Prod.mk.injEq]
    constructor
    · intro h
      rcases h with ⟨b,hb,hab,hbv⟩ | ⟨hu,hv⟩
      · exact ⟨Or.inl hab.symm,hbv ▸ hb⟩
      · exact ⟨Or.inr hu,hv⟩
    · intro h
      rcases h.1 with h1 | h1
      · exact Or.inl ⟨v,h.2,h1.symm,rfl⟩
      · exact Or.inr ⟨h1,h.2⟩

theorem cart_length {α β : Type} (xs : List α) (ys : List β) :
    (cart xs ys).length = xs.length*ys.length := by
  induction xs with
  | nil => simp [cart]
  | cons a xs ih =>
    simp only [cart,List.length_append,List.length_map,List.length_cons,ih,Nat.add_mul,Nat.one_mul]
    omega

theorem cart_nodup {α β : Type} (xs : List α) (ys : List β)
    (hx : xs.Nodup) (hy : ys.Nodup) : (cart xs ys).Nodup := by
  induction xs with
  | nil => simp [cart]
  | cons a xs ih =>
    have h := List.nodup_cons.mp hx
    unfold cart
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj ys (fun b => (a,b)) hy (by intro u v he; exact congrArg Prod.snd he), ih h.2,?_⟩
    intro p hp q hq he
    obtain ⟨b,hb,hbp⟩ := List.mem_map.mp hp
    have hq' := (mem_cart xs ys q).mp hq
    have he' : (a,b) = q := hbp.trans he
    have heq : a = q.1 := congrArg Prod.fst he'
    exact h.1 (heq.symm ▸ hq'.1)

theorem cart_count {α β : Type} (xs : List α) (ys : List β) (f : α × β → Bool) :
    (cart xs ys).countP f = pairs xs ys (fun x y => f (x,y)) := by
  induction xs with
  | nil => simp [cart,pairs]
  | cons a xs ih =>
    simp [cart,pairs,List.countP_append,List.countP_map,Function.comp_def,ih]

theorem filter_nodup {α : Type} (xs : List α) (f : α → Bool)
    (hn : xs.Nodup) : (xs.filter f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h := List.nodup_cons.mp hn
    by_cases ha : f a = true
    · simp [ha,List.nodup_cons,ih h.2]
      exact h.1
    · simp [ha,ih h.2]

abbrev Edge := Point × Line

structure Rect where
  ps : List Point
  ls : List Line
  pnodup : ps.Nodup
  lnodup : ls.Nodup
  complete : ∀ p ∈ ps, ∀ l ∈ ls, below p l

def Rect.hit (R : Rect) (e : Edge) : Bool := decide (e.1 ∈ R.ps ∧ e.2 ∈ R.ls)
def Rect.cost (R : Rect) : Nat := R.ps.length + R.ls.length

theorem Rect.weight_cap (R : Rect) (ws : List Edge) (hn : ws.Nodup)
    (hi : ∀ e ∈ ws, inc e.1 e.2 = true) :
    ws.countP R.hit ≤ R.cost := by
  have hsub : ws.filter R.hit ⊆ (cart R.ps R.ls).filter (fun e => inc e.1 e.2) := by
    intro e he
    have hf := List.mem_filter.mp he
    have hmem : e.1 ∈ R.ps ∧ e.2 ∈ R.ls := of_decide_eq_true hf.2
    exact List.mem_filter.mpr ⟨(mem_cart R.ps R.ls e).mpr hmem, hi e hf.1⟩
  have h := (filter_nodup ws R.hit hn).length_le_of_subset hsub
  rw [← List.countP_eq_length_filter,← List.countP_eq_length_filter,cart_count] at h
  exact Nat.le_trans h (halfplane_biclique_weight_cap R.ps R.ls R.pnodup R.lnodup R.complete)

/-- The two opposite-colour rectangles of an arbitrary biclique. -/
structure Biclique where
  r0 : Rect
  r1 : Rect

def Biclique.hit (B : Biclique) (e : Edge) : Bool := B.r0.hit e || B.r1.hit e
def Biclique.cost (B : Biclique) : Nat := B.r0.cost + B.r1.cost

theorem count_or_le {α : Type} (xs : List α) (f g : α → Bool) :
    xs.countP (fun x => f x || g x) ≤ xs.countP f + xs.countP g := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.countP_cons]
    cases f a <;> cases g a <;> simp <;> omega

theorem Biclique.weight_cap (B : Biclique) (ws : List Edge) (hn : ws.Nodup)
    (hi : ∀ e ∈ ws, inc e.1 e.2 = true) :
    ws.countP B.hit ≤ B.cost := by
  have h := count_or_le ws B.r0.hit B.r1.hit
  have h0 := B.r0.weight_cap ws hn hi
  have h1 := B.r1.weight_cap ws hn hi
  unfold Biclique.hit Biclique.cost
  omega

def sumF {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | a::as => f a + sumF f as

theorem sumF_add {α : Type} (xs : List α) (f g : α → Nat) :
    sumF (fun x => f x + g x) xs = sumF f xs + sumF g xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumF,ih]; omega

theorem sumF_mul {α : Type} (xs : List α) (f : α → Nat) (c : Nat) :
    sumF (fun x => c * f x) xs = c * sumF f xs := by
  induction xs with
  | nil => simp [sumF]
  | cons a xs ih => simp [sumF,ih,Nat.mul_add]

theorem sumF_le {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumF f xs ≤ sumF g xs := by
  induction xs with
  | nil => simp [sumF]
  | cons a xs ih =>
    have h0 := h a (by simp)
    have h1 := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [sumF]
    omega

theorem sumF_const {α : Type} (xs : List α) (c : Nat) :
    sumF (fun _ => c) xs = c*xs.length := by
  induction xs with
  | nil => simp [sumF]
  | cons a xs ih => simp only [sumF,ih,List.length_cons,Nat.mul_add,Nat.mul_one]; omega

def bval (b : Bool) : Nat := if b then 1 else 0

theorem sumF_countP {α : Type} (xs : List α) (f : α → Bool) :
    sumF (fun x => bval (f x)) xs = xs.countP f := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [sumF,List.countP_cons]
    rw [ih]
    unfold bval
    omega

abbrev WeightedCover := List (Nat × Biclique)

def coverage (cs : WeightedCover) (e : Edge) : Nat :=
  sumF (fun c => c.1*bval (c.2.hit e)) cs

def coverCost (cs : WeightedCover) : Nat := sumF (fun c => c.1*c.2.cost) cs

theorem sumF_cover_swap (ws : List Edge) (cs : WeightedCover) :
    sumF (coverage cs) ws = sumF (fun c => c.1 * ws.countP c.2.hit) cs := by
  induction cs with
  | nil =>
    change sumF (fun _ : Edge => 0) ws = 0
    rw [sumF_const]
    simp
  | cons c cs ih =>
    change sumF (fun e => c.1*bval (c.2.hit e) + coverage cs e) ws =
      c.1*ws.countP c.2.hit + sumF (fun c => c.1*ws.countP c.2.hit) cs
    rw [sumF_add,sumF_mul,sumF_countP,ih]

/-- Exact dual summation for arbitrary nonnegative integer numerators.
    A rational fractional cover is represented by a common denominator D. -/
theorem weighted_fractional_lower (ws : List Edge) (cs : WeightedCover) (D : Nat)
    (hn : ws.Nodup) (hi : ∀ e ∈ ws, inc e.1 e.2 = true)
    (hc : ∀ e ∈ ws, D ≤ coverage cs e) :
    D*ws.length ≤ coverCost cs := by
  have h0 := sumF_le ws (fun _ => D) (coverage cs) hc
  rw [sumF_const,sumF_cover_swap] at h0
  have h1 := sumF_le cs (fun c => c.1*ws.countP c.2.hit) (fun c => c.1*c.2.cost)
    (fun c _ => Nat.mul_le_mul_left c.1 (c.2.weight_cap ws hn hi))
  exact Nat.le_trans h0 h1


/-- Every sparse integer slope list gives a rectangular grid with q slopes,
    q abscissae and W*q intercepts. -/
abbrev Param (W q : Nat) := Nat × Fin (W*q) × Fin q

def sparsePair {W q : Nat} (t : Param W q) : Edge :=
  ((Int.ofNat t.2.2.val,Int.ofNat (t.1*t.2.2.val+t.2.1.val)),
   (Int.ofNat t.1,Int.ofNat t.2.1.val))

theorem sparsePair_inc {W q : Nat} (t : Param W q) :
    inc (sparsePair t).1 (sparsePair t).2 = true := by
  unfold inc sparsePair eval
  simp

theorem sparsePair_inj {W q : Nat} (s t : Param W q)
    (h : sparsePair s = sparsePair t) : s = t := by
  have ha := congrArg (fun z : Edge => z.2.1) h
  have hb := congrArg (fun z : Edge => z.2.2) h
  have hx := congrArg (fun z : Edge => z.1.1) h
  simp [sparsePair] at ha hb hx
  apply Prod.ext
  · omega
  · apply Prod.ext
    · exact Fin.ext (by omega)
    · exact Fin.ext (by omega)

theorem sparsePoint_bound {W q : Nat} (t : Param W q) (ha : t.1 < W) :
    t.1*t.2.2.val+t.2.1.val < 2*(W*q) := by
  have h := Nat.mul_le_mul (Nat.le_of_lt ha) (Nat.le_of_lt t.2.2.isLt)
  have hb := t.2.1.isLt
  omega

def params (as : List Nat) (W q : Nat) : List (Param W q) :=
  cart as (cart (List.finRange (W*q)) (List.finRange q))

def sparseWitnesses (as : List Nat) (W q : Nat) : List Edge :=
  (params as W q).map sparsePair

def sparsePoints (W q : Nat) : List Point :=
  (cart (List.finRange q) (List.finRange (2*(W*q)))).map
    (fun p => (Int.ofNat p.1.val,Int.ofNat p.2.val))

def sparseLines (as : List Nat) (W q : Nat) : List Line :=
  (cart as (List.finRange (W*q))).map
    (fun l => (Int.ofNat l.1,Int.ofNat l.2.val))

theorem sparseWitnesses_nodup (as : List Nat) (W q : Nat) (ha : as.Nodup) :
    (sparseWitnesses as W q).Nodup := by
  apply nodup_map_inj
  · apply cart_nodup _ _ ha
    exact cart_nodup _ _ (List.nodup_finRange _) (List.nodup_finRange _)
  · exact sparsePair_inj

theorem sparseWitnesses_length (as : List Nat) (W q : Nat) :
    (sparseWitnesses as W q).length = as.length*(W*q)*q := by
  simp [sparseWitnesses,params,cart_length,Nat.mul_assoc]

theorem sparsePoints_nodup (W q : Nat) : (sparsePoints W q).Nodup := by
  apply nodup_map_inj
  · exact cart_nodup _ _ (List.nodup_finRange _) (List.nodup_finRange _)
  · intro a b h
    apply Prod.ext
    · apply Fin.ext
      have := congrArg Prod.fst h
      simp at this
      omega
    · apply Fin.ext
      have := congrArg Prod.snd h
      simp at this
      omega

theorem sparseLines_nodup (as : List Nat) (W q : Nat) (ha : as.Nodup) :
    (sparseLines as W q).Nodup := by
  apply nodup_map_inj
  · exact cart_nodup _ _ ha (List.nodup_finRange _)
  · intro a b h
    apply Prod.ext
    · have := congrArg Prod.fst h
      simp at this
      omega
    · apply Fin.ext
      have := congrArg Prod.snd h
      simp at this
      omega

theorem sparseVertex_count (as : List Nat) (W q : Nat) (hq : as.length = q) :
    (sparsePoints W q).length+(sparseLines as W q).length = 3*W*q*q := by
  simp only [sparsePoints,sparseLines,List.length_map,cart_length,List.length_finRange,hq]
  calc
    q * (2 * (W * q)) + q * (W * q) =
      2*(W*q*q)+(W*q*q) := by
        simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    _ = 3*W*q*q := by
      rw [show 3*W*q*q = 3*(W*q*q) by simp [Nat.mul_assoc]]
      omega

theorem sparseWitnesses_valid (as : List Nat) (W q : Nat)
    (ha : ∀ a ∈ as, a < W) :
    ∀ e ∈ sparseWitnesses as W q,
      e.1 ∈ sparsePoints W q ∧ e.2 ∈ sparseLines as W q ∧ inc e.1 e.2 = true := by
  intro e he
  obtain ⟨t,ht,hte⟩ := List.mem_map.mp he
  have htm := (mem_cart as _ t).mp ht
  have ha' := ha t.1 htm.1
  subst e
  refine ⟨?_,?_,sparsePair_inc t⟩
  · apply List.mem_map.mpr
    let y : Fin (2*(W*q)) := ⟨t.1*t.2.2.val+t.2.1.val,sparsePoint_bound t ha'⟩
    exact ⟨(t.2.2,y),(mem_cart _ _ _).mpr ⟨List.mem_finRange _,List.mem_finRange _⟩,rfl⟩
  · apply List.mem_map.mpr
    exact ⟨(t.1,t.2.1),(mem_cart _ _ _).mpr ⟨htm.1,List.mem_finRange _⟩,rfl⟩

/-- Literal sparse-grid certificate, including every grid equality and all biclique costs. -/
theorem sparse_fractional_lower (as : List Nat) (W q D : Nat)
    (hn : as.Nodup) (ha : ∀ a ∈ as, a < W) (hq : as.length = q)
    (cs : WeightedCover)
    (hc : ∀ e ∈ sparseWitnesses as W q, D ≤ coverage cs e) :
    D*(W*q*q*q) ≤ coverCost cs := by
  have h := weighted_fractional_lower (sparseWitnesses as W q) cs D
    (sparseWitnesses_nodup as W q hn)
    (fun e he => (sparseWitnesses_valid as W q ha e he).2.2) hc
  rw [sparseWitnesses_length,hq] at h
  simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h

/-- The extremal-digit mixed-radix construction yields exactly the required sparse grid. -/
theorem mixed_radix_fractional_lower (bs : List Nat)
    (hb : ∀ b ∈ bs, 2 ≤ b) (D : Nat) (cs : WeightedCover)
    (hc : ∀ e ∈ sparseWitnesses (codes bs) (width bs) (2^bs.length),
      D ≤ coverage cs e) :
    D*(width bs*(2^bs.length)*(2^bs.length)*(2^bs.length)) ≤ coverCost cs :=
  sparse_fractional_lower (codes bs) (width bs) (2^bs.length) D
    (codes_nodup bs hb) (codes_bound bs hb) (codes_length bs) cs hc

/-- Replicating floor(n/N) separated components loses at most a factor two
    in total vertices, even if the next mixed-radix scale is far away. -/
theorem replication_vertices (n N : Nat) (hN : 0 < N) (hn : N ≤ n) :
    n ≤ 2*(N*(n/N)) ∧ N*(n/N) ≤ n := by
  have h1 := Nat.div_add_mod n N
  have h2 := Nat.mod_lt n hN
  have h3 := Nat.div_pos hn hN
  have h4 : N ≤ N*(n/N) := by
    have := Nat.mul_le_mul_left N (show 1 ≤ n/N by omega)
    simpa using this
  omega

theorem replication_cost (n W q : Nat) (hW : 0 < W) (hq : 0 < q)
    (hn : 3*W*q*q ≤ n) :
    n*q ≤ 6*((n/(3*W*q*q))*(W*q*q*q)) := by
  have hp : 0 < 3*W*q*q := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by decide) hW) hq) hq
  have h := (replication_vertices n (3*W*q*q) hp hn).1
  have h' := Nat.mul_le_mul_right q h
  let k := n/(3*W*q*q)
  change n*q ≤ 2*((3*W*q*q)*k)*q at h'
  change n*q ≤ 6*(k*(W*q*q*q))
  have he : 2*((3*W*q*q)*k)*q = 6*(k*(W*q*q*q)) := by
    calc
      2*((3*W*q*q)*k)*q = (2*3)*(k*(W*q*q*q)) := by
        ac_rfl
      _ = 6*(k*(W*q*q*q)) := rfl
  exact he ▸ h'

#print axioms codes_length
#print axioms codes_bound
#print axioms codes_nodup
#print axioms sparsePair_inc
#print axioms sparsePair_inj
#print axioms sparsePoint_bound
#print axioms sparseWitnesses_valid
#print axioms sparseVertex_count
#print axioms Biclique.weight_cap
#print axioms weighted_fractional_lower
#print axioms sparse_fractional_lower
#print axioms mixed_radix_fractional_lower
#print axioms replication_vertices
#print axioms replication_cost

end SmoothTranslateAgent62
