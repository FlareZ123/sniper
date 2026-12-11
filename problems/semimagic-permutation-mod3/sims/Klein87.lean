import Std

namespace Klein87
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Coordinates for the three nonzero coefficients a=(1,0), b=(0,1), c=(1,1).
-- Nat multiplicities, not field coefficients, are used for lengths.
structure Occ where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def Occ.plus (x y : Occ) : Occ := ⟨x.a+y.a,x.b+y.b,x.c+y.c⟩
def Occ.residue (x : Occ) : Nat := (x.a+x.c)%2 + 2*((x.b+x.c)%2)
def ab (x : Occ) : Nat := x.a+x.b
def ac (x : Occ) : Nat := x.a+x.c
def bc (x : Occ) : Nat := x.b+x.c

theorem residue_a_ab (x : Occ) (h : x.residue=1) : 1≤ab x := by
  simp [Occ.residue,ab] at * <;> omega

theorem residue_a_ac (x : Occ) (h : x.residue=1) : 1≤ac x := by
  simp [Occ.residue,ac] at * <;> omega

theorem residue_b_ab (x : Occ) (h : x.residue=2) : 1≤ab x := by
  simp [Occ.residue,ab] at * <;> omega

theorem residue_b_bc (x : Occ) (h : x.residue=2) : 1≤bc x := by
  simp [Occ.residue,bc] at * <;> omega

theorem residue_c_ac (x : Occ) (h : x.residue=3) : 1≤ac x := by
  simp [Occ.residue,ac] at * <;> omega

theorem residue_c_bc (x : Occ) (h : x.residue=3) : 1≤bc x := by
  simp [Occ.residue,bc] at * <;> omega

-- If the functional vanishes on a nonzero cell and the corresponding
-- pair of counts has at most one occurrence, it has zero occurrences.
theorem residue_c_small_ab (x : Occ) (h : x.residue=3) (hs : ab x≤1) : 1≤x.c := by
  simp [Occ.residue,ab] at * <;> omega

theorem residue_b_small_ac (x : Occ) (h : x.residue=2) (hs : ac x≤1) : 1≤x.b := by
  simp [Occ.residue,ac] at * <;> omega

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f g : Nat → Nat) (n : Nat) :
    sumN (fun i => f i+g i) n = sumN f n+sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih] <;> omega

theorem sumN_const (v n : Nat) : sumN (fun _ => v) n=n*v := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Nat.succ_mul]

theorem sumN_congr (f g : Nat → Nat) (n : Nat)
    (h : ∀ i<n, f i=g i) : sumN f n=sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN,sumN,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem sumN_ge_length (f : Nat → Nat) (n : Nat)
    (h : ∀ i<n, 1≤f i) : n≤sumN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hx := h n (by omega)
    simp only [sumN] <;> omega

theorem sumN_le_succ (f : Nat → Nat) (n : Nat) : sumN f n≤sumN f (n+1) := by
  simp only [sumN] <;> omega

abbrev Mat := Nat → Nat → Occ

def rowMass (M : Mat) (n i : Nat) : Occ :=
  ⟨sumN (fun j => (M i j).a) n,
   sumN (fun j => (M i j).b) n,
   sumN (fun j => (M i j).c) n⟩

def colMass (M : Mat) (n j : Nat) : Occ := rowMass (fun i j => M j i) n j

def Rep (n : Nat) (target : Nat → Nat → Nat) (M : Mat) (P Q R : Nat) : Prop :=
  (∀ i<n, rowMass M n i=⟨P,Q,R⟩) ∧
  (∀ j<n, colMass M n j=⟨P,Q,R⟩) ∧
  (∀ i<n, ∀ j<n, (M i j).residue=target i j)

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

def oddCross (m i j : Nat) : Nat := if i<2*m ∧ j<2*m then 2 else 3

