import PathRankLinear67

namespace CompositePathGame67
open PathRankLinear67
set_option maxHeartbeats 1500000

/-- Finite sum monotonicity and equality in a termwise bound. -/
theorem fs_le {n : Nat} {f g : Fin n → Rat} (h : ∀ i, f i ≤ g i) : fs f ≤ fs g := by
  induction n with
  | zero => simp [fs]
  | succ n ih =>
    rw [fs_succ,fs_succ g]
    have h0 := h 0
    have h1 := ih (fun i => h i.succ)
    grind

theorem fs_nonneg {n : Nat} {f : Fin n → Rat} (h : ∀ i, 0 ≤ f i) : 0 ≤ fs f := by
  have h0 := fs_le (f:=fun _ => 0) h
  simpa [fs_const] using h0

theorem fs_eq_terms {n : Nat} {f g : Fin n → Rat} (h : ∀ i, f i ≤ g i)
    (hs : fs f = fs g) : ∀ i, f i = g i := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    rw [fs_succ,fs_succ g] at hs
    have h0 := h 0
    have ht := fs_le (fun i : Fin n => h i.succ)
    have he0 : f 0 = g 0 := by grind
    have het : fs (fun i : Fin n => f i.succ) = fs (fun i : Fin n => g i.succ) := by grind
    intro i
    refine Fin.cases he0 (fun j => ?_) i
    exact ih (fun j => h j.succ) het j

noncomputable def bit (p : Prop) : Rat := @ite Rat p (Classical.propDecidable p) 1 0

theorem bit_nonneg (p : Prop) : 0 ≤ bit p := by
  classical
  by_cases hp : p <;> simp [bit,hp] <;> decide

theorem bit_le_one (p : Prop) : bit p ≤ 1 := by
  classical
  by_cases hp : p <;> simp [bit,hp] <;> decide

theorem bit_pos_iff (p : Prop) : 0 < bit p ↔ p := by
  classical
  by_cases hp : p <;> simp [bit,hp] <;> decide

theorem bit_mono {p r : Prop} (h : p → r) : bit p ≤ bit r := by
  classical
  by_cases hp : p
  · have hr := h hp
    simp [bit,hp,hr]
  · rw [show bit p = 0 by simp [bit,hp]]
    exact bit_nonneg r

abbrev Color (q : Nat) := Fin q
/-- Arbitrary deterministic set-valued guesses. L/R arguments are observed color,
    guessed color. M arguments are vertex index, left, right, guessed color. -/
structure Strategy (q : Nat) where
  L : Color q → Color q → Prop
  M : Nat → Color q → Color q → Color q → Prop
  R : Color q → Color q → Prop

/-- A proper prefix ending at vertices i,i+1, on which all vertices 0..i
    miss. Colors beyond i+1 are irrelevant. -/
def Prefix (S : Strategy q) (i : Nat) (x y : Color q) : Prop :=
  ∃ c : Nat → Color q, c i=x ∧ c (i+1)=y ∧
    (∀ j, j≤i → c j ≠ c (j+1)) ∧ ¬S.L (c 1) (c 0) ∧
    (∀ j, 1≤j → j≤i → ¬S.M j (c (j-1)) (c (j+1)) (c j))

/-- Literal winning condition on all proper color assignments of length N+2.
    Interior vertices are 1,...,N. -/
def Wins (S : Strategy q) (N : Nat) : Prop :=
  ∀ c : Nat → Color q, (∀ j, j≤N → c j ≠ c (j+1)) →
    S.L (c 1) (c 0) ∨ (∃ j, 1≤j ∧ j≤N ∧ S.M j (c (j-1)) (c (j+1)) (c j)) ∨ S.R (c N) (c (N+1))

theorem prefix_ne (S : Strategy q) (i : Nat) {x y : Color q} (h : Prefix S i x y) : x≠y := by
  obtain ⟨c,hx,hy,hp,_,_⟩ := h
  have hh := hp i (Nat.le_refl i)
  simpa [hx,hy] using hh

