import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace P4SupersaturationCritic

theorem weightBound (k S a b w : Nat) (ha : k ≤ a) (hb : k ≤ b)
    (hw : a*b*w = S) : k*k*w ≤ S := by
  calc
    k*k*w ≤ a*b*w := Nat.mul_le_mul_right w (Nat.mul_le_mul ha hb)
    _ = S := hw

-- A low-degree endpoint with one noncommon neighbor, or with the
-- forbidden closing-triangle endpoint charged to the pair load.
theorem lowBound (k S w L c : Nat)
    (hw : k*k*w ≤ S) (hL : k*L ≤ 2*S) (hc : c+1 ≤ k) :
    k*k*(L+c*w)+S ≤ 3*k*S := by
  have h1 : k*(k*L) ≤ k*(2*S) := Nat.mul_le_mul_left k hL
  have h3 : c*(k*k*w) + S ≤ k*S := by
    have h : c*(k*k*w) ≤ c*S := Nat.mul_le_mul_left c hw
    have h' : (c+1)*S ≤ k*S := Nat.mul_le_mul_right S hc
    rw [Nat.add_mul, Nat.one_mul] at h'
    omega
  calc
    k*k*(L+c*w)+S = k*(k*L) + (c*(k*k*w)+S) := by
      simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm, Nat.add_assoc]
    _ ≤ k*(2*S)+k*S := Nat.add_le_add h1 h3
    _ = 3*k*S := by
      rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc 2 k S, ← Nat.succ_mul]
      rw [Nat.mul_assoc]

theorem highBound (k S L cw : Nat) (hk : 3 ≤ k)
    (hL : (k+1)*L ≤ 2*S) (hC : (k+1)*cw ≤ S) :
    k*k*(L+cw)+S ≤ 3*k*S := by
  have hsum : (k+1)*(L+cw) ≤ 3*S := by
    rw [Nat.mul_add]
    omega
  have hmul := Nat.mul_le_mul_left (k*k) hsum
  have hk1 : k+1 ≤ 3*k := by omega
  have hs := Nat.mul_le_mul_right S hk1
  have hcomb := Nat.add_le_add hmul hs
  have hleft : k*k*((k+1)*(L+cw))+(k+1)*S = (k+1)*(k*k*(L+cw)+S) := by
    simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm]
    omega
  rw [hleft] at hcomb
  have hright : k*k*(3*S)+3*k*S = (k+1)*(3*k*S) := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm, Nat.add_comm]
  rw [hright] at hcomb
  exact Nat.le_of_mul_le_mul_left hcomb (by omega)

theorem coefficientIdentity (k : Nat) (hk : 3 ≤ k) :
    (k*(k-3)+1)+3*k = k*k+1 := by
  have h : k-3+3=k := by omega
  have h' := congrArg (fun x => k*x) h
  rw [Nat.mul_add, Nat.mul_comm k 3] at h'
  omega

theorem generalGap (k S a b c w M L : Nat) (hk : 3 ≤ k)
    (ha : k ≤ a) (hb : k ≤ b) (hca : c ≤ a) (hcb : c ≤ b)
    (hw : a*b*w = S) (hM : M+c*w = S)
    (hL : k*L ≤ 2*S)
    (hH : k+1 ≤ a → k+1 ≤ b → (k+1)*L ≤ 2*S)
    (hT : (a = k ∨ b = k) → c = k → k*(L+w) ≤ 2*S) :
    k*k*L + (k*(k-3)+1)*S ≤ k*k*M := by
  have hW := weightBound k S a b w ha hb hw
  have hmain : k*k*(L+c*w)+S ≤ 3*k*S := by
    by_cases hhigh : k+1 ≤ a ∧ k+1 ≤ b
    · have hC : (k+1)*(c*w) ≤ S := by
        calc
          (k+1)*(c*w) = ((k+1)*c)*w := by rw [Nat.mul_assoc]
          _ ≤ (a*b)*w := Nat.mul_le_mul_right w (Nat.mul_le_mul hhigh.1 hcb)
          _ = S := hw
      exact highBound k S L (c*w) hk (hH hhigh.1 hhigh.2) hC
    · have hlo : a = k ∨ b = k := by omega
      have hc : c ≤ k := by rcases hlo with rfl | rfl <;> assumption
      by_cases hck : c = k
      · have ht := hT hlo hck
        have hl := lowBound k S w (L+w) (k-1) hW ht (by omega)
        have hcw : (k-1)*w+w=k*w := by
          rw [← Nat.succ_mul]; congr 1; omega
        subst c
        rw [Nat.add_assoc, Nat.add_comm w ((k-1)*w), hcw] at hl
        exact hl
      · exact lowBound k S w L c hW hL (by omega)
  have heq := coefficientIdentity k hk
  have hc := congrArg (fun x => x*S) heq
  simp only [Nat.add_mul, Nat.one_mul] at hc
  have hmass := congrArg (fun x => (k*k)*x) hM
  rw [Nat.mul_add] at hmass
  rw [Nat.mul_add] at hmain
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- The following lemmas prove the covering step for an arbitrary finite
-- incidence system, not a sampled graph or a bounded order.

