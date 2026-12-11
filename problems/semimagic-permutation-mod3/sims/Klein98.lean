import Std

namespace Klein98
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Actual nonnegative occurrence counts for the three nonzero coefficients.
structure Occ where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def Occ.res (x : Occ) : Nat := (x.a+x.c)%2 + 2*((x.b+x.c)%2)
def ab (x : Occ) : Nat := x.a+x.b
def ac (x : Occ) : Nat := x.a+x.c
def bc (x : Occ) : Nat := x.b+x.c

theorem pair_ab (x : Occ) (h : x.res=1 ∨ x.res=2) : 1≤ab x := by
  rcases h with h|h <;> simp [Occ.res,ab] at * <;> omega

theorem pair_ac (x : Occ) (h : x.res=1 ∨ x.res=3) : 1≤ac x := by
  rcases h with h|h <;> simp [Occ.res,ac] at * <;> omega

theorem pair_bc (x : Occ) (h : x.res=2 ∨ x.res=3) : 1≤bc x := by
  rcases h with h|h <;> simp [Occ.res,bc] at * <;> omega

theorem force_a (x : Occ) (h : x.res=1) (hs : bc x=0) : 1≤x.a := by
  simp [Occ.res,bc] at * <;> omega

theorem force_b (x : Occ) (h : x.res=2) (hs : ac x=0) : 1≤x.b := by
  simp [Occ.res,ac] at * <;> omega

theorem force_c (x : Occ) (h : x.res=3) (hs : ab x=0) : 1≤x.c := by
  simp [Occ.res,ab] at * <;> omega

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f g : Nat → Nat) (n : Nat) :
    sumN (fun i => f i+g i) n = sumN f n+sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih] <;> omega

theorem sumN_ge (f : Nat → Nat) (n : Nat) (h : ∀ i<n, 1≤f i) : n≤sumN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hx := h n (by omega)
    simp only [sumN] <;> omega

theorem sumN_mono (f g : Nat → Nat) (n : Nat) (h : ∀ i<n, f i≤g i) :
    sumN f n≤sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hx := h n (by omega)
    simp only [sumN] <;> omega

theorem sumN_congr (f g : Nat → Nat) (n : Nat) (h : ∀ i<n, f i=g i) : sumN f n=sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN,sumN,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem sumN_shift (f : Nat → Nat) (u v : Nat) :
    sumN f (u+v)=sumN f u+sumN (fun i=> f (u+i)) v := by
  induction v with
  | zero => simp [sumN]
  | succ v ih =>
    rw [show u+(v+1)=u+v+1 by omega, sumN, ih, sumN]
    omega

theorem sumN_even (f : Nat → Nat) (n : Nat) (h : ∀ i<n, f i%2=0) : sumN f n%2=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hx := h n (by omega)
    simp only [sumN] <;> omega

theorem sumN_except (f : Nat → Nat) (n j : Nat) (hj : j<n)
    (h : ∀ i<n, i≠j → 1≤f i) : n-1+f j≤sumN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hnj : j=n
    · subst j
      have hs := sumN_ge f n (fun i hi => h i (by omega) (by omega))
      simp only [sumN] <;> omega
    · have hp := ih (by omega) (fun i hi hij => h i (by omega) hij)
      have hn := h n (by omega) (by omega)
      simp only [sumN] <;> omega

theorem sumN_const (k n : Nat) : sumN (fun _=>k) n=n*k := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Nat.succ_mul]

theorem sumN_prefix_indicator (u n : Nat) :
    sumN (fun i=> if i<u then 1 else 0) n = min u n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN,ih]
    by_cases h : n<u
    · simp [h,show n≤u by omega,show n+1≤u by omega]
    · simp [h,show u≤n by omega,show u≤n+1 by omega]

