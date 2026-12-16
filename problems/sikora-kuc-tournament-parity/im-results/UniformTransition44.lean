import Std

/- All-order explicit certificates for the carousel exchange-transition obstruction.
   No bounded search, enumeration, or external decision procedure is used.
   See the accompanying manuscript for the signed-word normal form. -/
namespace UniformTransition44

structure V where
  s : Int
  x : Int
  y : Int
  z : Int
  w : Nat
  deriving DecidableEq, Repr

def signed (v : V) : Int := v.s * (v.w : Int)
def xterm (v : V) : Int := v.x * (v.w : Int)
def yterm (v : V) : Int := v.y * (v.w : Int)
def zterm (v : V) : Int := v.z * (v.w : Int)
def total (f : V → Int) (vs : List V) : Int := (vs.map f).sum

def negPhase (v : V) : V := ⟨-v.s,-v.x,-v.y,-v.z,v.w⟩
def block (v : V) : Nat → List V
  | 0 => []
  | n+1 => v :: negPhase v :: block v n

def pay (T P : Int) (wx wy wz : Nat) (v : V) : Int :=
  v.s * (T - 2*P - signed v) - v.x * (wx : Int) - v.y * (wy : Int) - v.z * (wz : Int)

def oldOK (T P : Int) (wx wy wz : Nat) : List V → Prop
  | [] => True
  | v::vs => (v.w > 0 → pay T P wx wy wz v = 0) ∧
      oldOK T (P + signed v) wx wy wz vs

def count (vs : List V) : Nat := (vs.filter fun v => v.w != 0).length

def weights (vs : List V) (wx wy wz : Nat) : List Nat := vs.map V.w ++ [wx,wy,wz]

/-- The extra-vertex arcs are A_yx=1, A_zx=1 and A_zy=zy. A weight zero
    omits that vertex, so an unused extra vertex needs no row equation. -/
def certificate (vs : List V) (wx wy wz : Nat) (zy : Int) (m : Nat) : Prop :=
  oldOK (total signed vs) 0 wx wy wz vs ∧
  (wx > 0 → total xterm vs - (wy : Int) - (wz : Int) = 0) ∧
  (wy > 0 → total yterm vs + (wx : Int) - zy * (wz : Int) = 0) ∧
  (wz > 0 → total zterm vs + (wx : Int) + zy * (wy : Int) = 0) ∧
  ((weights vs wx wy wz).filter (· != 0)).length = m ∧
  1 ∈ weights vs wx wy wz ∧ 3 ∈ weights vs wx wy wz

@[simp] theorem signed_neg (v : V) : signed (negPhase v) = - signed v := by
  simp [signed,negPhase,Int.neg_mul]
@[simp] theorem xterm_neg (v : V) : xterm (negPhase v) = - xterm v := by
  simp [xterm,negPhase,Int.neg_mul]
@[simp] theorem yterm_neg (v : V) : yterm (negPhase v) = - yterm v := by
  simp [yterm,negPhase,Int.neg_mul]
@[simp] theorem zterm_neg (v : V) : zterm (negPhase v) = - zterm v := by
  simp [zterm,negPhase,Int.neg_mul]
@[simp] theorem total_nil (f : V → Int) : total f [] = 0 := rfl
@[simp] theorem total_cons (f : V → Int) (v : V) (vs : List V) :
  total f (v::vs) = f v + total f vs := rfl
@[simp] theorem total_append (f : V → Int) (a b : List V) :
  total f (a++b) = total f a + total f b := by simp [total,List.sum_append]

