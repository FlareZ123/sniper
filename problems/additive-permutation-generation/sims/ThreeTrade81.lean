import Std

namespace ThreeTrade81

def InI (T x : Int) : Prop := -T ≤ x ∧ x ≤ T

def BijOnI (T : Int) (p : Int → Int) : Prop :=
  (∀ x, InI T x → InI T (p x)) ∧
  (∀ x y, InI T x → InI T y → p x = p y → x = y) ∧
  (∀ y, InI T y → ∃ x, InI T x ∧ p x = y)

def Additive (T : Int) (p : Int → Int) : Prop :=
  BijOnI T p ∧ BijOnI T (fun x => x + p x)

theorem bij_comp {T : Int} {p q : Int → Int}
    (hp : BijOnI T p) (hq : BijOnI T q) : BijOnI T (p ∘ q) := by
  rcases hp with ⟨hp0,hp1,hp2⟩
  rcases hq with ⟨hq0,hq1,hq2⟩
  refine ⟨?_,?_,?_⟩
  · intro x hx; exact hp0 _ (hq0 _ hx)
  · intro x y hx hy he; exact hq1 x y hx hy (hp1 _ _ (hq0 _ hx) (hq0 _ hy) he)
  · intro y hy
    obtain ⟨z,hz,hzy⟩ := hp2 y hy
    obtain ⟨x,hx,hxz⟩ := hq2 z hz
    exact ⟨x,hx,by simp [hxz,hzy]⟩

def nxt (j : Fin 3) : Fin 3 := if j = 0 then 1 else if j = 1 then 2 else 0
def prv (j : Fin 3) : Fin 3 := if j = 0 then 2 else if j = 1 then 0 else 1

theorem cases3 (j : Fin 3) : j = 0 ∨ j = 1 ∨ j = 2 := by omega

theorem prv_nxt (j : Fin 3) : prv (nxt j) = j := by
  rcases cases3 j with h|h|h <;> subst j <;> decide

theorem nxt_prv (j : Fin 3) : nxt (prv j) = j := by
  rcases cases3 j with h|h|h <;> subst j <;> decide

noncomputable def spin {K : Type} (r : K × Fin 3 → Int) (d : Fin 3 → Fin 3) (x : Int) : Int := by
  classical
  exact if h : ∃ p, r p = x then r ((Classical.choose h).1, d (Classical.choose h).2) else x

theorem spin_at {K : Type} {r : K × Fin 3 → Int} (hi : ∀ p q, r p = r q → p = q)
    (d : Fin 3 → Fin 3) (p : K × Fin 3) : spin r d (r p) = r (p.1, d p.2) := by
  classical
  have h : ∃ q, r q = r p := ⟨p,rfl⟩
  have he : Classical.choose h = p := hi _ _ (Classical.choose_spec h)
  simp [spin,h,he]

theorem spin_out {K : Type} {r : K × Fin 3 → Int} (d : Fin 3 → Fin 3) {x : Int}
    (h : ¬ ∃ p, r p = x) : spin r d x = x := by
  classical
  simp [spin,h]

theorem spin_mem {K : Type} {r : K × Fin 3 → Int} {T : Int} (hr : ∀ p, InI T (r p))
    (d : Fin 3 → Fin 3) {x : Int} (hx : InI T x) : InI T (spin r d x) := by
  classical
  unfold spin
  split
  · exact hr _
  · exact hx

theorem spin_inverse {K : Type} {r : K × Fin 3 → Int}
    (hi : ∀ p q, r p = r q → p = q) (d e : Fin 3 → Fin 3)
    (he : ∀ j, e (d j) = j) (x : Int) : spin r e (spin r d x) = x := by
  classical
  by_cases h : ∃ p, r p = x
  · obtain ⟨p,rfl⟩ := h
    rw [spin_at hi,spin_at hi,he]
  · rw [spin_out d h,spin_out e h]

theorem spin_bij {K : Type} {r : K × Fin 3 → Int} {T : Int}
    (hi : ∀ p q, r p = r q → p = q) (hr : ∀ p, InI T (r p))
    (d e : Fin 3 → Fin 3) (he : ∀ j, e (d j) = j) (hd : ∀ j, d (e j) = j) :
    BijOnI T (spin r d) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx; exact spin_mem hr _ hx
  · intro x y _ _ h
    have h' := congrArg (spin r e) h
    rw [spin_inverse hi d e he,spin_inverse hi d e he] at h'
    exact h'
  · intro y hy
    exact ⟨spin r e y,spin_mem hr e hy,spin_inverse hi e d hd y⟩

theorem trade_preserves {K : Type} {r : K × Fin 3 → Int} {T : Int} {p : Int → Int}
    (hi : ∀ u v, r u = r v → u = v) (hr : ∀ u, InI T (r u))
    (hp : Additive T p)
    (htrade : ∀ k j, r (k,j) + p (r (k,nxt j)) = r (k,prv j) + p (r (k,prv j))) :
    Additive T (p ∘ spin r nxt) := by
  classical
  have hs := spin_bij hi hr nxt prv prv_nxt nxt_prv
  have ht := spin_bij hi hr prv nxt nxt_prv prv_nxt
  refine ⟨bij_comp hp.1 hs,?_⟩
  have hEq : (fun x => x + (p ∘ spin r nxt) x) = (fun x => x + p x) ∘ spin r prv := by
    funext x
    by_cases h : ∃ u, r u = x
    · obtain ⟨⟨k,j⟩,rfl⟩ := h
      simp only [Function.comp_apply,spin_at hi]
      exact htrade k j
    · simp [spin_out nxt h,spin_out prv h]
  rw [hEq]
  exact bij_comp hp.2 ht

-- The three original rows for a pair of parameters A,V.  The third is indexed by W=V-A.
def row (a A V : Int) (j : Fin 3) : Int :=
  if j = 0 then -6*a-2-2*A else if j = 1 then 4*a+2-V else 15*a+6+(V-A)
def col (a A V : Int) (j : Fin 3) : Int :=
  if j = 0 then -5*a-2+A else if j = 1 then 6*a+2+2*V else -15*a-6+(V-A)