theorem prefix_zero (S : Strategy q) (x y : Color q) : Prefix S 0 x y ↔ x≠y ∧ ¬S.L y x := by
  constructor
  · rintro ⟨c,hx,hy,hp,hL,_⟩
    exact ⟨by simpa [hx,hy] using hp 0 (by omega),by simpa [hx,hy] using hL⟩
  · rintro ⟨hne,hL⟩
    refine ⟨fun j => if j=0 then x else y,by simp,by simp,?_,?_,?_⟩
    · intro j hj
      have : j=0 := by omega
      subst j
      simpa using hne
    · simpa using hL
    · intro j h1 h0
      omega

theorem prefix_extend (S : Strategy q) (i : Nat) (x y z : Color q)
    (hp : Prefix S i x y) (hne : y≠z) (hm : ¬S.M (i+1) x z y) : Prefix S (i+1) y z := by
  obtain ⟨c,hx,hy,hproper,hL,hM⟩ := hp
  let d : Nat → Color q := fun j => if j=i+2 then z else c j
  have hd : ∀ j, j≤i+1 → d j=c j := by
    intro j hj
    have h : j≠i+2 := by omega
    simp [d,h]
  have hz : d (i+2)=z := by simp [d]
  refine ⟨d,?_,?_,?_,?_,?_⟩
  · rw [hd _ (by omega),hy]
  · exact hz
  · intro j hj
    by_cases h : j=i+1
    · subst j
      rw [hd _ (by omega),hz,hy]
      exact hne
    · rw [hd _ (by omega),hd _ (by omega)]
      exact hproper j (by omega)
  · rw [hd 1 (by omega),hd 0 (by omega)]
    exact hL
  · intro j h1 h2
    by_cases h : j=i+1
    · subst j
      have hsub : i+1-1=i := by omega
      rw [hsub,hd i (by omega),hd (i+1) (by omega),hx,hy,hz]
      exact hm
    · rw [hd _ (by omega),hd _ (by omega),hd _ (by omega)]
      exact hM j h1 (by omega)

theorem prefix_final (S : Strategy q) (N : Nat) (hw : Wins S N)
    {x y : Color q} (hp : Prefix S N x y) : S.R x y := by
  obtain ⟨c,hx,hy,hp,hL,hM⟩ := hp
  rcases hw c hp with hl | ⟨j,h1,h2,hm⟩ | hr
  · exact False.elim (hL hl)
  · exact False.elim (hM j h1 h2 hm)
  · simpa [hx,hy] using hr

noncomputable def A (S : Strategy q) (i : Nat) : Mat q := fun x y => bit (Prefix S i x y)
noncomputable def B (S : Strategy q) (i : Nat) : Mat q := fun x y => bit (x≠y ∧ ¬Prefix S i x y)

def col (P : Mat q) (y : Color q) : Rat := fs (fun x => P x y)
def row (P : Mat q) (x : Color q) : Rat := fs (P x)
def total (P : Mat q) : Rat := fs (fun x => row P x)

theorem total_cols (P : Mat q) : total P = fs (col P) := fs_swap P

theorem B_complement (S : Strategy q) (i : Nat) (x y : Color q) :
    B S i x y = 1-delta y x-A S i x y := by
  classical
  by_cases hp : Prefix S i x y
  · have hn := prefix_ne S i hp
    simp [A,B,bit,hp,delta,hn] <;> grind
  · by_cases hn : x=y <;> simp [A,B,bit,hp,delta,hn] <;> grind

theorem col_B (S : Strategy q) (i : Nat) (y : Color q) :
    col (B S i) y = (q : Rat)-1-col (A S i) y := by
  unfold col
  calc
    _ = fs (fun x => 1-delta y x-A S i x y) := fs_congr (fun x => B_complement S i x y)
    _ = _ := by
      rw [fs_sub,fs_sub,fs_const]
      have h : fs (delta y) = 1 := by
        exact fs_delta y (fun _ => (1:Rat))
      rw [h]
      grind

