import Std

/-! Agent118. Exact connectedness of normalized modular-resonance cells.
No finite search, external axiom, or graph connectivity assumption. -/
namespace ModularCells118

abbrev Vec (k : Nat) := Fin k → Nat

def total : {k : Nat} → Vec k → Nat
  | 0, _ => 0
  | _+1, f => f 0 + total (fun i => f i.succ)

@[simp] theorem total_zero (f : Vec 0) : total f = 0 := rfl
@[simp] theorem total_succ {k} (f : Vec (k+1)) :
    total f = f 0 + total (fun i => f i.succ) := rfl

theorem total_add {k} (f g : Vec k) :
    total (fun i => f i + g i) = total f + total g := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [total_succ]
    rw [ih]
    omega

theorem total_mul {k} (c : Nat) (f : Vec k) :
    total (fun i => c * f i) = c * total f := by
  induction k with
  | zero => simp
  | succ k ih => simp only [total_succ, Nat.mul_add]; rw [ih]

theorem total_le {k} {f g : Vec k} (h : ∀ i, f i ≤ g i) : total f ≤ total g := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    simp only [total_succ]
    have h0 := h 0
    have hs := ih (f := fun i => f i.succ) (g := fun i => g i.succ) (fun i => h i.succ)
    omega

theorem total_const_zero (k : Nat) : total (fun _ : Fin k => 0) = 0 := by
  induction k <;> simp [*]

def unit {k} (a : Fin k) : Vec k := fun i => if i=a then 1 else 0

theorem total_unit {k} (a : Fin k) : total (unit a) = 1 := by
  induction k with
  | zero => exact Fin.elim0 a
  | succ k ih =>
    cases a using Fin.cases with
    | zero =>
      simp [total_succ, unit, Fin.succ_ne_zero, total_const_zero]
    | succ a =>
      have h : (0 : Fin (k+1)) ≠ a.succ := Ne.symm (Fin.succ_ne_zero a)
      simp only [total_succ, unit, h, ite_false, Nat.zero_add, Fin.succ_inj]
      exact ih a

theorem component_le_total {k} (f : Vec k) (i : Fin k) : f i ≤ total f := by
  have h : ∀ j, f i * unit i j ≤ f j := by
    intro j; by_cases e : j=i
    · subst j; simp [unit]
    · simp [unit,e]
  have he := total_le h
  rw [total_mul, total_unit, Nat.mul_one] at he
  exact he

theorem total_eq_pointwise {k} {f g : Vec k} (h : ∀ i, f i ≤ g i)
    (ht : total f = total g) : f = g := by
  funext i
  have hfg := h i
  by_cases he : f i = g i
  · exact he
  · have hs : ∀ j, f j + unit i j ≤ g j := by
      intro j; by_cases hj : j=i
      · subst j; simp [unit]; omega
      · simpa [unit,hj] using h j
    have hh := total_le hs
    rw [total_add, total_unit, ht] at hh
    omega

-- A box with compatible coordinate intervals and sum bounds has an integral point.
theorem interval_feasible {k} (lo hi : Vec k) (s : Nat)
    (h : ∀ i, lo i ≤ hi i) (hl : total lo ≤ s) (hh : s ≤ total hi) :
    ∃ x : Vec k, total x = s ∧ ∀ i, lo i ≤ x i ∧ x i ≤ hi i := by
  induction k generalizing s with
  | zero =>
    refine ⟨fun i => Fin.elim0 i, ?_, fun i => Fin.elim0 i⟩
    simp at hl hh ⊢; omega
  | succ k ih =>
    let l : Vec k := fun i => lo i.succ
    let u : Vec k := fun i => hi i.succ
    let a := max (lo 0) (s - total u)
    have h0 := h 0
    have hls : lo 0 + total l ≤ s := hl
    have hus : s ≤ hi 0 + total u := hh
    have htail : total l ≤ total u := total_le (fun i => h i.succ)
    have hal : lo 0 ≤ a := by omega
    have hau : a ≤ hi 0 := by omega
    have has : a ≤ s := by omega
    have hlt : total l ≤ s-a := by omega
    have hut : s-a ≤ total u := by omega
    obtain ⟨v,hv,hvu⟩ := ih l u (s-a) (fun i => h i.succ) hlt hut
    refine ⟨Fin.cases a v, ?_, ?_⟩
    · simp [total_succ,hv]; omega
    · intro i; cases i using Fin.cases with
      | zero => simpa using And.intro hal hau
      | succ i => exact hvu i