theorem trade_arithmetic (a A V : Int) (j : Fin 3) :
    row a A V j + col a A V (nxt j) = row a A V (prv j) + col a A V (prv j) := by
  rcases cases3 j with h|h|h <;> subst j <;> simp [row,col,nxt,prv] <;> omega

abbrev Key (a : Int) := Bool × {u : Int // 1 ≤ u ∧ u ≤ a}

def anchor {a : Int} (k : Key a) : Int := if k.1 then 2*a+1+k.2.val else k.2.val
def value {a : Int} (f g : Int → Int) (k : Key a) : Int := if k.1 then g k.2.val else a+f k.2.val

def rows {a : Int} (f g : Int → Int) (q : Key a × Fin 3) : Int := row a (anchor q.1) (value f g q.1) q.2

def cols {a : Int} (f g : Int → Int) (q : Key a × Fin 3) : Int := col a (anchor q.1) (value f g q.1) q.2

def Good (a : Int) (f : Int → Int) : Prop :=
  (∀ u, 1 ≤ u → u ≤ a → 1 ≤ f u ∧ f u ≤ a) ∧
  (∀ u v, 1 ≤ u → u ≤ a → 1 ≤ v → v ≤ a → f u = f v → u = v) ∧
  (∀ u v, 1 ≤ u → u ≤ a → 1 ≤ v → v ≤ a → f u-u = f v-v → u = v)

theorem key_bounds {a : Int} {f g : Int → Int} (hf : Good a f) (hg : Good a g) (k : Key a) :
    (1 ≤ anchor k ∧ anchor k ≤ 3*a+1) ∧ (1 ≤ value f g k ∧ value f g k ≤ 2*a) ∧
    (-3*a ≤ value f g k - anchor k ∧ value f g k - anchor k ≤ 2*a-1) := by
  obtain ⟨b,⟨u,hu,ha⟩⟩ := k
  have hfu := hf.1 u hu ha
  have hgu := hg.1 u hu ha
  cases b <;> simp [anchor,value] <;> omega

theorem rows_mem {a : Int} {f g : Int → Int} (hf : Good a f) (hg : Good a g) (q : Key a × Fin 3) :
    InI (18*a+7) (rows f g q) := by
  obtain ⟨k,j⟩ := q
  have hh := key_bounds hf hg k
  rcases cases3 j with h|h|h <;> subst j <;> simp [rows,row,InI] <;> omega

theorem key_anchor_inj {a : Int} (k l : Key a) (h : anchor k = anchor l) : k = l := by
  obtain ⟨b,⟨u,hu,ha⟩⟩ := k
  obtain ⟨c,⟨v,hv,hb⟩⟩ := l
  cases b <;> cases c <;> simp [anchor] at h ⊢ <;> omega

theorem key_value_inj {a : Int} {f g : Int → Int} (hf : Good a f) (hg : Good a g)
    (k l : Key a) (h : value f g k = value f g l) : k = l := by
  obtain ⟨b,⟨u,hu,ha⟩⟩ := k
  obtain ⟨c,⟨v,hv,hb⟩⟩ := l
  have hfu := hf.1 u hu ha; have hfv := hf.1 v hv hb
  have hgu := hg.1 u hu ha; have hgv := hg.1 v hv hb
  cases b <;> cases c <;> simp [value] at h ⊢
  · exact hf.2.1 u v hu ha hv hb (by omega)
  · omega
  · omega
  · exact hg.2.1 u v hu ha hv hb h

theorem key_diff_inj {a : Int} {f g : Int → Int} (hf : Good a f) (hg : Good a g)
    (k l : Key a) (h : value f g k - anchor k = value f g l - anchor l) : k = l := by
  obtain ⟨b,⟨u,hu,ha⟩⟩ := k
  obtain ⟨c,⟨v,hv,hb⟩⟩ := l
  have hfu := hf.1 u hu ha; have hfv := hf.1 v hv hb
  have hgu := hg.1 u hu ha; have hgv := hg.1 v hv hb
  cases b <;> cases c <;> simp [value,anchor] at h ⊢
  · exact hf.2.2 u v hu ha hv hb (by omega)
  · omega
  · omega
  · exact hg.2.2 u v hu ha hv hb (by omega)

theorem rows_inj {a : Int} {f g : Int → Int} (hf : Good a f) (hg : Good a g)
    (q s : Key a × Fin 3) (h : rows f g q = rows f g s) : q = s := by
  obtain ⟨k,i⟩ := q; obtain ⟨l,j⟩ := s
  have hk := key_bounds hf hg k; have hl := key_bounds hf hg l
  have ha : 1 ≤ a := by have := k.2.property; omega
  rcases cases3 i with hi|hi|hi <;> rcases cases3 j with hj|hj|hj <;> subst i <;> subst j <;>
    simp [rows,row] at h ⊢
  · exact key_anchor_inj k l (by omega)
  · omega
  · omega
  · omega
  · exact key_value_inj hf hg k l (by omega)
  · omega
  · omega
  · omega
  · exact key_diff_inj hf hg k l (by omega)

-- Hypothesis on the fixed baseline comes from the explicit mixed-width
-- Donovan-Grannell subarrays; the switching, bijectivity and recovery are kernel checked.
theorem literal_additive {a : Int} {f g p : Int → Int}
    (hf : Good a f) (hg : Good a g) (hp : Additive (18*a+7) p)
    (hb : ∀ q : Key a × Fin 3, p (rows f g q) = cols f g q) :
    Additive (18*a+7) (p ∘ spin (rows (a := a) f g) nxt) := by
  apply trade_preserves (rows_inj hf hg) (rows_mem hf hg) hp
  intro k j
  rw [hb,hb]
  exact trade_arithmetic a (anchor k) (value f g k) j

theorem recovery {a : Int} {f g p : Int → Int}
    (hf : Good a f) (hg : Good a g)
    (hb : ∀ q : Key a × Fin 3, p (rows f g q) = cols f g q) (k : Key a) :
    (p ∘ spin (rows (a := a) f g) nxt) (-6*a-2-2*anchor k) = 6*a+2+2*value f g k := by
  have h : rows f g (k,0) = -6*a-2-2*anchor k := by simp [rows,row]
  rw [← h]
  simp only [Function.comp_apply,spin_at (rows_inj hf hg)]
  rw [hb]
  simp [cols,col,nxt]

#print axioms trade_preserves
#print axioms literal_additive
#print axioms recovery
end ThreeTrade81
namespace ThreeTradeBase81
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def InI (T x : Int) : Prop := -T ≤ x ∧ x ≤ T

def Piece (lo hi d x y : Int) : Prop := lo ≤ x ∧ x ≤ hi ∧ y = x + d

def Perfect (T : Int) (R : Int → Int → Prop) : Prop :=
  (∀ x y, R x y → InI T x ∧ InI T y ∧ InI T (x+y)) ∧
  (∀ x, InI T x → ∃ y, R x y) ∧
  (∀ y, InI T y → ∃ x, R x y) ∧
  (∀ s, InI T s → ∃ x y, R x y ∧ x+y=s) ∧
  (∀ x y z, R x y → R x z → y=z) ∧
  (∀ x y z, R x y → R z y → x=z) ∧
  (∀ x y u v, R x y → R u v → x+y=u+v → x=u)

def R0 (m x y : Int) : Prop :=
  Piece (-24*m - 8) (-20*m - 7) (24*m + 8) x y ∨
    Piece (-20*m - 6) (-16*m - 6) (16*m + 5) x y ∨
    Piece (-16*m - 5) (-12*m - 4) (24*m + 8) x y ∨
    Piece (-12*m - 3) (-8*m - 3) (16*m + 5) x y ∨
    Piece (-8*m - 2) (-5*m - 2) (24*m + 8) x y ∨
    Piece (-5*m - 1) (-4*m - 1) (28*m + 9) x y ∨
    Piece (-4*m) (-m) (16*m + 5) x y ∨
    Piece (1 - m) (m + 1) (22*m + 6) x y ∨
    Piece (m + 2) (3*m + 1) (18*m + 5) x y ∨
    Piece (3*m + 2) (4*m + 1) (12*m + 4) x y ∨
    Piece (4*m + 2) (8*m + 3) (-24*m - 9) x y ∨
    Piece (8*m + 4) (12*m + 4) (-32*m - 12) x y ∨
    Piece (12*m + 5) (16*m + 6) (-24*m - 9) x y ∨
    Piece (16*m + 7) (20*m + 7) (-32*m - 12) x y ∨
    Piece (20*m + 8) (22*m + 8) (-26*m - 10) x y ∨
    Piece (22*m + 9) (24*m + 8) (-30*m - 11) x y

theorem R0_range (m x y : Int) (hm : 0 ≤ m) (h : R0 m x y) :
    InI (24*m+8) x ∧ InI (24*m+8) y ∧ InI (24*m+8) (x+y) := by
  simp only [R0,Piece] at h
  unfold InI
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> omega

theorem R0_row_exists (m x : Int) (hm : 0 ≤ m) (h : InI (24*m+8) x) : ∃ y, R0 m x y := by
  unfold InI at h
  by_cases hh0 : x ≤ (-20*m - 7)
  · refine ⟨x+(24*m + 8), ?_⟩
    exact Or.inl (⟨by omega,by omega,rfl⟩)
  by_cases hh1 : x ≤ (-16*m - 6)
  · refine ⟨x+(16*m + 5), ?_⟩
    exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
  by_cases hh2 : x ≤ (-12*m - 4)
  · refine ⟨x+(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
  by_cases hh3 : x ≤ (-8*m - 3)
  · refine ⟨x+(16*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))
  by_cases hh4 : x ≤ (-5*m - 2)
  · refine ⟨x+(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
  by_cases hh5 : x ≤ (-4*m - 1)
  · refine ⟨x+(28*m + 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
  by_cases hh6 : x ≤ (-m)
  · refine ⟨x+(16*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
  by_cases hh7 : x ≤ (m + 1)
  · refine ⟨x+(22*m + 6), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
  by_cases hh8 : x ≤ (3*m + 1)
  · refine ⟨x+(18*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))
  by_cases hh9 : x ≤ (4*m + 1)
  · refine ⟨x+(12*m + 4), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))
  by_cases hh10 : x ≤ (8*m + 3)
  · refine ⟨x+(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))
  by_cases hh11 : x ≤ (12*m + 4)
  · refine ⟨x+(-32*m - 12), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))
  by_cases hh12 : x ≤ (16*m + 6)
  · refine ⟨x+(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))
  by_cases hh13 : x ≤ (20*m + 7)
  · refine ⟨x+(-32*m - 12), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))))
  by_cases hh14 : x ≤ (22*m + 8)
  · refine ⟨x+(-26*m - 10), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))))
  refine ⟨x+(-30*m - 11), ?_⟩
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))))))))

