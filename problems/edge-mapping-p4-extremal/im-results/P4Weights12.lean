import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace P4Weights12

abbrev Weighted := List (Nat × Nat)

def pairValue (e g : Nat) (pw : Nat × Nat) : Nat :=
  if e != g && pw.1.testBit e && pw.1.testBit g then pw.2 else 0

def load (w : Weighted) (e g : Nat) : Nat := (w.map (pairValue e g)).sum

def capacity (k : Nat) (w : Weighted) (e : Nat) : Nat :=
  (List.range k).foldl (fun a g => max a (load w e g)) 0

def capSum (k : Nat) (w : Weighted) : Nat := ((List.range k).map (capacity k w)).sum

def weightSum (w : Weighted) : Nat := (w.map Prod.snd).sum

theorem sum_le_map {A : Type} (xs : List A) (f g : A → Nat)
    (h : ∀ a ∈ xs, f a ≤ g a) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem member_le_sum {A : Type} (xs : List A) (f : A → Nat) (a : A) (h : a ∈ xs) :
    f a ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp at h
  | cons b xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp h with rfl | h
    · omega
    · have ht := ih h; omega

theorem sum_zero_map {A : Type} (as : List A) : (as.map (fun _ => (0 : Nat))).sum = 0 := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih]

theorem sum_add_map {A : Type} (as : List A) (f g : A → Nat) :
  (as.map (fun a => f a + g a)).sum = (as.map f).sum + (as.map g).sum := by
  induction as with
  | nil => simp
  | cons a as ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem transpose {A B : Type} (as : List A) (bs : List B) (v : A → B → Nat) :
  (as.map (fun a => (bs.map (v a)).sum)).sum = (bs.map (fun b => (as.map (fun a => v a b)).sum)).sum := by
  induction as with
  | nil => simp only [List.map_nil,List.sum_nil]; exact (sum_zero_map bs).symm
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    exact (sum_add_map bs (v a) (fun b => (as.map (fun a => v a b)).sum)).symm

theorem fold_max_init {A : Type} (xs : List A) (v : A → Nat) (a : Nat) :
  a ≤ xs.foldl (fun x y => max x (v y)) a := by
  induction xs generalizing a with
  | nil => simp
  | cons b xs ih =>
    simp only [List.foldl_cons]
    exact Nat.le_trans (Nat.le_max_left _ _) (ih _)

theorem fold_max_mem {A : Type} (xs : List A) (v : A → Nat) (a : Nat) (b : A)
    (h : b ∈ xs) : v b ≤ xs.foldl (fun x y => max x (v y)) a := by
  induction xs generalizing a with
  | nil => simp at h
  | cons c xs ih =>
    simp only [List.foldl_cons]
    rcases List.mem_cons.mp h with rfl | h
    · exact Nat.le_trans (Nat.le_max_right _ _) (fold_max_init xs v _)
    · exact ih _ h

theorem load_le_capacity {k : Nat} {w : Weighted} {e g : Nat} (hg : g < k) :
    load w e g ≤ capacity k w e :=
  fold_max_mem _ _ _ _ (List.mem_range.mpr hg)

/-- If every selected copy is hit by some distinct ordered pair of the map,
    total weight cannot exceed sum of the source-wise pair capacities. -/
theorem weighted_cover {k : Nat} {w : Weighted} (f : Nat → Nat)
    (hrange : ∀ e < k, f e < k)
    (hhit : ∀ pw ∈ w, ∃ e < k, e ≠ f e ∧ pw.1.testBit e = true ∧ pw.1.testBit (f e) = true) :
    weightSum w ≤ capSum k w := by
  unfold weightSum capSum
  have h₁ := sum_le_map w Prod.snd
    (fun pw => ((List.range k).map (fun e => pairValue e (f e) pw)).sum) (by
      intro pw hp
      obtain ⟨e,he,hn,ha,hb⟩ := hhit pw hp
      have hm := member_le_sum (List.range k) (fun a => pairValue a (f a) pw) e (List.mem_range.mpr he)
      simpa [pairValue,hn,ha,hb] using hm)
  rw [← transpose (List.range k) w (fun e pw => pairValue e (f e) pw)] at h₁
  exact Nat.le_trans h₁ (sum_le_map (List.range k) (fun e => load w e (f e))
    (capacity k w) (fun e he => load_le_capacity (hrange e (List.mem_range.mp he))))

/-- Lexicographically ordered edges of K_n, with endpoint pairs u<v. -/
def edges (n : Nat) : List (Nat × Nat) := (List.range n).flatMap (fun u =>
  ((List.range n).filter (fun v => u < v)).map (fun v => (u,v)))

def edgeIndex (n u v : Nat) : Nat := (edges n).idxOf (min u v,max u v)

def pathMask (n a b c d : Nat) : Nat :=
  2^(edgeIndex n a b) + 2^(edgeIndex n b c) + 2^(edgeIndex n c d)

def pathMasks (n : Nat) : List Nat := (List.range n).flatMap (fun a =>
  ((List.range n).filter (· != a)).flatMap (fun b =>
  ((List.range n).filter (fun c => c != a && c != b)).flatMap (fun c =>
  ((List.range n).filter (fun d => d != a && d != b && d != c)).map (pathMask n a b c))))