theorem row_B (S : Strategy q) (i : Nat) (x : Color q) :
    row (B S i) x = (q : Rat)-1-row (A S i) x := by
  unfold row
  calc
    _ = fs (fun y => 1-delta x y-A S i x y) := by
      apply fs_congr; intro y; rw [B_complement]
      have h : delta y x = delta x y := by
        classical
        by_cases h : x=y
        · subst y; rfl
        · simp [delta,h,Ne.symm h]
      rw [h]
    _ = _ := by
      rw [fs_sub,fs_sub,fs_const]
      have h : fs (delta x) = 1 := by
        exact fs_delta x (fun _ => (1:Rat))
      rw [h]
      grind

/-- Every term of A_i B_{i+1} is a mandatory distinct guess. -/
theorem product_cap (S : Strategy q) (i : Nat) (a : Rat)
    (hcap : ∀ x z, fs (fun y => bit (S.M (i+1) x z y)) ≤ a) :
    ∀ x z, matMul (A S i) (B S (i+1)) x z ≤ a := by
  intro x z
  apply Rat.le_trans _ (hcap x z)
  apply fs_le
  intro y
  classical
  by_cases hp : Prefix S i x y
  · by_cases hb : y≠z ∧ ¬Prefix S (i+1) y z
    · have hm : S.M (i+1) x z y := by
        apply Classical.byContradiction
        intro hn
        exact hb.2 (prefix_extend S i x y z hp hb.1 hn)
      simp [A,B,bit,hp,hb,hm]
    · have hzero : B S (i+1) y z = 0 := by simp [B,bit,hb]
      rw [hzero,Rat.mul_zero]
      exact bit_nonneg _
  · have hzero : A S i x y = 0 := by simp [A,bit,hp]
    rw [hzero,Rat.zero_mul]
    exact bit_nonneg _

theorem initial_col (S : Strategy q) (a : Rat)
    (hcap : ∀ y, fs (fun x => bit (S.L y x)) ≤ a) :
    ∀ y, (q : Rat)-1-a ≤ col (A S 0) y := by
  intro y
  have h : col (B S 0) y ≤ a := by
    apply Rat.le_trans _ (hcap y)
    apply fs_le
    intro x
    apply bit_mono
    rintro ⟨hne,hp⟩
    apply Classical.byContradiction
    intro hn
    exact hp ((prefix_zero S x y).mpr ⟨hne,hn⟩)
  rw [col_B] at h
  grind

theorem terminal_row (S : Strategy q) (N : Nat) (a : Rat) (hw : Wins S N)
    (hcap : ∀ x, fs (fun y => bit (S.R x y)) ≤ a) : ∀ x, row (A S N) x ≤ a := by
  intro x
  apply Rat.le_trans _ (hcap x)
  apply fs_le
  intro y
  exact bit_mono (prefix_final S N hw)


theorem col_product (U V : Mat q) (z : Color q) :
    col (matMul U V) z = fs (fun y => col U y * V y z) := by
  unfold col matMul rowMul
  rw [fs_swap]
  apply fs_congr; intro y
  exact fs_mul_right _ _

theorem row_product (U V : Mat q) (x : Color q) :
    row (matMul U V) x = fs (fun y => U x y * row V y) := by
  unfold row matMul rowMul
  rw [fs_swap]
  apply fs_congr; intro y
  exact fs_mul_left _ _

theorem lower_step (S : Strategy q) (i : Nat) (r t a : Rat)
    (hr : 0 < r) (htight : r*((q:Rat)-1-t) = (q:Rat)*a)
    (hprev : ∀ y, r ≤ col (A S i) y)
    (hcap : ∀ x z, matMul (A S i) (B S (i+1)) x z ≤ a) :
    ∀ z, t ≤ col (A S (i+1)) z := by
  intro z
  have h1 : r*col (B S (i+1)) z ≤ col (matMul (A S i) (B S (i+1))) z := by
    rw [col_product]
    unfold col
    rw [←fs_mul_left]
    apply fs_le; intro y
    apply Rat.mul_le_mul_of_nonneg_right (hprev y)
    exact bit_nonneg _
  have h2 : col (matMul (A S i) (B S (i+1))) z ≤ (q:Rat)*a := by
    unfold col
    rw [←fs_const q a]
    exact fs_le (fun x => hcap x z)
  have h3 := Rat.le_trans h1 h2
  rw [←htight] at h3
  have h4 := Rat.le_of_mul_le_mul_left h3 hr
  rw [col_B] at h4
  grind