theorem R0_col_exists (m y : Int) (hm : 0 ≤ m) (h : InI (24*m+8) y) : ∃ x, R0 m x y := by
  unfold InI at h
  by_cases hh0 : y ≤ (-20*m - 8)
  · refine ⟨y-(-32*m - 12), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))))))))
  by_cases hh1 : y ≤ (-16*m - 6)
  · refine ⟨y-(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))))))
  by_cases hh2 : y ≤ (-12*m - 5)
  · refine ⟨y-(-32*m - 12), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))))))))))
  by_cases hh3 : y ≤ (-8*m - 3)
  · refine ⟨y-(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))))))))
  by_cases hh4 : y ≤ (-6*m - 3)
  · refine ⟨y-(-30*m - 11), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,by omega⟩)))))))))))))))
  by_cases hh5 : y ≤ (-4*m - 2)
  · refine ⟨y-(-26*m - 10), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))))))))))
  by_cases hh6 : y ≤ (-1)
  · refine ⟨y-(16*m + 5), ?_⟩
    exact Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))
  by_cases hh7 : y ≤ (4*m + 1)
  · refine ⟨y-(24*m + 8), ?_⟩
    exact Or.inl (⟨by omega,by omega,by omega⟩)
  by_cases hh8 : y ≤ (8*m + 2)
  · refine ⟨y-(16*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))
  by_cases hh9 : y ≤ (12*m + 4)
  · refine ⟨y-(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))
  by_cases hh10 : y ≤ (15*m + 5)
  · refine ⟨y-(16*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))
  by_cases hh11 : y ≤ (16*m + 5)
  · refine ⟨y-(12*m + 4), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))))))
  by_cases hh12 : y ≤ (19*m + 6)
  · refine ⟨y-(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))
  by_cases hh13 : y ≤ (21*m + 6)
  · refine ⟨y-(18*m + 5), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))))
  by_cases hh14 : y ≤ (23*m + 7)
  · refine ⟨y-(22*m + 6), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))))
  refine ⟨y-(28*m + 9), ?_⟩
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))