theorem sumN_interval_indicator (u v n : Nat) (h : u+v≤n) :
    sumN (fun i=> if u≤i ∧ i<u+v then 1 else 0) n=v := by
  have hs := sumN_add (fun i=> if i<u then 1 else 0)
                      (fun i=> if u≤i ∧ i<u+v then 1 else 0) n
  have he : sumN (fun i=> (if i<u then 1 else 0)+(if u≤i ∧ i<u+v then 1 else 0)) n =
      sumN (fun i=> if i<u+v then 1 else 0) n := by
    apply sumN_congr; intro i hi
    by_cases h1 : i<u
    · have h2 : i<u+v := by omega
      have h3 : ¬ u≤i := by omega
      simp [h1,h2,h3]
    · have h3 : u≤i := by omega
      by_cases h2 : i<u+v <;> simp [h1,h2,h3]
  rw [he,sumN_prefix_indicator,sumN_prefix_indicator] at hs
  simp [h,show u≤n by omega] at hs
  omega

abbrev Mat := Nat → Nat → Occ

def rowMass (M : Mat) (n i : Nat) : Occ :=
  ⟨sumN (fun j => (M i j).a) n,
   sumN (fun j => (M i j).b) n,
   sumN (fun j => (M i j).c) n⟩

def colMass (M : Mat) (n j : Nat) : Occ := rowMass (fun i j => M j i) n j

def Rep (n : Nat) (target : Nat → Nat → Nat) (M : Mat) (P Q R : Nat) : Prop :=
  (∀ i<n, rowMass M n i=⟨P,Q,R⟩) ∧
  (∀ j<n, colMass M n j=⟨P,Q,R⟩) ∧
  (∀ i<n, ∀ j<n, (M i j).res=target i j)

theorem row_ab (M : Mat) (n i P Q R : Nat) (h : rowMass M n i=⟨P,Q,R⟩) :
    sumN (fun j => ab (M i j)) n=P+Q := by
  have ha := congrArg Occ.a h; have hb := congrArg Occ.b h
  simp only [rowMass] at ha hb
  simp only [ab,sumN_add,ha,hb]

theorem row_ac (M : Mat) (n i P Q R : Nat) (h : rowMass M n i=⟨P,Q,R⟩) :
    sumN (fun j => ac (M i j)) n=P+R := by
  have ha := congrArg Occ.a h; have hc := congrArg Occ.c h
  simp only [rowMass] at ha hc
  simp only [ac,sumN_add,ha,hc]

theorem row_bc (M : Mat) (n i P Q R : Nat) (h : rowMass M n i=⟨P,Q,R⟩) :
    sumN (fun j => bc (M i j)) n=Q+R := by
  have hb := congrArg Occ.b h; have hc := congrArg Occ.c h
  simp only [rowMass] at hb hc
  simp only [bc,sumN_add,hb,hc]

-- Three distinguished monochrome rows. The remaining even number of rows
-- use the same column labels; final column is zero.
def colColor (x y j : Nat) : Nat := if j<x then 1 else if j<x+y then 2 else 3

def witness (m x y i j : Nat) : Nat :=
  if j=2*m then 0 else if i<3 then i+1 else colColor x y j

theorem pair_tight (m P Q R : Nat)
    (hp : (P+Q)%2=0) (hq : (P+R)%2=0) (hr : (Q+R)%2=0)
    (hab : 2*m≤P+Q) (hac : 2*m≤P+R) (hbc : 2*m≤Q+R)
    (hk : P+Q+R≤3*m+2) :
    (P+Q=2*m ∧ R≤m+2) ∨ (P+R=2*m ∧ Q≤m+2) ∨ (Q+R=2*m ∧ P≤m+2) := by omega