-- One unit of mass is transferred from i to j.
def transfer {k} (v : Vec k) (i j : Fin k) : Vec k :=
  fun p => if p=i then v p-1 else if p=j then v p+1 else v p

def Step {k} (v w : Vec k) : Prop :=
  ∃ i j, i ≠ j ∧ 1 ≤ v i ∧ w = transfer v i j

theorem transfer_total {k} (v : Vec k) (i j : Fin k) (hne : i ≠ j) (hv : 1 ≤ v i) :
    total (transfer v i j) = total v := by
  have h : (fun p => transfer v i j p + unit i p) = (fun p => v p + unit j p) := by
    funext p
    by_cases hpi : p=i
    · subst p; simp [transfer,unit,hne]; omega
    · by_cases hpj : p=j
      · subst p; simp [transfer,unit,Ne.symm hne]
      · simp [transfer,unit,hpi,hpj]
  have he := congrArg total h
  rw [total_add,total_add,total_unit,total_unit] at he
  omega

theorem transfer_decreases {k} (v z : Vec k) (i j : Fin k)
    (hne : i ≠ j) (hi : z i < v i) (hj : v j < z j) :
    total (fun p => transfer v i j p - z p) < total (fun p => v p - z p) := by
  have h : (fun p => (transfer v i j p - z p) + unit i p) = (fun p => v p-z p) := by
    funext p
    by_cases hpi : p=i
    · subst p; simp [transfer,unit]; omega
    · by_cases hpj : p=j
      · subst p; simp [transfer,unit,Ne.symm hne]; omega
      · simp [transfer,unit,hpi,hpj]
  have hh := congrArg total h
  rw [total_add,total_unit] at hh
  omega

-- Connectedness of every bounded integer-composition box, stated as
-- constancy of any value map respecting all its one-unit transfers.
theorem box_constant {k} {B : Type} (F : Vec k → B) (cap : Vec k) (s : Nat)
    (edge : ∀ v w, total v = s → total w = s →
      (∀ i, v i ≤ cap i) → (∀ i, w i ≤ cap i) → Step v w → F v = F w)
    (v z : Vec k) (hv : total v = s) (hz : total z = s)
    (hvc : ∀ i, v i ≤ cap i) (hzc : ∀ i, z i ≤ cap i) : F v = F z := by
  classical
  by_cases he : v = z
  · simp [he]
  · have hd : ∃ i, z i < v i := by
      apply Classical.byContradiction
      intro hn
      have hh : ∀ i, v i ≤ z i := by
        intro i
        by_cases h : v i ≤ z i
        · exact h
        · exact False.elim (hn ⟨i, by omega⟩)
      exact he (total_eq_pointwise hh (hv.trans hz.symm))
    have hr : ∃ j, v j < z j := by
      apply Classical.byContradiction
      intro hn
      have hh : ∀ j, z j ≤ v j := by
        intro j
        by_cases h : z j ≤ v j
        · exact h
        · exact False.elim (hn ⟨j, by omega⟩)
      exact he (total_eq_pointwise hh (hz.trans hv.symm)).symm
    obtain ⟨i,hi⟩ := hd
    obtain ⟨j,hj⟩ := hr
    have hn : i ≠ j := by intro h; subst j; omega
    let w := transfer v i j
    have hw : total w = s := (transfer_total v i j hn (by omega)).trans hv
    have hwc : ∀ p, w p ≤ cap p := by
      intro p
      by_cases hpi : p=i
      · subst p; simp [w,transfer]; have := hvc i; omega
      · by_cases hpj : p=j
        · subst p; simp [w,transfer,Ne.symm hn]; have := hzc j; omega
        · simpa [w,transfer,hpi,hpj] using hvc p
    have hstep : Step v w := ⟨i,j,hn,by omega,rfl⟩
    have hlt : total (fun p => w p-z p) < total (fun p => v p-z p) :=
      transfer_decreases v z i j hn hi hj
    exact (edge v w hv hw hvc hwc hstep).trans
      (box_constant F cap s edge w z hw hz hwc hzc)
