import Lean

/-! Finite rational midpoint-system core for the squeezed trapezoid proof.
    The algebraic theorem below is generic over a subfield embedding, so it
    applies to Q -> R without introducing a real-number implementation.
    Geometric limiting dissection and tent pairing are analytic. -/
namespace MidpointRational64
open Lean.Grind Std
set_option linter.unusedSectionVars false

section Fields
variable {F K : Type} [Field F] [Field K]

structure Emb (F K : Type) [Field F] [Field K] where
  toFun : F → K
  inj : ∀ a b, toFun a = toFun b → a = b
  zero : toFun 0 = 0
  one : toFun 1 = 1
  add : ∀ a b, toFun (a+b) = toFun a + toFun b
  sub : ∀ a b, toFun (a-b) = toFun a - toFun b
  mul : ∀ a b, toFun (a*b) = toFun a * toFun b
  div : ∀ a b, b ≠ 0 → toFun (a/b) = toFun a / toFun b

-- Dot product over Fin n, evaluated under a coefficient map.
def dot (phi : F → K) : {n : Nat} → (Fin n → F) → (Fin n → K) → K
  | 0, _, _ => 0
  | n+1, a, x => phi (a 0) * x 0 + dot phi (fun i : Fin n => a i.succ) (fun i : Fin n => x i.succ)

@[simp] theorem dot_zero_dim (phi : F → K) (a : Fin 0 → F) (x : Fin 0 → K) : dot phi a x = 0 := rfl

@[simp] theorem dot_succ (phi : F → K) {n : Nat} (a : Fin (n+1) → F) (x : Fin (n+1) → K) :
    dot phi a x = phi (a 0)*x 0 + dot phi (fun i : Fin n => a i.succ) (fun i : Fin n => x i.succ) := rfl

theorem dot_submul (e : Emb F K) {n : Nat} (a b : Fin n → F) (x : Fin n → K) (c : F) :
    dot e.toFun (fun i => a i-c*b i) x = dot e.toFun a x - e.toFun c * dot e.toFun b x := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    simp only [dot_succ, e.sub, e.mul]
    rw [ih]
    grind

theorem dot_map (e : Emb F K) {n : Nat} (a y : Fin n → F) :
    dot e.toFun a (fun i => e.toFun (y i)) = e.toFun (dot (fun z : F => z) a y) := by
  induction n with
  | zero => simp [e.zero]
  | succ n ih => simp only [dot_succ, e.add, e.mul]; rw [ih]