theorem witness_col_other (m x y i j g : Nat)
    (hj : j<2*m) (hg : 1≤g ∧ g≤3) (hi : i≠g-1)
    (hc : colColor x y j≠g) :
    witness m x y i j≠g ∧ 1≤witness m x y i j ∧ witness m x y i j≤3 := by
  have hj' : j≠2*m := by omega
  by_cases h : i<3
  · simp [witness,hj',h]; omega
  · simp [witness,hj',h]
    unfold colColor at *
    by_cases h1 : j<x
    · simp [h1] at *; omega
    · by_cases h2 : j<x+y <;> simp [h1,h2] at * <;> omega

theorem witness_col_self (m x y j g : Nat) (hj : j<2*m) (hg : 1≤g ∧ g≤3) :
    witness m x y (g-1) j=g := by
  simp [witness,show j≠2*m by omega,show g-1<3 by omega]
  omega

theorem count_color (m x y : Nat) (hxy : x+y≤2*m) :
    sumN (fun j=>if colColor x y j=1 then 1 else 0) (2*m)=x ∧
    sumN (fun j=>if colColor x y j=2 then 1 else 0) (2*m)=y ∧
    sumN (fun j=>if colColor x y j=3 then 1 else 0) (2*m)=2*m-x-y := by
  constructor
  · calc
      _ = sumN (fun j=>if j<x then 1 else 0) (2*m) := by
        apply sumN_congr; intro j hj; unfold colColor
        by_cases h1 : j<x
        · simp [h1]
        · by_cases h2 : j<x+y <;> simp [h1,h2]
      _ = x := by rw [sumN_prefix_indicator]; simp [show x≤2*m by omega]
  · constructor
    · calc
        _ = sumN (fun j=>if x≤j ∧ j<x+y then 1 else 0) (2*m) := by
          apply sumN_congr; intro j hj
          unfold colColor
          by_cases h1 : j<x
          · simp [h1,show ¬x≤j by omega]
          · by_cases h2 : j<x+y <;> simp [h1,h2,show x≤j by omega]
        _ = y := sumN_interval_indicator x y (2*m) hxy
    · calc
        _ = sumN (fun j=>if x+y≤j ∧ j<x+y+(2*m-x-y) then 1 else 0) (2*m) := by
          apply sumN_congr; intro j hj
          unfold colColor
          by_cases h1 : j<x
          · simp [h1,show ¬x+y≤j by omega]
          · by_cases h2 : j<x+y
            · simp [h1,h2,show ¬x+y≤j by omega]
            · simp [h1,h2,show x+y≤j by omega,show j<x+y+(2*m-x-y) by omega]
        _ = 2*m-x-y := sumN_interval_indicator (x+y) (2*m-x-y) (2*m) (by omega)

theorem count_not_color (m x y g : Nat) (hxy : x+y≤2*m) (hg : 1≤g ∧ g≤3) :
    sumN (fun j=>if colColor x y j≠g then 1 else 0) (2*m)=
      2*m-(if g=1 then x else if g=2 then y else 2*m-x-y) := by
  have h := count_color m x y hxy
  have hs := sumN_add (fun j=>if colColor x y j=g then 1 else 0)
                      (fun j=>if colColor x y j≠g then 1 else 0) (2*m)
  have he : sumN (fun j=> (if colColor x y j=g then 1 else 0)+(if colColor x y j≠g then 1 else 0)) (2*m) = 2*m := by
    calc
      _ = sumN (fun _=>1) (2*m) := by
        apply sumN_congr; intro j hj
        by_cases hj' : colColor x y j=g <;> simp [hj']
      _ = 2*m := by simp [sumN_const]
  rw [he] at hs
  have hcases : g=1 ∨ g=2 ∨ g=3 := by omega
  rcases hcases with h1|h2|h3
  · subst g; simp at *; omega
  · subst g; simp at *; omega
  · subst g; simp at *; omega

-- All-order obstruction for the three-block family, with arbitrary
-- multiplicities allowed in each cell. The three block sizes are even
-- for the separate semimagic check below.
theorem three_block_lower (m x y P Q R : Nat) (hm : 2≤m)
    (hxy : x+y≤2*m) (hx : x+2<m) (hy : y+2<m) (hz : 2*m-x-y+2<m)
    (M : Mat) (h : Rep (2*m+1) (witness m x y) M P Q R) : 3*m+3≤P+Q+R := by
  apply Nat.le_of_not_lt
  intro hk
  have hrowA := h.1 0 (by omega)
  have hrowB := h.1 1 (by omega)
  have hab : 2*m≤P+Q := by
    have hl := sumN_ge (fun j=>ab (M 0 j)) (2*m) (by
      intro j hj; apply pair_ab; left
      rw [h.2.2 0 (by omega) j (by omega)]
      exact witness_col_self m x y j 1 hj (by omega))
    have ht := row_ab M (2*m+1) 0 P Q R hrowA
    rw [sumN] at ht; omega
  have hac : 2*m≤P+R := by
    have hl := sumN_ge (fun j=>ac (M 0 j)) (2*m) (by
      intro j hj; apply pair_ac; left
      rw [h.2.2 0 (by omega) j (by omega)]
      exact witness_col_self m x y j 1 hj (by omega))
    have ht := row_ac M (2*m+1) 0 P Q R hrowA
    rw [sumN] at ht; omega
  have hbc : 2*m≤Q+R := by
    have hl := sumN_ge (fun j=>bc (M 1 j)) (2*m) (by
      intro j hj; apply pair_bc; left
      rw [h.2.2 1 (by omega) j (by omega)]
      exact witness_col_self m x y j 2 hj (by omega))
    have ht := row_bc M (2*m+1) 1 P Q R hrowB
    rw [sumN] at ht; omega
  have hzcol (i : Nat) (hi : i<2*m+1) : (M i (2*m)).res=0 := by
    rw [h.2.2 i hi (2*m) (by omega)]; simp [witness]
  have hp : (P+Q)%2=0 := by
    rw [←row_ab (fun i j=>M j i) (2*m+1) (2*m) P Q R (h.2.1 (2*m) (by omega))]
    apply sumN_even; intro i hi
    have hh := hzcol i hi; simp [Occ.res,ab] at *; omega
  have hq : (P+R)%2=0 := by
    rw [←row_ac (fun i j=>M j i) (2*m+1) (2*m) P Q R (h.2.1 (2*m) (by omega))]
    apply sumN_even; intro i hi
    have hh := hzcol i hi; simp [Occ.res,ac] at *; omega
  have hr : (Q+R)%2=0 := by
    rw [←row_bc (fun i j=>M j i) (2*m+1) (2*m) P Q R (h.2.1 (2*m) (by omega))]
    apply sumN_even; intro i hi
    have hh := hzcol i hi; simp [Occ.res,bc] at *; omega
  rcases pair_tight m P Q R hp hq hr hab hac hbc (by omega) with ht|ht|ht
  · have hforced (j : Nat) (hj : j<2*m) (hjc : colColor x y j≠3) : 1≤(M 2 j).c := by
      have hl := sumN_except (fun i=>ab (M i j)) (2*m+1) 2 (by omega) (by
        intro i hi hii
        apply pair_ab
        have hh := witness_col_other m x y i j 3 hj (by omega) (by omega) hjc
        rw [h.2.2 i hi j (by omega)]; omega)
      have hsum := row_ab (fun i j=>M j i) (2*m+1) j P Q R (h.2.1 j (by omega))
      apply force_c
      · rw [h.2.2 2 (by omega) j (by omega)]; exact witness_col_self m x y j 3 hj (by omega)
      · omega
    have hl := sumN_mono (fun j=>if colColor x y j≠3 then 1 else 0) (fun j=>(M 2 j).c) (2*m) (by
      intro j hj; by_cases hh : colColor x y j≠3
      · simp [hh]; exact hforced j hj hh
      · simp [hh])
    rw [count_not_color m x y 3 hxy (by omega)] at hl
    have hmass := congrArg Occ.c (h.1 2 (by omega))
    simp [rowMass,sumN] at hmass
    simp at hl; omega
  · have hforced (j : Nat) (hj : j<2*m) (hjc : colColor x y j≠2) : 1≤(M 1 j).b := by
      have hl := sumN_except (fun i=>ac (M i j)) (2*m+1) 1 (by omega) (by
        intro i hi hii
        apply pair_ac
        have hh := witness_col_other m x y i j 2 hj (by omega) (by omega) hjc
        rw [h.2.2 i hi j (by omega)]; omega)
      have hsum := row_ac (fun i j=>M j i) (2*m+1) j P Q R (h.2.1 j (by omega))
      apply force_b
      · rw [h.2.2 1 (by omega) j (by omega)]; exact witness_col_self m x y j 2 hj (by omega)
      · omega
    have hl := sumN_mono (fun j=>if colColor x y j≠2 then 1 else 0) (fun j=>(M 1 j).b) (2*m) (by
      intro j hj; by_cases hh : colColor x y j≠2
      · simp [hh]; exact hforced j hj hh
      · simp [hh])
    rw [count_not_color m x y 2 hxy (by omega)] at hl
    have hmass := congrArg Occ.b (h.1 1 (by omega))
    simp [rowMass,sumN] at hmass
    simp at hl; omega
  · have hforced (j : Nat) (hj : j<2*m) (hjc : colColor x y j≠1) : 1≤(M 0 j).a := by
      have hl := sumN_except (fun i=>bc (M i j)) (2*m+1) 0 (by omega) (by
        intro i hi hii
        apply pair_bc
        have hh := witness_col_other m x y i j 1 hj (by omega) (by omega) hjc
        rw [h.2.2 i hi j (by omega)]; omega)
      have hsum := row_bc (fun i j=>M j i) (2*m+1) j P Q R (h.2.1 j (by omega))
      apply force_a
      · rw [h.2.2 0 (by omega) j (by omega)]; exact witness_col_self m x y j 1 hj (by omega)
      · omega
    have hl := sumN_mono (fun j=>if colColor x y j≠1 then 1 else 0) (fun j=>(M 0 j).a) (2*m) (by
      intro j hj; by_cases hh : colColor x y j≠1
      · simp [hh]; exact hforced j hj hh
      · simp [hh])
    rw [count_not_color m x y 1 hxy (by omega)] at hl
    have hmass := congrArg Occ.a (h.1 0 (by omega))
    simp [rowMass,sumN] at hmass
    simp at hl; omega

-- Scalar degrees after the paired half-rounding for even zero residue.
-- All four label degrees have the same parity. In selected-mask notation
-- d_a = m + delta_a - delta_b, d_b=d_c=m. The a-degree is in [m-2,m+2]
-- with parity m, so zero-pair padding suffices.
theorem even_zero_rounding (m : Int) (da db : Int)
    (ha : -1≤da ∧ da≤1) (hb : -1≤db ∧ db≤1)
    (hp : da%2=db%2) :
    m-2≤m+da-db ∧ m+da-db≤m+2 ∧ (m+da-db)%2=m%2 := by omega

-- List-of-permutations bridge, adapted from the generic representation
-- definitions in Klein87.lean; the new lower argument above is independent.
def Occ.plus (x y : Occ) : Occ := ⟨x.a+y.a,x.b+y.b,x.c+y.c⟩
inductive Color where | a | b | c deriving DecidableEq

def colorOcc : Color → Nat → Occ
  | .a,k => ⟨k,0,0⟩
  | .b,k => ⟨0,k,0⟩
  | .c,k => ⟨0,0,k⟩

structure Term (n : Nat) where
  color : Color
  entry : Nat → Nat → Nat
  rowOne : ∀ i<n, sumN (entry i) n=1
  colOne : ∀ j<n, sumN (fun i => entry i j) n=1

def occurrences {n : Nat} : List (Term n) → Mat
  | [],_,_ => ⟨0,0,0⟩
  | t::ts,i,j => (colorOcc t.color (t.entry i j)).plus (occurrences ts i j)

def totals {n : Nat} : List (Term n) → Occ
  | [] => ⟨0,0,0⟩
  | t::ts => (colorOcc t.color 1).plus (totals ts)

theorem Occ.ext98 {x y : Occ} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) : x=y := by
  cases x; cases y; simp_all