termination_by total (fun p => v p-z p)

-- Min capacities after a one-unit transfer lose exactly c units in total.
theorem min_capacity {k} (a v : Vec k) (c : Nat) (i j : Fin k)
    (hn : i ≠ j) (hi : 1 ≤ v i) :
    total (fun p => min (a p+c*v p) (a p+c*transfer v i j p)) + c =
      total a + c*total v := by
  have h : (fun p => min (a p+c*v p) (a p+c*transfer v i j p) + c*unit i p)
      = (fun p => a p+c*v p) := by
    funext p
    by_cases hp : p=i
    · subst p
      have hm : c*(v i-1) ≤ c*v i := Nat.mul_le_mul_left c (by omega)
      have he : c*(v i-1)+c = c*v i := by
        calc
          _ = c*((v i-1)+1) := by rw [Nat.mul_add, Nat.mul_one]
          _ = _ := by congr 1; omega
      simp [transfer,unit,Nat.min_eq_right (Nat.add_le_add_left hm _)]
      omega
    · by_cases hpj : p=j
      · subst p
        have hm : c*v j ≤ c*(v j+1) := Nat.mul_le_mul_left c (by omega)
        simp [transfer,unit,Ne.symm hn,Nat.min_eq_left (Nat.add_le_add_left hm _)]
      · simp [transfer,unit,hp,hpj]
  have hh := congrArg total h
  rw [total_add,total_mul,total_unit,Nat.mul_one,total_add,total_mul] at hh
  exact hh

-- Positive base-b digits exclude the degenerate zero-residue/absent-label case.
def lower (b beta x : Nat) : Nat := ((x-beta)+(b-1))/b

theorem lower_spec (b beta x y : Nat) (hb : 1 ≤ b) :
    lower b beta x ≤ y ↔ x ≤ beta+b*y := by
  unfold lower
  rw [Nat.div_le_iff_le_mul_add_pred (by omega : 0 < b)]
  omega

theorem cross_capacity (b alpha beta x : Nat) (hb : 2 ≤ b)
    (hp : 1 ≤ alpha+beta) : x+1 ≤ beta+b*(alpha+b*x) := by
  by_cases hx : x=0
  · subst x
    have hm := Nat.mul_le_mul_right alpha (show 1 ≤ b by omega)
    simp at hm
    simp
    omega
  · have h1 : 1 ≤ x := by omega
    have h2 := Nat.mul_le_mul_right x hb
    have h3 := Nat.mul_le_mul_right (alpha+b*x) (show 1 ≤ b by omega)
    simp at h3
    simp at *
    omega

-- Adjacent compositions sharing a pure-capacity budget have a real common
-- neighbor, not just a path in a relaxed numerical graph.
def Edge {k} (b : Nat) (alpha beta : Vec k) (x y : Vec k) : Prop :=
  ∀ i, y i ≤ alpha i+b*x i ∧ x i ≤ beta i+b*y i

