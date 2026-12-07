import Std

/-! Degreewise monotone weight compression for arbitrary finite pure-power
row systems. Zero denotes an absent variable. The ordinary power is the
upward closure of k-fold sums of row-hitting exponent vectors. -/
namespace SimisFlatten9

abbrev Vec := Nat → Nat

def sm {α : Type} (l : List α) (f : α → Nat) : Nat := (l.map f).sum

@[simp] theorem sm_nil {α : Type} (f : α → Nat) : sm [] f = 0 := rfl
@[simp] theorem sm_cons {α : Type} (a : α) (l : List α) (f : α → Nat) :
    sm (a :: l) f = f a + sm l f := rfl

theorem sm_le {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : sm l f ≤ sm l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sm_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem sm_congr {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : sm l f = sm l g := by
  exact Nat.le_antisymm (sm_le l f g fun a ha => Nat.le_of_eq (h a ha))
    (sm_le l g f fun a ha => Nat.le_of_eq (h a ha).symm)

theorem sm_add {α : Type} (l : List α) (f g : α → Nat) :
    sm l (fun a => f a + g a) = sm l f + sm l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [sm_cons, ih]; omega

theorem sm_mul {α : Type} (l : List α) (f : α → Nat) (w : Nat) :
    sm l (fun a => w * f a) = w * sm l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [sm_cons, ih, Nat.mul_add]

theorem sm_one {α : Type} (l : List α) : sm l (fun _ => 1) = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [sm_cons, ih, List.length_cons]; omega

theorem sm_zero {α : Type} (l : List α) : sm l (fun _ => 0) = 0 := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]

theorem le_sm_of_mem {α : Type} (l : List α) (f : α → Nat) (a : α)
    (ha : a ∈ l) : f a ≤ sm l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    rw [List.mem_cons] at ha
    simp only [sm_cons]
    rcases ha with rfl | ha
    · omega
    · have h := ih ha; omega

theorem sm_eq_pointwise {α : Type} (l : List α) (f g : α → Nat)
    (hle : ∀ a ∈ l, f a ≤ g a) (heq : sm l f = sm l g) :
    ∀ a ∈ l, f a = g a := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h₁ := hle a (by simp)
    have h₂ : ∀ b ∈ l, f b ≤ g b := fun b hb => hle b (by simp [hb])
    have h₃ := sm_le l f g h₂
    simp only [sm_cons] at heq
    have h₄ : f a = g a := by omega
    have h₅ : sm l f = sm l g := by omega
    intro b hb
    rw [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact h₄
    · exact ih h₂ h₅ b hb

theorem sm_perm {α : Type} {l m : List α} (h : l.Perm m) (f : α → Nat) :
    sm l f = sm m f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b l => simp only [sm_cons]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sm_map {α β : Type} (l : List α) (f : α → β) (g : β → Nat) :
    sm (l.map f) g = sm l (fun a => g (f a)) := by
  simp [sm, List.map_map, Function.comp_def]

-- Monomial exponents and the exact ordinary and symbolic power predicates.
def hit (cs : List Nat) (r a : Vec) : Prop := ∃ i ∈ cs, 0 < r i ∧ r i ≤ a i

def cut (cs : List Nat) (r a : Vec) : Nat := sm cs (fun i => a i / r i)

def coordSum (xs : List Vec) : Vec := fun i => sm xs (fun x => x i)

def packed (cs : List Nat) (rs : List Vec) (a : Vec) (k : Nat) : Prop :=
  ∃ xs : List Vec, xs.length = k ∧
    (∀ x ∈ xs, ∀ r ∈ rs, hit cs r x) ∧
    (∀ i ∈ cs, coordSum xs i ≤ a i)

def cuts (cs : List Nat) (rs : List Vec) (a : Vec) (k : Nat) : Prop :=
  ∀ r ∈ rs, k ≤ cut cs r a

def EqualAt (cs : List Nat) (rs : List Vec) (k : Nat) : Prop :=
  ∀ a : Vec, cuts cs rs a k → packed cs rs a k

theorem hit_cut {cs : List Nat} {r a : Vec} (h : hit cs r a) : 1 ≤ cut cs r a := by
  obtain ⟨i, hi, hw, hia⟩ := h
  have hdiv : 1 ≤ a i / r i := (Nat.le_div_iff_mul_le hw).2 (by simpa using hia)
  exact Nat.le_trans hdiv (le_sm_of_mem cs (fun j => a j / r j) i hi)

theorem cut_mono (cs : List Nat) (r a b : Vec) (h : ∀ i ∈ cs, a i ≤ b i) :
    cut cs r a ≤ cut cs r b := by
  exact sm_le cs _ _ fun i hi => Nat.div_le_div_right (h i hi)

theorem cut_add (cs : List Nat) (r a b : Vec) :
    cut cs r a + cut cs r b ≤ cut cs r (fun i => a i + b i) := by
  unfold cut
  rw [← sm_add]
  exact sm_le cs _ _ fun _ _ => Nat.div_add_div_le_add_div

theorem sum_cuts_le (cs : List Nat) (r : Vec) (xs : List Vec) :
    sm xs (fun x => cut cs r x) ≤ cut cs r (coordSum xs) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sm_cons]
    have h := cut_add cs r x (coordSum xs)
    have he : coordSum (x::xs) = (fun i => x i + coordSum xs i) := rfl
    rw [he]
    exact Nat.le_trans (Nat.add_le_add_left ih _) h

theorem packed_to_cuts {cs : List Nat} {rs : List Vec} {a : Vec} {k : Nat}
    (h : packed cs rs a k) : cuts cs rs a k := by
  obtain ⟨xs, hk, hh, hf⟩ := h
  intro r hr
  have h₁ : xs.length ≤ sm xs (fun x => cut cs r x) := by
    rw [← sm_one xs]
    exact sm_le xs _ _ fun x hx => hit_cut (hh x hx r hr)
  rw [← hk]
  exact Nat.le_trans h₁ (Nat.le_trans (sum_cuts_le cs r xs) (cut_mono cs r _ _ hf))

theorem equality_iff (cs : List Nat) (rs : List Vec) (k : Nat) :
    EqualAt cs rs k ↔ ∀ a : Vec, packed cs rs a k ↔ cuts cs rs a k := by
  constructor
  · intro h a
    exact ⟨packed_to_cuts, h a⟩
  · intro h a; exact (h a).2

-- A chosen coordinate is moved to the front of the coordinate list.
def put (p : Nat) (v : Vec) (z : Nat) : Vec := fun i => if i = p then z else v i

def change (p : Nat) (f : Nat → Nat) (v : Vec) : Vec := put p v (f (v p))

@[simp] theorem put_here (p : Nat) (v : Vec) (z : Nat) : put p v z p = z := by simp [put]
@[simp] theorem put_else {p i : Nat} (v : Vec) (z : Nat) (h : i ≠ p) :
    put p v z i = v i := by simp [put, h]
@[simp] theorem change_here (p : Nat) (f : Nat → Nat) (v : Vec) :
    change p f v p = f (v p) := by simp [change]
@[simp] theorem change_else {p i : Nat} (f : Nat → Nat) (v : Vec) (h : i ≠ p) :
    change p f v i = v i := by simp [change, h]

theorem cut_split {cs : List Nat} {p : Nat} (h : p ∈ cs) (r a : Vec) :
    cut cs r a = a p / r p + cut (cs.erase p) r a := by
  unfold cut
  rw [sm_perm (List.perm_cons_erase h)]; rfl

theorem cut_put_rest {cs : List Nat} {p : Nat} (h : p ∉ cs) (r a : Vec) (z : Nat) :
    cut cs r (put p a z) = cut cs r a := by
  apply sm_congr
  intro i hi
  have hn : i ≠ p := fun he => h (he ▸ hi)
  simp [put, hn]

theorem cut_change_rest {cs : List Nat} {p : Nat} (h : p ∉ cs) (r a : Vec)
    (f : Nat → Nat) : cut cs (change p f r) a = cut cs r a := by
  apply sm_congr
  intro i hi
  have hn : i ≠ p := fun he => h (he ▸ hi)
  simp [change, put, hn]

-- The x-hit indicator deliberately tests positive weights only in its uses.
def high (w t : Nat) : Nat := if w ≤ t then 1 else 0

def highCount (xs : List Vec) (p w : Nat) : Nat := sm xs (fun x => high w (x p))

theorem high_mul_le (w t : Nat) : w * high w t ≤ t := by
  unfold high; split <;> simp_all

theorem high_mul_count_le (xs : List Vec) (p w : Nat) :
    w * highCount xs p w ≤ coordSum xs p := by
  unfold highCount coordSum
  rw [← sm_mul]
  exact sm_le xs _ _ fun x _ => high_mul_le w (x p)

-- Union bound: all factors not meeting the chosen pure power must meet
-- another pure power in the same row. Its total floor capacity bounds them.
theorem deficit_le_highCount {cs : List Nat} {p : Nat} {r a : Vec} {xs : List Vec}
    (_hp : p ∈ cs) (hh : ∀ x ∈ xs, hit cs r x)
    (hf : ∀ i ∈ cs.erase p, coordSum xs i ≤ a i) :
    xs.length - cut (cs.erase p) r a ≤ highCount xs p (r p) := by
  have h₁ : xs.length ≤ highCount xs p (r p) + sm xs (fun x => cut (cs.erase p) r x) := by
    rw [← sm_one xs, highCount, ← sm_add]
    apply sm_le
    intro x hx
    obtain ⟨i, hi, hwi, hxi⟩ := hh x hx
    by_cases h : i = p
    · subst i
      simp [high, hxi]
    · have hr : i ∈ cs.erase p := (List.mem_erase_of_ne h).2 hi
      have ho : 1 ≤ cut (cs.erase p) r x := hit_cut ⟨i, hr, hwi, hxi⟩
      omega
  have h₂ := sum_cuts_le (cs.erase p) r xs
  have h₃ := cut_mono (cs.erase p) r (coordSum xs) a hf
  omega

-- Saturation forces all positive exponent contributions to be identical.
theorem saturation {xs : List Vec} {p w d : Nat} (hw : 0 < w)
    (hd : d ≤ highCount xs p w) (hs : coordSum xs p ≤ w*d) :
    highCount xs p w = d ∧ (∀ x ∈ xs, x p = 0 ∨ x p = w) := by
  have h := high_mul_count_le xs p w
  have hd' : highCount xs p w ≤ d :=
    (Nat.mul_le_mul_left_iff hw).1 (Nat.le_trans h hs)
  have he : highCount xs p w = d := Nat.le_antisymm hd' hd
  have hsum : coordSum xs p = w * highCount xs p w := by
    rw [he] at h; rw [he]; omega
  have hpoint : ∀ x ∈ xs, w*high w (x p) = x p := by
    apply sm_eq_pointwise xs (fun x => w*high w (x p)) (fun x => x p)
    · exact fun x _ => high_mul_le w (x p)
    · rw [sm_mul]; exact hsum.symm
  refine ⟨he, ?_⟩
  intro x hx
  have hx' := hpoint x hx
  unfold high at hx'
  split at hx' <;> simp_all

theorem saturated_transform_sum {xs : List Vec} {p w d : Nat} {f : Nat → Nat}
    (hw : 0 < w) (h0 : f 0 = 0) (hd : highCount xs p w = d)
    (hh : ∀ x ∈ xs, x p = 0 ∨ x p = w) :
    coordSum (xs.map (change p f)) p = f w * d := by
  unfold coordSum
  rw [sm_map, ← hd, highCount, ← sm_mul]
  apply sm_congr
  intro x hx
  rcases hh x hx with h | h <;> simp [change, put, h, h0, high, show ¬ w ≤ 0 by omega]

-- Maximum required first-coordinate exponent among all pure-power rows.
def need (rest : List Nat) (p : Nat) (a : Vec) (k : Nat) (r : Vec) : Nat :=
    r p * (k - cut rest r a)

def maxNeed (rest : List Nat) (p : Nat) (a : Vec) (k : Nat) : List Vec → Nat
  | [] => 0
  | r :: rs => max (need rest p a k r) (maxNeed rest p a k rs)

theorem need_le_max {rest : List Nat} {p : Nat} {a : Vec} {k : Nat}
    {rs : List Vec} {r : Vec} (hr : r ∈ rs) :
    need rest p a k r ≤ maxNeed rest p a k rs := by
  induction rs with
  | nil => simp at hr
  | cons s rs ih =>
    rw [List.mem_cons] at hr
    simp only [maxNeed]
    rcases hr with rfl | hr
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hr) (Nat.le_max_right _ _)