def containsMask (h p : Nat) : Bool := p &&& h == p

def valid (n : Nat) (cert : Nat × Weighted) : Bool :=
  let k := (edges n).length
  cert.2.all (fun pw => pw.2 > 0 && containsMask cert.1 pw.1 && (pathMasks n).contains pw.1) &&
  capSum k cert.2 < weightSum cert.2

/-- Exactly the copy-free condition on the encoded host (any P4 is non-induced). -/
def hitsAll (n h : Nat) (f : Nat → Nat) : Prop :=
  ∀ p ∈ pathMasks n, containsMask h p = true →
  ∃ e < (edges n).length, e ≠ f e ∧ p.testBit e = true ∧ p.testBit (f e) = true

theorem valid_obstruction {n : Nat} {cert : Nat × Weighted} (hv : valid n cert = true)
    (f : Nat → Nat) (hr : ∀ e < (edges n).length, f e < (edges n).length) :
    ¬ hitsAll n cert.1 f := by
  intro h
  unfold valid at hv
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
  obtain ⟨hall,hstrict⟩ := hv
  have hh : ∀ pw ∈ cert.2, ∃ e < (edges n).length, e ≠ f e ∧ pw.1.testBit e = true ∧ pw.1.testBit (f e) = true := by
    intro pw hp
    have ht := List.all_eq_true.mp hall pw hp
    simp only [Bool.and_eq_true, decide_eq_true_eq, List.contains_iff_mem] at ht
    exact h pw.1 ht.2 ht.1.2
  have := weighted_cover f hr hh
  omega

def base0 : Nat × Weighted := (1006,[(38,1),(76,1),(100,1),(104,1),(138,1),(162,1),(268,1),(322,2),(392,1),(416,1),(518,1),(522,1),(552,1),(704,2),(772,1),(800,1)])
theorem valid0 : valid 5 base0 = true := by decide
theorem base_unavoidable0 (f : Nat → Nat) (hr : ∀ e < (edges 5).length, f e < (edges 5).length) :
  ¬ hitsAll 5 1006 f := valid_obstruction valid0 f hr

def base1 : Nat × Weighted := (894,[(22,1),(26,1),(52,1),(88,1),(100,1),(104,1),(268,2),(304,1),(322,2),(518,1),(522,1),(552,1),(580,1),(592,1),(784,1),(800,1)])
theorem valid1 : valid 5 base1 = true := by decide
theorem base_unavoidable1 (f : Nat → Nat) (hr : ∀ e < (edges 5).length, f e < (edges 5).length) :
  ¬ hitsAll 5 894 f := valid_obstruction valid1 f hr

def base2 : Nat × Weighted := (11742,[(70,2),(138,1),(140,1),(280,1),(336,1),(1036,1),(1042,2),(1216,1),(1408,1),(2058,1),(2068,2),(2368,1),(2432,1),(3080,1),(8216,1),(8272,1),(8384,1),(8452,2),(10242,1),(11264,1)])
theorem valid2 : valid 6 base2 = true := by decide
theorem base_unavoidable2 (f : Nat → Nat) (hr : ∀ e < (edges 6).length, f e < (edges 6).length) :
  ¬ hitsAll 6 11742 f := valid_obstruction valid2 f hr

def base3 : Nat × Weighted := (12252,[(140,1),(280,1),(324,1),(532,1),(1216,1),(1544,1),(2432,1),(2624,1),(3088,1),(8272,1),(8960,1),(10244,1)])
theorem valid3 : valid 6 base3 = true := by decide
theorem base_unavoidable3 (f : Nat → Nat) (hr : ∀ e < (edges 6).length, f e < (edges 6).length) :
  ¬ hitsAll 6 12252 f := valid_obstruction valid3 f hr

def base4 : Nat × Weighted := (15834,[(200,2),(274,2),(1048,1),(1154,2),(2072,1),(2368,2),(3080,1),(3088,1),(4106,2),(4480,1),(5184,2),(8272,2),(8576,1),(10242,2),(12416,1),(12544,1)])
theorem valid4 : valid 6 base4 = true := by decide
theorem base_unavoidable4 (f : Nat → Nat) (hr : ∀ e < (edges 6).length, f e < (edges 6).length) :
  ¬ hitsAll 6 15834 f := valid_obstruction valid4 f hr

def base5 : Nat × Weighted := (28118,[(70,1),(84,1),(196,1),(274,1),(276,1),(324,1),(336,1),(400,1),(1030,1),(1042,1),(1154,1),(1216,1),(1408,1),(2054,1),(2068,1),(2306,1),(2368,1),(2432,1),(3088,1),(3200,1),(3328,1),(8198,1),(8210,1),(8272,1),(8384,1),(8452,1),(8576,1),(10242,1),(10244,1),(10304,1),(11264,1),(16402,1),(16404,1),(16528,1),(16576,1),(16704,1),(17410,1),(17424,1),(17664,1),(18434,1),(18560,1),(24580,1),(24640,1),(24704,1),(25600,1)])
theorem valid5 : valid 6 base5 = true := by decide
theorem base_unavoidable5 (f : Nat → Nat) (hr : ∀ e < (edges 6).length, f e < (edges 6).length) :
  ¬ hitsAll 6 28118 f := valid_obstruction valid5 f hr

