import Std

namespace MeteredN26Audit80

-- A scan of preference sites in ascending order on the reversed street.
-- none = occupied, some x = vacant and successful successor has score x.
def lastScore (init : Int) : List (Option Int) → Int
  | [] => init
  | none :: xs => lastScore init xs
  | some x :: xs => lastScore x xs

def sweep (init : Int) : List (Option Int) → Int
  | [] => 0
  | none :: xs => init + sweep init xs
  | some x :: xs => x + sweep x xs

theorem sweep_append (v : Int) (xs ys : List (Option Int)) :
    sweep v (xs ++ ys) = sweep v xs + sweep (lastScore v xs) ys := by
  induction xs generalizing v with
  | nil => simp [sweep, lastScore]
  | cons a xs ih =>
    cases a with
    | none => simp [sweep, lastScore, ih, Int.add_assoc]
    | some x => simp [sweep, lastScore, ih, Int.add_assoc]

theorem last_append (v : Int) (xs ys : List (Option Int)) :
    lastScore v (xs ++ ys) = lastScore (lastScore v xs) ys := by
  induction xs generalizing v with
  | nil => simp [lastScore]
  | cons a xs ih => cases a <;> simp [lastScore, ih]

def paint (f : Int) : List Bool → List (Option Int)
  | [] => []
  | true :: bs => none :: paint f bs
  | false :: bs => some f :: paint f bs

def leadingOccupied : List Bool → Nat
  | [] => 0
  | true :: bs => 1 + leadingOccupied bs
  | false :: _ => 0

def occupiedCount (bs : List Bool) : Nat := bs.countP id

theorem leading_le_occupied (bs : List Bool) :
    leadingOccupied bs ≤ occupiedCount bs := by
  induction bs with
  | nil => simp [leadingOccupied, occupiedCount]
  | cons b bs ih => cases b <;> simp [leadingOccupied, occupiedCount] at * <;> omega

theorem paint_same (f : Int) (bs : List Bool) :
    sweep f (paint f bs) = (bs.length : Int) * f := by
  induction bs with
  | nil => simp [paint, sweep]
  | cons b bs ih =>
    cases b <;> simp [paint, sweep, ih, Int.natCast_succ, Int.add_mul] <;> omega

theorem hidden_affine (v f : Int) (bs : List Bool) :
    sweep v (paint f bs) = (bs.length : Int) * f + (leadingOccupied bs : Int) * (v-f) := by
  induction bs with
  | nil => simp [paint, sweep, leadingOccupied]
  | cons b bs ih =>
    cases b with
    | false => simp [paint, sweep, paint_same, leadingOccupied, Int.natCast_succ, Int.add_mul] <;> omega
    | true => simp [paint, sweep, ih, leadingOccupied, Int.natCast_succ, Int.add_mul] <;> omega