theorem maxNeed_attained {rest : List Nat} {p : Nat} {a : Vec} {k : Nat} {rs : List Vec}
    (h : 0 < maxNeed rest p a k rs) :
    ∃ r ∈ rs, need rest p a k r = maxNeed rest p a k rs := by
  induction rs with
  | nil => simp [maxNeed] at h
  | cons r rs ih =>
    simp only [maxNeed] at h ⊢
    by_cases hh : maxNeed rest p a k rs ≤ need rest p a k r
    · exact ⟨r, by simp, (Nat.max_eq_left hh).symm⟩
    · have hh' : need rest p a k r ≤ maxNeed rest p a k rs := by omega
      rw [Nat.max_eq_right hh'] at h ⊢
      obtain ⟨s, hs, he⟩ := ih h
      exact ⟨s, by simp [hs], he⟩

theorem hit_change {cs : List Nat} {r a : Vec} {p : Nat} {f : Nat → Nat}
    (hmono : ∀ x y, x ≤ y → f x ≤ f y) (hpos : ∀ x, 0 < x → 0 < f x)
    (h : hit cs r a) : hit cs (change p f r) (change p f a) := by
  obtain ⟨i, hi, hw, ha⟩ := h
  refine ⟨i, hi, ?_, ?_⟩
  · by_cases he : i=p
    · subst i; simpa using hpos _ hw
    · simpa [change, put, he] using hw
  · by_cases he : i=p
    · subst i; simpa using hmono _ _ ha
    · simpa [change, put, he] using ha

-- Main theorem: equality at a FIXED power k is preserved by any nondecreasing
-- positive-threshold compression, including merging distinct thresholds.
theorem monotone_column {cs : List Nat} {rs : List Vec} {p k : Nat}
    (hn : cs.Nodup) (hp : p ∈ cs) (f : Nat → Nat)
    (h0 : f 0 = 0) (hpos : ∀ x, 0 < x → 0 < f x)
    (hmono : ∀ x y, x ≤ y → f x ≤ f y)
    (hold : EqualAt cs rs k) : EqualAt cs (rs.map (change p f)) k := by
  intro a ha
  let rest := cs.erase p
  have hrest : p ∉ rest := hn.not_mem_erase
  let M := maxNeed rest p a k rs
  let aold := put p a M
  have hac : cuts cs rs aold k := by
    intro r hr
    have hnew := ha (change p f r) (List.mem_map.mpr ⟨r, hr, rfl⟩)
    rw [cut_split hp, change_here, cut_change_rest hrest] at hnew
    rw [cut_split hp, cut_put_rest hrest]
    simp only [aold, put_here]
    by_cases hw : r p = 0
    · simpa [hw, h0] using hnew
    · have hw' : 0 < r p := by omega
      have hneed := need_le_max (rest:=rest) (p:=p) (a:=a) (k:=k) hr
      change r p * (k - cut rest r a) ≤ M at hneed
      have hd : k - cut rest r a ≤ M / r p :=
        (Nat.le_div_iff_mul_le hw').2 (by simpa [Nat.mul_comm] using hneed)
      omega
  obtain ⟨xs, hxlen, hxhit, hxfit⟩ := hold aold hac
  refine ⟨xs.map (change p f), by simp [hxlen], ?_, ?_⟩
  · intro x hx r hr
    obtain ⟨x₀, hx₀, rfl⟩ := List.mem_map.mp hx
    obtain ⟨r₀, hr₀, rfl⟩ := List.mem_map.mp hr
    exact hit_change hmono hpos (hxhit x₀ hx₀ r₀ hr₀)
  · intro i hi
    by_cases he : i=p
    · subst i
      have hxs : coordSum xs p ≤ M := by simpa [aold] using hxfit p hp
      by_cases hM : M=0
      · have hall : ∀ x ∈ xs, x p = 0 := by
          intro x hx
          have hh := le_sm_of_mem xs (fun x => x p) x hx
          unfold coordSum at hxs
          omega
        unfold coordSum
        rw [sm_map]
        have hz : sm xs (fun x => change p f x p) = 0 := by
          rw [← sm_zero xs]
          apply sm_congr
          intro x hx
          simp [hall x hx, h0]
        omega
      · have hMp : 0 < M := by omega
        obtain ⟨r, hr, heq⟩ := maxNeed_attained (rest:=rest) (p:=p) (a:=a) (k:=k) (rs:=rs) hMp
        let w := r p
        let d := k - cut rest r a
        have hwd : w*d = M := heq
        have hw : 0 < w := by
          by_cases hz : w=0
          · rw [hz, Nat.zero_mul] at hwd; omega
          · omega
        have hrestfit : ∀ j ∈ rest, coordSum xs j ≤ a j := by
          intro j hj
          have hjp : j ≠ p := fun h => hrest (h ▸ hj)
          have hj' : j ∈ cs := (List.mem_erase_of_ne hjp).1 hj
          simpa [aold, put, hjp] using hxfit j hj'
        have hd := deficit_le_highCount hp (fun x hx => hxhit x hx r hr) hrestfit
        rw [hxlen] at hd
        have hsat := saturation (p:=p) (w:=w) (d:=d) hw hd (by simpa [hwd] using hxs)
        have hsum := saturated_transform_sum (f:=f) hw h0 hsat.1 hsat.2
        have hnew := ha (change p f r) (List.mem_map.mpr ⟨r, hr, rfl⟩)
        rw [cut_split hp, change_here, cut_change_rest hrest] at hnew
        change k ≤ a p / f w + cut rest r a at hnew
        have hfw : 0 < f w := hpos _ hw
        have hdiv : d ≤ a p / f w := by
          exact Nat.sub_le_of_le_add hnew
        have hfit : f w * d ≤ a p := by
          simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hfw).1 hdiv
        rw [hsum]; exact hfit
    · have h := hxfit i hi
      have heq : coordSum (xs.map (change p f)) i = coordSum xs i := by
        unfold coordSum
        rw [sm_map]
        apply sm_congr
        intro x _; simp [change, put, he]
      rw [heq]
      simpa [aold, put, he] using h

-- Simultaneous compression of any subset of the actual finite variables.
def transform (ps : List Nat) (fs : Nat → Nat → Nat) (v : Vec) : Vec :=
  fun i => if i ∈ ps then fs i (v i) else v i

theorem monotone_many {cs : List Nat} {rs : List Vec} {k : Nat}
    (hn : cs.Nodup) (ps : List Nat) (hpn : ps.Nodup)
    (hsub : ∀ p ∈ ps, p ∈ cs) (fs : Nat → Nat → Nat)
    (h0 : ∀ p ∈ ps, fs p 0 = 0)
    (hpos : ∀ p ∈ ps, ∀ x, 0 < x → 0 < fs p x)
    (hmono : ∀ p ∈ ps, ∀ x y, x ≤ y → fs p x ≤ fs p y)
    (hold : EqualAt cs rs k) : EqualAt cs (rs.map (transform ps fs)) k := by
  induction ps generalizing rs with
  | nil =>
    have he : transform [] fs = id := by funext v i; simp [transform]
    rw [he]; simpa using hold
  | cons p ps ih =>
    have hp : p ∈ cs := hsub p (by simp)
    have hpn' := List.nodup_cons.mp hpn
    have hfirst := monotone_column hn hp (fs p) (h0 p (by simp))
      (hpos p (by simp)) (hmono p (by simp)) hold
    have hsecond := ih hpn'.2 (fun q hq => hsub q (by simp [hq]))
      (fun q hq => h0 q (by simp [hq]))
      (fun q hq => hpos q (by simp [hq]))
      (fun q hq => hmono q (by simp [hq])) hfirst
    have heq : (rs.map (change p (fs p))).map (transform ps fs) =
        rs.map (transform (p::ps) fs) := by
      rw [List.map_map]
      apply List.map_congr_left
      intro r _
      funext i
      by_cases he : i=p
      · subst i; simp [transform, hpn'.1]
      · by_cases hi : i ∈ ps <;> simp [transform, hi, he]
    rw [heq] at hsecond
    exact hsecond

def flat (x : Nat) : Nat := if x = 0 then 0 else 1

theorem flat_zero : flat 0 = 0 := by simp [flat]
theorem flat_pos (x : Nat) (hx : 0 < x) : 0 < flat x := by simp [flat, show x ≠ 0 by omega]
theorem flat_mono (x y : Nat) (h : x ≤ y) : flat x ≤ flat y := by
  by_cases hx : x=0
  · simp [hx, flat]
  · have hy : y ≠ 0 := by omega
    simp [flat, hx, hy]

def radicalRows (cs : List Nat) (rs : List Vec) : List Vec :=
  rs.map (transform cs (fun _ => flat))

-- The radical has all positive thresholds equal to one on the actual variables.
theorem radical_at {cs : List Nat} {rs : List Vec} {k : Nat}
    (hn : cs.Nodup) (h : EqualAt cs rs k) : EqualAt cs (radicalRows cs rs) k := by
  exact monotone_many hn cs hn (fun _ hp => hp) (fun _ => flat)
    (fun _ _ => flat_zero) (fun _ _ => flat_pos) (fun _ _ => flat_mono) h

theorem radical_all_powers {cs : List Nat} {rs : List Vec} (hn : cs.Nodup)
    (h : ∀ k, 0 < k → EqualAt cs rs k) :
    ∀ k, 0 < k → EqualAt cs (radicalRows cs rs) k := by
  intro k hk; exact radical_at hn (h k hk)

-- Reversible order-preserving reparameterizations preserve equality iff.
theorem order_type_iff {cs : List Nat} {rs : List Vec} {p k : Nat}
    (hn : cs.Nodup) (hp : p ∈ cs) (f g : Nat → Nat)
    (hf0 : f 0 = 0) (hg0 : g 0 = 0)
    (hfpos : ∀ x, 0 < x → 0 < f x) (hgpos : ∀ x, 0 < x → 0 < g x)
    (hfmono : ∀ x y, x ≤ y → f x ≤ f y) (hgmono : ∀ x y, x ≤ y → g x ≤ g y)
    (hgf : ∀ r ∈ rs, g (f (r p)) = r p) :
    EqualAt cs rs k ↔ EqualAt cs (rs.map (change p f)) k := by
  constructor
  · exact monotone_column hn hp f hf0 hfpos hfmono
  · intro h
    have h' := monotone_column hn hp g hg0 hgpos hgmono h
    have he : (rs.map (change p f)).map (change p g) = rs := by
      rw [List.map_map]
      calc
        _ = rs.map id := by
          apply List.map_congr_left
          intro r hr
          funext i
          by_cases hi : i=p
          · subst i; simp [hgf r hr]
          · simp [change, put, hi]
        _ = rs := by simp
    rwa [he] at h'

end SimisFlatten9
#print axioms SimisFlatten9.equality_iff
#print axioms SimisFlatten9.saturation
#print axioms SimisFlatten9.monotone_column
#print axioms SimisFlatten9.monotone_many
#print axioms SimisFlatten9.radical_at
#print axioms SimisFlatten9.radical_all_powers
#print axioms SimisFlatten9.order_type_iff