-- A finite-variable linear system with coefficients in F that is soluble
-- over K is already soluble in F. No square-matrix or determinant theorem
-- is assumed. The row index type I need not even be finite.
theorem linear_system_transfer (e : Emb F K) {I : Type} (n : Nat)
    (a : I → Fin n → F) (b : I → F) (x : Fin n → K)
    (h : ∀ i, dot e.toFun (a i) x = e.toFun (b i)) :
    ∃ y : Fin n → F, ∀ i, dot (fun z : F => z) (a i) y = b i := by
  classical
  induction n generalizing b with
  | zero =>
    refine ⟨fun i => Fin.elim0 i, ?_⟩
    intro i
    apply e.inj
    simpa [e.zero] using h i
  | succ n ih =>
    by_cases hz : ∀ i, a i 0 = 0
    · let aa : I → Fin n → F := fun i j => a i j.succ
      let xx : Fin n → K := fun j => x j.succ
      have hh : ∀ i, dot e.toFun (aa i) xx = e.toFun (b i) := by
        intro i
        have hi := h i
        rw [dot_succ, hz i, e.zero] at hi
        simpa [aa, xx, Semiring.zero_mul, AddCommMonoid.zero_add] using hi
      obtain ⟨yy, hy⟩ := ih aa b xx hh
      refine ⟨Fin.cases 0 yy, ?_⟩
      intro i
      simp only [dot_succ, hz i, Fin.cases_zero, Fin.cases_succ]
      have hi := hy i
      simp only [aa] at hi
      grind
    · have hp : ∃ j, a j 0 ≠ 0 := by
        by_cases he : ∃ j, a j 0 ≠ 0
        · exact he
        · apply False.elim; apply hz; intro i; by_cases hi : a i 0 = 0; exact hi; exact False.elim (he ⟨i,hi⟩)
      obtain ⟨j, hj⟩ := hp
      let c : I → F := fun i => a i 0 / a j 0
      let aa : I → Fin n → F := fun i k => a i k.succ-c i*a j k.succ
      let bb : I → F := fun i => b i-c i*b j
      let xx : Fin n → K := fun k => x k.succ
      have hjK : e.toFun (a j 0) ≠ 0 := by
        intro hzero
        apply hj
        apply e.inj
        rw [e.zero]
        exact hzero
      have hc : ∀ i, e.toFun (c i)*e.toFun (a j 0) = e.toFun (a i 0) := by
        intro i
        dsimp [c]
        rw [e.div _ _ hj]
        grind
      have hh : ∀ i, dot e.toFun (aa i) xx = e.toFun (bb i) := by
        intro i
        have hi := h i
        have hj' := h j
        simp only [dot_succ] at hi hj'
        dsimp [aa, bb, xx]
        rw [dot_submul, e.sub, e.mul]
        have hci := hc i
        grind
      obtain ⟨yy, hy⟩ := ih aa bb xx hh
      let y0 : F := (b j-dot (fun z : F => z) (fun k : Fin n => a j k.succ) yy)/a j 0
      refine ⟨Fin.cases y0 yy, ?_⟩
      intro i
      have hi := hy i
      dsimp [aa, bb] at hi
      let idEmb : Emb F F := ⟨id, fun _ _ h => h, rfl, rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ _ => rfl⟩
      have hm := dot_submul idEmb (fun k : Fin n => a i k.succ) (fun k : Fin n => a j k.succ) yy (c i)
      change dot (fun z : F => z) (fun k : Fin n => a i k.succ-c i*a j k.succ) yy =
        dot (fun z : F => z) (fun k : Fin n => a i k.succ) yy-c i*dot (fun z : F => z) (fun k : Fin n => a j k.succ) yy at hm
      rw [hm] at hi
      have hcF : c i * a j 0 = a i 0 := by dsimp [c]; grind
      have hy0 : a j 0*y0 + dot (fun z : F => z) (fun k : Fin n => a j k.succ) yy = b j := by dsimp [y0]; grind
      simp only [dot_succ, Fin.cases_zero, Fin.cases_succ]
      grind


-- A basis row selects precisely one unknown.
def basis {n : Nat} (i : Fin n) : Fin n → F := fun j => if j=i then 1 else 0

theorem dot_all_zero (e : Emb F K) {n : Nat} (x : Fin n → K) :
    dot e.toFun (fun _ : Fin n => 0) x = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [dot_succ, e.zero, ih]; grind

theorem dot_basis (e : Emb F K) {n : Nat} (i : Fin n) (x : Fin n → K) :
    dot e.toFun (basis (F:=F) i) x = x i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero =>
      rw [dot_succ]
      have hz : (fun j : Fin n => basis (F:=F) (0 : Fin (n+1)) j.succ) = fun _ => 0 := by
        funext j; simp [basis, Fin.succ_ne_zero]
      rw [hz, dot_all_zero e]
      simp [basis, e.one]; grind
    | succ i =>
      rw [dot_succ]
      have hs : (fun j : Fin n => basis (F:=F) i.succ j.succ) = basis (F:=F) i := by
        funext j; simp [basis]
      rw [hs, ih]
      have hn : (0 : Fin (n+1)) ≠ i.succ := Ne.symm (Fin.succ_ne_zero i)
      simp [basis, hn, e.zero]; grind

theorem dot_add (e : Emb F K) {n : Nat} (a b : Fin n → F) (x : Fin n → K) :
    dot e.toFun (fun i => a i+b i) x = dot e.toFun a x + dot e.toFun b x := by
  induction n with
  | zero => simp; grind
  | succ n ih => simp only [dot_succ, e.add]; rw [ih]; grind

theorem dot_sub (e : Emb F K) {n : Nat} (a b : Fin n → F) (x : Fin n → K) :
    dot e.toFun (fun i => a i-b i) x = dot e.toFun a x - dot e.toFun b x := by
  induction n with
  | zero => simp; grind
  | succ n ih => simp only [dot_succ, e.sub]; rw [ih]; grind

-- A midpoint-equation coefficient row: x_i+x_i-x_l-x_r = 0.
def midrow {n : Nat} (i l r : Fin n) : Fin n → F :=
    fun j => basis i j + basis i j - basis l j - basis r j