theorem common_neighbor {k} (b : Nat) (alpha beta x z budget : Vec k)
    (X Y : Nat) (hb : 2 ≤ b) (hpos : ∀ i, 1 ≤ alpha i+beta i)
    (hx : total x = X) (_hz : total z = X) (hbud : total budget = Y)
    (hcapx : ∀ i, x i ≤ beta i+b*budget i)
    (hcapz : ∀ i, z i ≤ beta i+b*budget i)
    (hm : Y+b ≤ total alpha+b*X) (hs : Step x z) :
    ∃ y : Vec k, total y = Y ∧ Edge b alpha beta x y ∧ Edge b alpha beta z y := by
  obtain ⟨i,j,hn,hi,hzdef⟩ := hs
  let lo : Vec k := fun p => max (lower b (beta p) (x p)) (lower b (beta p) (z p))
  let up : Vec k := fun p => min (alpha p+b*x p) (alpha p+b*z p)
  have hlow : ∀ p, lo p ≤ budget p := by
    intro p
    have h1 := (lower_spec b (beta p) (x p) (budget p) (by omega)).mpr (hcapx p)
    have h2 := (lower_spec b (beta p) (z p) (budget p) (by omega)).mpr (hcapz p)
    dsimp [lo]; omega
  have hupper := min_capacity alpha x b i j hn hi
  rw [← hzdef, hx] at hupper
  have hupper' : total up + b = total alpha+b*X := hupper
  have hlu : ∀ p, lo p ≤ up p := by
    intro p
    have hd1 : x p ≤ z p+1 := by
      rw [hzdef]; unfold transfer
      by_cases hpi : p=i
      · simp [hpi] <;> omega
      · by_cases hpj : p=j
        · simp [hpj,Ne.symm hn] <;> omega
        · simp [hpi,hpj]
    have hd2 : z p ≤ x p+1 := by
      rw [hzdef]; unfold transfer
      by_cases hpi : p=i
      · simp [hpi] <;> omega
      · by_cases hpj : p=j
        · simp [hpj,Ne.symm hn] <;> omega
        · simp [hpi,hpj]
    have cx := cross_capacity b (alpha p) (beta p) (x p) hb (hpos p)
    have cz := cross_capacity b (alpha p) (beta p) (z p) hb (hpos p)
    have hxx := (lower_spec b (beta p) (x p) (alpha p+b*x p) (by omega)).mpr (by omega)
    have hzx := (lower_spec b (beta p) (z p) (alpha p+b*x p) (by omega)).mpr (by omega)
    have hxz := (lower_spec b (beta p) (x p) (alpha p+b*z p) (by omega)).mpr (by omega)
    have hzz := (lower_spec b (beta p) (z p) (alpha p+b*z p) (by omega)).mpr (by omega)
    dsimp [lo,up]; omega
  obtain ⟨y,hy,hyb⟩ := interval_feasible lo up Y hlu (by rw [← hbud]; exact total_le hlow) (by omega)
  refine ⟨y,hy,?_,?_⟩
  · intro p
    have h := hyb p
    dsimp [lo,up] at h
    exact ⟨by omega, (lower_spec b (beta p) (x p) (y p) (by omega)).mp (by omega)⟩
  · intro p
    have h := hyb p
    dsimp [lo,up] at h
    exact ⟨by omega, (lower_spec b (beta p) (z p) (y p) (by omega)).mp (by omega)⟩