theorem affine_lower (z slope : Int) (h r : Nat) (hr : r ≤ h) :
    z + (h : Int) * min 0 slope ≤ z + (r : Int) * slope := by
  by_cases hs : 0 ≤ slope
  · rw [Int.min_eq_left hs, Int.mul_zero]
    have hp : 0 ≤ (r : Int) * slope := Int.mul_nonneg (by omega) hs
    omega
  · have hs' : slope ≤ 0 := by omega
    rw [Int.min_eq_right hs']
    have h' : (r : Int) ≤ (h : Int) := by omega
    have hp := Int.mul_le_mul_of_nonpos_right h' hs'
    omega

theorem affine_attainment (z slope : Int) (h : Nat) :
    ∃ r : Nat, r ≤ h ∧ z + (h : Int) * min 0 slope = z + (r : Int) * slope := by
  by_cases hs : 0 ≤ slope
  · exact ⟨0, by omega, by simp [Int.min_eq_left hs]⟩
  · exact ⟨h, by omega, by rw [Int.min_eq_right (by omega : slope ≤ 0)]⟩

-- Every possible leading run is realized by a single literal completion.
def completion (G h r : Nat) : List Bool :=
  List.replicate r true ++ (false :: (List.replicate (G-h-1) false ++ List.replicate (h-r) true))

theorem leading_replicate_true (r : Nat) (bs : List Bool) :
    leadingOccupied (List.replicate r true ++ bs) = r + leadingOccupied bs := by
  induction r with
  | zero => simp
  | succ r ih => simp [List.replicate_succ, leadingOccupied, ih] <;> omega

theorem completion_exact (G h r : Nat) (hg : h < G) (hr : r ≤ h) :
    (completion G h r).length = G ∧ occupiedCount (completion G h r) = h ∧
    leadingOccupied (completion G h r) = r := by
  simp [completion, occupiedCount, List.countP_append, List.countP_replicate,
    leading_replicate_true, leadingOccupied] <;> omega

theorem hidden_common_minimum (v f : Int) (G h : Nat) (hg : h < G) :
    (∀ bs : List Bool, bs.length = G → occupiedCount bs = h →
       (G : Int)*f + (h : Int)*min 0 (v-f) ≤ sweep v (paint f bs)) ∧
    (∃ bs : List Bool, bs.length = G ∧ occupiedCount bs = h ∧
       sweep v (paint f bs) = (G : Int)*f + (h : Int)*min 0 (v-f)) := by
  constructor
  · intro bs hlen hcount
    rw [hidden_affine, hlen]
    apply affine_lower
    simpa [hcount] using leading_le_occupied bs
  · obtain ⟨r, hr, he⟩ := affine_attainment ((G : Int)*f) (v-f) h
    obtain ⟨hlen, hcount, hlead⟩ := completion_exact G h r hg hr
    exact ⟨completion G h r, hlen, hcount, by rw [hidden_affine, hlen, hlead, he]⟩

-- Removing one visible vacancy changes its whole preference interval.
theorem sweep_blocked (v : Int) (g : Nat) :
    sweep v (List.replicate g none) = (g : Int)*v := by
  induction g with
  | zero => simp [sweep]
  | succ g ih => simp [List.replicate_succ, sweep, ih, Int.natCast_succ, Int.add_mul] <;> omega

theorem last_blocked (v : Int) (g : Nat) :
    lastScore v (List.replicate g none) = v := by
  induction g with
  | zero => simp [lastScore]
  | succ g ih => simp [List.replicate_succ, lastScore, ih]

theorem interior_vacancy_removal (init w next : Int) (g : Nat)
    (pre post : List (Option Int)) :
    sweep init (pre ++ (none :: List.replicate g none) ++ some next :: post) =
      sweep init (pre ++ (some w :: List.replicate g none) ++ some next :: post) +
      ((g : Int)+1) * (lastScore init pre - w) := by
  simp only [sweep_append, sweep, sweep_blocked]
  simp [Int.add_mul, Int.mul_sub] <;> omega

theorem final_vacancy_removal (init w f : Int) (g : Nat)
    (pre : List (Option Int)) (bs : List Bool) :
    sweep init (pre ++ (none :: List.replicate g none) ++ paint f bs) =
      sweep init (pre ++ (some w :: List.replicate g none) ++ paint f bs) +
      ((g : Int)+1+(leadingOccupied bs : Int)) * (lastScore init pre - w) := by
  simp only [sweep_append, last_append, sweep, lastScore, sweep_blocked, last_blocked, hidden_affine]
  simp [Int.add_mul, Int.mul_sub] <;> omega

-- The exact common completion for the final visible vacancy uses the
-- combined slope; taking separate minima would not prove equality.
theorem final_vacancy_common_minimum (init w f : Int) (g G h : Nat)
    (pre : List (Option Int)) (hg : h < G) :
    let v := lastScore init pre
    let z := sweep init pre + ((g : Int)+1)*w + (G : Int)*f
    let d := v-w
    let minrow := z + ((g : Int)+1)*d + (h : Int)*min 0 (w-f+d)
    (∀ bs : List Bool, bs.length=G → occupiedCount bs=h →
      minrow ≤ sweep init (pre ++ (none :: List.replicate g none) ++ paint f bs)) ∧
    (∃ bs : List Bool, bs.length=G ∧ occupiedCount bs=h ∧
      sweep init (pre ++ (none :: List.replicate g none) ++ paint f bs)=minrow) := by
  dsimp only
  have he : ∀ bs : List Bool, bs.length = G →
      sweep init (pre ++ (none :: List.replicate g none) ++ paint f bs) =
      sweep init pre + ((g : Int)+1)*w + (G : Int)*f +
      ((g : Int)+1)*(lastScore init pre-w) +
      (leadingOccupied bs : Int)*(w-f+(lastScore init pre-w)) := by
    intro bs hlen
    simp only [sweep_append, last_append, sweep, lastScore, sweep_blocked, last_blocked, hidden_affine, hlen]
    simp [Int.add_mul, Int.mul_sub, Int.mul_add] <;> omega
  constructor
  · intro bs hlen hcount
    rw [he bs hlen]
    apply affine_lower
    simpa [hcount] using leading_le_occupied bs
  · obtain ⟨r, hr, hval⟩ := affine_attainment
      (sweep init pre + ((g : Int)+1)*w + (G : Int)*f + ((g : Int)+1)*(lastScore init pre-w))
      (w-f+(lastScore init pre-w)) h
    obtain ⟨hlen,hcount,hlead⟩ := completion_exact G h r hg hr
    exact ⟨completion G h r, hlen, hcount, by rw [he _ hlen, hlead, hval]⟩

#print axioms sweep_append
#print axioms hidden_affine
#print axioms hidden_common_minimum
#print axioms interior_vacancy_removal
#print axioms final_vacancy_removal
#print axioms final_vacancy_common_minimum

-- Literal greatest-free-site parking, before oldest release.
def parkSite (q : List Nat) : Nat → Option Nat
  | 0 => if 0 ∈ q then none else some 0
  | a+1 => if a+1 ∈ q then parkSite q a else some (a+1)

theorem parkSite_correct (q : List Nat) (a x : Nat) (h : parkSite q a = some x) :
    x ≤ a ∧ x ∉ q ∧ ∀ y, x < y → y ≤ a → y ∈ q := by
  induction a with
  | zero =>
    by_cases h0 : 0 ∈ q
    · simp [parkSite, h0] at h
    · simp [parkSite, h0] at h
      subst x
      exact ⟨by omega, h0, by omega⟩
  | succ a ih =>
    by_cases ha : a+1 ∈ q
    · have h' : parkSite q a = some x := by simpa [parkSite, ha] using h
      obtain ⟨hx, hfree, hmax⟩ := ih h'
      refine ⟨by omega, hfree, ?_⟩
      intro y hxy hya
      by_cases hy : y=a+1
      · simpa [hy] using ha
      · exact hmax y hxy (by omega)
    · have hx : a+1=x := by simpa [parkSite, ha] using h
      subst x
      exact ⟨by omega, ha, by omega⟩

theorem parkSite_none (q : List Nat) (a : Nat) :
    parkSite q a = none ↔ ∀ y, y ≤ a → y ∈ q := by
  induction a with
  | zero =>
    by_cases h0 : 0 ∈ q
    · simp [parkSite, h0]
    · simp [parkSite, h0]
  | succ a ih =>
    by_cases ha : a+1 ∈ q
    · rw [parkSite, ite_eq_left ha, ih]
      constructor
      · intro h y hy
        by_cases hy' : y=a+1
        · simpa [hy'] using ha
        · exact h y (by omega)
      · intro h y hy
        exact h y (by omega)
    · rw [parkSite, ite_eq_right ha]
      constructor
      · simp
      · intro h
        exact False.elim (ha (h (a+1) (by omega)))

def advance (t : Nat) (q : List Nat) (x : Nat) : List Nat :=
  if q.length < t then q ++ [x] else q.drop 1 ++ [x]

def successors (n t : Nat) (q : List Nat) : List (List Nat) :=
  (List.range n).filterMap (fun a => (parkSite q a).map (advance t q))

def siteCell (q : List Nat) (w : Nat → Int) (a : Nat) : Option Int :=
  if a ∈ q then none else some (w a)

def preferenceScore (q : List Nat) (w : Nat → Int) (a : Nat) : Int :=
  ((parkSite q a).map w).getD 0

def lastPreferenceScore (q : List Nat) (w : Nat → Int) : Nat → Int
  | 0 => 0
  | a+1 => preferenceScore q w a

theorem last_literal (q : List Nat) (w : Nat → Int) (n : Nat) :
    lastScore 0 ((List.range n).map (siteCell q w)) = lastPreferenceScore q w n := by
  induction n with
  | zero => simp [lastScore, lastPreferenceScore]
  | succ n ih =>
    rw [List.range_succ, List.map_append, last_append, ih]
    cases n with
    | zero =>
      by_cases h : 0 ∈ q <;> simp [siteCell, h, lastScore, lastPreferenceScore, preferenceScore, parkSite]
    | succ n =>
      by_cases h : n+1 ∈ q <;> simp [siteCell, h, lastScore, lastPreferenceScore, preferenceScore, parkSite]

theorem sweep_literal (q : List Nat) (w : Nat → Int) (n : Nat) :
    sweep 0 ((List.range n).map (siteCell q w)) =
      ((List.range n).map (preferenceScore q w)).sum := by
  induction n with
  | zero => simp [sweep]
  | succ n ih =>
    simp only [List.range_succ, List.map_append, List.map_cons, List.map_nil, sweep_append,
      ih, last_literal, List.sum_append, List.sum_cons, List.sum_nil, Int.add_zero]
    congr 1
    cases n with
    | zero =>
      by_cases h : 0 ∈ q <;> simp [siteCell, h, sweep, lastPreferenceScore, preferenceScore, parkSite]
    | succ n =>
      by_cases h : n+1 ∈ q <;> simp [siteCell, h, sweep, lastPreferenceScore, preferenceScore, parkSite]

-- A successful preference is represented once, including multiplicity of
-- equal next queues. This is a linear nonnegative transfer on arbitrary scores.
def sumScores {S : Type} (f : S → Int) : List S → Int
  | [] => 0
  | x :: xs => f x + sumScores f xs

theorem sum_mono {S : Type} (f g : S → Int) (xs : List S)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumScores f xs ≤ sumScores g xs := by
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumScores]
    omega

theorem sum_scale {S : Type} (f : S → Int) (c : Int) (xs : List S) :
    sumScores (fun x => c*f x) xs = c*sumScores f xs := by
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih => simp [sumScores, ih, Int.mul_add]

theorem sum_append {S : Type} (f : S → Int) (xs ys : List S) :
    sumScores f (xs++ys) = sumScores f xs + sumScores f ys := by
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih => simp [sumScores, ih, Int.add_assoc]

theorem sum_filterMap {A S : Type} (g : A → Option S) (f : S → Int) (xs : List A) :
    sumScores f (xs.filterMap g) = (xs.map (fun x => ((g x).map f).getD 0)).sum := by
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih =>
    cases hx : g x <;> simp [hx, sumScores, ih]

theorem literal_row (n t : Nat) (q : List Nat) (f : List Nat → Int) :
    sumScores f (successors n t q) =
      sweep 0 ((List.range n).map (siteCell q (fun x => f (advance t q x)))) := by
  rw [successors, sum_filterMap, sweep_literal]
  congr 1
  apply List.map_congr_left
  intro a _
  unfold preferenceScore
  cases parkSite q a <;> rfl

theorem successor_length (n t : Nat) (ht : 0<t) (q q' : List Nat)
    (hq : q.length ≤ t) (hm : q' ∈ successors n t q) :
    q'.length = min t (q.length+1) := by
  rw [successors, List.mem_filterMap] at hm
  obtain ⟨a, _, ha⟩ := hm
  cases hp : parkSite q a with
  | none => simp [hp] at ha
  | some x =>
    simp only [hp, Option.map_some, Option.some.injEq] at ha
    subst q'
    by_cases h : q.length < t
    · simp [advance, h, Nat.min_eq_right (by omega : q.length+1≤t)]
    · have heq : q.length=t := by omega
      simp [advance, heq, Nat.min_eq_left (by omega : t≤t+1)]
      omega

def walks {S : Type} (succ : S → List S) : Nat → S → List S
  | 0, q => [q]
  | k+1, q => (succ q).flatMap (walks succ k)

theorem walks_length (n t : Nat) (ht : 0<t) (k : Nat) (q q' : List Nat)
    (hq : q.length≤t) (hm : q' ∈ walks (successors n t) k q) :
    q'.length = min t (q.length+k) := by
  induction k generalizing q with
  | zero =>
    simp [walks] at hm
    subst q'
    simp [Nat.min_eq_right hq]
  | succ k ih =>
    rw [walks, List.mem_flatMap] at hm
    obtain ⟨p,hp,hp'⟩ := hm
    have hl := successor_length n t ht q p hq hp
    have hpt : p.length≤t := by omega
    rw [ih p hpt hp', hl]
    omega

def transfer {S : Type} (succ : S → List S) (f : S → Int) (q : S) : Int :=
  sumScores f (succ q)

def iterate {S : Type} (succ : S → List S) : Nat → (S → Int) → S → Int
  | 0, f => f
  | k+1, f => transfer succ (iterate succ k f)

theorem sum_flatMap {S : Type} (f : S → Int) (g : S → List S) (xs : List S) :
    sumScores f (xs.flatMap g) = sumScores (fun x => sumScores f (g x)) xs := by
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih => simp [List.flatMap_cons, sum_append, ih, sumScores]

theorem iterate_walks {S : Type} (succ : S → List S) (k : Nat) (f : S → Int) (q : S) :
    iterate succ k f q = sumScores f (walks succ k q) := by
  induction k generalizing q with
  | zero => simp [iterate, walks, sumScores]
  | succ k ih =>
    simp only [iterate, transfer, walks, sum_flatMap]
    have he : iterate succ k f = fun x => sumScores f (walks succ k x) := funext ih
    rw [he]

theorem iterate_add {S : Type} (succ : S → List S) (j k : Nat) (f : S → Int) (q : S) :
    iterate succ (j+k) f q = iterate succ j (iterate succ k f) q := by
  induction j generalizing q with
  | zero => simp [iterate]
  | succ j ih =>
    rw [Nat.succ_add, iterate, iterate]
    have he : iterate succ (j+k) f = iterate succ j (iterate succ k f) := funext ih
    rw [he]

theorem iterate_scale {S : Type} (succ : S → List S) (k : Nat) (f : S → Int) (c : Int) (q : S) :
    iterate succ k (fun x => c*f x) q = c*iterate succ k f q := by
  rw [iterate_walks, iterate_walks, sum_scale]

theorem iterate_mono {S : Type} (succ : S → List S) (k : Nat) (f g : S → Int)
    (h : ∀ x, f x≤g x) (q : S) : iterate succ k f q ≤ iterate succ k g q := by
  rw [iterate_walks, iterate_walks]
  exact sum_mono f g _ (fun x _ => h x)

theorem count_successes {S : Type} (succ : S → List S) (k : Nat) (q : S) :
    iterate succ k (fun _ => 1) q = ((walks succ k q).length : Int) := by
  rw [iterate_walks]
  generalize walks succ k q = xs
  induction xs with
  | nil => simp [sumScores]
  | cons x xs ih => simp [sumScores, ih, Int.natCast_succ, Int.add_comm]

-- Exact clearing of a rational subeigenvalue a/b, valid for either score sign.
theorem full_rate_transport {S : Type} (succ : S → List S) (Full : S → Prop)
    (closed : ∀ q, Full q → ∀ p ∈ succ q, Full p)
    (v : S → Int) (a b : Int) (ha : 0<a) (hb : 0<b)
    (rate : ∀ q, Full q → a*v q ≤ b*transfer succ v q)
    (k : Nat) (q : S) (hq : Full q) :
    a^k*v q ≤ b^k*iterate succ k v q := by
  induction k generalizing q with
  | zero => simp [iterate]
  | succ k ih =>
    have hp : ∀ p ∈ succ q, a^k*v p ≤ b^k*iterate succ k v p :=
      fun p hp => ih p (closed q hq p hp)
    have hs := sum_mono (fun p => a^k*v p) (fun p => b^k*iterate succ k v p) (succ q) hp
    rw [sum_scale, sum_scale] at hs
    have h1 := Int.mul_le_mul_of_nonneg_left hs (by omega : 0≤b)
    have h2 := Int.mul_le_mul_of_nonneg_left (rate q hq) (Int.pow_nonneg (by omega : 0≤a) : 0≤a^k)
    simp only [iterate, transfer, Int.pow_succ] at *
    calc
      a^k*a*v q = a^k*(a*v q) := by ac_rfl
      _ ≤ a^k*(b*sumScores v (succ q)) := h2
      _ = b*(a^k*sumScores v (succ q)) := by ac_rfl
      _ ≤ b*(b^k*sumScores (iterate succ k v) (succ q)) := h1
      _ = b^k*b*sumScores (iterate succ k v) (succ q) := by ac_rfl

#print axioms parkSite_correct
#print axioms parkSite_none
#print axioms literal_row
#print axioms walks_length
#print axioms count_successes
#print axioms full_rate_transport

-- Exactly the valid literal queue domain used by the native certificate.
def Valid (n t : Nat) (q : List Nat) : Prop :=
  q.Nodup ∧ (∀ x ∈ q, x<n) ∧ q.length≤t

theorem append_fresh_nodup (q : List Nat) (x : Nat) (hn : q.Nodup) (hf : x∉q) :
    (q++[x]).Nodup := by
  rw [List.nodup_append]
  refine ⟨hn, by simp, ?_⟩
  intro a ha b hb
  simp at hb
  subst b
  intro he
  exact hf (he ▸ ha)

theorem successor_valid (n t : Nat) (ht : 0<t) (q : List Nat) (hq : Valid n t q)
    (p : List Nat) (hp : p ∈ successors n t q) : Valid n t p := by
  have hlen := successor_length n t ht q p hq.2.2 hp
  rw [successors, List.mem_filterMap] at hp
  obtain ⟨a, ha, hp⟩ := hp
  have han : a<n := List.mem_range.mp ha
  cases hs : parkSite q a with
  | none => simp [hs] at hp
  | some x =>
    obtain ⟨hxa, hxf, _⟩ := parkSite_correct q a x hs
    simp only [hs, Option.map_some, Option.some.injEq] at hp
    subst p
    refine ⟨?_, ?_, by omega⟩
    · unfold advance
      split
      · exact append_fresh_nodup q x hq.1 hxf
      · exact append_fresh_nodup (q.drop 1) x (List.Nodup.sublist (List.drop_sublist 1 q) hq.1)
          (fun hm => hxf (List.mem_of_mem_drop hm))
    · intro y hy
      unfold advance at hy
      split at hy
      · rw [List.mem_append] at hy
        rcases hy with hy|hy
        · exact hq.2.1 y hy
        · simp at hy
          omega
      · rw [List.mem_append] at hy
        rcases hy with hy|hy
        · exact hq.2.1 y (List.mem_of_mem_drop hy)
        · simp at hy
          omega

theorem walks_closed {S : Type} (succ : S → List S) (V : S → Prop)
    (closed : ∀ q, V q → ∀ p ∈ succ q, V p) (k : Nat) (q : S) (hq : V q) :
    ∀ p ∈ walks succ k q, V p := by
  induction k generalizing q with
  | zero =>
    intro p hp
    simp [walks] at hp
    subst p
    exact hq
  | succ k ih =>
    intro p hp
    rw [walks, List.mem_flatMap] at hp
    obtain ⟨x,hx,hp⟩ := hp
    exact ih x (closed q hq x hx) p hp

theorem iterate_mono_on {S : Type} (succ : S → List S) (V : S → Prop)
    (closed : ∀ q, V q → ∀ p ∈ succ q, V p) (k : Nat) (f g : S → Int)
    (h : ∀ x, V x → f x≤g x) (q : S) (hq : V q) :
    iterate succ k f q ≤ iterate succ k g q := by
  rw [iterate_walks, iterate_walks]
  exact sum_mono f g _ (fun x hx => h x (walks_closed succ V closed k q hq x hx))

-- The exact literal FIFO prefix sends every successful t-word to a valid full
-- queue. No subeigenvalue inequality is required on a transient layer.
theorem literal_delayed_rate (n t : Nat) (ht : 0<t) (v : List Nat → Int)
    (a b : Int) (ha : 0<a) (hb : 0<b)
    (rate : ∀ q : List Nat, Valid n t q → q.length=t →
      a*v q ≤ b*transfer (successors n t) v q) (k : Nat) :
    a^k*iterate (successors n t) t v [] ≤
      b^k*iterate (successors n t) (t+k) v [] := by
  let S := successors n t
  let Full := fun q : List Nat => Valid n t q ∧ q.length=t
  have closed : ∀ q : List Nat, Full q → ∀ p ∈ S q, Full p := by
    intro q hq p hp
    have hl := successor_length n t ht q p hq.1.2.2 hp
    exact ⟨successor_valid n t ht q hq.1 p hp, by have := hq.2; omega⟩
  have he : Valid n t [] := by simp [Valid]
  have hfull : ∀ p ∈ walks S t [], Full p := by
    intro p hp
    have hl := walks_length n t ht t [] p (by simp) hp
    refine ⟨walks_closed S (Valid n t) (successor_valid n t ht) t [] he p hp, ?_⟩
    simpa using hl
  have hs := sum_mono (fun p => a^k*v p) (fun p => b^k*iterate S k v p) (walks S t [])
    (fun p hp => full_rate_transport S Full closed v a b ha hb
      (fun q hq => rate q hq.1 hq.2) k p (hfull p hp))
  rw [sum_scale, sum_scale, ← iterate_walks, ← iterate_walks, ← iterate_add] at hs
  exact hs

-- W_j is the already rescaled signed integer score P_j*v_j. The step
-- inequality follows from directed downward rounding and the literal row.
theorem certified_transport {S : Type} (succ : S → List S) (V : S → Prop)
    (closed : ∀ q, V q → ∀ p ∈ succ q, V p) (W : Nat → S → Int) (H h k : Nat)
    (step : ∀ j, j<H → ∀ q, V q → W (j+1) q≤transfer succ (W j) q)
    (hk : h+k≤H) (q : S) (hq : V q) :
    W (h+k) q ≤ iterate succ k (W h) q := by
  induction k generalizing q with
  | zero => simp [iterate]
  | succ k ih =>
    have hp : h+k < H := by omega
    have hs := step (h+k) hp q hq
    have hm := sum_mono (W (h+k)) (iterate succ k (W h)) (succ q)
      (fun p hp' => ih (by omega) p (closed q hq p hp'))
    simp only [transfer] at hs
    simp only [iterate, transfer, Nat.add_succ]
    exact Int.le_trans hs hm

theorem certified_count {S : Type} (succ : S → List S) (V : S → Prop)
    (closed : ∀ q, V q → ∀ p ∈ succ q, V p) (W : Nat → S → Int) (H h : Nat)
    (c : Int) (init : ∀ q, V q → W 0 q = c)
    (step : ∀ j, j<H → ∀ q, V q → W (j+1) q≤transfer succ (W j) q)
    (hh : h≤H) (q : S) (hq : V q) :
    W h q ≤ c*iterate succ h (fun _ => 1) q := by
  have hx := certified_transport succ V closed W H 0 h step (by omega) q hq
  simp only [Nat.zero_add] at hx
  have hy := iterate_mono_on succ V closed h (W 0) (fun _ => c*(1:Int))
    (fun p hp => by simp [init p hp]) q hq
  rw [iterate_scale] at hy
  exact Int.le_trans hx hy

-- End-to-end signed tail bridge on literal queues, conditional only on the
-- finite signed statewise inequalities and the seed's full-queue rate.
theorem literal_certified_tail (n t H h : Nat) (ht : 0<t) (hh : h+t≤H)
    (W : Nat → List Nat → Int) (c a b : Int) (ha : 0<a) (hb : 0<b)
    (init : ∀ q, Valid n t q → W 0 q=c)
    (step : ∀ j, j<H → ∀ q, Valid n t q → W (j+1) q≤transfer (successors n t) (W j) q)
    (rate : ∀ q, Valid n t q → q.length=t → a*W h q≤b*transfer (successors n t) (W h) q)
    (k : Nat) :
    a^k*W (h+t) [] ≤ b^k*c*((walks (successors n t) (h+t+k) []).length : Int) := by
  let S := successors n t
  have he : Valid n t [] := by simp [Valid]
  have h1 := certified_transport S (Valid n t) (successor_valid n t ht) W H h t step hh [] he
  have h2 := literal_delayed_rate n t ht (W h) a b ha hb rate k
  have h3 := iterate_mono_on S (Valid n t) (successor_valid n t ht) (t+k) (W h)
    (fun q => c*iterate S h (fun _ => 1) q)
    (fun q hq => certified_count S (Valid n t) (successor_valid n t ht) W H h c init step (by omega) q hq) [] he
  rw [iterate_scale, ← iterate_add, count_successes] at h3
  have heq : t+k+h=h+t+k := by omega
  rw [heq] at h3
  calc
    a^k*W (h+t) [] ≤ a^k*iterate S t (W h) [] :=
      Int.mul_le_mul_of_nonneg_left h1 (Int.pow_nonneg (by omega))
    _ ≤ b^k*iterate S (t+k) (W h) [] := h2
    _ ≤ b^k*(c*((walks S (h+t+k) []).length : Int)) :=
      Int.mul_le_mul_of_nonneg_left h3 (Int.pow_nonneg (by omega))
    _ = b^k*c*((walks S (h+t+k) []).length : Int) := by ac_rfl

#print axioms successor_valid
#print axioms literal_delayed_rate
#print axioms certified_transport
#print axioms certified_count
#print axioms literal_certified_tail


-- Archive columns d_h and absolute empty scores, including seed divisor 1.
def loData : List (Int × Int) := [
  (1,429473792), (26,429473792), (26,428834816), (26,427507712), (26,425443328),
  (26,422592512), (26,418889728), (26,414269440), (26,408682496), (25,418136064),
  (26,410091520), (25,416841728), (26,407470080), (25,414253056), (26,404930560),
  (25,411566080), (25,418217984), (26,408518656), (25,414859264), (26,404914176),
  (25,410845184), (25,416661504), (26,406159360), (25,411631616), (25,417054720),
  (26,406208512), (25,411402240), (25,416628736), (26,405684224), (25,410828800),
  (25,416071680), (26,405225472), (25,410484736), (25,415842304), (26,405094400),
  (25,410435584), (25,415858688), (26,405143552), (25,410517504), (25,415924224),
  (26,405209088), (25,410550272), (25,415940608), (26,405192704), (25,410501120),
  (25,415875072), (26,405110784), (25,410402816), (25,415793152), (26,405028864),
  (25,410337280), (25,415694848), (26,404963328), (25,410271744), (25,415645696),
  (26,404914176), (25,410222592)]

def hiData : List (Int × Int) := [
  (1,429473792), (26,429473792), (26,428851200), (26,427540480), (26,425492480),
  (26,422658048), (26,418971648), (26,414367744), (26,408797184), (25,418267136),
  (26,410238976), (25,417005568), (26,405979136), (25,411172864), (25,416464896),
  (26,405585920), (25,410746880), (25,415924224), (26,404930560), (25,409927680),
  (25,414957568), (26,403849216), (25,408748032), (25,413712384), (26,402669568),
  (25,407633920), (25,412696576), (25,417824768), (26,406765568), (25,411860992),
  (25,417005568), (26,405995520), (25,411090944), (25,416251904), (26,405258240),
  (25,410337280), (25,415481856), (26,404504576), (25,409583616), (25,414711808),
  (26,403750912), (25,408813568), (25,413925376), (26,402980864), (25,408027136),
  (25,413138944), (26,402210816), (25,407240704), (25,412319744), (25,417480704),
  (26,406454272), (25,411533312), (25,416677888), (26,405684224), (25,410746880),
  (25,415891456), (26,404897792)]

def scaledEmpty (data : List (Int × Int)) (m : Nat) : Int :=
  (data.take (m+1)).foldl (fun p row => p*row.1) 1 * (data.getD m (0,0)).2

def lowerEmpty := scaledEmpty loData
def upperEmpty := scaledEmpty hiData

set_option maxHeartbeats 0 in
theorem finite_trace_gate : ∀ i : Fin 32, upperEmpty (i.val+24) < lowerEmpty (i.val+24) := by decide

theorem finite_gate (m : Nat) (hm : 24≤m) (hm' : m≤55) : upperEmpty m < lowerEmpty m := by
  let i : Fin 32 := ⟨m-24, by omega⟩
  have he : i.val+24=m := by simp [i]; omega
  simpa only [he] using finite_trace_gate i

-- Pure kernel reduction (not native_decide) checks the finite anchor and rate.
set_option maxHeartbeats 0 in
theorem tail_anchor_gate :
    0 < 9135*upperEmpty 56 ∧ 9135*upperEmpty 56 < 231331*lowerEmpty 55 ∧
    0 < (230697:Int)*9135 ∧ (230697:Int)*9135 < 231331*9112 := by decide

theorem power_separation (A B X Y : Int) (hB : 0<B) (hAB : B≤A)
    (hY : 0<Y) (hXY : Y<X) (k : Nat) : Y*B^k < X*A^k := by
  induction k with
  | zero => simpa using hXY
  | succ k ih =>
    have hp : 0≤X*A^k := Int.mul_nonneg (by omega) (Int.pow_nonneg (by omega))
    have h1 := Int.mul_lt_mul_of_pos_right ih hB
    have h2 := Int.mul_le_mul_of_nonneg_left hAB hp
    rw [Int.pow_succ, Int.pow_succ]
    calc
      Y*(B^k*B) = (Y*B^k)*B := by ac_rfl
      _ < (X*A^k)*B := h1
      _ ≤ (X*A^k)*A := h2
      _ = X*(A^k*A) := by ac_rfl

theorem archived_tail_gap (k : Nat) :
    (9135:Int)^(k+1) * (230697:Int)^k * upperEmpty 56 <
      (9112:Int)^k * (231331:Int)^(k+1) * lowerEmpty 55 := by
  have h := tail_anchor_gate
  have hs := power_separation (231331*9112) (230697*9135)
      (231331*lowerEmpty 55) (9135*upperEmpty 56) h.2.2.1 (by omega) h.1 h.2.1 k
  rw [Int.mul_pow, Int.mul_pow] at hs
  simp only [Int.pow_succ]
  calc
    (9135:Int)^k*9135*230697^k*upperEmpty 56 =
      (9135*upperEmpty 56)*(230697^k*9135^k) := by ac_rfl
    _ < (231331*lowerEmpty 55)*(231331^k*9112^k) := hs
    _ = 9112^k*(231331^k*231331)*lowerEmpty 55 := by ac_rfl

def count (n t m : Nat) : Int := ((walks (successors n t) m []).length : Int)

-- Conditional full all-length bridge. W10,W11 are the normalized (signed)
-- integer statewise arrays from the archived literal-row computation, pulled
-- back to actual valid queues. Only the finite statewise native inequalities
-- and exact empty anchors remain as hypotheses; no asymptotic or transient
-- rate assumption occurs. The early 12..23 range is separately A34.
theorem n26_after23_from_finite_certificates
    (W10 W11 : Nat → List Nat → Int)
    (init10 : ∀ q, Valid 26 10 q → W10 0 q=429473792)
    (init11 : ∀ q, Valid 26 11 q → W11 0 q= -429473792)
    (step10 : ∀ j, j<56 → ∀ q, Valid 26 10 q → W10 (j+1) q≤transfer (successors 26 10) (W10 j) q)
    (step11 : ∀ j, j<56 → ∀ q, Valid 26 11 q → W11 (j+1) q≤transfer (successors 26 11) (W11 j) q)
    (rate10 : ∀ q, Valid 26 10 q → q.length=10 → 231331*W10 45 q≤9135*transfer (successors 26 10) (W10 45) q)
    (rate11 : ∀ q, Valid 26 11 q → q.length=11 → 230697*W11 45 q≤9112*transfer (successors 26 11) (W11 45) q)
    (empty10 : ∀ j, j≤56 → W10 j []=lowerEmpty j)
    (empty11 : ∀ j, j≤56 → W11 j []= -upperEmpty j)
    (m : Nat) (hm : 24≤m) : count 26 11 m < count 26 10 m := by
  have v10 : Valid 26 10 [] := by simp [Valid]
  have v11 : Valid 26 11 [] := by simp [Valid]
  by_cases hf : m≤55
  · have h10 := certified_count (successors 26 10) (Valid 26 10) (successor_valid 26 10 (by decide)) W10 56 m 429473792 init10 step10 (by omega) [] v10
    have h11 := certified_count (successors 26 11) (Valid 26 11) (successor_valid 26 11 (by decide)) W11 56 m (-429473792) init11 step11 (by omega) [] v11
    rw [empty10 m (by omega), count_successes] at h10
    rw [empty11 m (by omega), count_successes] at h11
    have h := finite_gate m hm hf
    unfold count
    omega
  · let k := m-56
    have hm' : 56+k=m := by simp [k]; omega
    have h10 := literal_certified_tail 26 10 56 45 (by decide) (by decide) W10 429473792 231331 9135 (by decide) (by decide) init10 step10 rate10 (k+1)
    have h11 := literal_certified_tail 26 11 56 45 (by decide) (by decide) W11 (-429473792) 230697 9112 (by decide) (by decide) init11 step11 rate11 k
    change (231331:Int)^(k+1)*W10 55 [] ≤ 9135^(k+1)*429473792*((walks (successors 26 10) (55+(k+1)) []).length : Int) at h10
    change (230697:Int)^k*W11 56 [] ≤ 9112^k*(-429473792)*((walks (successors 26 11) (56+k) []).length : Int) at h11
    have hm10 : 55+(k+1)=m := by omega
    rw [empty10 55 (by decide), hm10] at h10
    rw [empty11 56 (by decide), hm'] at h11
    change (231331:Int)^(k+1)*lowerEmpty 55 ≤ 9135^(k+1)*429473792*count 26 10 m at h10
    change (230697:Int)^k*(-upperEmpty 56) ≤ 9112^k*(-429473792)*count 26 11 m at h11
    have h11' : (9112:Int)^k*429473792*count 26 11 m ≤ 230697^k*upperEmpty 56 := by
      rw [Int.mul_neg, Int.mul_neg, Int.neg_mul] at h11
      omega
    have hs := archived_tail_gap k
    have hl := Int.mul_le_mul_of_nonneg_left h10 (Int.pow_nonneg (by decide : (0:Int)≤9112) : 0≤(9112:Int)^k)
    -- Use the positive common denominator, with exponent k+1 on 9135.
    have hu' := Int.mul_le_mul_of_nonneg_left h11' (Int.pow_nonneg (by decide : (0:Int)≤9135) : 0≤(9135:Int)^(k+1))
    let c : Int := 9135^(k+1)*9112^k*429473792
    have hcp : 0≤c := Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg (by decide)) (Int.pow_nonneg (by decide))) (by decide)
    apply Int.lt_of_mul_lt_mul_left (a:=c) _ hcp
    calc
      c*count 26 11 m = 9135^(k+1)*(9112^k*429473792*count 26 11 m) := by unfold c; ac_rfl
      _ ≤ 9135^(k+1)*(230697^k*upperEmpty 56) := hu'
      _ = 9135^(k+1)*230697^k*upperEmpty 56 := by ac_rfl
      _ < 9112^k*231331^(k+1)*lowerEmpty 55 := hs
      _ = 9112^k*(231331^(k+1)*lowerEmpty 55) := by ac_rfl
      _ ≤ 9112^k*(9135^(k+1)*429473792*count 26 10 m) := hl
      _ = c*count 26 10 m := by unfold c; ac_rfl

#print axioms finite_trace_gate
#print axioms tail_anchor_gate
#print axioms archived_tail_gap
#print axioms n26_after23_from_finite_certificates

end MeteredN26Audit80