def Regular (U : Mat q) (r : Rat) : Prop := (∀ x, row U x=r) ∧ (∀ y, col U y=r)

theorem terminal_regular (U : Mat q) (r : Rat) (hrow : ∀ x, row U x≤r)
    (hcol : ∀ y, r≤col U y) : Regular U r := by
  have h1 : total U ≤ (q:Rat)*r := by
    rw [←fs_const q r]; exact fs_le hrow
  have h2 : (q:Rat)*r ≤ total U := by
    rw [←fs_const q r,total_cols]; exact fs_le hcol
  have he := Rat.le_antisymm h1 h2
  refine ⟨?_,?_⟩
  · apply fs_eq_terms hrow
    rw [fs_const]
    exact he
  · intro y
    have h := fs_eq_terms hcol (by rw [fs_const,←total_cols,he]) y
    exact h.symm

theorem B_regular (S : Strategy q) (i : Nat) (t : Rat)
    (h : Regular (A S i) t) : Regular (B S i) ((q:Rat)-1-t) := by
  exact ⟨fun x => by rw [row_B,h.1 x],fun y => by rw [col_B,h.2 y]⟩

/-- Backwards tightness: if the next matrix is regular, every mandatory guess
    budget is saturated and the previous matrix is regular. -/
theorem backwards_tight (U V : Mat q) (r d a : Rat)
    (hd : 0<d) (htight : r*d=(q:Rat)*a)
    (hV : Regular V d) (hn : ∀ x y, 0≤V x y)
    (hU : ∀ y, r≤col U y) (hc : ∀ x z, matMul U V x z≤a) :
    Regular U r ∧ (∀ x z, matMul U V x z=a) := by
  have hprod : ∀ x z, matMul U V x z=a := by
    intro x z
    have h1 : r*d≤col (matMul U V) z := by
      rw [col_product,←hV.2 z]
      unfold col
      rw [←fs_mul_left]
      apply fs_le; intro y
      exact Rat.mul_le_mul_of_nonneg_right (hU y) (hn y z)
    have h2 : col (matMul U V) z≤(q:Rat)*a := by
      rw [←fs_const q a]
      exact fs_le (fun x => hc x z)
    rw [htight] at h1
    have he := Rat.le_antisymm h2 h1
    apply fs_eq_terms (fun x => hc x z) _ x
    rw [fs_const]
    exact he
  have hrows : ∀ x, row U x=r := by
    intro x
    have h1 : row (matMul U V) x = (q:Rat)*a := by
      unfold row
      calc
        _ = fs (fun _ : Fin q => a) := fs_congr (fun z => hprod x z)
        _ = _ := fs_const q a
    have h2 : row (matMul U V) x = row U x*d := by
      rw [row_product]
      calc
        _ = fs (fun y => U x y*d) := fs_congr (fun y => by rw [hV.1 y])
        _ = _ := fs_mul_right _ _
    rw [h2,←htight] at h1
    grind
  have hcols : ∀ y, col U y=r := by
    have he : total U = (q:Rat)*r := by
      unfold total
      calc
        _ = fs (fun _ : Fin q => r) := fs_congr hrows
        _ = _ := fs_const q r
    intro y
    have h := fs_eq_terms hU (by rw [fs_const,←total_cols,he]) y
    exact h.symm
  exact ⟨⟨hrows,hcols⟩,hprod⟩

/-- The diagonal of every proper losing-prefix matrix is zero. -/
theorem A_diag (S : Strategy q) (i : Nat) (x : Color q) : A S i x x=0 := by
  classical
  have h : ¬ Prefix S i x x := fun hp => prefix_ne S i hp rfl
  simp [A,bit,h]

noncomputable def centered (S : Strategy q) (i : Nat) (r : Rat) : Mat q :=
  fun x y => r/(q:Rat)-A S i x y

theorem centered_trace (S : Strategy q) (i : Nat) (r : Rat) (hq : q≠0) :
    tr (centered S i r)=r := by
  unfold tr centered
  calc
    _ = fs (fun _ : Fin q => r/(q:Rat)) := by
      apply fs_congr; intro x; rw [A_diag]; grind
    _ = _ := by
      rw [fs_const]
      have hn : (q:Rat)≠0 := fun h => hq (Rat.natCast_inj.mp h)
      have h := Rat.div_mul_cancel (a:=r) hn
      grind