theorem dot_midrow (e : Emb F K) {n : Nat} (i l r : Fin n) (x : Fin n → K) :
    dot e.toFun (midrow (F:=F) i l r) x = x i+x i-x l-x r := by
  unfold midrow
  rw [dot_sub, dot_sub, dot_add, dot_basis, dot_basis, dot_basis]

end Fields

section Maximum
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K]

-- Existence of the first maximizer in a finite ordered list.
theorem first_argmax (n : Nat) (f : Fin (n+1) → K) :
    ∃ m : Fin (n+1), ∀ i, f i ≤ f m ∧ (f i = f m → m.val ≤ i.val) := by
  induction n with
  | zero =>
    refine ⟨0, ?_⟩
    intro i
    have hi : i = 0 := Fin.eq_of_val_eq (by omega)
    subst i
    grind
  | succ n ih =>
    obtain ⟨m, hm⟩ := ih (fun i => f i.succ)
    by_cases h : f m.succ ≤ f 0
    · refine ⟨0, ?_⟩
      intro i
      cases i using Fin.cases with
      | zero => grind
      | succ i =>
        have hi := (hm i).1
        constructor
        · grind
        · intro _; rw [Fin.val_zero]; exact Nat.zero_le _
    · refine ⟨m.succ, ?_⟩
      intro i
      cases i using Fin.cases with
      | zero => grind
      | succ i =>
        have hi := hm i
        constructor
        · exact hi.1
        · intro he
          have hv := hi.2 he
          simpa only [Fin.val_succ] using Nat.add_le_add_right hv 1

-- A homogeneous midpoint function with zero endpoint values is nonpositive.
-- Only a strict left descent is needed; no graph-connectivity assumption.
theorem midpoint_nonpos (n : Nat) (f : Fin (n+1) → K)
    (l r : Fin (n+1) → Fin (n+1))
    (hb : ∀ i, i.val=0 ∨ i.val=n → f i=0)
    (hl : ∀ i, 0<i.val → i.val<n → (l i).val<i.val)
    (hm : ∀ i, 0<i.val → i.val<n → f i+f i=f (l i)+f (r i)) :
    ∀ i, f i≤0 := by
  obtain ⟨m, hmax⟩ := first_argmax n f
  by_cases hbm : m.val=0 ∨ m.val=n
  · intro i
    have h := (hmax i).1
    have h0 := hb m hbm
    grind
  · have hm0 : 0<m.val := by omega
    have hmn : m.val<n := by omega
    have hh := hm m hm0 hmn
    have h1 := (hmax (l m)).1
    have h2 := (hmax (r m)).1
    have he : f (l m)=f m := by grind
    have hindex := (hmax (l m)).2 he
    have hleft := hl m hm0 hmn
    omega

theorem midpoint_zero (n : Nat) (f : Fin (n+1) → K)
    (l r : Fin (n+1) → Fin (n+1))
    (hb : ∀ i, i.val=0 ∨ i.val=n → f i=0)
    (hl : ∀ i, 0<i.val → i.val<n → (l i).val<i.val)
    (hm : ∀ i, 0<i.val → i.val<n → f i+f i=f (l i)+f (r i)) :
    ∀ i, f i=0 := by
  have hpos := midpoint_nonpos n f l r hb hl hm
  have hneg : ∀ i, -f i≤0 := by
    apply midpoint_nonpos n (fun i => -f i) l r
    · intro i hi; have h := hb i hi; grind
    · exact hl
    · intro i h1 h2; have h := hm i h1 h2; grind
  intro i
  have h1 := hpos i
  have h2 := hneg i
  grind

end Maximum