-- Full lower bound for arbitrary nonnegative occurrence counts, not
-- only binary choices; repeated permutations and coefficients allowed.
theorem odd_cross_lower (m P Q R : Nat) (hm : 2≤m) (M : Mat)
    (h : Rep (2*m+1) (oddCross m) M P Q R) : 3*m+2≤P+Q+R := by
  apply Nat.le_of_not_lt
  intro hc
  have hrow := h.1 (2*m) (by omega)
  have hac := row_ac M (2*m+1) (2*m) P Q R hrow
  have hbc := row_bc M (2*m+1) (2*m) P Q R hrow
  have hacL : 2*m+1≤sumN (fun j => ac (M (2*m) j)) (2*m+1) := by
    apply sumN_ge_length; intro j hj
    apply residue_c_ac
    rw [h.2.2 (2*m) (by omega) j hj]
    simp [oddCross]
  have hbcL : 2*m+1≤sumN (fun j => bc (M (2*m) j)) (2*m+1) := by
    apply sumN_ge_length; intro j hj
    apply residue_c_bc
    rw [h.2.2 (2*m) (by omega) j hj]
    simp [oddCross]
  have hPQ : P+Q≤2*m := by omega
  have hfirst (i : Nat) (hi : i<2*m) : 2*m≤sumN (fun j => ab (M i j)) (2*m) := by
    apply sumN_ge_length; intro j hj
    apply residue_b_ab
    rw [h.2.2 i (by omega) j (by omega)]
    simp [oddCross,hi,hj]
  have hcross (i : Nat) (hi : i<2*m) : 1≤(M i (2*m)).c := by
    have hl := hfirst i hi
    have ht := row_ab M (2*m+1) i P Q R (h.1 i (by omega))
    rw [sumN] at ht
    apply residue_c_small_ab
    · rw [h.2.2 i (by omega) (2*m) (by omega)]; simp [oddCross]
    · omega
  have hsum : 2*m≤sumN (fun i => (M i (2*m)).c) (2*m) := sumN_ge_length _ _ hcross
  have hcol := congrArg Occ.c (h.2.1 (2*m) (by omega))
  simp only [colMass,rowMass] at hcol
  rw [sumN] at hcol
  have hf := hfirst 0 (by omega)
  have ht := row_ab M (2*m+1) 0 P Q R (h.1 0 (by omega))
  rw [sumN] at ht
  omega

-- Order 2*r+2, r>=2. First 2*r rows are a on the first 2*r+1
-- columns and zero in the last; final two rows are b...b,c and c...c,b.
def evenCross (r i j : Nat) : Nat :=
  if i<2*r then (if j<2*r+1 then 1 else 0)
  else if i=2*r then (if j<2*r+1 then 2 else 3)
  else (if j<2*r+1 then 3 else 2)