/-- The full centered-product identity in rational arithmetic. -/
theorem centered_step (S : Strategy q) (i : Nat) (r t a : Rat) (hq : q≠0)
    (hU : Regular (A S i) r) (hV : Regular (A S (i+1)) t)
    (htight : r*((q:Rat)-1-t)=(q:Rat)*a)
    (hprod : ∀ x z, matMul (A S i) (B S (i+1)) x z=a) :
    matMul (centered S i r) (centered S (i+1) t)=centered S i r := by
  funext x z
  let U := A S i
  let V := A S (i+1)
  have h1 : matMul U V x z=r-U x z-a := by
    have hp := hprod x z
    have he : matMul U (B S (i+1)) x z = row U x-U x z-matMul U V x z := by
      unfold matMul rowMul row
      calc
        _ = fs (fun y => U x y - delta z y * U x y - U x y*V y z) := by
          apply fs_congr; intro y
          rw [B_complement]
          dsimp [V]
          grind
        _ = _ := by rw [fs_sub,fs_sub,fs_delta_mul]
    change matMul U (B S (i+1)) x z=a at hp
    rw [he,hU.1 x] at hp
    grind
  have hcalc : matMul (centered S i r) (centered S (i+1) t) x z =
      (q:Rat)*(r/(q:Rat)*(t/(q:Rat))) - (r/(q:Rat))*t - r*(t/(q:Rat)) + matMul U V x z := by
    unfold matMul rowMul centered
    calc
      _ = fs (fun y => r/(q:Rat)*(t/(q:Rat))-r/(q:Rat)*V y z-U x y*(t/(q:Rat))+U x y*V y z) := by
        apply fs_congr; intro y; dsimp [U,V]; grind
      _ = _ := by
        rw [fs_add,fs_sub,fs_sub,fs_const,fs_mul_left,fs_mul_right]
        change (q:Rat)*(r/(q:Rat)*(t/(q:Rat))) - r/(q:Rat)*col V z - row U x*(t/(q:Rat)) + _ = _
        rw [hV.2 z,hU.1 x]
  rw [hcalc,h1]
  change _ = r/(q:Rat)-U x z
  have hn : (q:Rat)≠0 := fun h => hq (Rat.natCast_inj.mp h)
  have hr := Rat.div_mul_cancel (a:=r) hn
  have ht := Rat.div_mul_cancel (a:=t) hn
  grind


/-- The budget caps are literal counts of each deterministic set of guesses. -/
def Caps (S : Strategy q) (N : Nat) (left right : Rat) (mid : Nat → Rat) : Prop :=
  (∀ y, fs (fun x => bit (S.L y x)) ≤ left) ∧
  (∀ i, i<N → ∀ x z, fs (fun y => bit (S.M (i+1) x z y)) ≤ mid i) ∧
  (∀ x, fs (fun y => bit (S.R x y)) ≤ right)

/-- All tight proper-path instances with an index-avoiding width chain
    of length q+1 are losing, for every deterministic local strategy. -/