theorem occurrences_row {n : Nat} (ts : List (Term n)) (i : Nat) (hi : i<n) :
    rowMass (occurrences ts) n i=totals ts := by
  induction ts with
  | nil => apply Occ.ext98 <;> simp [occurrences,rowMass,totals,sumN_const]
  | cons t ts ih =>
    have ha := congrArg Occ.a ih; have hb := congrArg Occ.b ih; have hc := congrArg Occ.c ih
    simp only [rowMass] at ha hb hc
    have ht := t.rowOne i hi
    cases h : t.color <;> apply Occ.ext98 <;>
      simp [rowMass,occurrences,totals,Occ.plus,h,colorOcc,sumN_add,sumN_const,ha,hb,hc,ht]

theorem occurrences_col {n : Nat} (ts : List (Term n)) (j : Nat) (hj : j<n) :
    colMass (occurrences ts) n j=totals ts := by
  induction ts with
  | nil => apply Occ.ext98 <;> simp [occurrences,colMass,rowMass,totals,sumN_const]
  | cons t ts ih =>
    have ha := congrArg Occ.a ih; have hb := congrArg Occ.b ih; have hc := congrArg Occ.c ih
    simp only [colMass,rowMass] at ha hb hc
    have ht := t.colOne j hj
    cases h : t.color <;> apply Occ.ext98 <;>
      simp [colMass,rowMass,occurrences,totals,Occ.plus,h,colorOcc,sumN_add,sumN_const,ha,hb,hc,ht]