-- Main all-size connectivity theorem for a fixed positive-residue cell.
-- F(x)=G(y) on every edge; no connectedness or representative completeness
-- assumption. The two margins follow from the literal t marked slots.
theorem modular_cell_constant {k} {B : Type} (b : Nat) (alpha beta : Vec k)
    (X Y : Nat) (hb : 2 ≤ b) (hpos : ∀ i, 1 ≤ alpha i+beta i)
    (hA : Y+b ≤ total alpha+b*X) (hB : X+b ≤ total beta+b*Y)
    (F G : Vec k → B)
    (eval : ∀ x y, total x = X → total y = Y → Edge b alpha beta x y → F x = G y)
    (x z y0 y1 : Vec k) (hx : total x = X) (hz : total z = X)
    (hy0 : total y0 = Y) (hy1 : total y1 = Y)
    (e0 : Edge b alpha beta x y0) (e1 : Edge b alpha beta z y1) : F x = F z := by
  classical
  let cap (y : Vec k) : Vec k := fun p => beta p+b*y p
  have inside : ∀ y, total y = Y → ∃ x, total x = X ∧ ∀ p, x p ≤ cap y p := by
    intro y hy
    have ht : total (cap y) = total beta+b*Y := by
      unfold cap; rw [total_add,total_mul,hy]
    obtain ⟨x,hx,hb⟩ := interval_feasible (fun _ => 0) (cap y) X (fun _ => Nat.zero_le _) (by rw [total_const_zero]; omega) (by omega)
    exact ⟨x,hx,fun p => (hb p).2⟩
  have const : ∀ y, total y = Y → ∀ v w, total v = X → total w = X →
      (∀ p, v p ≤ cap y p) → (∀ p, w p ≤ cap y p) → F v = F w := by
    intro y hy v w hv hw hvc hwc
    apply box_constant F (cap y) X _ v w hv hw hvc hwc
    intro u u' hu hu' huc hu'c hs
    obtain ⟨q,hq,e,e'⟩ := common_neighbor b alpha beta u u' y X Y hb hpos hu hu' hy huc hu'c hA hs
    exact (eval u q hu hq e).trans (eval u' q hu' hq e').symm
  let rep (y : Vec k) : Vec k := if hy : total y=Y then Classical.choose (inside y hy) else x
  have hr : ∀ y, total y = Y → total (rep y) = X ∧ ∀ p, rep y p ≤ cap y p := by
    intro y hy; simp only [rep,hy,dite_eq_left]; exact Classical.choose_spec (inside y hy)
  have eRep : ∀ y y', total y = Y → total y' = Y → Step y y' → F (rep y) = F (rep y') := by
    intro y y' hy hy' hs
    obtain ⟨i,j,hn,hi,hdef⟩ := hs
    have hmin := min_capacity beta y b i j hn hi
    rw [← hdef,hy] at hmin
    let bound : Vec k := fun p => min (cap y p) (cap y' p)
    have htot : total bound+b = total beta+b*Y := hmin
    obtain ⟨u,hu,huc⟩ := interval_feasible (fun _ => 0) bound X (fun _ => Nat.zero_le _) (by rw [total_const_zero]; omega) (by omega)
    have hu1 : ∀ p, u p ≤ cap y p := fun p => Nat.le_trans (huc p).2 (Nat.min_le_left ..)
    have hu2 : ∀ p, u p ≤ cap y' p := fun p => Nat.le_trans (huc p).2 (Nat.min_le_right ..)
    exact (const y hy (rep y) u (hr y hy).1 hu (hr y hy).2 hu1).trans
      (const y' hy' (rep y') u (hr y' hy').1 hu (hr y' hy').2 hu2).symm
  have allrep : F (rep y0) = F (rep y1) := by
    have hy0c : ∀ p, y0 p ≤ Y := by intro p; rw [←hy0]; exact component_le_total y0 p
    have hy1c : ∀ p, y1 p ≤ Y := by intro p; rw [←hy1]; exact component_le_total y1 p
    exact box_constant (fun y => F (rep y)) (fun _ => Y) Y (fun v w hv hw _ _ hs => eRep v w hv hw hs) y0 y1 hy0 hy1 hy0c hy1c
  exact (const y0 hy0 x (rep y0) hx (hr y0 hy0).1 (fun p => (e0 p).2) (hr y0 hy0).2).trans
    (allrep.trans (const y1 hy1 z (rep y1) hz (hr y1 hy1).1 (fun p => (e1 p).2) (hr y1 hy1).2).symm)

-- Bridge to literal weighted counts.  A and B have exactly t marks each.
-- No assumption that every numerical edge is realizable is left implicit.
def Literal {k} (b t : Nat) (m n : Vec k) : Prop :=
  ∃ A B : Vec k, total A = t ∧ total B = t ∧
    ∀ i, m i = b*A i+B i ∧ n i = A i+b*B i

def expanded {k} (b : Nat) (alpha beta x : Vec k) : Vec k :=
  fun i => b*alpha i+beta i+(b*b-1)*x i

theorem edge_iff_literal {k} (b t : Nat) (alpha beta x y : Vec k)
    (X Y : Nat) (hb : 2 ≤ b) (hx : total x = X) (hy : total y = Y)
    (ha : total alpha+b*X = Y+t) (hbeta : total beta+b*Y = X+t) :
    Edge b alpha beta x y ↔ Literal b t (expanded b alpha beta x) (expanded b beta alpha y) := by
  have hmul (z : Nat) : (b*b-1)*z + z = b*(b*z) := by
    have hb2 : 1 ≤ b*b := by
      have := Nat.mul_le_mul_right b (show 1 ≤ b by omega)
      simp at this; omega
    calc
      _ = ((b*b-1)+1)*z := by rw [Nat.add_mul, Nat.one_mul]
      _ = _ := by rw [Nat.sub_add_cancel hb2, Nat.mul_assoc]
  constructor
  · intro e
    let A : Vec k := fun i => alpha i+b*x i-y i
    let B : Vec k := fun i => beta i+b*y i-x i
    have heA : ∀ i, A i+y i = alpha i+b*x i := by
      intro i; dsimp [A]; have := (e i).1; omega
    have heB : ∀ i, B i+x i = beta i+b*y i := by
      intro i; dsimp [B]; have := (e i).2; omega
    have hA := congrArg total (funext heA)
    have hB := congrArg total (funext heB)
    rw [total_add,total_add,total_mul,hx,hy,ha] at hA
    rw [total_add,total_add,total_mul,hx,hy,hbeta] at hB
    refine ⟨A,B,by omega,by omega,?_⟩
    intro i
    have h1 := congrArg (b*·) (heA i)
    have h2 := congrArg (b*·) (heB i)
    simp only [Nat.mul_add] at h1 h2
    have h3 := hmul (x i)
    have h4 := hmul (y i)
    have h5 := heA i
    have h6 := heB i
    unfold expanded
    omega
  · intro h
    obtain ⟨A,B,_,_,e⟩ := h
    intro i
    have h1 := (e i).1
    have h2 := (e i).2
    unfold expanded at h1 h2
    have h3 := congrArg (b*·) h1
    have h4 := congrArg (b*·) h2
    simp only [Nat.mul_add] at h3 h4
    -- Cancellation of the positive factor b^2-1.
    have h5 : (b*b-1)*(A i+y i) = (b*b-1)*(alpha i+b*x i) := by
      have hq := hmul (A i)
      have hr := hmul (alpha i)
      have hs := hmul (b*x i)
      simp only [Nat.mul_add]
      rw [← Nat.mul_assoc (b*b-1) b (x i), Nat.mul_comm (b*b-1) b, Nat.mul_assoc]
      -- Derive b*(b*A+B) - (A+b*B) = (b*b-1)*A.
      have ht := hmul (x i)
      have hu := hmul (y i)
      have he := congrArg (b*·) ht
      simp only [Nat.mul_add] at he
      rw [← Nat.mul_assoc b (b*b-1) (x i)] at he
      omega
    have h6 : (b*b-1)*(B i+x i) = (b*b-1)*(beta i+b*y i) := by
      have hq := hmul (B i)
      have hr := hmul (beta i)
      have hs := hmul (b*y i)
      simp only [Nat.mul_add]
      rw [← Nat.mul_assoc (b*b-1) b (y i), Nat.mul_comm (b*b-1) b, Nat.mul_assoc]
      have ht := hmul (y i)
      have hu := hmul (x i)
      have he := congrArg (b*·) ht
      simp only [Nat.mul_add] at he
      rw [← Nat.mul_assoc b (b*b-1) (y i)] at he
      omega
    have hpos : 0 < b*b-1 := by
      have := Nat.mul_le_mul_right b hb
      omega
    have h7 : A i+y i = alpha i+b*x i := Nat.eq_of_mul_eq_mul_left hpos h5
    have h8 : B i+x i = beta i+b*y i := Nat.eq_of_mul_eq_mul_left hpos h6
    omega

#print axioms interval_feasible
#print axioms box_constant
#print axioms min_capacity
#print axioms cross_capacity
#print axioms common_neighbor
#print axioms modular_cell_constant
#print axioms edge_iff_literal
end ModularCells118