section Transfer
variable {F K : Type} [Field F] [Field K] [LE K] [LT K]
    [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

-- Complete algebraic rationality lemma for the finite ordered coordinate set.
-- F can be Q and K can be R. The real solution x has endpoints 0,1 and each
-- interior coordinate is the midpoint of a strictly earlier and a later one.
-- Every coordinate is then the image of an element of F.
theorem midpoint_in_subfield (e : Emb F K) (n : Nat) (x : Fin (n+1) → K)
    (l r : Fin (n+1) → Fin (n+1))
    (hx0 : ∀ i, i.val=0 → x i=0)
    (hxn : ∀ i, i.val=n → x i=1)
    (hl : ∀ i, 0<i.val → i.val<n → (l i).val<i.val)
    (hm : ∀ i, 0<i.val → i.val<n → x i+x i=x (l i)+x (r i)) :
    ∃ y : Fin (n+1) → F, ∀ i, e.toFun (y i)=x i := by
  classical
  let a : Fin (n+1) → Fin (n+1) → F := fun i =>
    if i.val=0 ∨ i.val=n then basis i else midrow i (l i) (r i)
  let b : Fin (n+1) → F := fun i => if i.val=n then 1 else 0
  have h : ∀ i, dot e.toFun (a i) x = e.toFun (b i) := by
    intro i
    by_cases hn : i.val=n
    · have hp : i.val=0 ∨ i.val=n := Or.inr hn
      have ha : a i = basis i := ite_eq_left hp
      have hb : b i = 1 := ite_eq_left hn
      rw [ha,hb,dot_basis,e.one]
      exact hxn i hn
    · by_cases h0 : i.val=0
      · have hp : i.val=0 ∨ i.val=n := Or.inl h0
        have ha : a i = basis i := ite_eq_left hp
        have hb : b i = 0 := ite_eq_right hn
        rw [ha,hb,dot_basis,e.zero]
        exact hx0 i h0
      · have hp : ¬ (i.val=0 ∨ i.val=n) := by omega
        have ha : a i = midrow i (l i) (r i) := ite_eq_right hp
        have hb : b i = 0 := ite_eq_right hn
        rw [ha,hb,dot_midrow,e.zero]
        have hi := hm i (by omega) (by omega)
        grind (ematch := 0)
  obtain ⟨y,hy⟩ := linear_system_transfer e (n+1) a b x h
  let z : Fin (n+1) → K := fun i => e.toFun (y i)
  have hz : ∀ i, dot e.toFun (a i) z = e.toFun (b i) := by
    intro i
    calc
      dot e.toFun (a i) z = e.toFun (dot (fun w : F => w) (a i) y) := dot_map e (a i) y
      _ = e.toFun (b i) := congrArg e.toFun (hy i)
  have hz0 : ∀ i, i.val=0 → z i=x i := by
    intro i hi
    have hi' := hz i
    have hi'' := h i
    have hp : i.val=0 ∨ i.val=n := Or.inl hi
    have ha : a i = basis i := ite_eq_left hp
    rw [ha,dot_basis] at hi' hi''
    exact hi'.trans hi''.symm
  have hzn : ∀ i, i.val=n → z i=x i := by
    intro i hi
    have hi' := hz i
    have hi'' := h i
    have hp : i.val=0 ∨ i.val=n := Or.inr hi
    have ha : a i = basis i := ite_eq_left hp
    rw [ha,dot_basis] at hi' hi''
    exact hi'.trans hi''.symm
  have hzm : ∀ i, 0<i.val → i.val<n → z i+z i=z (l i)+z (r i) := by
    intro i hi hj
    have hp : ¬ (i.val=0 ∨ i.val=n) := by omega
    have hn : i.val≠n := by omega
    have hz' := hz i
    have ha : a i = midrow i (l i) (r i) := ite_eq_right hp
    have hb : b i = 0 := ite_eq_right hn
    rw [ha,hb,dot_midrow,e.zero] at hz'
    grind (ematch := 0)
  let f : Fin (n+1) → K := fun i => z i-x i
  have hf : ∀ i, f i=0 := by
    apply midpoint_zero n f l r
    · intro i hi; dsimp [f]; cases hi with
      | inl hi => rw [hz0 i hi]; grind
      | inr hi => rw [hzn i hi]; grind
    · exact hl
    · intro i hi hj; dsimp [f]
      have hh := hm i hi hj
      have hh' := hzm i hi hj
      grind
  refine ⟨y, ?_⟩
  intro i
  have hfi := hf i
  dsimp [f,z] at hfi
  grind

end Transfer

#print axioms dot_submul
#print axioms dot_map
#print axioms linear_system_transfer
#print axioms dot_basis
#print axioms dot_midrow
#print axioms first_argmax
#print axioms midpoint_nonpos
#print axioms midpoint_zero
#print axioms midpoint_in_subfield
end MidpointRational64