theorem block_total (f : V → Int) (v : V) (h : f (negPhase v) = - f v) (n : Nat) :
  total f (block v n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [block,h,ih]; omega
@[simp] theorem block_signed (v : V) (n : Nat) : total signed (block v n) = 0 :=
  block_total signed v (signed_neg v) n
@[simp] theorem block_xterm (v : V) (n : Nat) : total xterm (block v n) = 0 :=
  block_total xterm v (xterm_neg v) n
@[simp] theorem block_yterm (v : V) (n : Nat) : total yterm (block v n) = 0 :=
  block_total yterm v (yterm_neg v) n
@[simp] theorem block_zterm (v : V) (n : Nat) : total zterm (block v n) = 0 :=
  block_total zterm v (zterm_neg v) n
@[simp] theorem block_length (v : V) (n : Nat) : (block v n).length = 2*n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [block,ih]; omega
@[simp] theorem count_nil : count [] = 0 := rfl
@[simp] theorem count_cons (v : V) (vs : List V) :
  count (v::vs) = (if v.w = 0 then 0 else 1) + count vs := by
  by_cases h : v.w = 0 <;> simp [count,h] <;> omega
@[simp] theorem count_append (a b : List V) : count (a++b) = count a + count b := by
  simp [count,List.filter_append]
@[simp] theorem block_count (v : V) (n : Nat) :
  count (block v n) = if v.w = 0 then 0 else 2*n := by
  induction n with
  | zero => simp [block]
  | succ n ih => by_cases h : v.w = 0 <;> simp [block,negPhase,h,ih] <;> omega
@[simp] theorem block_weights (v : V) (n : Nat) : (block v n).map V.w = List.replicate (2*n) v.w := by
  induction n with
  | zero => rfl
  | succ n ih => rw [show 2*(n+1)=2*n+1+1 by omega]; simp [block,negPhase,ih,List.replicate_succ]
@[simp] theorem filter_weights (vs : List V) (wx wy wz : Nat) :
  ((weights vs wx wy wz).filter (· != 0)).length = count vs +
   (if wx=0 then 0 else 1) + (if wy=0 then 0 else 1) + (if wz=0 then 0 else 1) := by
  have h : ((vs.map V.w).filter (· != 0)).length = count vs := by
    induction vs with
    | nil => rfl
    | cons v vs ih => by_cases e : v.w = 0 <;> simp [e,ih,count_cons] <;> omega
  simp only [weights,List.filter_append,List.length_append,h]
  by_cases hx : wx=0 <;> by_cases hy : wy=0 <;> by_cases hz : wz=0 <;> simp [hx,hy,hz] <;> omega

theorem oldOK_append (T P : Int) (wx wy wz : Nat) (a b : List V) :
  oldOK T P wx wy wz (a++b) ↔
  oldOK T P wx wy wz a ∧ oldOK T (P + total signed a) wx wy wz b := by
  induction a generalizing P with
  | nil => simp [oldOK]
  | cons v a ih =>
    simp only [List.cons_append,oldOK,total_cons,ih]
    rw [Int.add_assoc]
    exact and_assoc.symm

theorem block_oldOK (T P : Int) (wx wy wz : Nat) (v : V) (n : Nat)
    (h₁ : v.w > 0 → pay T P wx wy wz v = 0)
    (h₂ : v.w > 0 → pay T (P + signed v) wx wy wz (negPhase v) = 0) :
    oldOK T P wx wy wz (block v n) := by
  induction n with
  | zero => exact True.intro
  | succ n ih =>
    simp only [block,oldOK,signed_neg,Int.add_neg_cancel_right]
    exact ⟨h₁, h₂, ih⟩

/-- Row equation on any literal decomposition into the vertices before and
    after the chosen old vertex. This connects the scanner with the actual
    signed transitive old-vertex arcs s_i s_j for i<j, -s_i s_j for i>j. -/
theorem literal_old_row (vs a b : List V) (v : V) (wx wy wz : Nat)
    (h : oldOK (total signed vs) 0 wx wy wz vs)
    (e : vs = a ++ v::b) (hv : v.w > 0) :
    v.s * (total signed b - total signed a) - v.x * (wx : Int) -
      v.y * (wy : Int) - v.z * (wz : Int) = 0 := by
  subst vs
  rw [oldOK_append] at h
  have hh := h.2.1 hv
  simp only [pay,total_append,total_cons,Int.zero_add] at hh
  have eq : total signed a + (signed v + total signed b) - 2 * total signed a - signed v =
      total signed b - total signed a := by omega
  rw [eq] at hh
  exact hh

/-- Base case e=-1, r positive. The final omitted dummy z has weight zero. -/
def baseWord (L R : Nat) : List V :=
  [⟨1,1,-1,1,1⟩] ++ block ⟨-1,1,-1,1,1⟩ L ++
  [⟨-1,1,-1,1,0⟩,⟨1,1,1,-1,0⟩] ++ block ⟨-1,-1,-1,1,3⟩ (R+1)

/-- A: negative clone of y; both blocks nonempty. -/
def wordA (L R : Nat) (e a₀ : Int) : List V :=
  [⟨1,1,e,a₀,0⟩,⟨-1,1,-1,-1,0⟩] ++ block ⟨1,-1,1,1,1⟩ (L+1) ++
  [⟨1,1,1,-1,1⟩] ++ block ⟨-1,-1,-1,-1,3⟩ (R+1)

/-- B: positive clone of old vertex 1; first block nonempty. -/
def wordB (L R : Nat) (e a₀ : Int) : List V :=
  [⟨1,1,e,a₀,0⟩,⟨-1,1,-1,1,0⟩] ++ block ⟨1,-1,1,-1,3⟩ (L+1) ++
  [⟨1,1,1,-1,1⟩] ++ block ⟨-1,-1,-1,1,1⟩ R

/-- D: negative clone of slot j-1, a_0=-1. -/
def wordDm (L R : Nat) (e : Int) : List V :=
  [⟨1,1,e,-1,1⟩,⟨-1,1,-1,-1,0⟩,⟨1,-1,1,1,0⟩] ++ block ⟨-1,1,-1,-1,1⟩ L ++
  [⟨-1,1,-1,-1,1⟩,⟨1,1,1,-1,1⟩] ++ block ⟨-1,-1,-1,1,1⟩ R

/-- D: negative clone of slot j-1, a_0=+1. -/
def wordDp (L R : Nat) (e : Int) : List V :=
  [⟨1,1,e,1,1⟩,⟨-1,1,-1,-1,0⟩] ++ block ⟨1,-1,1,1,1⟩ L ++
  [⟨1,-1,1,1,1⟩,⟨-1,1,-1,-1,0⟩,⟨1,1,1,-1,3⟩] ++ block ⟨-1,-1,-1,1,3⟩ R

theorem base_all (L R : Nat) : certificate (baseWord L R) 1 1 0 1 (2*L+2*(R+1)+3) := by
  simp [certificate,baseWord,oldOK_append,oldOK,signed,xterm,yterm,zterm,pay,weights]
  refine ⟨⟨block_oldOK _ _ _ _ _ _ _ (by decide) (by decide),
    block_oldOK _ _ _ _ _ _ _ (by decide) (by decide)⟩, by omega⟩

theorem A_all (L R : Nat) (e a₀ : Int) : certificate (wordA L R e a₀) 1 0 1 (-1) (2*(L+1)+2*(R+1)+3) := by
  simp [certificate,wordA,oldOK_append,oldOK,signed,xterm,yterm,zterm,pay,weights]
  refine ⟨⟨block_oldOK _ _ _ _ _ _ _ (by decide) (by decide),
    block_oldOK _ _ _ _ _ _ _ (by decide) (by decide)⟩, by omega⟩

theorem B_all (L R : Nat) (e a₀ : Int) : certificate (wordB L R e a₀) 1 0 1 1 (2*(L+1)+2*R+3) := by
  simp [certificate,wordB,oldOK_append,oldOK,signed,xterm,yterm,zterm,pay,weights]
  refine ⟨⟨block_oldOK _ _ _ _ _ _ _ (by decide) (by decide),
    block_oldOK _ _ _ _ _ _ _ (by decide) (by decide)⟩, by omega⟩

theorem Dm_all (L R : Nat) (e zy : Int) : certificate (wordDm L R e) 3 0 3 zy (2*(L+1)+2*R+3) := by
  simp [certificate,wordDm,oldOK_append,oldOK,signed,xterm,yterm,zterm,pay,weights]
  refine ⟨⟨block_oldOK _ _ _ _ _ _ _ (by decide) (by decide),
    block_oldOK _ _ _ _ _ _ _ (by decide) (by decide)⟩, by omega⟩

theorem Dp_all (L R : Nat) (e zy : Int) : certificate (wordDp L R e) 1 0 3 zy (2*(L+1)+2*R+3) := by
  simp [certificate,wordDp,oldOK_append,oldOK,signed,xterm,yterm,zterm,pay,weights]
  refine ⟨⟨block_oldOK _ _ _ _ _ _ _ (by decide) (by decide),
    block_oldOK _ _ _ _ _ _ _ (by decide) (by decide)⟩, by omega⟩

/- The graph itself is specified independently of the weights. This prevents
   a certificate from silently changing the normal-form arc matrix. -/
def eraseW (v : V) : V := { v with w := 0 }
@[simp] theorem eraseW_neg (v : V) : eraseW (negPhase v) = negPhase (eraseW v) := rfl
@[simp] theorem eraseW_block (v : V) (n : Nat) :
  (block v n).map eraseW = block (eraseW v) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [block,ih]
@[simp] theorem negPhase_neg (v : V) : negPhase (negPhase v) = v := by
  cases v; simp [negPhase]
theorem block_shift (v : V) (n : Nat) : block v n ++ [v] = v :: block (negPhase v) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [block,ih]
theorem block_last (v : V) (n : Nat) : block v (n+1) = block v n ++ [v,negPhase v] := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [block,List.cons_append,List.cons.injEq,true_and]; exact ih

/-- L,R are half the two even block lengths, k=0 base (dummy z),
    k=1 A, k=2 B, k=3 D. Every old record has weight zero. -/
def normalWord (L R : Nat) (e a₀ : Int) (k : Nat) : List V :=
  let q : Int := if k=0 ∨ k=2 then -1 else 1
  let t : Int := if k=1 then -1 else 1
  [⟨1,1,e,a₀,0⟩,⟨-1,1,-1,-q,0⟩] ++ block ⟨1,-1,1,q,0⟩ L ++
  [⟨1,1,1,-1,0⟩] ++ block ⟨-1,-1,-1,t,0⟩ R

@[simp] theorem normal_length (L R : Nat) (e a₀ : Int) (k : Nat) :
  (normalWord L R e a₀ k).length = 2*L+2*R+3 := by
  simp [normalWord]; omega

theorem base_graph (L R : Nat) : (baseWord L R).map eraseW = normalWord L (R+1) (-1) 1 0 := by
  simp [baseWord,normalWord,eraseW]
  have h := congrArg (fun xs => xs ++ [⟨1,1,1,-1,0⟩] ++ block ⟨-1,-1,-1,1,0⟩ (R+1))
    (block_shift ⟨-1,1,-1,1,0⟩ L)
  simpa [List.append_assoc,negPhase] using h

theorem A_graph (L R : Nat) (e a₀ : Int) : (wordA L R e a₀).map eraseW = normalWord (L+1) (R+1) e a₀ 1 := by
  simp [wordA,normalWord,eraseW]

theorem B_graph (L R : Nat) (e a₀ : Int) : (wordB L R e a₀).map eraseW = normalWord (L+1) R e a₀ 2 := by
  simp [wordB,normalWord,eraseW]

theorem Dm_graph (L R : Nat) (e : Int) : (wordDm L R e).map eraseW = normalWord (L+1) R e (-1) 3 := by
  simp [wordDm,normalWord,eraseW]
  have h := congrArg (fun xs => xs ++ [⟨1,1,1,-1,0⟩] ++ block ⟨-1,-1,-1,1,0⟩ R)
    (block_shift ⟨-1,1,-1,-1,0⟩ L)
  simp [List.append_assoc,negPhase] at h
  rw [h]
  rfl

theorem Dp_graph (L R : Nat) (e : Int) : (wordDp L R e).map eraseW = normalWord (L+1) R e 1 3 := by
  simp [wordDp,normalWord,eraseW]
  have h := congrArg (fun xs => xs ++ [⟨1,1,1,-1,0⟩] ++ block ⟨-1,-1,-1,1,0⟩ R)
    (block_last ⟨1,-1,1,1,0⟩ L)
  simpa [List.append_assoc,negPhase] using h.symm

theorem A_D_same_if_R0 (L : Nat) (e a₀ : Int) :
  normalWord L 0 e a₀ 1 = normalWord L 0 e a₀ 3 := by rfl

def baseAvailable (L R : Nat) (e : Int) : Prop :=
  ∃ vs : List V, vs.map eraseW = normalWord L R e 1 0 ∧
    certificate vs 1 1 0 1 (2*L+2*R+3)

def extAvailable (L R : Nat) (e a₀ : Int) (k : Nat) : Prop :=
  ∃ (vs : List V) (wx wz : Nat), vs.map eraseW = normalWord L R e a₀ k ∧
    certificate vs wx 0 wz (if k=1 then -1 else 1) (2*L+2*R+3)

theorem extensions_all (L R : Nat) (e a₀ : Int) (ha : a₀=-1 ∨ a₀=1) :
  extAvailable (L+1) R e a₀ 1 ∧ extAvailable (L+1) R e a₀ 2 ∧
  extAvailable (L+1) R e a₀ 3 := by
  refine ⟨?_,⟨wordB L R e a₀,1,1,B_graph L R e a₀,B_all L R e a₀⟩,?_⟩
  · cases R with
    | zero =>
      rw [extAvailable,A_D_same_if_R0]
      rcases ha with h|h <;> subst a₀
      · exact ⟨wordDm L 0 e,3,3,Dm_graph L 0 e,Dm_all L 0 e (-1)⟩
      · exact ⟨wordDp L 0 e,1,3,Dp_graph L 0 e,Dp_all L 0 e (-1)⟩
    | succ R => exact ⟨wordA L R e a₀,1,1,A_graph L R e a₀,A_all L R e a₀⟩
  · rcases ha with h|h <;> subst a₀
    · exact ⟨wordDm L R e,3,3,Dm_graph L R e,Dm_all L R e 1⟩
    · exact ⟨wordDp L R e,1,3,Dp_graph L R e,Dp_all L R e 1⟩

/-- Complete coverage of the nonexceptional normal forms for arbitrary even
    block sizes. The exceptional (L=0,e=1) and type C have analytic proofs. -/
theorem nonexceptional (L R : Nat) (e : Int) (h : L+R>0)
    (he : e=-1 ∨ e=1) (hn : ¬(L=0 ∧ e=1)) :
  baseAvailable L R e ∨ (∀ a₀ : Int, a₀=-1 ∨ a₀=1 →
    extAvailable L R e a₀ 1 ∧ extAvailable L R e a₀ 2 ∧ extAvailable L R e a₀ 3) := by
  cases L with
  | zero =>
    cases R with
    | zero => omega
    | succ R =>
      have he' : e=-1 := by omega
      subst e
      exact Or.inl ⟨baseWord 0 R,base_graph 0 R,base_all 0 R⟩
  | succ L => exact Or.inr (fun a₀ ha => extensions_all L R e a₀ ha)

#print axioms normal_length
#print axioms nonexceptional
#print axioms literal_old_row
#print axioms base_all
#print axioms A_all
#print axioms B_all
#print axioms Dm_all
#print axioms Dp_all
end UniformTransition44