theorem sum_le_map {A : Type} (xs : List A) (f g : A → Nat)
    (h : ∀ a ∈ xs, f a ≤ g a) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem member_le_sum {A : Type} (xs : List A) (f : A → Nat) (a : A) (h : a ∈ xs) :
    f a ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp at h
  | cons b xs ih =>
    simp only [List.map_cons, List.sum_cons]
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
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_mul_map {A : Type} (as : List A) (f : A → Nat) (k : Nat) :
    (as.map (fun a => k*f a)).sum = k*(as.map f).sum := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih, Nat.mul_add]

theorem sum_const_map {A : Type} (as : List A) (k : Nat) :
    (as.map (fun _ => k)).sum = as.length*k := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem transpose {A B : Type} (as : List A) (bs : List B) (v : A → B → Nat) :
    (as.map (fun a => (bs.map (v a)).sum)).sum =
      (bs.map (fun b => (as.map (fun a => v a b)).sum)).sum := by
  induction as with
  | nil => simp only [List.map_nil, List.sum_nil]; exact (sum_zero_map bs).symm
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    exact (sum_add_map bs (v a) (fun b => (as.map (fun a => v a b)).sum)).symm

theorem sum_delta {E : Type} [DecidableEq E] (es : List E) (x : E) (w : Nat)
    (hn : es.Nodup) (hx : x ∈ es) :
    (es.map (fun e => if e = x then w else 0)).sum = w := by
  induction es with
  | nil => simp at hx
  | cons e es ih =>
    have hn' := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with he | htail
    · subst e
      have hz : (es.map (fun e => if e = x then w else 0)) = es.map (fun _ => 0) := by
        apply List.map_congr_left
        intro y hy
        have hy' : y ≠ x := by intro hh; subst y; exact hn'.1 hy
        simp [hy']
      simp [hz, sum_zero_map]
    · have he : e ≠ x := by intro hh; exact hn'.1 (hh.symm ▸ htail)
      simp [he, ih hn'.2 htail]

variable {E P : Type} [DecidableEq E]

def middleMass (ps : List P) (mid : P → E) (w : E → Nat) (e : E) : Nat :=
  (ps.map (fun p => if e = mid p then w (mid p) else 0)).sum

def pairValue (mid : P → E) (w : E → Nat) (inc : P → E → Bool)
    (e g : E) (p : P) : Nat :=
  if e ≠ g ∧ inc p e = true ∧ inc p g = true then w (mid p) else 0

def pairLoad (ps : List P) (mid : P → E) (w : E → Nat) (inc : P → E → Bool)
    (e g : E) : Nat := (ps.map (pairValue mid w inc e g)).sum

def freePath (es : List E) (inc : P → E → Bool) (f : E → E) (p : P) : Bool :=
  !(es.any (fun e => decide (e ≠ f e) && inc p e && inc p (f e)))

theorem middleMass_partition (es : List E) (ps : List P) (mid : P → E) (w : E → Nat)
    (hn : es.Nodup) (hm : ∀ p ∈ ps, mid p ∈ es) :
    (es.map (middleMass ps mid w)).sum = (ps.map (fun p => w (mid p))).sum := by
  unfold middleMass
  rw [transpose es ps (fun e p => if e = mid p then w (mid p) else 0)]
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  exact sum_delta es (mid p) (w (mid p)) hn (hm p hp)

theorem cover_or_free (es : List E) (ps : List P) (mid : P → E) (w : E → Nat)
    (inc : P → E → Bool) (f : E → E) :
    (ps.map (fun p => w (mid p))).sum ≤
      (es.map (fun e => pairLoad ps mid w inc e (f e))).sum +
      (ps.map (fun p => if freePath es inc f p then w (mid p) else 0)).sum := by
  have h := sum_le_map ps (fun p => w (mid p))
    (fun p => (es.map (fun e => pairValue mid w inc e (f e) p)).sum +
      if freePath es inc f p then w (mid p) else 0) (by
    intro p hp
    by_cases hf : freePath es inc f p = true
    · simp [hf]
    · have hn : (es.any (fun e => decide (e ≠ f e) && inc p e && inc p (f e))) = true := by
        cases hh : es.any (fun e => decide (e ≠ f e) && inc p e && inc p (f e))
        · exfalso
          apply hf
          simp only [freePath, hh, Bool.not_false]
        · rfl
      obtain ⟨e,he,hv⟩ := List.any_eq_true.mp hn
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
      have ht := member_le_sum es (fun e => pairValue mid w inc e (f e) p) e he
      have hw : w (mid p) ≤ (es.map (fun e => pairValue mid w inc e (f e) p)).sum := by
        simpa [pairValue, hv.1.1, hv.1.2, hv.2] using ht
      exact Nat.le_trans hw (Nat.le_add_right _ _))
  rw [sum_add_map, ← transpose es ps (fun e p => pairValue mid w inc e (f e) p)] at h
  exact h

theorem weight_of_free (es : List E) (ps : List P) (mid : P → E) (w : E → Nat)
    (inc : P → E → Bool) (f : E → E) (Q S : Nat)
    (hw : ∀ p ∈ ps, Q*w (mid p) ≤ S) :
    Q*(ps.map (fun p => if freePath es inc f p then w (mid p) else 0)).sum ≤
      (ps.filter (freePath es inc f)).length*S := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := hw p (by simp)
    have ht := ih (fun q hq => hw q (by simp [hq]))
    cases hf : freePath es inc f p <;>
      simp [hf, Nat.mul_add, Nat.add_mul] at * <;> omega

/-- Universal quantitative incidence-cover theorem. There are at least B
free paths per edge when the middle-edge mass exceeds its chosen pair
load by B*S/Q, and each individual path weighs at most S/Q. -/
theorem free_ge_edges (es : List E) (ps : List P) (mid : P → E) (w : E → Nat)
    (inc : P → E → Bool) (f : E → E) (Q B S : Nat) (hS : 0 < S)
    (hn : es.Nodup) (hm : ∀ p ∈ ps, mid p ∈ es)
    (hw : ∀ p ∈ ps, Q*w (mid p) ≤ S)
    (hgap : ∀ e ∈ es, Q*pairLoad ps mid w inc e (f e) + B*S ≤ Q*middleMass ps mid w e) :
    B*es.length ≤ (ps.filter (freePath es inc f)).length := by
  have hp := middleMass_partition es ps mid w hn hm
  have hc := cover_or_free es ps mid w inc f
  have hcQ := Nat.mul_le_mul_left Q hc
  rw [Nat.mul_add] at hcQ
  have hf := weight_of_free es ps mid w inc f Q S hw
  have hs := sum_le_map es
    (fun e => Q*pairLoad ps mid w inc e (f e) + B*S)
    (fun e => Q*middleMass ps mid w e) hgap
  rw [sum_add_map, sum_mul_map, sum_const_map, sum_mul_map, hp] at hs
  have hprod : es.length*(B*S) ≤ (ps.filter (freePath es inc f)).length*S := by omega
  rw [← Nat.mul_assoc, Nat.mul_comm es.length B] at hprod
  exact Nat.le_of_mul_le_mul_right hprod hS

/-- Composed arithmetic and counting proof: under the local graph count
identities and pair-load bounds, an arbitrary map leaves at least
(k(k-3)+1) free paths per edge for every integer k>=3. The graph-to-local-
counts bridge is supplied in the written proof; no graph assumptions are
smuggled into the Lean environment as axioms. -/
theorem quantitative_obstruction (es : List E) (ps : List P) (mid : P → E)
    (w a b c : E → Nat) (inc : P → E → Bool) (f : E → E) (k S : Nat)
    (hk : 3 ≤ k) (hS : 0 < S) (hn : es.Nodup) (hm : ∀ p ∈ ps, mid p ∈ es)
    (ha : ∀ e ∈ es, k ≤ a e) (hb : ∀ e ∈ es, k ≤ b e)
    (hca : ∀ e ∈ es, c e ≤ a e) (hcb : ∀ e ∈ es, c e ≤ b e)
    (hw : ∀ e ∈ es, a e*b e*w e = S)
    (hM : ∀ e ∈ es, middleMass ps mid w e + c e*w e = S)
    (hL : ∀ e ∈ es, k*pairLoad ps mid w inc e (f e) ≤ 2*S)
    (hH : ∀ e ∈ es, k+1 ≤ a e → k+1 ≤ b e → (k+1)*pairLoad ps mid w inc e (f e) ≤ 2*S)
    (hT : ∀ e ∈ es, (a e = k ∨ b e = k) → c e = k →
      k*(pairLoad ps mid w inc e (f e)+w e) ≤ 2*S) :
    (k*(k-3)+1)*es.length ≤ (ps.filter (freePath es inc f)).length := by
  apply free_ge_edges es ps mid w inc f (k*k) (k*(k-3)+1) S hS hn hm
  · intro p hp
    exact weightBound k S (a (mid p)) (b (mid p)) (w (mid p))
      (ha (mid p) (hm p hp)) (hb (mid p) (hm p hp)) (hw (mid p) (hm p hp))
  · intro e he
    exact generalGap k S (a e) (b e) (c e) (w e) (middleMass ps mid w e)
      (pairLoad ps mid w inc e (f e)) hk (ha e he) (hb e he) (hca e he) (hcb e he)
      (hw e he) (hM e he) (hL e he) (hH e he) (hT e he)

end P4SupersaturationCritic

#print axioms P4SupersaturationCritic.weightBound
#print axioms P4SupersaturationCritic.generalGap
#print axioms P4SupersaturationCritic.middleMass_partition
#print axioms P4SupersaturationCritic.cover_or_free
#print axioms P4SupersaturationCritic.weight_of_free
#print axioms P4SupersaturationCritic.free_ge_edges
#print axioms P4SupersaturationCritic.quantitative_obstruction