/-- Bit mask of the complement of the listed missing edges. The lists below
    encode P3+2K1, 2K2+K1, P6, C3+P3, C4+P2, C5+K1 respectively. -/
def complementMask (n : Nat) (missing : List (Nat × Nat)) : Nat :=
  2 ^ (edges n).length - 1 - (missing.map (fun uv => 2^(edgeIndex n uv.1 uv.2))).sum

theorem base0_semantics : base0.1 = complementMask 5 [(0,1),(1,2)] := by decide
theorem base1_semantics : base1.1 = complementMask 5 [(0,1),(2,3)] := by decide
theorem base2_semantics : base2.1 = complementMask 6 [(0,1),(1,2),(2,3),(3,4),(4,5)] := by decide
theorem base3_semantics : base3.1 = complementMask 6 [(0,1),(1,2),(0,2),(3,4),(4,5)] := by decide
theorem base4_semantics : base4.1 = complementMask 6 [(0,1),(1,2),(2,3),(0,3),(4,5)] := by decide
theorem base5_semantics : base5.1 = complementMask 6 [(0,1),(1,2),(2,3),(3,4),(0,4)] := by decide

/-- Seven-edge graph K2 join I3 on vertices 0,3 and 1,2,4. Inactive edges fix themselves. -/
def witness5 (e : Nat) : Nat := [1,2,0,2,4,0,6,1,8,3].getD e e

def hitCheck (n h : Nat) (f : Nat → Nat) : Bool :=
  (pathMasks n).all (fun p => !(containsMask h p) ||
    (List.range (edges n).length).any (fun e => e != f e && p.testBit e && p.testBit (f e)))

theorem hitCheck_sound {n h : Nat} {f : Nat → Nat} (hc : hitCheck n h f = true) : hitsAll n h f := by
  intro p hp hph
  have ht := List.all_eq_true.mp hc p hp
  simp [hph] at ht
  obtain ⟨e,he,hv⟩ := ht
  exact ⟨e,he,hv.1.1,hv.1.2,hv.2⟩

theorem witness5_hits : hitsAll 5 687 witness5 := hitCheck_sound (by decide)

theorem witness5_fixedfree_closed : ∀ e : Fin 10, (687 : Nat).testBit e.val = true →
    witness5 e.val ≠ e.val ∧ witness5 e.val < 10 ∧ (687 : Nat).testBit (witness5 e.val) = true := by decide

theorem witness5_count : ((List.range 10).filter (Nat.testBit 687)).length = 7 := by decide

/-- Integer form of the middle-edge weight lower bound. If a,b>=3 and
    c<=min(a,b), then (ab-c)/ab >= 2/3. -/
theorem middle_bound (a b c : Nat) (ha : 3 ≤ a) (_hb : 3 ≤ b) (_hca : c ≤ a) (hcb : c ≤ b) :
    2*(a*b) ≤ 3*(a*b-c) := by
  have h := Nat.mul_le_mul ha hcb
  omega

theorem middle_equality (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) (hca : c ≤ a) (hcb : c ≤ b)
    (he : 2*(a*b) = 3*(a*b-c)) : a = 3 ∧ b = 3 ∧ c = 3 := by
  have h₁ := Nat.mul_le_mul ha hcb
  have h₂ := Nat.mul_le_mul hb hca
  rw [Nat.mul_comm b a] at h₂
  have h₃ : a*b = 3*c := by omega
  have h₄ : a*b ≥ 3*b := Nat.mul_le_mul_right b ha
  have h₅ : a*b ≥ 3*a := by
    rw [Nat.mul_comm a b]
    exact Nat.mul_le_mul_right a hb
  have hbc : b = c := by omega
  have hac : a = c := by omega
  have hna : ¬ 3 < a := by
    intro hlt
    have hl := Nat.mul_lt_mul_of_pos_right hlt (by omega : 0 < b)
    omega
  omega

end P4Weights12

#print axioms P4Weights12.weighted_cover
#print axioms P4Weights12.valid_obstruction
#print axioms P4Weights12.base_unavoidable0
#print axioms P4Weights12.base_unavoidable1
#print axioms P4Weights12.base_unavoidable2
#print axioms P4Weights12.base_unavoidable3
#print axioms P4Weights12.base_unavoidable4
#print axioms P4Weights12.base_unavoidable5
#print axioms P4Weights12.base0_semantics
#print axioms P4Weights12.base1_semantics
#print axioms P4Weights12.base2_semantics
#print axioms P4Weights12.base3_semantics
#print axioms P4Weights12.base4_semantics
#print axioms P4Weights12.base5_semantics
#print axioms P4Weights12.witness5_hits
#print axioms P4Weights12.witness5_fixedfree_closed
#print axioms P4Weights12.witness5_count
#print axioms P4Weights12.middle_bound
#print axioms P4Weights12.middle_equality
