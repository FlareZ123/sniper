import Std

namespace RelabelledPath1067
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev C := Fin 10
abbrev BM := C → C → Bool

def ns : {n : Nat} → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n+1, f => f 0 + ns (fun i : Fin n => f i.succ)

@[simp] theorem ns_zero (f : Fin 0 → Nat) : ns f = 0 := rfl
@[simp] theorem ns_succ (f : Fin (n+1) → Nat) : ns f = f 0 + ns (fun i : Fin n => f i.succ) := rfl

theorem ns_congr {f g : Fin n → Nat} (h : ∀ i, f i = g i) : ns f = ns g := by
  rw [show f = g from funext h]

theorem ns_add (f g : Fin n → Nat) : ns (fun i => f i + g i) = ns f + ns g := by
  induction n with
  | zero => simp
  | succ n ih => rw [ns_succ, ns_succ f, ns_succ g, ih]; omega

@[simp] theorem ns_allzero (n : Nat) : ns (fun _ : Fin n => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [ns_succ, ih]

theorem ns_swap (f : Fin n → Fin m → Nat) : ns (fun i => ns (f i)) = ns (fun j => ns (fun i => f i j)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ns_succ]
    have h : (fun j => ns (fun i => f i j)) =
        (fun j => f 0 j + ns (fun i : Fin n => f i.succ j)) := rfl
    rw [h, ns_add, ih]

theorem ns_delta (j : Fin n) (f : Fin n → Nat) : ns (fun i => if i = j then f i else 0) = f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · rw [ns_succ]
      have h : ∀ i : Fin n, i.succ ≠ 0 := Fin.succ_ne_zero
      simp [h]
    · rw [ns_succ]
      have hh : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp only [hh, ite_false, Nat.zero_add, Fin.succ_inj]
      exact ih j (fun i => f i.succ)

def bc (f : Fin n → Bool) : Nat := ns (fun i => if f i then 1 else 0)

theorem ns_le (f g : Fin n → Nat) (h : ∀ i, f i≤g i) : ns f≤ns g := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ns_succ, ns_succ g]
    have h0 := h 0
    have h1 := ih (fun i => f i.succ) (fun i => g i.succ) (fun i => h i.succ)
    omega

theorem ns_one (n : Nat) : ns (fun _ : Fin n => 1)=n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [ns_succ, ih]; omega

theorem bc_le (f : Fin n → Bool) : bc f≤n := by
  apply Nat.le_trans (ns_le _ (fun _ : Fin n => 1) ?_) (Nat.le_of_eq (ns_one n))
  intro i
  cases f i <;> decide

theorem ns_perm (f : Fin n → Nat) (p pinv : Fin n → Fin n)
    (hl : ∀ x, pinv (p x)=x) (hr : ∀ x, p (pinv x)=x) :
    ns (fun i => f (p i)) = ns f := by
  calc
    _ = ns (fun i => ns (fun j => if j=p i then f j else 0)) := by
      apply ns_congr; intro i; symm; exact ns_delta (p i) f
    _ = ns (fun j => ns (fun i => if j=p i then f j else 0)) := ns_swap _
    _ = ns f := by
      apply ns_congr; intro j
      calc
        _ = ns (fun i => if i=pinv j then f j else 0) := by
          apply ns_congr; intro i
          have he : j=p i ↔ i=pinv j := by
            constructor
            · intro h; rw [h,hl]
            · intro h; rw [h,hr]
          simp only [he]
        _ = f j := ns_delta (pinv j) (fun _ => f j)

theorem bc_perm (f : Fin n → Bool) (p pinv : Fin n → Fin n)
    (hl : ∀ x, pinv (p x)=x) (hr : ∀ x, p (pinv x)=x) :
    bc (fun i => f (p i)) = bc f := by
  unfold bc
  exact ns_perm (fun i => if f i then 1 else 0) p pinv hl hr

structure Perm where
  f : C → C
  g : C → C
  gf : ∀ x, g (f x)=x
  fg : ∀ x, f (g x)=x

def pid : Perm := ⟨id,id,fun _ => rfl,fun _ => rfl⟩
def pcomp (p s : Perm) : Perm where
  f := s.f ∘ p.f
  g := p.g ∘ s.g
  gf := by intro x; simp [s.gf,p.gf]
  fg := by intro x; simp [p.fg,s.fg]

def table : List (List Nat) := [
 [0,0,0,0,0,0,0,0,0,0],
 [2,1,8,4,32,16,128,64,512,256],
 [12,48,3,192,3,768,768,12,48,192],
 [776,224,82,769,517,392,22,98,168,21],
 [960,60,771,240,15,960,60,771,240,15],
 [362,361,425,421,677,661,662,598,602,346],
 [486,825,427,726,427,605,825,605,726,486],
 [1002,1001,890,886,749,733,439,375,671,415],
 [1020,1020,1011,1011,975,975,831,831,255,255],
 [1022,1021,1019,1015,1007,991,959,895,767,511]]