theorem R0_sum_exists (m z : Int) (hm : 0 ≤ m) (h : InI (24*m+8) z) : ∃ x y, R0 m x y ∧ x+y=z := by
  unfold InI at h
  by_cases hm2 : m%2=0
  · by_cases hz2 : z%2=0
    · by_cases hh0 : z ≤ (-16*m - 6)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inl (⟨by omega,by omega,rfl⟩)
      by_cases hh1 : z ≤ (-8*m - 4)
      · refine ⟨(z-(-32*m - 12))/2,(z-(-32*m - 12))/2+(-32*m - 12),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))
      by_cases hh2 : z ≤ (0)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
      by_cases hh3 : z ≤ (8*m + 2)
      · refine ⟨(z-(-32*m - 12))/2,(z-(-32*m - 12))/2+(-32*m - 12),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))))
      by_cases hh4 : z ≤ (14*m + 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
      by_cases hh5 : z ≤ (18*m + 6)
      · refine ⟨(z-(-26*m - 10))/2,(z-(-26*m - 10))/2+(-26*m - 10),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))))
      by_cases hh6 : z ≤ (20*m + 6)
      · refine ⟨(z-(12*m + 4))/2,(z-(12*m + 4))/2+(12*m + 4),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))
      refine ⟨(z-(22*m + 6))/2,(z-(22*m + 6))/2+(22*m + 6),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
    · by_cases hh0 : z ≤ (-16*m - 7)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
      by_cases hh1 : z ≤ (-8*m - 3)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))
      by_cases hh2 : z ≤ (-1)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))
      by_cases hh3 : z ≤ (8*m + 3)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))
      by_cases hh4 : z ≤ (14*m + 5)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
      by_cases hh5 : z ≤ (18*m + 5)
      · refine ⟨(z-(-30*m - 11))/2,(z-(-30*m - 11))/2+(-30*m - 11),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))))))))
      by_cases hh6 : z ≤ (20*m + 7)
      · refine ⟨(z-(28*m + 9))/2,(z-(28*m + 9))/2+(28*m + 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
      refine ⟨(z-(18*m + 5))/2,(z-(18*m + 5))/2+(18*m + 5),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))
  · by_cases hz2 : z%2=0
    · by_cases hh0 : z ≤ (-16*m - 6)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inl (⟨by omega,by omega,rfl⟩)
      by_cases hh1 : z ≤ (-8*m - 4)
      · refine ⟨(z-(-32*m - 12))/2,(z-(-32*m - 12))/2+(-32*m - 12),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))
      by_cases hh2 : z ≤ (0)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
      by_cases hh3 : z ≤ (8*m + 2)
      · refine ⟨(z-(-32*m - 12))/2,(z-(-32*m - 12))/2+(-32*m - 12),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))))))
      by_cases hh4 : z ≤ (14*m + 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
      by_cases hh5 : z ≤ (18*m + 6)
      · refine ⟨(z-(-26*m - 10))/2,(z-(-26*m - 10))/2+(-26*m - 10),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))))
      by_cases hh6 : z ≤ (20*m + 6)
      · refine ⟨(z-(12*m + 4))/2,(z-(12*m + 4))/2+(12*m + 4),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))))
      refine ⟨(z-(22*m + 6))/2,(z-(22*m + 6))/2+(22*m + 6),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
    · by_cases hh0 : z ≤ (-16*m - 7)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
      by_cases hh1 : z ≤ (-8*m - 3)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))
      by_cases hh2 : z ≤ (-1)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))
      by_cases hh3 : z ≤ (8*m + 3)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))))))
      by_cases hh4 : z ≤ (14*m + 5)
      · refine ⟨(z-(16*m + 5))/2,(z-(16*m + 5))/2+(16*m + 5),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
      by_cases hh5 : z ≤ (18*m + 5)
      · refine ⟨(z-(-30*m - 11))/2,(z-(-30*m - 11))/2+(-30*m - 11),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))))))))
      by_cases hh6 : z ≤ (20*m + 7)
      · refine ⟨(z-(28*m + 9))/2,(z-(28*m + 9))/2+(28*m + 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
      refine ⟨(z-(18*m + 5))/2,(z-(18*m + 5))/2+(18*m + 5),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))

