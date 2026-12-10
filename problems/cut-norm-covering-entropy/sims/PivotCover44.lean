import TwoCenter44

namespace PivotCover44

open TwoCenter44

/-- Finite rational sum over a list. -/
def rs {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

theorem rs_congr {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ i ∈ l, f i = g i) : rs l f = rs l g := by
  unfold rs
  rw [List.map_congr_left h]

theorem rs_add {α : Type} (l : List α) (f g : α → Rat) :
    rs l (fun i => f i+g i) = rs l f + rs l g := by
  induction l with
  | nil => simp [rs] <;> grind
  | cons a l ih =>
    simp only [rs,List.map_cons,List.sum_cons] at ih ⊢
    grind

theorem rs_const {α : Type} (l : List α) (x : Rat) :
    rs l (fun _ => x) = (l.length : Rat)*x := by
  induction l with
  | nil => simp [rs]
  | cons a l ih =>
    simp only [rs,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at ih ⊢
    grind

theorem rs_le {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ i ∈ l, f i ≤ g i) : rs l f ≤ rs l g := by
  induction l with
  | nil => simp [rs]
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [rs,List.map_cons,List.sum_cons] at ht ⊢
    grind

theorem rs_single {α : Type} [DecidableEq α] (l : List α) (i : α) (x : Rat)
    (hn : l.Nodup) : rs l (fun j => if j=i then x else 0) = if i ∈ l then x else 0 := by
  induction l with
  | nil => simp [rs]
  | cons a l ih =>
    obtain ⟨ha,hl⟩ := List.nodup_cons.mp hn
    have ht := ih hl
    by_cases hai : a=i
    · subst a
      simp [rs,ha] at ht ⊢
      grind
    · simp [rs,hai,Ne.symm hai] at ht ⊢
      grind

abbrev Sub (n : Nat) := Fin n → Bool

def W {n : Nat} (w : Fin n → Rat) (p : Sub n) : Rat :=
  rs (List.finRange n) (fun i => if p i then w i else 0)

def all {n : Nat} : Sub n := fun _ => true
def empty {n : Nat} : Sub n := fun _ => false
def compl {n : Nat} (p : Sub n) : Sub n := fun i => !(p i)
def inter {n : Nat} (p q : Sub n) : Sub n := fun i => p i && q i
def addAt {n : Nat} (p : Sub n) (j : Fin n) : Sub n := fun i => if i=j then true else p i
def delAt {n : Nat} (p : Sub n) (j : Fin n) : Sub n := fun i => if i=j then false else p i
def single {n : Nat} (j : Fin n) : Sub n := fun i => decide (i=j)
def size {n : Nat} (p : Sub n) : Rat := W (fun _ => 1) p

theorem W_all {n} (w : Fin n → Rat) : W w all = rs (List.finRange n) w := by simp [W,all]

theorem W_empty {n} (w : Fin n → Rat) : W w empty = 0 := by
  simp [W,empty,rs_const]

theorem W_compl {n} (w : Fin n → Rat) (p : Sub n) : W w p+W w (compl p)=W w all := by
  unfold W
  rw [←rs_add]
  apply rs_congr
  intro i _
  cases h : p i <;> simp [compl,all,h] <;> grind

theorem W_single {n} (w : Fin n → Rat) (i : Fin n) : W w (single i) = w i := by
  unfold W single
  have h : rs (List.finRange n) (fun j => if decide (j=i) = true then w j else 0) =
      rs (List.finRange n) (fun j => if j=i then w i else 0) := by
    apply rs_congr
    intro j _
    by_cases h : j=i <;> simp [h]
  simp only [h,rs_single _ _ _ (List.nodup_finRange n),List.mem_finRange,ite_true]

theorem size_single {n} (i : Fin n) : size (single i)=1 := W_single _ _

theorem W_addAt {n} (w : Fin n → Rat) (p : Sub n) (i : Fin n) (hp : p i=false) :
    W w (addAt p i)=W w p+w i := by
  rw [←W_single w i]
  unfold W
  rw [←rs_add]
  apply rs_congr
  intro j _
  by_cases h : j=i
  · subst j; simp [addAt,single,hp] <;> grind
  · simp [addAt,single,h] <;> grind

theorem del_add {n} (p : Sub n) (i : Fin n) : delAt (addAt p i) i=delAt p i := by
  funext j
  by_cases h : j=i <;> simp [delAt,addAt,h]

theorem add_del {n} (p : Sub n) (i : Fin n) : addAt (delAt p i) i=addAt p i := by
  funext j
  by_cases h : j=i <;> simp [delAt,addAt,h]

theorem del_notmem {n} (p : Sub n) (i : Fin n) : delAt p i i=false := by simp [delAt]

theorem add_eq {n} (p : Sub n) (i : Fin n) (h : p i=true) : addAt p i=p := by
  funext j; by_cases e : j=i <;> simp [addAt,e,h]

theorem del_eq {n} (p : Sub n) (i : Fin n) (h : p i=false) : delAt p i=p := by
  funext j; by_cases e : j=i <;> simp [delAt,e,h]

theorem add_compl_inter {n} (p : Sub n) (i : Fin n) (h : p i=false) :
    inter (addAt p i) (compl p)=single i := by
  funext j
  by_cases e : j=i
  · subst j; simp [inter,addAt,compl,single,h]
  · cases hh : p j <;> simp [inter,addAt,compl,single,e,hh]

/-- A common heavy family for symmetrized vector two-center covering.
    We formalize precisely the weight, complement, gap and overlap
    conditions used in the written reduction. -/
structure Heavy {n : Nat} (w : Fin n → Rat) (E : Rat) : Prop where
  total : W w all = (n : Rat)-E
  rad : 0 ≤ E
  small : 3*E < (n : Rat)
  gap : ∀ p : Sub n, W w p ≤ E ∨ (n : Rat)-2*E ≤ W w p
  mixed : ∀ p q : Sub n, E < W w p → E < W w q →
    W w p+W w q ≤ 2*E+size (inter p q)

def Piv {n} (w : Fin n → Rat) (E : Rat) (i : Fin n) : Prop :=
  ∃ p : Sub n, p i=false ∧ W w p ≤ E ∧ E < W w (addAt p i)

theorem heavy_compl {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (p : Sub n) (hp : W w p ≤ E) : E < W w (compl p) := by
  have hc := W_compl w p
  have ht := h.total
  have hs := h.small
  grind

theorem pivot_bound {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (i : Fin n) (hi : Piv w E i) : (n : Rat)-3*E ≤ w i ∧ w i ≤ 1-((n : Rat)-3*E) := by
  obtain ⟨p,hpi,hp,hadd⟩ := hi
  have hc := heavy_compl h p hp
  have hb := h.mixed (addAt p i) (compl p) hadd hc
  rw [add_compl_inter p i hpi,size_single,W_addAt w p i hpi] at hb
  have ht := W_compl w p
  have ht' := h.total
  have hg := h.gap (addAt p i)
  rw [W_addAt w p i hpi] at hg hadd
  grind

/-- Common heavy subsets cannot be disjoint; their overlap count would be zero. -/
theorem heavy_intersect {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (p q : Sub n) (hp : E < W w p) (hq : E < W w q) : inter p q ≠ empty := by
  intro e
  have hm := h.mixed p q hp hq
  rw [e] at hm
  unfold size at hm
  rw [W_empty] at hm
  grind

/-- Monotonicity of the common heavy family, despite potentially signed weights. -/
theorem heavy_monotone {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (p q : Sub n) (hp : E < W w p) (hle : ∀ i, p i=true → q i=true) : E < W w q := by
  apply Classical.byContradiction
  intro hn
  have hq : W w q ≤ E := by grind
  have hqc := heavy_compl h q hq
  have hdis : inter p (compl q)=empty := by
    funext i
    cases e : p i
    · simp [inter,empty,e]
    · have hqi := hle i e
      simp [inter,compl,empty,e,hqi]
  exact heavy_intersect h p (compl q) hp hqc hdis

/-- If i is not pivotal, deleting or adding it cannot change the heavy bit. -/
theorem nonpivot_invariant {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (i : Fin n) (hi : ¬Piv w E i) (p : Sub n) :
    (E < W w (delAt p i)) ↔ E < W w (addAt p i) := by
  constructor
  · intro hp
    apply heavy_monotone h _ _ hp
    intro j hj
    by_cases e : j=i <;> simp [delAt,addAt,e] at hj ⊢
    exact hj
  · intro hp
    apply Classical.byContradiction
    intro hn
    have hd : W w (delAt p i) ≤ E := by grind
    exact hi ⟨delAt p i,del_notmem p i,hd,by rw [add_del]; exact hp⟩

/-- Adding at one coordinate commutes with deleting a distinct coordinate. -/
theorem del_add_comm {n} (p : Sub n) (i j : Fin n) (h : i≠j) :
    delAt (addAt p j) i = addAt (delAt p i) j := by
  funext k
  by_cases hi : k=i
  · subst k; simp [delAt,addAt,h]
  · by_cases hj : k=j
    · subst k; simp [delAt,addAt,hi]
    · simp [delAt,addAt,hi,hj]

/-- Nonpivotal coordinate i has a stronger upper bound using any pivot j.
    Invariance lets us compare a heavy set excluding i with a light set
    including i, differing otherwise only in j. -/
theorem nonpivot_bound {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (i j : Fin n) (hi : ¬Piv w E i) (hj : Piv w E j) :
    w i ≤ 1-2*((n : Rat)-3*E) := by
  have hij : i≠j := by intro e; subst j; exact hi hj
  obtain ⟨p,hpj,hp,hadd⟩ := hj
  have pj : (delAt p i) j=false := by simp [delAt,Ne.symm hij,hpj]
  have pi : (delAt p i) i=false := del_notmem p i
  have hlight : W w (addAt p i) ≤ E := by
    apply Classical.byContradiction
    intro hn
    have hh : E < W w (addAt p i) := by grind
    have hd := (nonpivot_invariant h i hi p).2 hh
    have hpp := heavy_monotone h _ p hd (by
      intro k hk; by_cases e : k=i <;> simp [delAt,e] at hk; exact hk)
    grind
  have hheavy : E < W w (delAt (addAt p j) i) := by
    have ha := heavy_monotone h _ (addAt (addAt p j) i) hadd (by
      intro k hk; by_cases e : k=i
      · simp [addAt,e]
      · simpa only [addAt,e,ite_false] using hk)
    exact (nonpivot_invariant h i hi (addAt p j)).2 ha
  rw [del_add_comm p i j hij,W_addAt w (delAt p i) j pj] at hheavy
  have hlight' : W w (addAt (delAt p i) i) ≤ E := by rw [add_del]; exact hlight
  rw [W_addAt w (delAt p i) i pi] at hlight'
  have hg := h.gap (addAt (delAt p i) j)
  rw [W_addAt w (delAt p i) j pj] at hg
  have hjb := (pivot_bound h j ⟨p,hpj,hp,hadd⟩).2
  grind

/-- Initial segment of the finite coordinate universe. -/
def initSeg {n : Nat} (k : Nat) : Sub n := fun i => decide (i.val<k)

theorem prefix_zero {n} : (initSeg 0 : Sub n)=empty := by
  funext i; simp [initSeg,empty]

theorem prefix_all {n} : (initSeg n : Sub n)=all := by
  funext i; simp [initSeg,all,i.isLt]

theorem prefix_step {n} (k : Nat) (hk : k<n) :
    (initSeg (k+1) : Sub n)=addAt (initSeg k) ⟨k,hk⟩ := by
  funext i
  by_cases e : i=⟨k,hk⟩
  · subst i; simp [initSeg,addAt]
  · have ev : i.val ≠ k := fun he => e (Fin.ext he)
    have he : (i.val<k+1) ↔ (i.val<k) := by omega
    simp [initSeg,addAt,e,he]

theorem prefix_size {n} (k : Nat) (hk : k≤n) : size (initSeg k : Sub n)=(k : Rat) := by
  induction k with
  | zero => rw [prefix_zero]; unfold size; simp [W_empty]
  | succ k ih =>
    have hkn : k<n := by omega
    rw [prefix_step k hkn]
    unfold size
    have h0 : (initSeg k : Sub n) ⟨k,hkn⟩=false := by simp [initSeg]
    rw [W_addAt _ _ _ h0]
    have he := ih (by omega)
    unfold size at he
    rw [he,Rat.natCast_add]
    rfl

theorem exists_pivot {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E) :
    ∃ i : Fin n, Piv w E i := by
  have step : ∀ k : Nat, k≤n → E < W w (initSeg k) → ∃ i : Fin n, Piv w E i := by
    intro k
    induction k with
    | zero =>
      intro _ hh
      rw [prefix_zero,W_empty] at hh
      have he := h.rad
      grind
    | succ k ih =>
      intro hkn hh
      by_cases hp : E < W w (initSeg k)
      · exact ih (by omega) hp
      · have hk : k<n := by omega
        refine ⟨⟨k,hk⟩,initSeg k,?_,by grind,?_⟩
        · simp [initSeg]
        · rw [←prefix_step k hk]; exact hh
  apply step n (by omega)
  rw [prefix_all,h.total]
  have hs := h.small
  grind

theorem coord_bound {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E) (i : Fin n) :
    w i ≤ 1-((n : Rat)-3*E) := by
  by_cases hp : Piv w E i
  · exact (pivot_bound h i hp).2
  · obtain ⟨j,hj⟩ := exists_pivot h
    have hb := nonpivot_bound h i j hp hj
    have hs := h.small
    grind

theorem total_bound {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E) :
    W w all ≤ (n : Rat)*(1-((n : Rat)-3*E)) := by
  rw [W_all]
  have hh := rs_le (List.finRange n) w (fun _ => 1-((n : Rat)-3*E)) (fun i _ => coord_bound h i)
  rw [rs_const,List.length_finRange] at hh
  exact hh

theorem rs_sub {α : Type} (l : List α) (f g : α → Rat) :
    rs l (fun i => f i-g i) = rs l f-rs l g := by
  induction l with
  | nil => simp [rs] <;> grind
  | cons a l ih =>
    simp only [rs,List.map_cons,List.sum_cons] at ih ⊢
    grind

theorem total_nonpiv_bound {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E)
    (i : Fin n) (hi : ¬Piv w E i) :
    W w all ≤ ((n : Rat)-1)*(1-((n : Rat)-3*E))+1-2*((n : Rat)-3*E) := by
  obtain ⟨j,hj⟩ := exists_pivot h
  let g : Rat := (n : Rat)-3*E
  have hib := nonpivot_bound h i j hi hj
  have hb : ∀ k ∈ List.finRange n, w k ≤ (1-g)-(if k=i then g else 0) := by
    intro k _
    by_cases e : k=i
    · subst k; simp; dsimp [g] at *; grind
    · simp [e]; have hh := coord_bound h k; dsimp [g]; grind
  have ht := rs_le (List.finRange n) w _ hb
  rw [rs_sub,rs_const,List.length_finRange,rs_single _ _ _ (List.nodup_finRange n),if_pos (List.mem_finRange i)] at ht
  rw [W_all]
  dsimp [g] at ht
  grind

theorem W_sub {n} (w v : Fin n → Rat) (p : Sub n) :
    W (fun i => w i-v i) p = W w p-W v p := by
  unfold W
  rw [←rs_sub]
  apply rs_congr
  intro i _; cases h : p i <;> simp [h] <;> grind

theorem W_const {n} (x : Rat) (p : Sub n) :
    W (fun _ => x) p = x*size p := by
  unfold size W rs
  generalize List.finRange n = l
  induction l with
  | nil => simp <;> grind
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons] at ih ⊢
    cases h : p a <;> simp [h] <;> grind

theorem W_nonneg {n} (w : Fin n → Rat) (p : Sub n) (h : ∀ i, 0≤w i) : 0≤W w p := by
  unfold W
  have hb := rs_le (List.finRange n) (fun _ => 0) (fun i => if p i then w i else 0) (by
    intro i _; cases e : p i <;> simp [e,h i])
  rw [rs_const,List.length_finRange] at hb
  grind

theorem W_le_total {n} (w : Fin n → Rat) (p : Sub n) (h : ∀ i, 0≤w i) : W w p≤W w all := by
  rw [W_all]
  unfold W
  apply rs_le
  intro i _; cases e : p i <;> simp [e,h i]

/-- Universal lower bound for all dimensions, derived from finite subsets. -/
theorem heavy_lower {n} {w : Fin n → Rat} {E : Rat} (h : Heavy w E) :
    (n : Rat)*(n : Rat) ≤ (3*(n : Rat)+1)*E := by
  have ht := total_bound h
  have hn : 0 < (n : Rat) := by have := h.small; have := h.rad; grind
  exact lowerOdd _ _ _ _ hn rfl h.total ht

/-- Stronger lower bound for every even dimension; no assumption on signs
    of the original centers survives into this theorem. -/
theorem heavy_lower_even {k : Nat} {w : Fin (k+k) → Rat} {E : Rat} (h : Heavy w E) :
    ((k+k : Nat) : Rat)*(((k+k : Nat) : Rat)+1) ≤ (3*((k+k : Nat) : Rat)+4)*E := by
  let n : Rat := ((k+k : Nat) : Rat)
  let g : Rat := n-3*E
  have hn : 0<n := by have := h.small; have := h.rad; dsimp [n]; grind
  apply Classical.byContradiction
  intro hnle
  let v : Fin (k+k) → Rat := fun i => (1-g)-w i
  let D := W v all
  let p : Sub (k+k) := initSeg k
  let d := W v p
  have hv : ∀ i, 0≤v i := by intro i; have hh := coord_bound h i; dsimp [v,g,n]; grind
  have hD : D = n*(1-g)-W w all := by
    dsimp [D,v]
    rw [W_sub,W_const]
    have hs : size (all : Sub (k+k))=n := by
      rw [←prefix_all,prefix_size _ (by omega)]
    rw [hs]; grind
  have hd0 : 0≤d := W_nonneg v p hv
  have hdD : d≤D := W_le_total v p hv
  have hW : W w p=n*(1-g)/2-d := by
    dsimp [d,v]
    rw [W_sub,W_const]
    have hs : size p=(k : Rat) := prefix_size k (by omega)
    rw [hs]
    dsimp [n]; rw [Rat.natCast_add]
    grind
  have hfail : (3*n+4)*E<n*(n+1) := by dsimp [n] at *; grind
  have hgap := halfGap n E g (W w all) D d (W w p) hn rfl h.total hD hd0 hdD hW hfail
  have hg := h.gap p
  have ht := h.total
  dsimp [n] at *
  grind

end PivotCover44
#print axioms PivotCover44.pivot_bound
#print axioms PivotCover44.nonpivot_bound

#print axioms PivotCover44.exists_pivot
#print axioms PivotCover44.heavy_lower
#print axioms PivotCover44.heavy_lower_even
