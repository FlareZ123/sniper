import Std

namespace BipartiteRestoration91

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

variable {V : Type} [DecidableEq V]
abbrev Graph (V : Type) := V → V → Bool
def symm (F : Graph V) : Prop := ∀ u v, F u v = F v u
def loopless (F : Graph V) : Prop := ∀ u, F u u = false
def ind (b : Bool) : Nat := if b then 1 else 0
def sum (L : List V) (f : V → Nat) : Nat := (L.map f).sum
def deg (L : List V) (F : Graph V) (u : V) : Nat := sum L (fun v => ind (F u v))
def codeg (L : List V) (F : Graph V) (u v : V) : Nat := sum L (fun w => ind (F u w && F v w))
def regular (L : List V) (F : Graph V) (d : Nat) : Prop := ∀ u, deg L F u = d
def star (F : Graph V) (x : V) (b : V → Bool) : Graph V := fun u v =>
  if u = x then (if v = x then false else b v) else if v = x then b u else F u v

def coloring (F : Graph V) (C : V → Bool) : Prop := ∀ u v, F u v = true → C u ≠ C v
def coloringAway (F : Graph V) (x : V) (C : V → Bool) : Prop :=
  ∀ u v, u ≠ x → v ≠ x → F u v = true → C u ≠ C v

def bipartite (F : Graph V) : Prop := ∃ C : V → Bool, coloring F C

def twins (F : Graph V) (u v : V) : Prop := u ≠ v ∧ ∀ w, w ≠ u → w ≠ v → F u w = F v w
def twinFree (F : Graph V) : Prop := ∀ u v, ¬ twins F u v

inductive Walk (F : Graph V) (keep : V → Prop) (u : V) : V → Prop
  | nil : keep u → Walk F keep u u
  | snoc {v w} : Walk F keep u v → keep w → F v w = true → Walk F keep u w

def connectedAway (F : Graph V) (x : V) : Prop :=
  ∀ u v, u ≠ x → v ≠ x → Walk F (fun a => a ≠ x) u v

theorem Walk.end_keep {F : Graph V} {keep : V → Prop} {u v : V} (h : Walk F keep u v) : keep v := by
  cases h with
  | nil hu => exact hu
  | snoc _ hw _ => exact hw

theorem Walk.invariant {F : Graph V} {keep P : V → Prop} {u v : V}
    (h : Walk F keep u v) (hu : P u)
    (step : ∀ a b, keep a → keep b → F a b = true → P a → P b) : P v := by
  induction h with
  | nil _ => exact hu
  | snoc h hw he ih => exact step _ _ h.end_keep hw he ih

private theorem eq_false {b : Bool} (h : b ≠ true) : b = false := by cases b <;> simp_all
private theorem ind_le (b : Bool) : ind b ≤ 1 := by cases b <;> decide
private theorem ind_eq {b c : Bool} (h : ind b = ind c) : b = c := by
  cases b <;> cases c <;> simp [ind] at h ⊢
private theorem sum_congr (L : List V) (f g : V → Nat) (h : ∀ u ∈ L, f u = g u) : sum L f = sum L g := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [sum, List.map_cons, List.sum_cons]
    rw [h a (by simp)]
    exact congrArg (g a + ·) (ih (fun u hu => h u (by simp [hu])))
private theorem sum_add (L : List V) (f g : V → Nat) : sum L (fun u => f u + g u) = sum L f + sum L g := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [sum, List.map_cons, List.sum_cons] at ih ⊢; omega
private theorem sum_zero (L : List V) : sum L (fun _ => 0) = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih => change 0 + sum L (fun _ => 0) = 0; omega
private theorem sum_mul (L : List V) (f : V → Nat) (d : Nat) : sum L (fun u => f u * d) = sum L f * d := by
  induction L with
  | nil => simp [sum]
  | cons a L ih =>
    change f a * d + sum L (fun u => f u * d) = (f a + sum L f) * d
    rw [ih, Nat.add_mul]

-- Single-coordinate sum identity, as in Agent65's RegularRestoration65.
theorem sum_change_one (L : List V) (x : V) (f g : V → Nat)
    (hn : L.Nodup) (hx : x ∈ L) (h : ∀ u ∈ L, u ≠ x → f u = g u) :
    sum L f + g x = sum L g + f x := by
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    have hp := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with e | hxTail
    · subst a
      have hs : sum L f = sum L g := sum_congr L f g (fun u hu =>
        h u (by simp [hu]) (by intro e; subst u; exact hp.1 hu))
      change f x + sum L f + g x = g x + sum L g + f x
      omega
    · have hne : a ≠ x := by intro e; subst a; exact hp.1 hxTail
      have he := h a (by simp) hne
      have hi := ih hp.2 hxTail (fun u hu => h u (by simp [hu]))
      change f a + sum L f + g x = g a + sum L g + f x
      omega

private theorem sum_swap (L M : List V) (f : V → V → Nat) :
    sum L (fun u => sum M (f u)) = sum M (fun v => sum L (fun u => f u v)) := by
  induction L with
  | nil => simpa [sum] using (sum_zero M).symm
  | cons a L ih =>
    change sum M (f a) + sum L (fun u => sum M (f u)) =
      sum M (fun v => f a v + sum L (fun u => f u v))
    rw [sum_add, ih]

theorem star_symm (F : Graph V) (x : V) (b : V → Bool) (hs : symm F) : symm (star F x b) := by
  intro u v
  by_cases hu : u = x <;> by_cases hv : v = x <;> simp [star, hu, hv, hs u v]

theorem star_loopless (F : Graph V) (x : V) (b : V → Bool) (hl : loopless F) : loopless (star F x b) := by
  intro u; by_cases h : u = x <;> simp [star, h, hl u]

theorem degree_change (L : List V) (F : Graph V) (x u : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hu : u ≠ x) :
    deg L F u + ind (b u) = deg L (star F x b) u + ind (F u x) := by
  have h := sum_change_one L x (fun v => ind (F u v))
    (fun v => ind (star F x b u v)) hn hx (by intro v _ hv; simp [star, hu, hv])
  simpa [deg, star, hu] using h

theorem common_change (L : List V) (F : Graph V) (x u v : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hu : u ≠ x) (hv : v ≠ x) :
    codeg L F u v + ind (b u && b v) =
      codeg L (star F x b) u v + ind (F u x && F v x) := by
  have h := sum_change_one L x (fun w => ind (F u w && F v w))
    (fun w => ind (star F x b u w && star F x b v w)) hn hx
    (by intro w _ hw; simp [star, hu, hv, hw])
  simpa [codeg, star, hu, hv] using h

private theorem sum_one (L : List V) (x : V) (a : Nat) (hn : L.Nodup) (hx : x ∈ L) :
    sum L (fun v => if v = x then a else 0) = a := by
  have h := sum_change_one L x (fun v => if v = x then a else 0) (fun _ => 0) hn hx
    (by intro v _ hv; simp [hv])
  rw [sum_zero] at h; simpa using h

-- Handshake identity: changing the star changes total degree by twice
-- the change at its center.
theorem total_change (L : List V) (F : Graph V) (x : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hs : symm F) (hl : loopless F) :
    sum L (deg L F) + 2 * deg L (star F x b) x =
      sum L (deg L (star F x b)) + 2 * deg L F x := by
  let H := star F x b
  have hHs : symm H := star_symm F x b hs
  have hHl : loopless H := star_loopless F x b hl
  let f := fun u => (deg L F u + ind (H u x)) + (if u = x then deg L H x else 0)
  let g := fun u => (deg L H u + ind (F u x)) + (if u = x then deg L F x else 0)
  have he : sum L f = sum L g := by
    apply sum_congr; intro u hu
    by_cases h : u = x
    · subst u; simp [f, g, hl x, hHl x, ind]; omega
    · have hh := degree_change L F x u b hn hx h
      have hb : H u x = b u := by simp [H, star, h]
      simp [f, g, h, hb, H, hh]
  have hf : sum L (fun u => ind (H u x)) = deg L H x := by
    apply sum_congr; intro u hu; rw [hHs u x]
  have hg : sum L (fun u => ind (F u x)) = deg L F x := by
    apply sum_congr; intro u hu; rw [hs u x]
  change sum L (fun u => (deg L F u + ind (H u x)) + (if u = x then deg L H x else 0)) =
    sum L (fun u => (deg L H u + ind (F u x)) + (if u = x then deg L F x else 0)) at he
  simp only [sum_add] at he
  rw [hf, hg, sum_one L x (deg L H x) hn hx, sum_one L x (deg L F x) hn hx] at he
  change sum L (deg L F) + 2 * deg L H x = sum L (deg L H) + 2 * deg L F x
  omega

