import Std

namespace OrbitAnticode77

def hit (l a : Nat) : Nat := if l <= a then 1 else 0

def hits (l : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => hit l a + hits l as

def mins : List Nat → List Nat → List Nat
  | a :: as, b :: bs => min a b :: mins as bs
  | _, _ => []

def translate : List Nat → List Nat → List Nat
  | a :: as, b :: bs => (a+b) :: translate as bs
  | _, _ => []

def layers (a : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => layers a k + hits (k+1) a

theorem hit_intersection (l a b : Nat) :
    hit l a + hit l b ≤ hit l (min a b) + 1 := by
  unfold hit
  split <;> split <;> split <;> omega

theorem hits_intersection (l : Nat) (a b : List Nat)
    (hlen : a.length = b.length) :
    hits l a + hits l b ≤ hits l (mins a b) + a.length := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [hits, mins]
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      have hh := ih ys (by simpa using hlen)
      have hc := hit_intersection l x y
      simp only [hits, mins, List.length_cons]
      omega

theorem layers_cons (x : Nat) (xs : List Nat) (k : Nat) :
    layers (x :: xs) k = min x k + layers xs k := by
  induction k with
  | zero => simp [layers]
  | succ k ih =>
    simp only [layers, hits, ih]
    unfold hit
    split <;> omega

theorem layers_le_sum (a : List Nat) (k : Nat) : layers a k ≤ a.sum := by
  induction a with
  | nil => induction k <;> simp_all [layers, hits]
  | cons x xs ih => rw [layers_cons, List.sum_cons]; omega

theorem translated_mins_sum (w a b : List Nat)
    (ha : w.length = a.length) (hb : w.length = b.length) :
    (mins (translate w a) (translate w b)).sum = w.sum + (mins a b).sum := by
  induction w generalizing a b with
  | nil => cases a <;> cases b <;> simp_all [translate, mins]
  | cons x xs ih =>
    cases a with
    | nil => simp at ha
    | cons y ys =>
      cases b with
      | nil => simp at hb
      | cons z zs =>
        have h := ih ys zs (by simpa using ha) (by simpa using hb)
        simp only [translate, mins, List.sum_cons]
        rw [h]
        omega


def crossBound (n : Nat) (p q : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => crossBound n p q k + (hits (k+1) p + hits (k+1) q - n)

theorem hits_perm (l : Nat) {p a : List Nat} (h : p.Perm a) : hits l p = hits l a := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [hits, ih]
  | swap => simp only [hits]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem cross_layers (p q a b : List Nat) (n k : Nat)
    (ha : a.length = n) (hb : b.length = n) (hp : p.Perm a) (hq : q.Perm b) :
    crossBound n p q k ≤ layers (mins a b) k := by
  induction k with
  | zero => simp [crossBound, layers]
  | succ k ih =>
    have h := hits_intersection (k+1) a b (ha.trans hb.symm)
    rw [← hits_perm (k+1) hp, ← hits_perm (k+1) hq, ha] at h
    simp only [crossBound, layers]
    omega

def starCanon : List Nat → List Nat
  | [] => []
  | a :: as => a :: as.mergeSort (fun x y => decide (x ≤ y))

def starBound (n k : Nat) : List Nat → List Nat → Nat
  | a :: as, b :: bs => min a b + crossBound n as bs k
  | _, _ => 0

theorem star_lower (a b : List Nat) (n k : Nat)
    (ha : a.length = n+1) (hb : b.length = n+1) :
    starBound n k (starCanon a) (starCanon b) ≤ (mins a b).sum := by
  cases a with
  | nil => simp at ha
  | cons x xs =>
    cases b with
    | nil => simp at hb
    | cons y ys =>
      have h := cross_layers _ _ xs ys n k (by simpa using ha) (by simpa using hb)
        (List.mergeSort_perm xs (fun x y => decide (x ≤ y)))
        (List.mergeSort_perm ys (fun x y => decide (x ≤ y)))
      have h2 := layers_le_sum (mins xs ys) k
      simp only [starBound, starCanon, mins, List.sum_cons]
      omega

def fits : List Nat → List Nat → Prop
  | [], [] => True
  | w :: ws, h :: hs => w ≤ h ∧ fits ws hs
  | _, _ => False

def residual : List Nat → List Nat → List Nat
  | w :: ws, h :: hs => (h-w) :: residual ws hs
  | _, _ => []

theorem fits_lengths {w h : List Nat} (hf : fits w h) : w.length = h.length := by
  induction w generalizing h with
  | nil => cases h <;> simp_all [fits]
  | cons x xs ih =>
    cases h with
    | nil => simp [fits] at hf
    | cons y ys =>
      have h := ih (by simpa only [fits] using hf.2)
      simp [h]

theorem residual_length {w h : List Nat} (hf : fits w h) :
    (residual w h).length = w.length := by
  induction w generalizing h with
  | nil => simp [residual]
  | cons x xs ih =>
    cases h with
    | nil => simp [fits] at hf
    | cons y ys =>
      have hf' : fits xs ys := hf.2
      simp [residual, ih hf']

theorem reconstruct {w h : List Nat} (hf : fits w h) :
    translate w (residual w h) = h := by
  induction w generalizing h with
  | nil => cases h <;> simp_all [fits, translate]
  | cons x xs ih =>
    cases h with
    | nil => simp [fits] at hf
    | cons y ys =>
      have hxy : x ≤ y := hf.1
      have hs := ih hf.2
      simp only [translate, residual, hs, List.cons.injEq, and_true]
      omega

def anticodeMember (w : List Nat) (C : List (List Nat)) (h : List Nat) : Prop :=
  fits w h ∧ starCanon (residual w h) ∈ C

theorem anticode_pair (w : List Nat) (C : List (List Nat)) (h j : List Nat) (n k : Nat)
    (hw : w.length = n+1)
    (gate : ∀ p ∈ C, ∀ q ∈ C, 10 ≤ w.sum + starBound n k p q)
    (hh : anticodeMember w C h) (hj : anticodeMember w C j) :
    10 ≤ (mins h j).sum := by
  let a := residual w h
  let b := residual w j
  have ha : a.length = w.length := residual_length hh.1
  have hb : b.length = w.length := residual_length hj.1
  have h1 := star_lower a b n k (ha.trans hw) (hb.trans hw)
  have h2 := gate _ hh.2 _ hj.2
  have h3 := translated_mins_sum w a b ha.symm hb.symm
  rw [reconstruct hh.1, reconstruct hj.1] at h3
  change 10 ≤ w.sum + starBound n k (starCanon a) (starCanon b) at h2
  omega

theorem packing_count {α : Type} (P : α → Bool) (R : α → α → Prop)
    (xs : List α) (hp : xs.Pairwise R)
    (hbad : ∀ x y, P x → P y → ¬ R x y) : xs.countP P ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := List.pairwise_cons.mp hp
    by_cases hx : P x
    · have hzero : xs.countP P = 0 := List.countP_eq_zero.mpr (fun y hy hyP => hbad x y hx hyP (h.1 y hy))
      simp [List.countP_cons_of_pos hx, hzero]
    · rw [List.countP_cons_of_neg hx]
      exact ih h.2

theorem anticode_count (w : List Nat) (C : List (List Nat)) (P : List Nat → Bool)
    (population : List (List Nat)) (n k : Nat)
    (hw : w.length = n+1)
    (gate : ∀ p ∈ C, ∀ q ∈ C, 10 ≤ w.sum + starBound n k p q)
    (hp : population.Pairwise (fun a b => (mins a b).sum < 10))
    (hP : ∀ h, P h → anticodeMember w C h) : population.countP P ≤ 1 := by
  apply packing_count P _ population hp
  intro h j hh hj hlt
  have hge := anticode_pair w C h j n k hw gate (hP h hh) (hP j hj)
  omega

-- A list of inequalities is aggregated over any finite set of centres.
def weightedCount {α β : Type} (P : α → β → Bool) (cs : List α) (x : β) : Nat :=
  cs.countP (fun c => P c x)

theorem sum_map_add_nat {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_indicator {α : Type} (xs : List α) (P : α → Bool) :
    (xs.map (fun x => if P x then 1 else 0)).sum = xs.countP P := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, List.countP_cons, ih]; omega

theorem count_transpose {α β : Type} (P : α → β → Bool) (cs : List α) (xs : List β) :
    (xs.map (weightedCount P cs)).sum = (cs.map (fun c => xs.countP (P c))).sum := by
  induction cs with
  | nil =>
    induction xs with
    | nil => rfl
    | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, weightedCount, List.countP_nil] at *
      simpa only [Nat.zero_add, List.map_nil, List.sum_nil] using ih
  | cons c cs ih =>
    have he : weightedCount P (c :: cs) = fun x => weightedCount P cs x + if P c x then 1 else 0 := by
      funext x
      simp only [weightedCount, List.countP_cons]
    rw [he, sum_map_add_nat, sum_map_indicator, ih]
    simp only [List.map_cons, List.sum_cons]
    omega

theorem orbit_count {α β : Type} (P : α → β → Bool) (cs : List α) (xs : List β)
    (h : ∀ c ∈ cs, xs.countP (P c) ≤ 1) :
    (xs.map (weightedCount P cs)).sum ≤ cs.length := by
  rw [count_transpose]
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have h1 := h c (by simp)
    have h2 := ih (fun d hd => h d (by simp [hd]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

#print axioms hits_perm
#print axioms cross_layers
#print axioms star_lower
#print axioms fits_lengths
#print axioms residual_length
#print axioms reconstruct
#print axioms anticode_pair
#print axioms packing_count
#print axioms anticode_count
#print axioms count_transpose
#print axioms orbit_count
end OrbitAnticode77