theorem totals_length {n : Nat} (ts : List (Term n)) :
    (totals ts).a+(totals ts).b+(totals ts).c=ts.length := by
  induction ts with
  | nil => rfl
  | cons t ts ih => cases h : t.color <;> simp [totals,h,colorOcc,Occ.plus] <;> omega

def ExprRep {n : Nat} (ts : List (Term n)) (A : Nat → Nat → Nat) : Prop :=
  ∀ i<n, ∀ j<n, (occurrences ts i j).res=A i j

theorem expr_rep {n : Nat} (ts : List (Term n)) (A : Nat → Nat → Nat)
    (h : ExprRep ts A) : Rep n A (occurrences ts) (totals ts).a (totals ts).b (totals ts).c := by
  have he : (⟨(totals ts).a,(totals ts).b,(totals ts).c⟩ : Occ)=totals ts := by cases totals ts; rfl
  exact ⟨fun i hi => (occurrences_row ts i hi).trans he.symm,
    fun j hj => (occurrences_col ts j hj).trans he.symm,h⟩

theorem three_block_permutation_lower (m x y : Nat) (hm : 2≤m)
    (hxy : x+y≤2*m) (hx : x+2<m) (hy : y+2<m) (hz : 2*m-x-y+2<m)
    (ts : List (Term (2*m+1))) (h : ExprRep ts (witness m x y)) : 3*m+3≤ts.length := by
  rw [←totals_length ts]
  exact three_block_lower m x y _ _ _ hm hxy hx hy hz _ (expr_rep ts _ h)