theorem tight_path_impossible {q : Nat} (hq : q≠0) (S : Strategy q)
    (w a : Nat → Rat)
    (hp : ∀ i, i≤q → 0<w i)
    (hd : ∀ i, i≤q → 0<(q:Rat)-1-w i)
    (ht : ∀ i, i<q → w i*((q:Rat)-1-w (i+1))=(q:Rat)*a i)
    (havoid : ∀ i, i≤q → w i≠(i:Rat))
    (hc : Caps S q ((q:Rat)-1-w 0) (w q) a) : ¬Wins S q := by
  intro hw
  have hcap : ∀ i, i<q → ∀ x z, matMul (A S i) (B S (i+1)) x z≤a i :=
    fun i hi => product_cap S i (a i) (hc.2.1 i hi)
  have hcol : ∀ i, i≤q → ∀ y, w i≤col (A S i) y := by
    intro i
    induction i with
    | zero =>
      intro hi y
      have h := initial_col S ((q:Rat)-1-w 0) hc.1 y
      grind
    | succ i ih =>
      intro hi
      exact lower_step S i (w i) (w (i+1)) (a i) (hp i (by omega))
        (ht i (by omega)) (ih (by omega)) (hcap i (by omega))
  have hlast : Regular (A S q) (w q) :=
    terminal_regular _ _ (terminal_row S q (w q) hw hc.2.2) (hcol q (by omega))
  have hback : ∀ k, k≤q → Regular (A S (q-k)) (w (q-k)) := by
    intro k
    induction k with
    | zero => intro hk; simpa using hlast
    | succ k ih =>
      intro hk
      let i := q-(k+1)
      have hie : i+1=q-k := by dsimp [i]; omega
      have hi : i<q := by dsimp [i]; omega
      have hnext : Regular (A S (i+1)) (w (i+1)) := by
        rw [hie]; exact ih (by omega)
      exact (backwards_tight (A S i) (B S (i+1)) (w i) ((q:Rat)-1-w (i+1)) (a i)
        (hd (i+1) (by omega)) (ht i hi) (B_regular S (i+1) (w (i+1)) hnext)
        (fun _ _ => bit_nonneg _) (hcol i (by omega)) (hcap i hi)).1
  have hreg : ∀ i, i≤q → Regular (A S i) (w i) := by
    intro i hi
    have he : q-(q-i)=i := by omega
    simpa [he] using hback (q-i) (by omega)
  let P : Nat → Mat q := fun i => centered S i (w i)
  apply trace_chain_impossible P
  · intro i hi
    have hprod := (backwards_tight (A S i) (B S (i+1)) (w i) ((q:Rat)-1-w (i+1)) (a i)
      (hd (i+1) (by omega)) (ht i hi) (B_regular S (i+1) (w (i+1)) (hreg (i+1) (by omega)))
      (fun _ _ => bit_nonneg _) (hcol i (by omega)) (hcap i hi)).2
    exact centered_step S i (w i) (w (i+1)) (a i) hq (hreg i (by omega)) (hreg (i+1) (by omega)) (ht i hi) hprod
  · intro i hi
    change tr (centered S i (w i))≠(i:Rat)
    rw [centered_trace S i (w i) hq]
    exact havoid i hi

/-- The concrete 32-vertex counterexample. There are fourteen interior
    budgets 6, one 10 and fifteen 7; endpoint budgets are 9 and 14. -/
theorem no_win_30 (S : Strategy 30)
    (hc : Caps S 30 9 14 (fun i => if i<14 then 6 else if i=14 then 10 else 7)) :
    ¬Wins S 30 := by
  let w : Nat → Rat := fun i => if i<15 then 20 else 14
  let a : Nat → Rat := fun i => if i<14 then 6 else if i=14 then 10 else 7
  apply tight_path_impossible (q:=30) (by decide) S w a
  · intro i hi; dsimp [w]; split <;> grind
  · intro i hi; dsimp [w]; split <;> grind
  · intro i hi
    by_cases h : i<14
    · have h1 : i<15 := by omega
      have h2 : i+1<15 := by omega
      simp [w,a,h,h1,h2] <;> grind
    · by_cases he : i=14
      · subst i; simp [w,a] <;> grind
      · have h1 : ¬i<15 := by omega
        have h2 : ¬i+1<15 := by omega
        simp [w,a,h,he,h1,h2] <;> grind
  · intro i hi h
    by_cases hh : i<15
    · have he : (20:Rat)=(i:Rat) := by simpa [w,hh] using h
      have hn : (20:Nat)=i := Rat.natCast_inj.mp he
      omega
    · have he : (14:Rat)=(i:Rat) := by simpa [w,hh] using h
      have hn : (14:Nat)=i := Rat.natCast_inj.mp he
      omega
  · have hl : ((30:Nat):Rat)-1-w 0=9 := by simp [w]; grind
    have hr : w 30=14 := by simp [w]
    rw [hl,hr]
    exact hc

#print axioms tight_path_impossible
#print axioms no_win_30

end CompositePathGame67