theorem R0_row_unique (m x y z : Int) (hm : 0 ≤ m) (h : R0 m x y) (h' : R0 m x z) : y=z := by
  simp only [R0,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R0_col_unique (m x y z : Int) (hm : 0 ≤ m) (h : R0 m x y) (h' : R0 m z y) : x=z := by
  simp only [R0,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R0_sum_unique (m x y u v : Int) (hm : 0 ≤ m) (h : R0 m x y) (h' : R0 m u v) (he : x+y=u+v) : x=u := by
  simp only [R0,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R0_perfect (m : Int) (hm : 0 ≤ m) : Perfect (24*m+8) (R0 m) := by
  exact ⟨fun x y h => R0_range m x y hm h, fun x h => R0_row_exists m x hm h,
    fun y h => R0_col_exists m y hm h,fun z h => R0_sum_exists m z hm h,
    fun x y z h h' => R0_row_unique m x y z hm h h',
    fun x y z h h' => R0_col_unique m x y z hm h h',
    fun x y u v h h' he => R0_sum_unique m x y u v hm h h' he⟩

def R1 (m x y : Int) : Prop :=
  Piece (-24*m - 8) (-16*m - 6) (24*m + 8) x y ∨
    Piece (-16*m - 5) (-8*m - 4) (8*m + 3) x y ∨
    Piece (-8*m - 3) (-4*m - 2) (24*m + 8) x y ∨
    Piece (-4*m - 1) (-1) (24*m + 9) x y ∨
    Piece (0) (4*m) (8*m + 3) x y ∨
    Piece (4*m + 1) (4*m + 1) (16*m + 6) x y ∨
    Piece (4*m + 2) (8*m + 2) (8*m + 2) x y ∨
    Piece (8*m + 3) (16*m + 5) (-24*m - 9) x y ∨
    Piece (16*m + 6) (24*m + 7) (-40*m - 14) x y ∨
    Piece (24*m + 8) (24*m + 8) (-32*m - 11) x y

theorem R1_range (m x y : Int) (hm : 0 ≤ m) (h : R1 m x y) :
    InI (24*m+8) x ∧ InI (24*m+8) y ∧ InI (24*m+8) (x+y) := by
  simp only [R1,Piece] at h
  unfold InI
  rcases h with h|h|h|h|h|h|h|h|h|h <;> omega

theorem R1_row_exists (m x : Int) (hm : 0 ≤ m) (h : InI (24*m+8) x) : ∃ y, R1 m x y := by
  unfold InI at h
  by_cases hh0 : x ≤ (-16*m - 6)
  · refine ⟨x+(24*m + 8), ?_⟩
    exact Or.inl (⟨by omega,by omega,rfl⟩)
  by_cases hh1 : x ≤ (-8*m - 4)
  · refine ⟨x+(8*m + 3), ?_⟩
    exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
  by_cases hh2 : x ≤ (-4*m - 2)
  · refine ⟨x+(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
  by_cases hh3 : x ≤ (-1)
  · refine ⟨x+(24*m + 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))
  by_cases hh4 : x ≤ (4*m)
  · refine ⟨x+(8*m + 3), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
  by_cases hh5 : x ≤ (4*m + 1)
  · refine ⟨x+(16*m + 6), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
  by_cases hh6 : x ≤ (8*m + 2)
  · refine ⟨x+(8*m + 2), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
  by_cases hh7 : x ≤ (16*m + 5)
  · refine ⟨x+(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
  by_cases hh8 : x ≤ (24*m + 7)
  · refine ⟨x+(-40*m - 14), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))
  refine ⟨x+(-32*m - 11), ?_⟩
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))

theorem R1_col_exists (m y : Int) (hm : 0 ≤ m) (h : InI (24*m+8) y) : ∃ x, R1 m x y := by
  unfold InI at h
  by_cases hh0 : y ≤ (-16*m - 7)
  · refine ⟨y-(-40*m - 14), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))))
  by_cases hh1 : y ≤ (-8*m - 4)
  · refine ⟨y-(-24*m - 9), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))))
  by_cases hh2 : y ≤ (-8*m - 3)
  · refine ⟨y-(-32*m - 11), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,by omega⟩)))))))))
  by_cases hh3 : y ≤ (-1)
  · refine ⟨y-(8*m + 3), ?_⟩
    exact Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))
  by_cases hh4 : y ≤ (8*m + 2)
  · refine ⟨y-(24*m + 8), ?_⟩
    exact Or.inl (⟨by omega,by omega,by omega⟩)
  by_cases hh5 : y ≤ (12*m + 3)
  · refine ⟨y-(8*m + 3), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))
  by_cases hh6 : y ≤ (16*m + 4)
  · refine ⟨y-(8*m + 2), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))))))
  by_cases hh7 : y ≤ (20*m + 6)
  · refine ⟨y-(24*m + 8), ?_⟩
    exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩)))
  by_cases hh8 : y ≤ (20*m + 7)
  · refine ⟨y-(16*m + 6), ?_⟩
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))))
  refine ⟨y-(24*m + 9), ?_⟩
  exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,by omega⟩))))

theorem R1_sum_exists (m z : Int) (hm : 0 ≤ m) (h : InI (24*m+8) z) : ∃ x y, R1 m x y ∧ x+y=z := by
  unfold InI at h
  by_cases hm2 : m%2=0
  · by_cases hz2 : z%2=0
    · by_cases hh0 : z ≤ (-8*m - 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inl (⟨by omega,by omega,rfl⟩)
      by_cases hh1 : z ≤ (8*m)
      · refine ⟨(z-(-40*m - 14))/2,(z-(-40*m - 14))/2+(-40*m - 14),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))
      by_cases hh2 : z ≤ (16*m + 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
      by_cases hh3 : z ≤ (24*m + 6)
      · refine ⟨(z-(8*m + 2))/2,(z-(8*m + 2))/2+(8*m + 2),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
      refine ⟨(z-(16*m + 6))/2,(z-(16*m + 6))/2+(16*m + 6),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
    · by_cases hh0 : z ≤ (-8*m - 5)
      · refine ⟨(z-(8*m + 3))/2,(z-(8*m + 3))/2+(8*m + 3),?_,by omega⟩
        exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
      by_cases hh1 : z ≤ (8*m + 1)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
      by_cases hh2 : z ≤ (16*m + 3)
      · refine ⟨(z-(8*m + 3))/2,(z-(8*m + 3))/2+(8*m + 3),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
      by_cases hh3 : z ≤ (16*m + 5)
      · refine ⟨(z-(-32*m - 11))/2,(z-(-32*m - 11))/2+(-32*m - 11),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))
      refine ⟨(z-(24*m + 9))/2,(z-(24*m + 9))/2+(24*m + 9),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))
  · by_cases hz2 : z%2=0
    · by_cases hh0 : z ≤ (-8*m - 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inl (⟨by omega,by omega,rfl⟩)
      by_cases hh1 : z ≤ (8*m)
      · refine ⟨(z-(-40*m - 14))/2,(z-(-40*m - 14))/2+(-40*m - 14),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))))
      by_cases hh2 : z ≤ (16*m + 4)
      · refine ⟨(z-(24*m + 8))/2,(z-(24*m + 8))/2+(24*m + 8),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))
      by_cases hh3 : z ≤ (24*m + 6)
      · refine ⟨(z-(8*m + 2))/2,(z-(8*m + 2))/2+(8*m + 2),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))))
      refine ⟨(z-(16*m + 6))/2,(z-(16*m + 6))/2+(16*m + 6),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))
    · by_cases hh0 : z ≤ (-8*m - 5)
      · refine ⟨(z-(8*m + 3))/2,(z-(8*m + 3))/2+(8*m + 3),?_,by omega⟩
        exact Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))
      by_cases hh1 : z ≤ (8*m + 1)
      · refine ⟨(z-(-24*m - 9))/2,(z-(-24*m - 9))/2+(-24*m - 9),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))))))
      by_cases hh2 : z ≤ (16*m + 3)
      · refine ⟨(z-(8*m + 3))/2,(z-(8*m + 3))/2+(8*m + 3),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩)))))
      by_cases hh3 : z ≤ (16*m + 5)
      · refine ⟨(z-(-32*m - 11))/2,(z-(-32*m - 11))/2+(-32*m - 11),?_,by omega⟩
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨by omega,by omega,rfl⟩)))))))))
      refine ⟨(z-(24*m + 9))/2,(z-(24*m + 9))/2+(24*m + 9),?_,by omega⟩
      exact Or.inr (Or.inr (Or.inr (Or.inl (⟨by omega,by omega,rfl⟩))))