def bitA (g : Nat) : Nat := g%2
def bitB (g : Nat) : Nat := (g/2)%2
def groupSum (f : Nat → Nat) (n : Nat) : Nat :=
  sumN (fun j => bitA (f j)) n%2 + 2*(sumN (fun j => bitB (f j)) n%2)

def Semimagic (n : Nat) (A : Nat → Nat → Nat) (s : Nat) : Prop :=
  (∀ i<n, groupSum (A i) n=s) ∧ (∀ j<n, groupSum (fun i => A i j) n=s)

theorem sumN_const_on (f : Nat → Nat) (k v : Nat) (h : ∀ i<k, f i=v) :
    sumN f k=k*v := by rw [sumN_congr f (fun _ => v) k h, sumN_const]

theorem witness_col_sum (m x y j : Nat) (hm : 2≤m) (hj : j<2*m+1) :
    groupSum (fun i=>witness m x y i j) (2*m+1)=0 := by
  by_cases h : j=2*m
  · have ha := sumN_const_on (fun i=>bitA (witness m x y i j)) (2*m+1) 0 (by
      intro i hi; simp [witness,h,bitA])
    have hb := sumN_const_on (fun i=>bitB (witness m x y i j)) (2*m+1) 0 (by
      intro i hi; simp [witness,h,bitB])
    simp [groupSum,ha,hb]
  · have ha1 : sumN (fun i=>bitA (witness m x y i j)) 3=2 := by simp [sumN,witness,h,bitA]
    have hb1 : sumN (fun i=>bitB (witness m x y i j)) 3=2 := by simp [sumN,witness,h,bitB]
    have ha2 := sumN_const_on (fun i=>bitA (witness m x y (3+i) j)) (2*m-2) (bitA (colColor x y j)) (by
      intro i hi; simp [witness,h,show ¬3+i<3 by omega])
    have hb2 := sumN_const_on (fun i=>bitB (witness m x y (3+i) j)) (2*m-2) (bitB (colColor x y j)) (by
      intro i hi; simp [witness,h,show ¬3+i<3 by omega])
    have ha := sumN_shift (fun i=>bitA (witness m x y i j)) 3 (2*m-2)
    have hb := sumN_shift (fun i=>bitB (witness m x y i j)) 3 (2*m-2)
    rw [ha1,ha2,show 3+(2*m-2)=2*m+1 by omega] at ha
    rw [hb1,hb2,show 3+(2*m-2)=2*m+1 by omega] at hb
    simp only [groupSum,ha,hb]
    have hba : bitA (colColor x y j)≤1 := by simp [bitA]; omega
    have hbb : bitB (colColor x y j)≤1 := by simp [bitB]; omega
    have hca : bitA (colColor x y j)=0 ∨ bitA (colColor x y j)=1 := by omega
    have hcb : bitB (colColor x y j)=0 ∨ bitB (colColor x y j)=1 := by omega
    rcases hca with hca|hca <;> rcases hcb with hcb|hcb <;> rw [hca,hcb] <;> omega