theorem even_cross_lower (r P Q R : Nat) (hr : 2≤r) (M : Mat)
    (h : Rep (2*r+2) (evenCross r) M P Q R) : 3*r+4≤P+Q+R := by
  apply Nat.le_of_not_lt
  intro hc
  have hrow := h.1 0 (by omega)
  have hAB := row_ab M (2*r+2) 0 P Q R hrow
  have hAC := row_ac M (2*r+2) 0 P Q R hrow
  have hABl : 2*r+1≤sumN (fun j => ab (M 0 j)) (2*r+1) := by
    apply sumN_ge_length; intro j hj
    apply residue_a_ab
    rw [h.2.2 0 (by omega) j (by omega)]; simp [evenCross,hj,show 0<2*r by omega]
  have hACl : 2*r+1≤sumN (fun j => ac (M 0 j)) (2*r+1) := by
    apply sumN_ge_length; intro j hj
    apply residue_a_ac
    rw [h.2.2 0 (by omega) j (by omega)]; simp [evenCross,hj,show 0<2*r by omega]
  rw [sumN] at hAB hAC
  have hBC := row_bc M (2*r+2) (2*r) P Q R (h.1 (2*r) (by omega))
  have hBCl : 2*r+2≤sumN (fun j => bc (M (2*r) j)) (2*r+2) := by
    apply sumN_ge_length; intro j hj
    have hh := h.2.2 (2*r) (by omega) j hj
    by_cases hj' : j<2*r+1
    · apply residue_b_bc; simpa [evenCross,hj'] using hh
    · apply residue_c_bc; simpa [evenCross,hj'] using hh
  have hp : P≤r+1 := by omega
  have hq : Q≤r+2 := by omega
  have hrr : R≤r+2 := by omega
  have hs : P+Q≤2*r+2 ∨ P+R≤2*r+2 := by omega
  rcases hs with hs|hs
  · have hlast (j : Nat) (hj : j<2*r+1) : 1≤(M (2*r+1) j).c := by
      have hl : 2*r+1≤sumN (fun i => ab (M i j)) (2*r+1) := by
        apply sumN_ge_length; intro i hi
        have hh := h.2.2 i (by omega) j (by omega)
        by_cases hi' : i<2*r
        · apply residue_a_ab; simpa [evenCross,hi',hj] using hh
        · have hie : i=2*r := by omega
          apply residue_b_ab; simpa [evenCross,hi',hie,hj] using hh
      have ht := row_ab (fun i j => M j i) (2*r+2) j P Q R (h.2.1 j (by omega))
      rw [sumN] at ht
      apply residue_c_small_ab
      · have hh := h.2.2 (2*r+1) (by omega) j (by omega)
        simpa [evenCross,hj,show ¬ 2*r+1<2*r by omega,show 2*r+1≠2*r by omega] using hh
      · omega
    have ht := sumN_ge_length (fun j => (M (2*r+1) j).c) (2*r+1) hlast
    have hh := congrArg Occ.c (h.1 (2*r+1) (by omega))
    simp only [rowMass] at hh
    rw [sumN] at hh
    omega
  · have hlast (j : Nat) (hj : j<2*r+1) : 1≤(M (2*r) j).b := by
      have hl : 2*r≤sumN (fun i => ac (M i j)) (2*r) := by
        apply sumN_ge_length; intro i hi
        apply residue_a_ac
        rw [h.2.2 i (by omega) j (by omega)]
        simp [evenCross,hi,hj]
      have hc1 : 1≤ac (M (2*r+1) j) := by
        apply residue_c_ac
        rw [h.2.2 (2*r+1) (by omega) j (by omega)]
        simp [evenCross,hj,show ¬ 2*r+1<2*r by omega,show 2*r+1≠2*r by omega]
      have ht := row_ac (fun i j => M j i) (2*r+2) j P Q R (h.2.1 j (by omega))
      rw [sumN,sumN] at ht
      apply residue_b_small_ac
      · rw [h.2.2 (2*r) (by omega) j (by omega)]; simp [evenCross,hj]
      · omega
    have ht := sumN_ge_length (fun j => (M (2*r) j).b) (2*r+1) hlast
    have hh := congrArg Occ.b (h.1 (2*r) (by omega))
    simp only [rowMass] at hh
    rw [sumN] at hh
    omega

-- A permutation matrix is precisely a Nat matrix with one unit in every
-- row and column (the nonnegative entries then automatically are binary).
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

theorem Occ.ext87 {x y : Occ} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) : x=y := by
  cases x; cases y; simp_all

theorem occurrences_row {n : Nat} (ts : List (Term n)) (i : Nat) (hi : i<n) :
    rowMass (occurrences ts) n i=totals ts := by
  induction ts with
  | nil => apply Occ.ext87 <;> simp [occurrences,rowMass,totals,sumN_const]
  | cons t ts ih =>
    have ha := congrArg Occ.a ih; have hb := congrArg Occ.b ih; have hc := congrArg Occ.c ih
    simp only [rowMass] at ha hb hc
    have ht := t.rowOne i hi
    cases h : t.color <;> apply Occ.ext87 <;>
      simp [rowMass,occurrences,totals,Occ.plus,h,colorOcc,sumN_add,sumN_const,ha,hb,hc,ht]

theorem occurrences_col {n : Nat} (ts : List (Term n)) (j : Nat) (hj : j<n) :
    colMass (occurrences ts) n j=totals ts := by
  induction ts with
  | nil => apply Occ.ext87 <;> simp [occurrences,colMass,rowMass,totals,sumN_const]
  | cons t ts ih =>
    have ha := congrArg Occ.a ih; have hb := congrArg Occ.b ih; have hc := congrArg Occ.c ih
    simp only [colMass,rowMass] at ha hb hc
    have ht := t.colOne j hj
    cases h : t.color <;> apply Occ.ext87 <;>
      simp [colMass,rowMass,occurrences,totals,Occ.plus,h,colorOcc,sumN_add,sumN_const,ha,hb,hc,ht]

theorem totals_length {n : Nat} (ts : List (Term n)) :
    (totals ts).a+(totals ts).b+(totals ts).c=ts.length := by
  induction ts with
  | nil => rfl
  | cons t ts ih => cases h : t.color <;> simp [totals,h,colorOcc,Occ.plus] <;> omega

def ExprRep {n : Nat} (ts : List (Term n)) (A : Nat → Nat → Nat) : Prop :=
  ∀ i<n, ∀ j<n, (occurrences ts i j).residue=A i j

theorem expr_rep {n : Nat} (ts : List (Term n)) (A : Nat → Nat → Nat)
    (h : ExprRep ts A) : Rep n A (occurrences ts) (totals ts).a (totals ts).b (totals ts).c := by
  have he : (⟨(totals ts).a,(totals ts).b,(totals ts).c⟩ : Occ)=totals ts := by cases totals ts; rfl
  exact ⟨fun i hi => (occurrences_row ts i hi).trans he.symm,
    fun j hj => (occurrences_col ts j hj).trans he.symm,h⟩

theorem odd_cross_permutation_lower (m : Nat) (hm : 2≤m) (ts : List (Term (2*m+1)))
    (h : ExprRep ts (oddCross m)) : 3*m+2≤ts.length := by
  rw [←totals_length ts]
  exact odd_cross_lower m _ _ _ hm _ (expr_rep ts _ h)

theorem even_cross_permutation_lower (r : Nat) (hr : 2≤r) (ts : List (Term (2*r+2)))
    (h : ExprRep ts (evenCross r)) : 3*r+4≤ts.length := by
  rw [←totals_length ts]
  exact even_cross_lower r _ _ _ hr _ (expr_rep ts _ h)

-- Local arithmetic for the all-order even-n nonzero-residue upper bound.
-- p0,pa,pb,pc are residue counts. s0,sa,sb,sc are selected counts (empty
-- for residue 0, singleton for residues a,b,c). Balanced half-rounding
-- uses the pair {0,a} without complement and {b,c} with c complemented.
-- The integral flow existence and matching decomposition are proved in prose.
theorem even_nonzero_local (m p0 pa pb pc s0 sa sb sc : Nat)
    (hn : p0+pa+pb+pc=2*m)
    (hsa : sa≤pa) (hsb : sb≤pb) (hsc : sc≤pc) (hs0 : s0≤p0)
    (ha : (pa+pc)%2=1) (hb : (pb+pc)%2=0)
    (h0lo : p0≤2*s0+1) (h0hi : 2*s0≤p0+1)
    (halo : pa≤2*sa+1) (hahi : 2*sa≤pa+1)
    (hblo : pb≤2*sb+1) (hbhi : 2*sb≤pb+1)
    (hclo : pc≤2*sc+1) (hchi : 2*sc≤pc+1)
    (hpair0a : 2*(s0+sa)=p0+pa)
    (hpairbc : 2*(sb+(pc-sc))=pb+pc) :
    let A := sa+(pb-sb)+(pc-sc)+(p0-s0)
    let B := sb+(pa-sa)+(pc-sc)+(p0-s0)
    let C := sc+(pa-sa)+(pb-sb)+(p0-s0)
    B=m ∧ C=m ∧ A≤m+1 ∧ A%2=(m+1)%2 := by
  dsimp <;> omega

-- The source matrices really are semimagic, with common nonzero residue.
def bitA (g : Nat) : Nat := g%2
def bitB (g : Nat) : Nat := (g/2)%2
def groupSum (f : Nat → Nat) (n : Nat) : Nat :=
  sumN (fun j => bitA (f j)) n%2 + 2*(sumN (fun j => bitB (f j)) n%2)

theorem groupSum_succ (f : Nat → Nat) (k : Nat) :
    groupSum f (k+1) = (sumN (fun j => bitA (f j)) k + bitA (f k))%2 +
      2*((sumN (fun j => bitB (f j)) k + bitB (f k))%2) := rfl

theorem groupSum_succ2 (f : Nat → Nat) (k : Nat) :
    groupSum f (k+2) = (sumN (fun j => bitA (f j)) k + bitA (f k) + bitA (f (k+1)))%2 +
      2*((sumN (fun j => bitB (f j)) k + bitB (f k) + bitB (f (k+1)))%2) := rfl

def Semimagic (n : Nat) (A : Nat → Nat → Nat) (s : Nat) : Prop :=
  (∀ i<n, groupSum (A i) n=s) ∧ (∀ j<n, groupSum (fun i => A i j) n=s)

theorem sumN_const_on (f : Nat → Nat) (k v : Nat) (h : ∀ i<k, f i=v) :
    sumN f k=k*v := by
  rw [sumN_congr f (fun _ => v) k h, sumN_const]

theorem odd_cross_row_sum (m i : Nat) (hi : i<2*m+1) : groupSum (oddCross m i) (2*m+1)=3 := by
  by_cases h : i<2*m
  · have hA := sumN_const_on (fun j => bitA (oddCross m i j)) (2*m) 0 (by
      intro j hj; simp [oddCross,h,hj,bitA])
    have hB := sumN_const_on (fun j => bitB (oddCross m i j)) (2*m) 1 (by
      intro j hj; simp [oddCross,h,hj,bitB])
    rw [groupSum_succ,hA,hB]
    simp [oddCross,bitA,bitB] <;> omega
  · have hA := sumN_const_on (fun j => bitA (oddCross m i j)) (2*m+1) 1 (by
      intro j hj; simp [oddCross,h,bitA])
    have hB := sumN_const_on (fun j => bitB (oddCross m i j)) (2*m+1) 1 (by
      intro j hj; simp [oddCross,h,bitB])
    simp [groupSum,hA,hB] <;> omega

theorem odd_cross_semimagic (m : Nat) : Semimagic (2*m+1) (oddCross m) 3 := by
  constructor
  · exact odd_cross_row_sum m
  · intro j hj
    have hs : (fun i => oddCross m i j) = oddCross m j := by
      funext i; simp [oddCross,And.comm]
    rw [hs]; exact odd_cross_row_sum m j hj

theorem even_cross_row_sum (r i : Nat) (hi : i<2*r+2) : groupSum (evenCross r i) (2*r+2)=1 := by
  by_cases h : i<2*r
  · have hA := sumN_const_on (fun j => bitA (evenCross r i j)) (2*r+1) 1 (by
      intro j hj; simp [evenCross,h,hj,bitA])
    have hB := sumN_const_on (fun j => bitB (evenCross r i j)) (2*r+1) 0 (by
      intro j hj; simp [evenCross,h,hj,bitB])
    rw [groupSum_succ,hA,hB]
    simp [evenCross,h,bitA,bitB] <;> omega
  · by_cases h' : i=2*r
    · have hA := sumN_const_on (fun j => bitA (evenCross r i j)) (2*r+1) 0 (by
        intro j hj; simp [evenCross,h,h',hj,bitA])
      have hB := sumN_const_on (fun j => bitB (evenCross r i j)) (2*r+1) 1 (by
        intro j hj; simp [evenCross,h,h',hj,bitB])
      rw [groupSum_succ,hA,hB]
      simp [evenCross,h,h',bitA,bitB] <;> omega
    · have hA := sumN_const_on (fun j => bitA (evenCross r i j)) (2*r+1) 1 (by
        intro j hj; simp [evenCross,h,h',hj,bitA])
      have hB := sumN_const_on (fun j => bitB (evenCross r i j)) (2*r+1) 1 (by
        intro j hj; simp [evenCross,h,h',hj,bitB])
      rw [groupSum_succ,hA,hB]
      simp [evenCross,h,h',bitA,bitB] <;> omega

theorem even_cross_col_sum (r j : Nat) (hj : j<2*r+2) :
    groupSum (fun i => evenCross r i j) (2*r+2)=1 := by
  by_cases h : j<2*r+1
  · have hA := sumN_const_on (fun i => bitA (evenCross r i j)) (2*r) 1 (by
      intro i hi; simp [evenCross,hi,h,bitA])
    have hB := sumN_const_on (fun i => bitB (evenCross r i j)) (2*r) 0 (by
      intro i hi; simp [evenCross,hi,h,bitB])
    rw [groupSum_succ2,hA,hB]
    simp [evenCross,h,bitA,bitB,show ¬ 2*r+1<2*r by omega] <;> omega
  · have hA := sumN_const_on (fun i => bitA (evenCross r i j)) (2*r) 0 (by
      intro i hi; simp [evenCross,hi,h,bitA])
    have hB := sumN_const_on (fun i => bitB (evenCross r i j)) (2*r) 0 (by
      intro i hi; simp [evenCross,hi,h,bitB])
    rw [groupSum_succ2,hA,hB]
    simp [evenCross,h,bitA,bitB,show ¬ 2*r+1<2*r by omega] <;> omega

theorem even_cross_semimagic (r : Nat) : Semimagic (2*r+2) (evenCross r) 1 :=
  ⟨even_cross_row_sum r,even_cross_col_sum r⟩

#print axioms odd_cross_semimagic
#print axioms even_cross_semimagic

#print axioms odd_cross_permutation_lower
#print axioms even_cross_permutation_lower
#print axioms even_nonzero_local
end Klein87