theorem R1_row_unique (m x y z : Int) (hm : 0 ≤ m) (h : R1 m x y) (h' : R1 m x z) : y=z := by
  simp only [R1,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R1_col_unique (m x y z : Int) (hm : 0 ≤ m) (h : R1 m x y) (h' : R1 m z y) : x=z := by
  simp only [R1,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R1_sum_unique (m x y u v : Int) (hm : 0 ≤ m) (h : R1 m x y) (h' : R1 m u v) (he : x+y=u+v) : x=u := by
  simp only [R1,Piece] at h h'
  rcases h with h|h|h|h|h|h|h|h|h|h <;> rcases h' with h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> omega

theorem R1_perfect (m : Int) (hm : 0 ≤ m) : Perfect (24*m+8) (R1 m) := by
  exact ⟨fun x y h => R1_range m x y hm h, fun x h => R1_row_exists m x hm h,
    fun y h => R1_col_exists m y hm h,fun z h => R1_sum_exists m z hm h,
    fun x y z h h' => R1_row_unique m x y z hm h h',
    fun x y z h h' => R1_col_unique m x y z hm h h',
    fun x y u v h h' he => R1_sum_unique m x y u v hm h h' he⟩

#print axioms R0_perfect
#print axioms R1_perfect
end ThreeTradeBase81
namespace ThreeTradeBase81
open ThreeTrade81
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem rotatePerfect {T : Int} {R : Int → Int → Prop} (h : Perfect T R) :
    Perfect T (fun x y => R y (-x-y)) := by
  obtain ⟨hr,hx,hy,hs,ux,uy,us⟩ := h
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro x y h
    have := hr _ _ h
    simp only [InI] at this ⊢
    omega
  · intro x hx'
    have hx'' : InI T (-x) := by unfold InI at *; omega
    obtain ⟨y,z,h,h'⟩ := hs _ hx''
    exact ⟨y,by change R y (-x-y); rw [show -x-y=z by omega]; exact h⟩
  · intro y hy'
    obtain ⟨z,h⟩ := hx _ hy'
    exact ⟨-y-z,by change R y (-(-y-z)-y); rw [show -(-y-z)-y=z by omega]; exact h⟩
  · intro s hs'
    have h : InI T (-s) := by unfold InI at *; omega
    obtain ⟨y,h⟩ := hy _ h
    exact ⟨s-y,y,by change R y (-(s-y)-y); rw [show -(s-y)-y= -s by omega]; exact h,by omega⟩
  · intro x y z h h'
    exact us _ _ _ _ h h' (by omega)
  · intro x y z h h'
    have := ux _ _ _ h h'
    omega
  · intro x y u v h h' he
    have h1 : R v (-x-y) := by change R v (-u-v) at h'; rw [show -x-y= -u-v by omega]; exact h'
    have := uy _ _ _ h h1
    omega

theorem reflectPerfect {T : Int} {R : Int → Int → Prop} (h : Perfect T R) :
    Perfect T (fun x y => R (-x) (x+y)) := by
  obtain ⟨hr,hx,hy,hs,ux,uy,us⟩ := h
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro x y h
    have := hr _ _ h
    simp only [InI] at this ⊢
    omega
  · intro x hx'
    have h : InI T (-x) := by unfold InI at *; omega
    obtain ⟨z,h⟩ := hx _ h
    exact ⟨z-x,by change R (-x) (x+(z-x)); rw [show x+(z-x)=z by omega]; exact h⟩
  · intro y hy'
    obtain ⟨x,z,h,h'⟩ := hs _ hy'
    exact ⟨-x,by change R (-(-x)) (-x+y); rw [show -(-x)=x by omega,show -x+y=z by omega]; exact h⟩
  · intro s hs'
    obtain ⟨x,h⟩ := hy _ hs'
    exact ⟨-x,s+x,by change R (-(-x)) (-x+(s+x)); rw [show -(-x)=x by omega,show -x+(s+x)=s by omega]; exact h,by omega⟩
  · intro x y z h h'
    have := ux _ _ _ h h'; omega
  · intro x y z h h'
    have := us _ _ _ _ h h' (by omega); omega
  · intro x y u v h h' he
    have h1 : R (-u) (x+y) := by change R (-u) (u+v) at h'; rw [he]; exact h'
    have := uy _ _ _ h h1; omega

def R2 (t x y : Int) : Prop := Piece (-t) (-1) (t+1) x y ∨ Piece 0 t (-t) x y

theorem R2_perfect (m : Int) (hm : 0 ≤ m) : Perfect (24*m+8) (R2 (24*m+8)) := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro x y h; simp only [R2,Piece] at h; unfold InI; rcases h with h|h <;> omega
  · intro x h; unfold InI at h
    by_cases hx : x<0
    · exact ⟨x+24*m+9,Or.inl ⟨by omega,by omega,by omega⟩⟩
    · exact ⟨x-24*m-8,Or.inr ⟨by omega,by omega,by omega⟩⟩
  · intro y h; unfold InI at h
    by_cases hy : y>0
    · exact ⟨y-24*m-9,Or.inl ⟨by omega,by omega,by omega⟩⟩
    · exact ⟨y+24*m+8,Or.inr ⟨by omega,by omega,by omega⟩⟩
  · intro s h; unfold InI at h
    by_cases hs : s%2=0
    · let x := (s+24*m+8)/2
      exact ⟨x,x-24*m-8,Or.inr ⟨by dsimp [x];omega,by dsimp [x];omega,by omega⟩,by dsimp [x];omega⟩
    · let x := (s-24*m-9)/2
      exact ⟨x,x+24*m+9,Or.inl ⟨by dsimp [x];omega,by dsimp [x];omega,by omega⟩,by dsimp [x];omega⟩
  · intro x y z h h'; simp only [R2,Piece] at h h'; rcases h with h|h <;> rcases h' with h'|h' <;> omega
  · intro x y z h h'; simp only [R2,Piece] at h h'; rcases h with h|h <;> rcases h' with h'|h' <;> omega
  · intro x y u v h h' he; simp only [R2,Piece] at h h'; rcases h with h|h <;> rcases h' with h'|h' <;> omega

def combine (t : Int) (r0 r1 r2 : Int → Int → Prop) (x y : Int) : Prop :=
  r0 (x+(2*t+1)) y ∨ r1 x (y-(2*t+1)) ∨ r2 (x-(2*t+1)) (y+(2*t+1))

theorem combinePerfect {t : Int} {r0 r1 r2 : Int → Int → Prop} (ht:0≤t)
    (h0 : Perfect t r0) (h1 : Perfect t r1) (h2 : Perfect t r2) :
    Perfect (3*t+1) (combine t r0 r1 r2) := by
  obtain ⟨r0a,r0x,r0y,r0s,r0u,r0v,r0w⟩ := h0
  obtain ⟨r1a,r1x,r1y,r1s,r1u,r1v,r1w⟩ := h1
  obtain ⟨r2a,r2x,r2y,r2s,r2u,r2v,r2w⟩ := h2
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro x y h; rcases h with h|h|h
    · have := r0a _ _ h; simp only [InI] at this ⊢; omega
    · have := r1a _ _ h; simp only [InI] at this ⊢; omega
    · have := r2a _ _ h; simp only [InI] at this ⊢; omega
  · intro x hx; unfold InI at hx
    by_cases h : x < -t
    · obtain ⟨y,hy⟩ := r0x (x+(2*t+1)) (by unfold InI; omega)
      exact ⟨y,Or.inl hy⟩
    by_cases h' : x ≤ t
    · obtain ⟨y,hy⟩ := r1x x (by unfold InI; omega)
      exact ⟨y+2*t+1,Or.inr (Or.inl (by rw [show y+2*t+1-(2*t+1)=y by omega]; exact hy))⟩
    · obtain ⟨y,hy⟩ := r2x (x-(2*t+1)) (by unfold InI; omega)
      exact ⟨y-(2*t+1),Or.inr (Or.inr (by rw [show y-(2*t+1)+(2*t+1)=y by omega]; exact hy))⟩
  · intro y hy; unfold InI at hy
    by_cases h : y < -t
    · obtain ⟨x,hx⟩ := r2y (y+(2*t+1)) (by unfold InI; omega)
      exact ⟨x+2*t+1,Or.inr (Or.inr (by rw [show x+2*t+1-(2*t+1)=x by omega]; exact hx))⟩
    by_cases h' : y ≤ t
    · obtain ⟨x,hx⟩ := r0y y (by unfold InI; omega)
      exact ⟨x-(2*t+1),Or.inl (by rw [show x-(2*t+1)+(2*t+1)=x by omega]; exact hx)⟩
    · obtain ⟨x,hx⟩ := r1y (y-(2*t+1)) (by unfold InI; omega)
      exact ⟨x,Or.inr (Or.inl hx)⟩
  · intro s hs; unfold InI at hs
    by_cases h : s < -t
    · obtain ⟨x,y,hxy,he⟩ := r0s (s+(2*t+1)) (by unfold InI; omega)
      exact ⟨x-(2*t+1),y,Or.inl (by rw [show x-(2*t+1)+(2*t+1)=x by omega]; exact hxy),by omega⟩
    by_cases h' : s ≤ t
    · obtain ⟨x,y,hxy,he⟩ := r2s s (by unfold InI; omega)
      exact ⟨x+2*t+1,y-(2*t+1),Or.inr (Or.inr (by rw [show x+2*t+1-(2*t+1)=x by omega,show y-(2*t+1)+(2*t+1)=y by omega]; exact hxy)),by omega⟩
    · obtain ⟨x,y,hxy,he⟩ := r1s (s-(2*t+1)) (by unfold InI; omega)
      exact ⟨x,y+2*t+1,Or.inr (Or.inl (by rw [show y+2*t+1-(2*t+1)=y by omega]; exact hxy)),by omega⟩
  · intro x y z h h'; rcases h with h|h|h <;> rcases h' with h'|h'|h'
    · exact r0u _ _ _ h h'
    · have := r0a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r0a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r1a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · have := r1u _ _ _ h h'; omega
    · have := r1a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r2u _ _ _ h h'; omega
  · intro x y z h h'; rcases h with h|h|h <;> rcases h' with h'|h'|h'
    · have := r0v _ _ _ h h'; omega
    · have := r0a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r0a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r1a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · exact r1v _ _ _ h h'
    · have := r1a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r2v _ _ _ h h'; omega
  · intro x y u v h h' he; rcases h with h|h|h <;> rcases h' with h'|h'|h'
    · have := r0w _ _ _ _ h h' (by omega); omega
    · have := r0a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r0a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r1a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · exact r1w _ _ _ _ h h' (by omega)
    · have := r1a _ _ h; have := r2a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r0a _ _ h'; simp only [InI] at *; omega
    · have := r2a _ _ h; have := r1a _ _ h'; simp only [InI] at *; omega
    · have := r2w _ _ _ _ h h' (by omega); omega

def Global (m : Int) := combine (24*m+8) (fun x y => R0 m y (-x-y)) (fun x y => R1 m (-x) (x+y)) (R2 (24*m+8))

theorem Global_perfect (m : Int) (hm : 0≤m) : Perfect (18*(4*m+1)+7) (Global m) := by
  have he : 18*(4*m+1)+7=3*(24*m+8)+1 := by omega
  rw [he]
  exact combinePerfect (by omega) (rotatePerfect (R0_perfect m hm)) (reflectPerfect (R1_perfect m hm)) (R2_perfect m hm)

noncomputable def selectP {T : Int} {R : Int → Int → Prop} (h : Perfect T R) (x : Int) : Int := by
  classical
  exact if hx : InI T x then Classical.choose (h.2.1 x hx) else 0

theorem select_hit {T : Int} {R : Int → Int → Prop} (h : Perfect T R) {x : Int} (hx : InI T x) : R x (selectP h x) := by
  classical
  simp only [selectP,dif_pos hx]
  exact Classical.choose_spec (h.2.1 x hx)

theorem select_eq {T : Int} {R : Int → Int → Prop} (h : Perfect T R) {x y : Int} (hr : R x y) : selectP h x=y :=
  h.2.2.2.2.1 _ _ _ (select_hit h (h.1 _ _ hr).1) hr

theorem select_additive {T : Int} {R : Int → Int → Prop} (h : Perfect T R) : ThreeTrade81.Additive T (selectP h) := by
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩
  · intro x hx; exact (h.1 _ _ (select_hit h hx)).2.1
  · intro x y hx hy he
    have h1 := select_hit h hx; have h2 := select_hit h hy
    rw [he] at h1
    exact h.2.2.2.2.2.1 _ _ _ h1 h2
  · intro y hy; obtain ⟨x,hr⟩ := h.2.2.1 y hy
    exact ⟨x,(h.1 _ _ hr).1,select_eq h hr⟩
  · intro x hx; exact (h.1 _ _ (select_hit h hx)).2.2
  · intro x y hx hy he
    exact h.2.2.2.2.2.2 _ _ _ _ (select_hit h hx) (select_hit h hy) he
  · intro s hs; obtain ⟨x,y,hr,he⟩ := h.2.2.2.1 s hs
    exact ⟨x,(h.1 _ _ hr).1,by change x+selectP h x=s; rw [select_eq h hr,he]⟩

theorem baseline_hit (m : Int) (hm:0≤m) {f g : Int → Int} (hf : Good (4*m+1) f) (hg : Good (4*m+1) g) (q : Key (4*m+1) × Fin 3) :
    Global m (rows f g q) (cols f g q) := by
  obtain ⟨k,j⟩ := q
  have hk := key_bounds hf hg k
  obtain ⟨b,⟨u,hu,ha⟩⟩ := k
  have hfu := hf.1 u hu ha; have hgu := hg.1 u hu ha
  rcases cases3 j with hj|hj|hj <;> subst j
  · apply Or.inl
    cases b
    · simp [combine,Global,rows,cols,row,col,anchor,value,R0]
      apply Or.inr; apply Or.inl
      unfold Piece; omega
    · simp [combine,Global,rows,cols,row,col,anchor,value,R0]
      apply Or.inr; apply Or.inr; apply Or.inr; apply Or.inl
      unfold Piece; omega
  · apply Or.inr; apply Or.inl
    cases b <;> simp [combine,Global,rows,cols,row,col,anchor,value,R1] <;> apply Or.inr <;> apply Or.inl <;> unfold Piece <;> omega
  · apply Or.inr; apply Or.inr
    cases b <;> simp [combine,Global,rows,cols,row,col,anchor,value,R2] <;> apply Or.inr <;> unfold Piece <;> omega

noncomputable def encode (m : Int) (hm:0≤m) (f g : Int → Int) : Int → Int :=
  selectP (Global_perfect m hm) ∘ spin (rows (a:=4*m+1) f g) nxt

theorem encode_additive (m : Int) (hm:0≤m) {f g : Int → Int} (hf : Good (4*m+1) f) (hg : Good (4*m+1) g) :
    Additive (18*(4*m+1)+7) (encode m hm f g) :=
  literal_additive hf hg (select_additive (Global_perfect m hm)) (fun q => select_eq _ (baseline_hit m hm hf hg q))

theorem encode_injective (m : Int) (hm:0≤m) {f g f' g' : Int → Int}
    (hf : Good (4*m+1) f) (hg : Good (4*m+1) g) (hf' : Good (4*m+1) f') (hg' : Good (4*m+1) g')
    (he : ∀ x, InI (18*(4*m+1)+7) x → encode m hm f g x=encode m hm f' g' x) :
    (∀ u, 1≤u → u≤4*m+1 → f u=f' u) ∧ (∀ u, 1≤u → u≤4*m+1 → g u=g' u) := by
  have recc := fun k => recovery hf hg (fun q => select_eq (Global_perfect m hm) (baseline_hit m hm hf hg q)) k
  have recc' := fun k => recovery hf' hg' (fun q => select_eq (Global_perfect m hm) (baseline_hit m hm hf' hg' q)) k
  have hh (k : Key (4*m+1)) : value f g k=value f' g' k := by
    have h := rows_mem hf hg (k,0)
    simp [rows,row] at h
    have h' := he _ h
    change (selectP (Global_perfect m hm) ∘ spin (rows f g) nxt) _ = (selectP (Global_perfect m hm) ∘ spin (rows f' g') nxt) _ at h'
    rw [recc k,recc' k] at h'
    omega
  constructor <;> intro u hu hv
  · have h := hh (false,⟨u,hu,hv⟩); simp [value] at h; omega
  · exact hh (true,⟨u,hu,hv⟩)

#print axioms encode_additive
#print axioms encode_injective
end ThreeTradeBase81