theorem witness_row_sum (m x y i : Nat) (hxy : x+y≤2*m)
    (hx : x%2=0) (hy : y%2=0) (hz : (2*m-x-y)%2=0) :
    groupSum (witness m x y i) (2*m+1)=0 := by
  have hlast : witness m x y i (2*m)=0 := by simp [witness]
  unfold groupSum
  rw [sumN,sumN,hlast]
  by_cases h : i<3
  · have ha := sumN_const_on (fun j=>bitA (witness m x y i j)) (2*m) (bitA (i+1)) (by
      intro j hj; simp [witness,h,show j≠2*m by omega])
    have hb := sumN_const_on (fun j=>bitB (witness m x y i j)) (2*m) (bitB (i+1)) (by
      intro j hj; simp [witness,h,show j≠2*m by omega])
    rw [ha,hb]
    have hca : bitA (i+1)=0 ∨ bitA (i+1)=1 := by simp [bitA]; omega
    have hcb : bitB (i+1)=0 ∨ bitB (i+1)=1 := by simp [bitB]; omega
    rcases hca with hca|hca <;> rcases hcb with hcb|hcb <;> rw [hca,hcb] <;> simp [bitA,bitB] <;> omega
  · have hc := count_color m x y hxy
    have ha : sumN (fun j=>bitA (witness m x y i j)) (2*m)=x+(2*m-x-y) := by
      calc
        _ = sumN (fun j=> (if colColor x y j=1 then 1 else 0)+(if colColor x y j=3 then 1 else 0)) (2*m) := by
          apply sumN_congr; intro j hj
          simp [witness,h,show j≠2*m by omega,bitA,colColor]
          by_cases h1 : j<x <;> by_cases h2 : j<x+y <;> simp [h1,h2]
        _ = _ := by rw [sumN_add,hc.1,hc.2.2]
    have hb : sumN (fun j=>bitB (witness m x y i j)) (2*m)=y+(2*m-x-y) := by
      calc
        _ = sumN (fun j=> (if colColor x y j=2 then 1 else 0)+(if colColor x y j=3 then 1 else 0)) (2*m) := by
          apply sumN_congr; intro j hj
          simp [witness,h,show j≠2*m by omega,bitB,colColor]
          by_cases h1 : j<x <;> by_cases h2 : j<x+y <;> simp [h1,h2]
        _ = _ := by rw [sumN_add,hc.2.1,hc.2.2]
    rw [ha,hb]; simp [bitA,bitB]; omega

theorem three_block_semimagic (m x y : Nat) (hm : 2≤m) (hxy : x+y≤2*m)
    (hx : x%2=0) (hy : y%2=0) : Semimagic (2*m+1) (witness m x y) 0 := by
  constructor
  · intro i hi; exact witness_row_sum m x y i hxy hx hy (by omega)
  · intro j hj; exact witness_col_sum m x y j hm hj

-- A concrete infinite family, n=6k+1, k>=3, with each column block of size 2k.
theorem three_equal_blocks (k : Nat) (hk : 3≤k) :
    Semimagic (2*(3*k)+1) (witness (3*k) (2*k) (2*k)) 0 ∧
    ∀ ts : List (Term (2*(3*k)+1)), ExprRep ts (witness (3*k) (2*k) (2*k)) → 3*(3*k)+3≤ts.length := by
  constructor
  · exact three_block_semimagic _ _ _ (by omega) (by omega) (by omega) (by omega)
  · intro ts h; exact three_block_permutation_lower _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega) ts h

#print axioms three_block_permutation_lower
#print axioms three_block_semimagic
#print axioms three_equal_blocks
#print axioms even_zero_rounding

end Klein98