-- Correct width-9 row table, explicitly retained below (all non-diagonal entries).
def F (r : C) : BM := fun x y =>
  if r.val=9 then decide (x≠y) else ((table[r.val]?.getD [])[x.val]?.getD 0).testBit y.val

def nextWidth (r a : Nat) : Nat := if r=0 then 0 else 9-min 9 (10*a/r)
theorem next_lt (r a : Nat) : nextWidth r a < 10 := by
  unfold nextWidth
  split
  · decide
  · exact Nat.lt_of_le_of_lt (Nat.sub_le _ _) (by decide)

def dval (r a : C) : Nat := 9-nextWidth r.val a.val

def raw (r d : Nat) : List Nat := match min r d,max r d with
  | 2,4 => [0,2,4,6,1,8,3,5,7,9]
  | 2,5 => [0,1,6,7,3,2,5,4,8,9]
  | 3,3 => [0,9,1,2,7,5,4,8,6,3]
  | 3,6 => [0,4,2,1,3,7,8,5,9,6]
  | 4,5 => [0,1,6,7,3,2,5,4,8,9]
  | 4,7 => [0,8,2,4,6,5,9,7,3,1]
  | 5,6 => [0,6,4,1,2,8,5,7,9,3]
  | 5,7 => [0,3,1,5,2,7,8,4,6,9]
  | 6,6 => [0,6,4,1,2,8,5,7,9,3]
  | 6,8 => [0,1,2,3,4,5,6,8,7,9]
  | 7,7 => [0,7,1,8,6,5,3,9,4,2]
  | 8,8 => [0,2,1,3,4,6,5,8,7,9]
  | _,_ => List.range 10

def rawP (r a x : C) : C := ⟨((raw r.val (dval r a))[x.val]?.getD 0)%10, by omega⟩
def rawI (r a x : C) : C := ⟨((raw r.val (dval r a)).idxOf x.val)%10,by omega⟩
-- p maps next labels to current labels; pull maps current to next.
def pull (r a x : C) : C := if r.val>dval r a then rawP r a x else rawI r a x
def push (r a x : C) : C := if r.val>dval r a then rawI r a x else rawP r a x

theorem inverse_left : ∀ r a x : C, push r a (pull r a x)=x := by decide +kernel
theorem inverse_right : ∀ r a x : C, pull r a (push r a x)=x := by decide +kernel

def rel (r a : C) : Perm := ⟨pull r a,push r a,inverse_left r a,inverse_right r a⟩
def blocked (M : BM) (y z : C) : Bool := decide (y≠z) && !M y z
def cost (A B : BM) (x z : C) : Nat := bc (fun y => A x y && blocked B y z)

theorem diag : ∀ r x : C, F r x x = false := by decide +kernel
theorem row : ∀ r x : C, bc (F r x) = r.val := by decide +kernel
theorem colBlock : ∀ r z : C, bc (fun x => blocked (F r) x z)=9-r.val := by decide +kernel

def relM (M : BM) (p : Perm) : BM := fun x y => M (p.f x) (p.f y)

theorem caps_check : ∀ r a x z : C,
    cost (F r) (relM (F ⟨nextWidth r.val a.val,next_lt _ _⟩) (rel r a)) x z ≤ a.val := by decide +kernel

theorem eq_perm (p : Perm) (x y : C) : p.f x=p.f y ↔ x=y := by
  constructor
  · intro h; have h' := congrArg p.g h; simpa only [p.gf] using h'
  · intro h; rw [h]

theorem block_rel (M : BM) (p : Perm) (x y : C) :
    blocked (relM M p) x y = blocked M (p.f x) (p.f y) := by
  simp [blocked,relM,eq_perm]

theorem cost_rel (A B : BM) (p : Perm) (x z : C) :
    cost (relM A p) (relM B p) x z=cost A B (p.f x) (p.f z) := by
  unfold cost
  simp only [block_rel,relM]
  exact bc_perm (fun y => A (p.f x) y && blocked B y (p.f z)) p.f p.g p.gf p.fg

theorem row_rel (r : C) (p : Perm) (x : C) :
    bc (relM (F r) p x)=r.val := by
  unfold relM
  rw [bc_perm (F r (p.f x)) p.f p.g p.gf p.fg]
  exact row r _

theorem colBlock_rel (r : C) (p : Perm) (z : C) :
    bc (fun x => blocked (relM (F r) p) x z)=9-r.val := by
  simp only [block_rel]
  rw [bc_perm (fun x => blocked (F r) x (p.f z)) p.f p.g p.gf p.fg]
  exact colBlock r _

def width (l : Nat) (a : Nat → Nat) : Nat → Nat
  | 0 => 9-l
  | i+1 => nextWidth (width l a i) (a i)

theorem width_lt (l : Nat) (a : Nat → Nat) (i : Nat) : width l a i<10 := by
  cases i with
  | zero => simp [width]; omega
  | succ i => exact next_lt _ _