theorem equal_center_degrees (L : List V) (F : Graph V) (x y : V) (bx by' : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symm F) (hl : loopless F)
    (d : Nat) (rx : regular L (star F x bx) d) (ry : regular L (star F y by') d) :
    deg L F x = deg L F y := by
  have ex := total_change L F x bx hn hx hs hl
  have ey := total_change L F y by' hn hy hs hl
  have sx : sum L (deg L (star F x bx)) = sum L (fun _ => d) := sum_congr L _ _ (fun u _ => rx u)
  have sy : sum L (deg L (star F y by')) = sum L (fun _ => d) := sum_congr L _ _ (fun u _ => ry u)
  rw [rx x, sx] at ex; rw [ry y, sy] at ey; omega

theorem high_anchor (L : List V) (F : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star F x b) d) (h : d < deg L F q) : F q x = true ∧ b q = false := by
  have hh := degree_change L F x q b hn hx hq
  rw [r q] at hh
  cases h1 : F q x <;> cases h2 : b q <;> simp [h1,h2,ind] at hh ⊢ <;> omega

theorem low_anchor (L : List V) (F : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star F x b) d) (h : deg L F q < d) : F q x = false ∧ b q = true := by
  have hh := degree_change L F x q b hn hx hq
  rw [r q] at hh
  cases h1 : F q x <;> cases h2 : b q <;> simp [h1,h2,ind] at hh ⊢ <;> omega

theorem normal_anchor (L : List V) (F : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star F x b) d) (h : deg L F q = d) : F q x = b q := by
  have hh := degree_change L F x q b hn hx hq
  rw [r q, h] at hh
  exact ind_eq (by omega)

theorem degree_range (L : List V) (F : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star F x b) d) : deg L F q ≤ d+1 ∧ d ≤ deg L F q+1 := by
  have h := degree_change L F x q b hn hx hq
  rw [r q] at h
  have := ind_le (b q); have := ind_le (F q x); omega

theorem regular_unique (L : List V) (F : Graph V) (x : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hs : symm F) (hl : loopless F)
    (d : Nat) (rF : regular L F d) (rH : regular L (star F x b) d) : star F x b = F := by
  have hb : ∀ u, u ≠ x → b u = F u x := fun u hu => (normal_anchor L F x u b hn hx hu d rH (rF u)).symm
  funext u v
  by_cases hu : u = x
  · subst u; by_cases hv : v = x
    · subst v; simp [star, hl x]
    · simp [star, hv, hb v hv, hs v x]
  · by_cases hv : v = x
    · subst v; simp [star, hu, hb u hu]
    · simp [star, hu, hv]

-- Generic coloring tools.
theorem coloring_away_of_star (F : Graph V) (x : V) (b C : V → Bool)
    (h : coloring (star F x b) C) : coloringAway F x C := by
  intro u v hu hv he; apply h; simpa [star,hu,hv] using he

def normColor (C : V → Bool) (q : V) : V → Bool := fun u => C u != C q

theorem norm_away (F : Graph V) (x q : V) (C : V → Bool)
    (h : coloringAway F x C) : coloringAway F x (normColor C q) := by
  intro u v hu hv he
  have h' := h u v hu hv he
  unfold normColor
  revert h'
  generalize C u = a
  generalize C v = b
  generalize C q = c
  cases a <;> cases b <;> cases c <;> decide

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

theorem maj_flip (a b c a' b' c' : Bool) (ha : a ≠ a') (hb : b ≠ b') (hc : c ≠ c') :
    maj a b c ≠ maj a' b' c' := by
  revert ha hb hc
  cases a <;> cases b <;> cases c <;> cases a' <;> cases b' <;> cases c' <;> decide

theorem maj_two_left (a b c : Bool) (h : a = b) : maj a b c = a := by
  subst b; cases a <;> cases c <;> decide

theorem maj_two_right (a b c : Bool) (h : b = c) : maj a b c = b := by
  subst c; cases a <;> cases b <;> decide

theorem maj_two_outer (a b c : Bool) (h : a = c) : maj a b c = a := by
  subst c; cases a <;> cases b <;> decide

-- Common neighbor outside three deleted centers permits majority gluing.
-- No connectivity assumption is required for this part.
theorem common_neighbor_glue (F : Graph V) (x y z q : V) (Cx Cy Cz : V → Bool)
    (hs : symm F) (hl : loopless F) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hqx : q ≠ x) (hqy : q ≠ y) (hqz : q ≠ z)
    (eqx : F q x = true) (eqy : F q y = true) (eqz : F q z = true)
    (px : coloringAway F x Cx) (py : coloringAway F y Cy) (pz : coloringAway F z Cz) : bipartite F := by
  let X := normColor Cx q
  let Y := normColor Cy q
  let Z := normColor Cz q
  have pX : coloringAway F x X := norm_away F x q Cx px
  have pY : coloringAway F y Y := norm_away F y q Cy py
  have pZ : coloringAway F z Z := norm_away F z q Cz pz
  have xY : Y x = true := by simpa [Y,normColor] using py q x hqy hxy eqx |>.symm
  have xZ : Z x = true := by simpa [Z,normColor] using pz q x hqz hxz eqx |>.symm
  have yX : X y = true := by simpa [X,normColor] using px q y hqx hxy.symm eqy |>.symm
  have yZ : Z y = true := by simpa [Z,normColor] using pz q y hqz hyz eqy |>.symm
  have zX : X z = true := by simpa [X,normColor] using px q z hqx hxz.symm eqz |>.symm
  have zY : Y z = true := by simpa [Y,normColor] using py q z hqy hyz.symm eqz |>.symm
  let C := fun u => maj (X u) (Y u) (Z u)
  have hxC : C x = true := by simp [C,maj,xY,xZ]
  have hyC : C y = true := by simp [C,maj,yX,yZ]
  have hzC : C z = true := by simp [C,maj,zX,zY]
  have atX : ∀ v, F x v = true → C v = false := by
    intro v he
    have hvy : v ≠ y := by intro h; subst v; exact pZ x y hxz hyz he (by simp [xZ,yZ])
    have hvz : v ≠ z := by intro h; subst v; exact pY x z hxy hyz.symm he (by simp [xY,zY])
    have yv := pY x v hxy hvy he
    have zv := pZ x v hxz hvz he
    have ey : Y v = false := by cases h : Y v <;> simp_all
    have ez : Z v = false := by cases h : Z v <;> simp_all
    simp [C,maj,ey,ez]
  have atY : ∀ v, F y v = true → C v = false := by
    intro v he
    have hvx : v ≠ x := by intro h; subst v; exact pZ y x hyz hxz he (by simp [yZ,xZ])
    have hvz : v ≠ z := by intro h; subst v; exact pX y z hxy.symm hxz.symm he (by simp [yX,zX])
    have xv := pX y v hxy.symm hvx he
    have zv := pZ y v hyz hvz he
    have ex : X v = false := by cases h : X v <;> simp_all
    have ez : Z v = false := by cases h : Z v <;> simp_all
    simp [C,maj,ex,ez]
  have atZ : ∀ v, F z v = true → C v = false := by
    intro v he
    have hvx : v ≠ x := by intro h; subst v; exact pY z x hyz.symm hxy he (by simp [zY,xY])
    have hvy : v ≠ y := by intro h; subst v; exact pX z y hxz.symm hxy.symm he (by simp [zX,yX])
    have xv := pX z v hxz.symm hvx he
    have yv := pY z v hyz.symm hvy he
    have ex : X v = false := by cases h : X v <;> simp_all
    have ey : Y v = false := by cases h : Y v <;> simp_all
    simp [C,maj,ex,ey]
  refine ⟨C, ?_⟩
  intro u v he
  by_cases hux : u = x
  · subst u; simp [hxC, atX v he]
  by_cases huy : u = y
  · subst u; simp [hyC, atY v he]
  by_cases huz : u = z
  · subst u; simp [hzC, atZ v he]
  by_cases hvx : v = x
  · subst v; have e := atX u ((hs x u).trans he); simp [hxC,e]
  by_cases hvy : v = y
  · subst v; have e := atY u ((hs y u).trans he); simp [hyC,e]
  by_cases hvz : v = z
  · subst v; have e := atZ u ((hs z u).trans he); simp [hzC,e]
  exact maj_flip _ _ _ _ _ _ (pX u v hux hvx he) (pY u v huy hvy he) (pZ u v huz hvz he)


private theorem sum_le (L : List V) (f g : V → Nat) (h : ∀ v ∈ L, f v ≤ g v) : sum L f ≤ sum L g := by
  induction L with
  | nil => simp [sum]
  | cons a L ih =>
    change f a + sum L f ≤ g a + sum L g
    have ha := h a (by simp)
    have hb := ih (fun v hv => h v (by simp [hv]))
    omega

private theorem bool_xor_flip (a b c d : Bool) : a ≠ c → b ≠ d → (a != b) = (c != d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def sig (Cx Cy Cz : V → Bool) (v : V) : Bool × Bool := (Cx v != Cy v, Cx v != Cz v)

theorem sig_edge (Cx Cy Cz : V → Bool) (u v : V)
    (hx : Cx u ≠ Cx v) (hy : Cy u ≠ Cy v) (hz : Cz u ≠ Cz v) : sig Cx Cy Cz u = sig Cx Cy Cz v := by
  exact Prod.ext (bool_xor_flip _ _ _ _ hx hy) (bool_xor_flip _ _ _ _ hx hz)

private theorem xor_equal_iff (a b c d : Bool) : (a != b) = (c != d) → (a = c ↔ b = d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def among (x y z u : V) : Prop := u = x ∨ u = y ∨ u = z

theorem signature_partner {S : Type} (F : Graph V) (x y z : V) (K : V → S)
    (hxy : x ≠ y) (hxz : x ≠ z) (cx : connectedAway F x)
    (outside : ∃ v, v ≠ x ∧ v ≠ y ∧ v ≠ z ∧ K v = K x)
    (edge : ∀ u v, F u v = true → (among x y z u ∧ among x y z v) ∨ K u = K v) :
    K x = K y ∨ K x = K z := by
  apply Classical.byContradiction
  intro h
  have hy : K x ≠ K y := fun e => h (Or.inl e)
  have hz : K x ≠ K z := fun e => h (Or.inr e)
  obtain ⟨v,hvx,hvy,hvz,hv⟩ := outside
  have p := cx v y hvx hxy.symm
  have e := p.invariant (P := fun w => K w = K x) hv (by
    intro a b ha hb he hka
    rcases edge a b he with ht | hsame
    · rcases ht.1 with hax | hay | haz
      · exact False.elim (ha hax)
      · subst a; exact False.elim (hy hka.symm)
      · subst a; exact False.elim (hz hka.symm)
    · exact hsame.symm.trans hka)
  exact hy e.symm

-- All three colorings agree on edge-parity of all nontriangle edges.
-- Three nonisolated triangle centers with connected vertex-deleted cards
-- cannot sustain the inconsistent triangle parity.
theorem retained_triangle_impossible (F : Graph V) (x y z : V) (Cx Cy Cz : V → Bool)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (cx : connectedAway F x) (cy : connectedAway F y) (cz : connectedAway F z)
    (ext : ∀ a, among x y z a → ∃ v, ¬ among x y z v ∧ F a v = true)
    (px : Cx y ≠ Cx z) (py : Cy x ≠ Cy z) (pz : Cz x ≠ Cz y)
    (retained : ∀ u v, F u v = true → ¬ (among x y z u ∧ among x y z v) →
      Cx u ≠ Cx v ∧ Cy u ≠ Cy v ∧ Cz u ≠ Cz v) : False := by
  let K := sig Cx Cy Cz
  have invariant : ∀ u v, F u v = true → (among x y z u ∧ among x y z v) ∨ K u = K v := by
    intro u v he
    by_cases h : among x y z u ∧ among x y z v
    · exact Or.inl h
    · obtain ⟨a,b,c⟩ := retained u v he h
      exact Or.inr (sig_edge Cx Cy Cz u v a b c)
  have outside : ∀ a, among x y z a → ∃ v, ¬ among x y z v ∧ K v = K a := by
    intro a ha
    obtain ⟨v,hv,he⟩ := ext a ha
    rcases invariant a v he with h | h
    · exact False.elim (hv h.2)
    · exact ⟨v,hv,h.symm⟩
  have ox := outside x (Or.inl rfl)
  have oy := outside y (Or.inr (Or.inl rfl))
  have oz := outside z (Or.inr (Or.inr rfl))
  have ex : K x = K y ∨ K x = K z := signature_partner F x y z K hxy hxz cx
    (by obtain ⟨v,hv,he⟩ := ox; exact ⟨v,fun h => hv (Or.inl h),fun h => hv (Or.inr (Or.inl h)),fun h => hv (Or.inr (Or.inr h)),he⟩) invariant
  have ey : K y = K x ∨ K y = K z := signature_partner F y x z K hxy.symm hyz cy
    (by obtain ⟨v,hv,he⟩ := oy; exact ⟨v,fun h => hv (Or.inr (Or.inl h)),fun h => hv (Or.inl h),fun h => hv (Or.inr (Or.inr h)),he⟩)
    (by intro u v he; simpa [among,or_comm,or_left_comm,or_assoc] using invariant u v he)
  have ez : K z = K x ∨ K z = K y := signature_partner F z x y K hxz.symm hyz.symm cz
    (by obtain ⟨v,hv,he⟩ := oz; exact ⟨v,fun h => hv (Or.inr (Or.inr h)),fun h => hv (Or.inl h),fun h => hv (Or.inr (Or.inl h)),he⟩)
    (by intro u v he; simpa [among,or_comm,or_left_comm,or_assoc] using invariant u v he)
  have eall : K x = K y ∧ K x = K z := by
    rcases ex with h | h
    · rcases ez with h' | h'
      · exact ⟨h,h'.symm⟩
      · exact ⟨h,h.trans h'.symm⟩
    · rcases ey with h' | h'
      · exact ⟨h'.symm,h⟩
      · exact ⟨h.trans h'.symm,h⟩
  have exy := congrArg Prod.snd eall.1
  have exz := congrArg Prod.fst eall.2
  have nxz : Cx x ≠ Cx z := fun h => py ((xor_equal_iff _ _ _ _ exz).mp h)
  have nxy : Cx x ≠ Cx y := fun h => pz ((xor_equal_iff _ _ _ _ exy).mp h)
  revert px nxz nxy
  generalize Cx x = a
  generalize Cx y = b
  generalize Cx z = c
  cases a <;> cases b <;> cases c <;> decide

private theorem outside_neighbor (L : List V) (F : Graph V) (x y z : V)
    (hn : L.Nodup) (hy : y ∈ L) (hz : z ∈ L) (hl : loopless F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hd : 3 ≤ deg L F x) :
    ∃ v, ¬ among x y z v ∧ F x v = true := by
  apply Classical.byContradiction
  intro h
  have hle : ∀ v ∈ L, ind (F x v) ≤ (if v=y then 1 else 0) + (if v=z then 1 else 0) := by
    intro v hv
    by_cases h1 : v=y
    · simp [h1]; have := ind_le (F x y); omega
    by_cases h2 : v=z
    · simp [h2]; have := ind_le (F x z); omega
    have hf : F x v = false := by
      by_cases h3 : v=x
      · subst v; exact hl x
      · cases he : F x v
        · rfl
        · exact False.elim (h ⟨v,by simp [among,h1,h2,h3],he⟩)
    simp [hf,h1,h2,ind]
  have hs := sum_le L (fun v => ind (F x v)) _ hle
  rw [sum_add, sum_one L y 1 hn hy, sum_one L z 1 hn hz] at hs
  change deg L F x ≤ 2 at hs; omega

-- Main bipartiteness theorem. A genuinely nonbipartite rival cannot share
-- three cards of a connected regular bipartite graph. The three deletion
-- connectedness hypotheses concern the actual graph, not its coloring.
theorem bipartite_of_three_restorations (L : List V) (F : Graph V) (x y z : V)
    (bx by' bz Cx Cy Cz : V → Bool)
    (hn : L.Nodup) (full : ∀ v, v ∈ L) (hs : symm F) (hl : loopless F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (d : Nat) (hd : 2 ≤ d)
    (rx : regular L (star F x bx) d) (ry : regular L (star F y by') d) (rz : regular L (star F z bz) d)
    (px : coloring (star F x bx) Cx) (py : coloring (star F y by') Cy) (pz : coloring (star F z bz) Cz)
    (cx : connectedAway F x) (cy : connectedAway F y) (cz : connectedAway F z) : bipartite F := by
  classical
  apply Classical.byContradiction
  intro hnot
  have dxy := equal_center_degrees L F x y bx by' hn (full x) (full y) hs hl d rx ry
  have dxz := equal_center_degrees L F x z bx bz hn (full x) (full z) hs hl d rx rz
  have drange : ∀ v, deg L F v ≤ d+1 ∧ d ≤ deg L F v+1 := by
    intro v; by_cases h : v=x
    · subst v; exact degree_range L F y x by' hn (full y) hxy d ry
    · exact degree_range L F x v bx hn (full x) h d rx
  have px' := coloring_away_of_star F x bx Cx px
  have py' := coloring_away_of_star F y by' Cy py
  have pz' := coloring_away_of_star F z bz Cz pz
  have noHighOutside : ∀ v, ¬ among x y z v → deg L F v ≤ d := by
    intro v hv
    apply Classical.byContradiction
    intro h
    have hhigh : d < deg L F v := by omega
    have h1 : v ≠ x := fun e => hv (Or.inl e)
    have h2 : v ≠ y := fun e => hv (Or.inr (Or.inl e))
    have h3 : v ≠ z := fun e => hv (Or.inr (Or.inr e))
    exact hnot (common_neighbor_glue F x y z v Cx Cy Cz hs hl hxy hxz hyz h1 h2 h3
      (high_anchor L F x v bx hn (full x) h1 d rx hhigh).1
      (high_anchor L F y v by' hn (full y) h2 d ry hhigh).1
      (high_anchor L F z v bz hn (full z) h3 d rz hhigh).1 px' py' pz')
  have tt := total_change L F x bx hn (full x) hs hl
  rw [rx x, sum_congr L (deg L (star F x bx)) (fun _ => d) (fun u _ => rx u)] at tt
  by_cases high : d < deg L F x
  · have highY : d < deg L F y := by omega
    have highZ : d < deg L F z := by omega
    have eXY := (high_anchor L F y x by' hn (full y) hxy d ry high).1
    have eXZ := (high_anchor L F z x bz hn (full z) hxz d rz high).1
    have eYZ := (high_anchor L F z y bz hn (full z) hyz d rz highY).1
    have retained_one : ∀ a b, among x y z a → ¬ among x y z b → (F a b = true) → deg L F b = d := by
      intro a b ha hb he
      have hbnd := noHighOutside b hb
      apply Classical.byContradiction
      intro hne
      have hlo : deg L F b < d := by omega
      rcases ha with e | e | e
      · subst a; have h := (low_anchor L F x b bx hn (full x) (fun e => hb (Or.inl e)) d rx hlo).1
        rw [hs x b, h] at he; contradiction
      · subst a; have h := (low_anchor L F y b by' hn (full y) (fun e => hb (Or.inr (Or.inl e))) d ry hlo).1
        rw [hs y b, h] at he; contradiction
      · subst a; have h := (low_anchor L F z b bz hn (full z) (fun e => hb (Or.inr (Or.inr e))) d rz hlo).1
        rw [hs z b, h] at he; contradiction
    have preserve : ∀ a, among x y z a → ∀ B, regular L (star F a B) d → ∀ u v,
        F u v = true → ¬ (among x y z u ∧ among x y z v) → star F a B u v = true := by
      intro a ha B r u v he hnt
      by_cases hu : u=a
      · subst u
        have hv : ¬ among x y z v := fun hv => hnt ⟨ha,hv⟩
        have hva : v ≠ a := by intro e; subst v; exact hv ha
        have hnorm := retained_one a v ha hv he
        have eq := normal_anchor L F a v B hn (full a) hva d r hnorm
        simpa [star,hva,← eq,hs v a] using he
      · by_cases hv : v=a
        · subst v
          have hu' : ¬ among x y z u := fun h => hnt ⟨h,ha⟩
          have hnorm := retained_one a u ha hu' ((hs a u).trans he)
          have eq := normal_anchor L F a u B hn (full a) hu d r hnorm
          simpa [star,hu,← eq] using he
        · simpa [star,hu,hv] using he
    apply retained_triangle_impossible F x y z Cx Cy Cz hxy hxz hyz cx cy cz
    · intro a ha
      rcases ha with e | e | e
      · subst a; exact outside_neighbor L F x y z hn (full y) (full z) hl hxy hxz (by omega)
      · subst a
        obtain ⟨v,hv,he⟩ := outside_neighbor L F y x z hn (full x) (full z) hl hxy.symm hyz (by omega)
        exact ⟨v,by simpa [among,or_comm,or_left_comm,or_assoc] using hv,he⟩
      · subst a
        obtain ⟨v,hv,he⟩ := outside_neighbor L F z x y hn (full x) (full y) hl hxz.symm hyz.symm (by omega)
        exact ⟨v,by simpa [among,or_comm,or_left_comm,or_assoc] using hv,he⟩
    · exact px' y z hxy.symm hxz.symm eYZ
    · exact py' x z hxy hyz.symm eXZ
    · exact pz' x y hxz hyz eXY
    · intro u v he hnt
      exact ⟨px u v (preserve x (Or.inl rfl) bx rx u v he hnt),
        py u v (preserve y (Or.inr (Or.inl rfl)) by' ry u v he hnt),
        pz u v (preserve z (Or.inr (Or.inr rfl)) bz rz u v he hnt)⟩
  · have all_le : ∀ v, deg L F v ≤ d := by
      intro v; by_cases hv : among x y z v
      · rcases hv with e | e | e <;> subst v <;> omega
      · exact noHighOutside v hv
    by_cases low : deg L F x < d
    · have hle : ∀ v ∈ L, deg L F v + ((if v=x then 1 else 0) + (if v=y then 1 else 0) + (if v=z then 1 else 0)) ≤ d := by
        intro v hv
        by_cases e1 : v=x
        · subst v; simp [hxy,hxz]; omega
        by_cases e2 : v=y
        · subst v; simp [hxy.symm,hyz]; omega
        by_cases e3 : v=z
        · subst v; simp [hxz.symm,hyz.symm]; omega
        · simp [e1,e2,e3]; exact all_le v
      have ss := sum_le L _ (fun _ => d) hle
      rw [sum_add,sum_add,sum_add,sum_one L x 1 hn (full x),sum_one L y 1 hn (full y),sum_one L z 1 hn (full z)] at ss
      have hdx := drange x
      omega
    · have regF : regular L F d := by
        intro v
        have hle := all_le v
        apply Classical.byContradiction
        intro hne
        have hlo : deg L F v < d := by omega
        have h : ∀ u ∈ L, deg L F u + (if u=v then 1 else 0) ≤ d := by
          intro u hu; by_cases e : u=v
          · subst u; simp; omega
          · simp [e]; exact all_le u
        have ss := sum_le L _ (fun _ => d) h
        rw [sum_add,sum_one L v 1 hn (full v)] at ss
        omega
      have e := regular_unique L F x bx hn (full x) hs hl d regF rx
      exact hnot ⟨Cx, e ▸ px⟩


-- Colorings on a connected card agree up to a global flip.
private theorem color_step (a b c d : Bool) : a ≠ b → c ≠ d → a = c → b = d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def align (C D : V → Bool) (q : V) : V → Bool := fun u => (D u != D q) != C q

theorem align_preserves_eq (C D : V → Bool) (q u v : V) :
    align C D q u = align C D q v ↔ D u = D v := by
  unfold align
  generalize D u = a; generalize D v = b; generalize D q = c; generalize C q = d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem align_coloring (F : Graph V) (C D : V → Bool) (q : V)
    (h : coloring F D) : coloring F (align C D q) := by
  intro u v e he; exact h u v e ((align_preserves_eq C D q u v).mp he)

theorem align_on_card (F : Graph V) (x q : V) (C D : V → Bool)
    (cx : connectedAway F x) (hq : q ≠ x) (pC : coloringAway F x C) (pD : coloringAway F x D) :
    ∀ v, v ≠ x → align C D q v = C v := by
  intro v hv
  have atq : align C D q q = C q := by unfold align; cases D q <;> cases C q <;> rfl
  have h := cx q v hq hv
  exact h.invariant (P := fun w => align C D q w = C w) atq (by
    intro a b ha hb he hab
    have e1 : align C D q a ≠ align C D q b := fun e => pD a b ha hb he ((align_preserves_eq C D q a b).mp e)
    exact color_step _ _ _ _ e1 (pC a b ha hb he) hab)

def trueCount (L : List V) (C : V → Bool) : Nat := sum L (fun v => ind (C v))
def falseCount (L : List V) (C : V → Bool) : Nat := sum L (fun v => ind (!C v))
def balanced (L : List V) (C : V → Bool) : Prop := trueCount L C = falseCount L C

private theorem degree_side_eq (L : List V) (F : Graph V) (C : V → Bool)
    (hs : symm F) (p : coloring F C) :
    sum L (fun u => ind (C u) * deg L F u) = sum L (fun u => ind (!C u) * deg L F u) := by
  let f := fun u v => ind (C u) * ind (F u v)
  have t : ∀ u v, f u v = ind (!C v) * ind (F v u) := by
    intro u v
    unfold f
    rw [← hs u v]
    by_cases h : F u v = true
    · have h' := p u v h
      rw [h]; simp [ind]
      revert h'
      generalize C u = a; generalize C v = b
      cases a <;> cases b <;> decide
    · have hf : F u v = false := eq_false h
      simp [hf,ind]
  have e1 : sum L (fun u => ind (C u) * deg L F u) = sum L (fun u => sum L (f u)) := by
    apply sum_congr; intro u hu
    unfold deg f
    rw [Nat.mul_comm]
    rw [← sum_mul L (fun v => ind (F u v)) (ind (C u))]
    apply sum_congr; intro v hv; exact Nat.mul_comm _ _
  have e2 : sum L (fun v => sum L (fun u => f u v)) = sum L (fun v => ind (!C v) * deg L F v) := by
    apply sum_congr; intro v hv
    have ee : sum L (fun u => f u v) = sum L (fun u => ind (F v u) * ind (!C v)) := by
      apply sum_congr; intro u hu; rw [t u v, Nat.mul_comm]
    rw [ee, sum_mul, Nat.mul_comm]; rfl
  exact e1.trans ((sum_swap L L f).trans e2)

theorem regular_color_balanced (L : List V) (F : Graph V) (C : V → Bool) (d : Nat)
    (hs : symm F) (p : coloring F C) (r : regular L F d) (hd : 0 < d) : balanced L C := by
  have e := degree_side_eq L F C hs p
  have e1 : sum L (fun u => ind (C u) * deg L F u) = sum L (fun u => ind (C u) * d) := by
    apply sum_congr; intro u hu; rw [r u]
  have e2 : sum L (fun u => ind (!C u) * deg L F u) = sum L (fun u => ind (!C u) * d) := by
    apply sum_congr; intro u hu; rw [r u]
  rw [e1,e2,sum_mul,sum_mul] at e
  exact Nat.eq_of_mul_eq_mul_right hd e

-- All restored centers either retain their color, or all flip.
theorem color_flip_uniform (L : List V) (C D E : V → Bool) (x y : V)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L)
    (aD : ∀ v, v ≠ x → D v = C v) (aE : ∀ v, v ≠ y → E v = C v)
    (bD : balanced L D) (bE : balanced L E) : (D x = C x ↔ E y = C y) := by
  have t1 := sum_change_one L x (fun v => ind (D v)) (fun v => ind (C v)) hn hx (by intro v _ hv; rw [aD v hv])
  have t2 := sum_change_one L x (fun v => ind (!D v)) (fun v => ind (!C v)) hn hx (by intro v _ hv; rw [aD v hv])
  have t3 := sum_change_one L y (fun v => ind (E v)) (fun v => ind (C v)) hn hy (by intro v _ hv; rw [aE v hv])
  have t4 := sum_change_one L y (fun v => ind (!E v)) (fun v => ind (!C v)) hn hy (by intro v _ hv; rw [aE v hv])
  change trueCount L D + ind (C x) = trueCount L C + ind (D x) at t1
  change falseCount L D + ind (!C x) = falseCount L C + ind (!D x) at t2
  change trueCount L E + ind (C y) = trueCount L C + ind (E y) at t3
  change falseCount L E + ind (!C y) = falseCount L C + ind (!E y) at t4
  unfold balanced at bD bE
  revert t1 t2 t3 t4
  generalize C x = a; generalize D x = b; generalize C y = c; generalize E y = e
  cases a <;> cases b <;> cases c <;> cases e <;> simp [ind] <;> omega

private theorem bool_eq_of_ne (a b c : Bool) : a ≠ b → a ≠ c → b = c := by
  cases a <;> cases b <;> cases c <;> decide

private theorem flipped_neighbor_high (L : List V) (F : Graph V) (x v : V) (b C D : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hv : v ≠ x) (d : Nat)
    (pF : coloring F C) (pH : coloring (star F x b) D) (r : regular L (star F x b) d)
    (aD : ∀ u, u ≠ x → D u = C u) (flip : D x ≠ C x) :
    F v x = true ↔ d < deg L F v := by
  constructor
  · intro he
    have same : D v = D x := by rw [aD v hv]; exact bool_eq_of_ne _ _ _ (pF v x he).symm flip.symm
    have hb : b v = false := by
      cases h : b v
      · rfl
      · have hh : star F x b v x = true := by simp [star,hv,h]
        exact False.elim (pH v x hh same)
    have e := degree_change L F x v b hn hx hv
    rw [r v,he,hb] at e; simp [ind] at e; omega
  · intro h; exact (high_anchor L F x v b hn hx hv d r h).1

theorem flip_twins (L : List V) (F : Graph V) (x y : V) (bx by' C D E : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symm F) (hxy : x ≠ y) (d : Nat)
    (rD : regular L (star F x bx) d) (rE : regular L (star F y by') d)
    (pC : coloring F C) (pD : coloring (star F x bx) D) (pE : coloring (star F y by') E)
    (aD : ∀ v, v ≠ x → D v = C v) (aE : ∀ v, v ≠ y → E v = C v)
    (flipD : D x ≠ C x) (flipE : E y ≠ C y) : twins F x y := by
  refine ⟨hxy,?_⟩
  intro v hvx hvy
  rw [hs x v,hs y v]
  have h1 := flipped_neighbor_high L F x v bx C D hn hx hvx d pC pD rD aD flipD
  have h2 := flipped_neighbor_high L F y v by' C E hn hy hvy d pC pE rE aE flipE
  exact Bool.eq_iff_iff.mpr (h1.trans h2.symm)

-- The gap condition is restricted to pairs in a common color class.
def sameSideAdmissible (L : List V) (F : Graph V) (C : V → Bool) (P : Nat → Prop) : Prop :=
  ∀ u v, u ≠ v → C u = C v → P (codeg L F u v)
def gap (P : Nat → Prop) : Prop := ∀ a b, P a → P b → a ≤ b+1 → b ≤ a+1 → a=b

theorem aligned_anchor_twins (L : List V) (F : Graph V) (x y q : V) (bx by' C : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symm F)
    (hxy : x ≠ y) (hqx : q ≠ x) (hqy : q ≠ y) (d : Nat) (P : Nat → Prop) (g : gap P)
    (rD : regular L (star F x bx) d) (rE : regular L (star F y by') d)
    (pC : coloring F C) (pD : coloring (star F x bx) C) (pE : coloring (star F y by') C)
    (aD : sameSideAdmissible L (star F x bx) C P) (aE : sameSideAdmissible L (star F y by') C P)
    (hq : deg L F q ≠ d) : twins F x y := by
  refine ⟨hxy,?_⟩
  intro v hvx hvy
  rw [hs x v,hs y v]
  have lowOrHigh : deg L F q < d ∨ d < deg L F q := by omega
  rcases lowOrHigh with low | high
  · obtain ⟨Ax,Bx⟩ := low_anchor L F x q bx hn hx hqx d rD low
    obtain ⟨Ay,By⟩ := low_anchor L F y q by' hn hy hqy d rE low
    by_cases hvq : v=q
    · subst v; rw [Ax,Ay]
    have cx : C q ≠ C x := pD q x (by simp [star,hqx,Bx])
    have cy : C q ≠ C y := pE q y (by simp [star,hqy,By])
    by_cases hcol : C q = C v
    · have hcx := common_change L F x q v bx hn hx hqx hvx
      have hcy := common_change L F y q v by' hn hy hqy hvy
      rw [Ax,Bx] at hcx; rw [Ay,By] at hcy
      simp only [Bool.true_and,Bool.false_and] at hcx hcy
      have hc := g _ _ (aD q v (Ne.symm hvq) hcol) (aE q v (Ne.symm hvq) hcol)
        (by have := ind_le (bx v); omega) (by have := ind_le (by' v); omega)
      have dx := degree_change L F x v bx hn hx hvx
      have dy := degree_change L F y v by' hn hy hvy
      rw [rD v] at dx; rw [rE v] at dy
      exact ind_eq (by omega)
    · have ex : C v = C x := bool_eq_of_ne _ _ _ hcol cx
      have ey : C v = C y := bool_eq_of_ne _ _ _ hcol cy
      have fx : F v x = false := eq_false (fun h => pC v x h ex)
      have fy : F v y = false := eq_false (fun h => pC v y h ey)
      rw [fx,fy]
  · obtain ⟨Ax,Bx⟩ := high_anchor L F x q bx hn hx hqx d rD high
    obtain ⟨Ay,By⟩ := high_anchor L F y q by' hn hy hqy d rE high
    by_cases hvq : v=q
    · subst v; rw [Ax,Ay]
    have cx := pC q x Ax
    have cy := pC q y Ay
    by_cases hcol : C q = C v
    · have hcx := common_change L F x q v bx hn hx hqx hvx
      have hcy := common_change L F y q v by' hn hy hqy hvy
      rw [Ax,Bx] at hcx; rw [Ay,By] at hcy
      simp only [Bool.true_and,Bool.false_and] at hcx hcy
      have hc := g _ _ (aD q v (Ne.symm hvq) hcol) (aE q v (Ne.symm hvq) hcol)
        (by have := ind_le (F v y); omega) (by have := ind_le (F v x); omega)
      exact ind_eq (by omega)
    · have ex : C v = C x := bool_eq_of_ne _ _ _ hcol cx
      have ey : C v = C y := bool_eq_of_ne _ _ _ hcol cy
      have fx : F v x = false := eq_false (fun h => pC v x h ex)
      have fy : F v y = false := eq_false (fun h => pC v y h ey)
      rw [fx,fy]

theorem twins_survive (L : List V) (F : Graph V) (x y z : V) (bz : V → Bool)
    (hn : L.Nodup) (hz : z ∈ L) (hxz : x ≠ z) (hyz : y ≠ z)
    (d : Nat) (rz : regular L (star F z bz) d) (hdeg : deg L F x = deg L F y)
    (ht : twins F x y) : twins (star F z bz) x y := by
  refine ⟨ht.1, ?_⟩
  intro v hvx hvy
  by_cases hvz : v = z
  · subst v
    have h1 := degree_change L F z x bz hn hz hxz
    have h2 := degree_change L F z y bz hn hz hyz
    rw [rz x, ht.2 z (Ne.symm hxz) (Ne.symm hyz)] at h1
    rw [rz y] at h2
    have hb : bz x = bz y := ind_eq (by omega)
    simp [star, hxz, hyz, hb]
  · simp [star, hxz, hyz, hvz, ht.2 v hvx hvy]

-- Full graph-level theorem: for three regular bipartite restorations with
-- connected cards and a same-side gap, an irregular rival has twin centers.
theorem three_restorations_pair_twins (L : List V) (F : Graph V) (x y z : V)
    (bx by' bz Cx Cy Cz : V → Bool)
    (hn : L.Nodup) (full : ∀ v, v ∈ L) (hs : symm F) (hl : loopless F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (d : Nat) (hd : 2 ≤ d)
    (rx : regular L (star F x bx) d) (ry : regular L (star F y by') d) (rz : regular L (star F z bz) d)
    (px : coloring (star F x bx) Cx) (py : coloring (star F y by') Cy) (pz : coloring (star F z bz) Cz)
    (cx : connectedAway F x) (cy : connectedAway F y) (cz : connectedAway F z)
    (P : Nat → Prop) (g : gap P)
    (ax : sameSideAdmissible L (star F x bx) Cx P) (ay : sameSideAdmissible L (star F y by') Cy P)
    (irr : ∃ v, deg L F v ≠ d) : twins F x y := by
  obtain ⟨C,pC⟩ := bipartite_of_three_restorations L F x y z bx by' bz Cx Cy Cz hn full hs hl hxy hxz hyz d hd rx ry rz px py pz cx cy cz
  let D := align C Cx y
  let E := align C Cy x
  have pD : coloring (star F x bx) D := align_coloring _ C Cx y px
  have pE : coloring (star F y by') E := align_coloring _ C Cy x py
  have pCaway : ∀ v, coloringAway F v C := fun v u w _ _ he => pC u w he
  have aD : ∀ v, v ≠ x → D v = C v := align_on_card F x y C Cx cx hxy.symm (pCaway x) (coloring_away_of_star _ _ _ _ px)
  have aE : ∀ v, v ≠ y → E v = C v := align_on_card F y x C Cy cy hxy (pCaway y) (coloring_away_of_star _ _ _ _ py)
  have bD := regular_color_balanced L (star F x bx) D d (star_symm F x bx hs) pD rx (by omega)
  have bE := regular_color_balanced L (star F y by') E d (star_symm F y by' hs) pE ry (by omega)
  have uniform := color_flip_uniform L C D E x y hn (full x) (full y) aD aE bD bE
  by_cases keepD : D x = C x
  · have keepE := uniform.mp keepD
    have eD : D = C := by
      funext v; by_cases e : v=x
      · subst v; exact keepD
      · exact aD v e
    have eE : E = C := by
      funext v; by_cases e : v=y
      · subst v; exact keepE
      · exact aE v e
    have ad : sameSideAdmissible L (star F x bx) D P := by
      intro u v huv he; exact ax u v huv ((align_preserves_eq C Cx y u v).mp he)
    have ae : sameSideAdmissible L (star F y by') E P := by
      intro u v huv he; exact ay u v huv ((align_preserves_eq C Cy x u v).mp he)
    rw [eD] at pD ad; rw [eE] at pE ae
    obtain ⟨v,hv⟩ := irr
    have dxy := equal_center_degrees L F x y bx by' hn (full x) (full y) hs hl d rx ry
    have dxz := equal_center_degrees L F x z bx bz hn (full x) (full z) hs hl d rx rz
    have anchor : ∃ q, q ≠ x ∧ q ≠ y ∧ deg L F q ≠ d := by
      by_cases h : deg L F x = d
      · have hy' : deg L F y = d := by omega
        exact ⟨v,by intro e; subst v; exact hv h,by intro e; subst v; exact hv hy',hv⟩
      · exact ⟨z,hxz.symm,hyz.symm,by omega⟩
    obtain ⟨q,hqx,hqy,hq⟩ := anchor
    exact aligned_anchor_twins L F x y q bx by' C hn (full x) (full y) hs hxy hqx hqy d P g rx ry pC pD pE ad ae hq
  · have flipE : E y ≠ C y := fun e => keepD (uniform.mpr e)
    exact flip_twins L F x y bx by' C D E hn (full x) (full y) hs hxy d rx ry pC pD pE aD aE keepD flipE

theorem three_restorations_unique_sidegap (L : List V) (F : Graph V) (x y z : V)
    (bx by' bz Cx Cy Cz : V → Bool)
    (hn : L.Nodup) (full : ∀ v, v ∈ L) (hs : symm F) (hl : loopless F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (d : Nat) (hd : 2 ≤ d)
    (rx : regular L (star F x bx) d) (ry : regular L (star F y by') d) (rz : regular L (star F z bz) d)
    (px : coloring (star F x bx) Cx) (py : coloring (star F y by') Cy) (pz : coloring (star F z bz) Cz)
    (cx : connectedAway F x) (cy : connectedAway F y) (cz : connectedAway F z)
    (P : Nat → Prop) (g : gap P)
    (ax : sameSideAdmissible L (star F x bx) Cx P) (ay : sameSideAdmissible L (star F y by') Cy P)
    (tf : twinFree (star F z bz)) : star F x bx = F := by
  classical
  have rr : regular L F d := by
    intro v
    by_cases hv : deg L F v = d
    · exact hv
    · exfalso
      have t := three_restorations_pair_twins L F x y z bx by' bz Cx Cy Cz hn full hs hl hxy hxz hyz d hd rx ry rz px py pz cx cy cz P g ax ay ⟨v,hv⟩
      have dxy := equal_center_degrees L F x y bx by' hn (full x) (full y) hs hl d rx ry
      exact tf x y (twins_survive L F x y z bz hn (full z) hxz hyz d rz dxy t)
  exact regular_unique L F x bx hn (full x) hs hl d rr rx

#print axioms bipartite_of_three_restorations
#print axioms common_neighbor_glue
#print axioms retained_triangle_impossible
#print axioms regular_color_balanced
#print axioms color_flip_uniform
#print axioms aligned_anchor_twins
#print axioms three_restorations_pair_twins
#print axioms three_restorations_unique_sidegap


-- Literal connectivity of regular bipartite graphs survives every vertex
-- deletion: a component cut off by a vertex has an incident edge count that
-- is a positive multiple of d, impossible if another component also meets it.
def connected (F : Graph V) : Prop := ∀ u v, Walk F (fun _ => True) u v

theorem Walk.cross {F : Graph V} {keep : V → Prop} {u v : V} (h : Walk F keep u v)
    (P : V → Prop) (hu : P u) (hv : ¬ P v) : ∃ a b, P a ∧ ¬ P b ∧ F a b = true := by
  classical
  induction h with
  | nil _ => exact False.elim (hv hu)
  | @snoc a b h _ he ih =>
    by_cases ha : P a
    · exact ⟨a,b,ha,hv,he⟩
    · exact ih ha

private theorem sum_filter (L : List V) (p : V → Bool) (f : V → Nat) :
    sum (L.filter p) f = sum L (fun v => if p v then f v else 0) := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    cases h : p a <;> simp [List.filter_cons,h,sum] at ih ⊢ <;> omega

private theorem sum_has_one (L : List V) (f : V → Nat) (w : V) (hn : L.Nodup) (hw : w∈L) (h : 1 ≤ f w) : 1 ≤ sum L f := by
  have hle : ∀ v ∈ L, (if v=w then 1 else 0) ≤ f v := by
    intro v hv; by_cases e : v=w
    · subst v; simpa using h
    · simp [e]
  have t := sum_le L _ _ hle
  rw [sum_one L w 1 hn hw] at t; exact t

theorem regular_bipartite_no_cut (L : List V) (F : Graph V) (C : V → Bool) (d : Nat)
    (hn : L.Nodup) (full : ∀ v, v∈L) (hs : symm F) (p : coloring F C)
    (r : regular L F d) (con : connected F) (hd : 0 < d) (x : V) : connectedAway F x := by
  classical
  intro u v hux hvx
  apply Classical.byContradiction
  intro hnot
  let S : V → Prop := fun w => Walk F (fun a => a ≠ x) u w
  have su : S u := Walk.nil hux
  have sx : ¬ S x := fun h => h.end_keep rfl
  have sv : ¬ S v := hnot
  have closed : ∀ a b, S a → b ≠ x → F a b = true → S b := fun a b ha hb he => Walk.snoc ha hb he
  let M := L.filter (fun w => decide (S w))
  have memM : ∀ w, w∈M ↔ S w := by intro w; simp [M, full w]
  have nM : M.Nodup := hn.filter _
  have hA : ∃ a, S a ∧ F a x = true := by
    obtain ⟨a,b,ha,hb,he⟩ := (con u x).cross S su sx
    have e : b=x := by
      apply Classical.byContradiction; intro h; exact hb (closed a b ha h he)
    subst b; exact ⟨a,ha,he⟩
  let T : V → Prop := fun w => ¬ S w ∧ w ≠ x
  have hB : ∃ b, ¬ S b ∧ F b x = true := by
    obtain ⟨a,b,ha,hb,he⟩ := (con v x).cross T ⟨sv,hvx⟩ (by intro h; exact h.2 rfl)
    have hb' : ¬ S b := by intro h; exact ha.1 (closed b a h ha.2 ((hs b a).trans he))
    have e : b=x := by apply Classical.byContradiction; intro h; exact hb ⟨hb',h⟩
    subst b; exact ⟨a,ha.1,he⟩
  let A := sum M (fun w => ind (F w x))
  have apos : 0 < A := by
    obtain ⟨a,ha,he⟩ := hA
    have t := sum_has_one M (fun w => ind (F w x)) a nM ((memM a).mpr ha) (by simp [he,ind])
    exact t
  have alt : A < d := by
    obtain ⟨b,hb,he⟩ := hB
    have hle : ∀ w∈L, (if decide (S w) then ind (F w x) else 0) + (if w=b then 1 else 0) ≤ ind (F x w) := by
      intro w hw; rw [hs x w]
      by_cases e : w=b
      · subst w; simp [hb,he,ind]
      · by_cases s : S w <;> simp [s,e]
    have t := sum_le L _ _ hle
    rw [sum_add, ← sum_filter L (fun w => decide (S w)) (fun w => ind (F w x)), sum_one L b 1 hn (full b)] at t
    change A + 1 ≤ deg L F x at t
    rw [r x] at t; omega
  have degInside : ∀ a∈M, deg M F a + ind (F a x) = d := by
    intro a ha
    have hsA := (memM a).mp ha
    have e : sum L (fun w => ind (F a w)) = sum L (fun w => (if decide (S w) then ind (F a w) else 0) + (if w=x then ind (F a x) else 0)) := by
      apply sum_congr; intro w hw
      by_cases e : w=x
      · subst w; simp [sx]
      · by_cases sw : S w
        · simp [sw,e]
        · have hf : F a w = false := eq_false (fun he => sw (closed a w hsA e he))
          simp [sw,e,hf,ind]
    rw [sum_add, ← sum_filter L (fun w => decide (S w)) (fun w => ind (F a w)), sum_one L x (ind (F a x)) hn (full x)] at e
    change deg L F a = deg M F a + ind (F a x) at e
    rw [r a] at e; exact e.symm
  let D := align (fun _ => false) C x
  have pD : coloring F D := align_coloring F (fun _=>false) C x p
  have dx : D x = false := by unfold D align; cases C x <;> rfl
  have ec : ∀ w, D w = false → F w x = false := fun w hw => eq_false (fun he => pD w x he (hw.trans dx.symm))
  have eplus : sum M (fun w => ind (D w) * deg M F w) + A = trueCount M D * d := by
    have h : sum M (fun w => ind (D w) * (deg M F w + ind (F w x))) = sum M (fun w => ind (D w)*d) := by
      apply sum_congr; intro w hw; rw [degInside w hw]
    have h' : sum M (fun w => ind (D w) * (deg M F w + ind (F w x))) = sum M (fun w => ind (D w) * deg M F w + ind (F w x)) := by
      apply sum_congr; intro w hw
      cases e : D w
      · have he := ec w e; simp [e,he,ind]
      · simp [e,ind]
    rw [h',sum_add,sum_mul] at h
    exact h
  have eminus : sum M (fun w => ind (!D w)*deg M F w) = falseCount M D * d := by
    unfold falseCount
    rw [← sum_mul]
    apply sum_congr; intro w hw
    cases e : D w
    · have he := ec w e
      have hh := degInside w hw
      rw [he] at hh; simp [ind] at hh
      simp [e,ind,hh]
    · simp [e,ind]
  have ee := degree_side_eq M F D hs pD
  rw [eminus] at ee
  rw [ee] at eplus
  have gt : falseCount M D < trueCount M D := by
    by_cases h : falseCount M D < trueCount M D
    · exact h
    · have hle : trueCount M D ≤ falseCount M D := by omega
      have mm := Nat.mul_le_mul_right d hle
      omega
  have mm := Nat.mul_le_mul_right d (show falseCount M D + 1 ≤ trueCount M D by omega)
  rw [Nat.add_mul,Nat.one_mul] at mm
  omega

#print axioms regular_bipartite_no_cut

-- Graph and card isomorphisms are finite bijections, preserving all
-- adjacency entries except those incident to the deleted vertex.
def relabel (H : Graph V) (pi : V → V) : Graph V := fun u v => H (pi u) (pi v)
def validRelabel (L : List V) (pi : V → V) : Prop :=
  (L.map pi).Perm L ∧ ∀ u v, pi u = pi v → u = v
def graphIso (L : List V) (F H : Graph V) : Prop :=
  ∃ pi : V → V, validRelabel L pi ∧ F = relabel H pi
def cardIso (L : List V) (F H : Graph V) (x y : V) : Prop :=
  ∃ pi : V → V, validRelabel L pi ∧ pi x = y ∧
    ∀ u v, u ≠ x → v ≠ x → F u v = H (pi u) (pi v)

theorem sum_perm (L M : List V) (f : V → Nat) (p : L.Perm M) : sum L f = sum M f := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [sum, List.map_cons, List.sum_cons] at ih ⊢; omega
  | swap x y l => simp only [sum, List.map_cons, List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem sum_relabel (L : List V) (pi : V → V) (f : V → Nat) (p : (L.map pi).Perm L) :
    sum L (fun v => f (pi v)) = sum L f := by
  have h := sum_perm (L.map pi) L f p
  simpa [sum, List.map_map, Function.comp_def] using h

theorem relabel_regular (L : List V) (H : Graph V) (pi : V → V) (d : Nat)
    (p : validRelabel L pi) (r : regular L H d) : regular L (relabel H pi) d := by
  intro u
  change sum L (fun v => ind (H (pi u) (pi v))) = d
  rw [sum_relabel L pi (fun v => ind (H (pi u) v)) p.1]
  exact r (pi u)

theorem relabel_sameSide (L : List V) (H : Graph V) (pi : V → V) (C : V → Bool) (P : Nat → Prop)
    (p : validRelabel L pi) (r : sameSideAdmissible L H C P) :
    sameSideAdmissible L (relabel H pi) (C ∘ pi) P := by
  intro u v huv hc
  have hpi : pi u ≠ pi v := by intro h; exact huv (p.2 u v h)
  change P (sum L (fun w => ind (H (pi u) (pi w) && H (pi v) (pi w))))
  rw [sum_relabel L pi (fun w => ind (H (pi u) w && H (pi v) w)) p.1]
  exact r (pi u) (pi v) hpi hc

theorem relabel_surj (L : List V) (pi : V → V) (full : ∀ t, t ∈ L) (p : validRelabel L pi) :
    ∀ t, ∃ s, pi s = t := by
  intro t
  have hm : t ∈ L.map pi := p.1.mem_iff.mpr (full t)
  obtain ⟨s,_,he⟩ := List.mem_map.mp hm
  exact ⟨s,he⟩

theorem relabel_twinfree (L : List V) (H : Graph V) (pi : V → V)
    (full : ∀ t, t ∈ L) (p : validRelabel L pi) (tf : twinFree H) : twinFree (relabel H pi) := by
  intro u v ht
  apply tf (pi u) (pi v)
  refine ⟨by intro h; exact ht.1 (p.2 u v h), ?_⟩
  intro w hwu hwv
  obtain ⟨z,hzw⟩ := relabel_surj L pi full p w
  have hzu : z ≠ u := by intro h; subst z; exact hwu hzw.symm
  have hzv : z ≠ v := by intro h; subst z; exact hwv hzw.symm
  have he := ht.2 z hzu hzv
  change H (pi u) (pi z) = H (pi v) (pi z) at he
  rwa [hzw] at he

theorem card_iso_restoration (L : List V) (F H : Graph V) (x y : V)
    (hs : symm H) (hl : loopless H) (h : cardIso L F H x y) :
    ∃ pi : V → V, validRelabel L pi ∧ pi x = y ∧ star F x (fun v => H (pi x) (pi v)) = relabel H pi := by
  obtain ⟨pi,hp,hy,hc⟩ := h
  refine ⟨pi,hp,hy,?_⟩
  funext u v
  by_cases hu : u = x
  · subst u
    by_cases hv : v = x
    · subst v; simp [star, relabel, hl (pi x)]
    · simp [star, relabel, hv]
  · by_cases hv : v = x
    · subst v; simp [star, relabel, hu, hs (pi x) (pi u)]
    · simp [star, relabel, hu, hv, hc u v hu hv]

theorem Walk.pullback (H : Graph V) (pi : V → V) (keep : V → Prop)
    (surj : ∀ t, ∃ s, pi s = t) (u : V) {t : V} (h : Walk H keep (pi u) t) :
    ∃ q, pi q=t ∧ Walk (relabel H pi) (fun a => keep (pi a)) u q := by
  induction h with
  | nil hu => exact ⟨u,rfl,Walk.nil hu⟩
  | @snoc v w h hw he ih =>
    obtain ⟨q,hq,hwalk⟩ := ih
    obtain ⟨s,hs⟩ := surj w
    refine ⟨s,hs,Walk.snoc hwalk ?_ ?_⟩
    · simpa [hs] using hw
    · simpa [relabel,hq,hs] using he

theorem Walk.transport {F H : Graph V} {P Q : V → Prop} {u v : V}
    (h : Walk H P u v) (imp : ∀ a, P a → Q a)
    (edge : ∀ a b, P a → P b → H a b = true → F a b = true) : Walk F Q u v := by
  induction h with
  | nil hu => exact Walk.nil (imp _ hu)
  | snoc h hw he ih => exact Walk.snoc ih (imp _ hw) (edge _ _ h.end_keep hw he)

theorem card_connected (L : List V) (F H : Graph V) (x y : V)
    (full : ∀ t, t∈L) (h : cardIso L F H x y) (con : connectedAway H y) : connectedAway F x := by
  obtain ⟨pi,hp,hy,he⟩ := h
  intro u v hu hv
  have hu' : pi u ≠ y := by intro h; exact hu (hp.2 u x (h.trans hy.symm))
  have hv' : pi v ≠ y := by intro h; exact hv (hp.2 v x (h.trans hy.symm))
  obtain ⟨q,hq,hwalk⟩ := Walk.pullback H pi (fun a => a ≠ y) (relabel_surj L pi full hp) u (con (pi u) (pi v) hu' hv')
  have e : q=v := hp.2 q v hq
  subst q
  have imp : ∀ a, pi a ≠ y → a ≠ x := by intro a ha e; subst a; exact ha hy
  exact hwalk.transport imp (fun a b ha hb h => (he a b (imp a ha) (imp b hb)).trans h)

-- A card determines a regular bipartite restoration, including the
-- required connected deletion card, with no labelling assumptions.
theorem card_restore_all (L : List V) (F H : Graph V) (x y : V) (C : V → Bool) (d : Nat)
    (hn : L.Nodup) (full : ∀ t, t∈L) (hs : symm H) (hl : loopless H)
    (p : coloring H C) (r : regular L H d) (con : connected H) (hd : 0<d)
    (h : cardIso L F H x y) :
    ∃ pi : V → V, validRelabel L pi ∧ star F x (fun v => H (pi x) (pi v)) = relabel H pi ∧
    regular L (star F x (fun v => H (pi x) (pi v))) d ∧
    coloring (star F x (fun v => H (pi x) (pi v))) (C ∘ pi) ∧ connectedAway F x := by
  obtain ⟨pi,hp,_,eq⟩ := card_iso_restoration L F H x y hs hl h
  refine ⟨pi,hp,eq,?_,?_,?_⟩
  · rw [eq]; exact relabel_regular L H pi d hp r
  · rw [eq]; exact fun a b he => p (pi a) (pi b) he
  · exact card_connected L F H x y full h (regular_bipartite_no_cut L H C d hn full hs p r con hd y)

theorem three_common_cards_bipartite (L : List V) (F H : Graph V) (x y z u v w : V) (C : V → Bool) (d : Nat)
    (hn : L.Nodup) (full : ∀ t, t∈L) (hsF : symm F) (hlF : loopless F) (hsH : symm H) (hlH : loopless H)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) (p : coloring H C) (r : regular L H d) (con : connected H) (hd : 2≤d)
    (cx : cardIso L F H x u) (cy : cardIso L F H y v) (cz : cardIso L F H z w) : bipartite F := by
  obtain ⟨ix,px,ex,rx,cpx,kx⟩ := card_restore_all L F H x u C d hn full hsH hlH p r con (by omega) cx
  obtain ⟨iy,py,ey,ry,cpy,ky⟩ := card_restore_all L F H y v C d hn full hsH hlH p r con (by omega) cy
  obtain ⟨iz,pz,ez,rz,cpz,kz⟩ := card_restore_all L F H z w C d hn full hsH hlH p r con (by omega) cz
  exact bipartite_of_three_restorations L F x y z _ _ _ _ _ _ hn full hsF hlF hxy hxz hyz d hd rx ry rz cpx cpy cpz kx ky kz

theorem no_three_common_cards_sidegap (L : List V) (F H : Graph V) (x y z u v w : V) (C : V → Bool) (d : Nat)
    (hn : L.Nodup) (full : ∀ t, t∈L) (hsF : symm F) (hlF : loopless F) (hsH : symm H) (hlH : loopless H)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) (p : coloring H C) (r : regular L H d) (con : connected H) (hd : 2≤d)
    (P : Nat → Prop) (g : gap P) (a : sameSideAdmissible L H C P) (tf : twinFree H)
    (cx : cardIso L F H x u) (cy : cardIso L F H y v) (cz : cardIso L F H z w) : graphIso L F H := by
  obtain ⟨ix,px,ex,rx,cpx,kx⟩ := card_restore_all L F H x u C d hn full hsH hlH p r con (by omega) cx
  obtain ⟨iy,py,ey,ry,cpy,ky⟩ := card_restore_all L F H y v C d hn full hsH hlH p r con (by omega) cy
  obtain ⟨iz,pz,ez,rz,cpz,kz⟩ := card_restore_all L F H z w C d hn full hsH hlH p r con (by omega) cz
  have ax : sameSideAdmissible L (star F x (fun t => H (ix x) (ix t))) (C ∘ ix) P := by rw [ex]; exact relabel_sameSide L H ix C P px a
  have ay : sameSideAdmissible L (star F y (fun t => H (iy y) (iy t))) (C ∘ iy) P := by rw [ey]; exact relabel_sameSide L H iy C P py a
  have tz : twinFree (star F z (fun t => H (iz z) (iz t))) := by rw [ez]; exact relabel_twinfree L H iz full pz tf
  have e := three_restorations_unique_sidegap L F x y z _ _ _ _ _ _ hn full hsF hlF hxy hxz hyz d hd rx ry rz cpx cpy cpz kx ky kz P g ax ay tz
  exact ⟨ix,px,e.symm.trans ex⟩

#print axioms card_connected
#print axioms card_restore_all
#print axioms three_common_cards_bipartite
#print axioms no_three_common_cards_sidegap

end BipartiteRestoration91