def wid (l : Nat) (a : Nat → Nat) (i : Nat) : C := ⟨width l a i,width_lt l a i⟩

def edgePerm (l : Nat) (a : Nat → Nat) : Nat → Perm
  | 0 => pid
  | i+1 => if ha : a i<10 then pcomp (edgePerm l a i) (rel (wid l a i) ⟨a i,ha⟩) else edgePerm l a i

def matAt (l : Nat) (a : Nat → Nat) (i : Nat) : BM := relM (F (wid l a i)) (edgePerm l a i)

theorem transition_cap (l : Nat) (a : Nat → Nat) (i : Nat) (x z : C) :
    cost (matAt l a i) (matAt l a (i+1)) x z≤a i := by
  by_cases ha : a i<10
  · have he : matAt l a (i+1) = relM (relM (F (wid l a (i+1))) (rel (wid l a i) ⟨a i,ha⟩)) (edgePerm l a i) := by
      simp only [matAt,edgePerm,dite_eq_left ha]
      rfl
    rw [he]
    unfold matAt
    rw [cost_rel]
    exact caps_check (wid l a i) ⟨a i,ha⟩ _ _
  · exact Nat.le_trans (bc_le _) (by omega)

/-- Boolean membership in the arbitrary endpoint and interior guess sets. -/
structure Strategy where
  L : C → C → Bool
  M : Nat → C → C → C → Bool
  R : C → C → Bool

def Caps (S : Strategy) (N l r : Nat) (a : Nat → Nat) : Prop :=
  (∀ y, bc (S.L y)≤l) ∧
  (∀ i, i<N → ∀ x z, bc (S.M (i+1) x z)≤a i) ∧
  (∀ x, bc (S.R x)≤r)

def Proper (c : Nat → C) (N : Nat) : Prop := ∀ i, i≤N → c i≠c (i+1)

def Wins (S : Strategy) (N : Nat) : Prop := ∀ c : Nat → C, Proper c N →
  S.L (c 1) (c 0)=true ∨
  (∃ j, 1≤j ∧ j≤N ∧ S.M j (c (j-1)) (c (j+1)) (c j)=true) ∨
  S.R (c N) (c (N+1))=true

def makeStrategy (l : Nat) (a : Nat → Nat) (N : Nat) : Strategy where
  L y x := blocked (matAt l a 0) x y
  M j x z y := matAt l a (j-1) x y && blocked (matAt l a j) y z
  R x y := matAt l a N x y

theorem make_caps (N l r : Nat) (a : Nat → Nat) (h : width l a N≤r) :
    Caps (makeStrategy l a N) N l r a := by
  refine ⟨?_,?_,?_⟩
  · intro y
    change bc (fun x => blocked (matAt l a 0) x y)≤l
    unfold matAt
    rw [colBlock_rel]
    change 9-(9-l)≤l
    omega
  · intro i hi x z
    change cost (matAt l a (i+1-1)) (matAt l a (i+1)) x z≤a i
    rw [show i+1-1=i by omega]
    exact transition_cap l a i x z
  · intro x
    change bc (matAt l a N x)≤r
    unfold matAt
    rw [row_rel]
    exact h

theorem make_wins (N l : Nat) (a : Nat → Nat) : Wins (makeStrategy l a N) N := by
  intro c hc
  classical
  by_cases hL : (makeStrategy l a N).L (c 1) (c 0)=true
  · exact Or.inl hL
  by_cases hM : ∃ j, 1≤j ∧ j≤N ∧ (makeStrategy l a N).M j (c (j-1)) (c (j+1)) (c j)=true
  · exact Or.inr (Or.inl hM)
  apply Or.inr; apply Or.inr
  have h : ∀ i, i≤N → matAt l a i (c i) (c (i+1))=true := by
    intro i
    induction i with
    | zero =>
      intro hi
      have hp := hc 0 (by omega)
      change ¬ (blocked (matAt l a 0) (c 0) (c 1)=true) at hL
      simpa [blocked,hp] using hL
    | succ i ih =>
      intro hi
      have hprev := ih (by omega)
      have hp := hc (i+1) hi
      have hmiss : ¬ (makeStrategy l a N).M (i+1) (c i) (c (i+2)) (c (i+1))=true := by
        intro hh; apply hM
        exact ⟨i+1,by omega,hi,by simpa using hh⟩
      change ¬ (matAt l a (i+1-1) (c i) (c (i+1)) && blocked (matAt l a (i+1)) (c (i+1)) (c (i+2)) = true) at hmiss
      simpa [blocked,hp,hprev] using hmiss
  exact h N (by omega)

theorem sufficient_10 (N l r : Nat) (a : Nat → Nat) (h : width l a N≤r) :
    ∃ S : Strategy, Caps S N l r a ∧ Wins S N :=
  ⟨makeStrategy l a N,make_caps N l r a h,make_wins N l a⟩

#print axioms caps_check
#print axioms cost_rel
#print axioms transition_cap
#print axioms sufficient_10
end RelabelledPath1067
