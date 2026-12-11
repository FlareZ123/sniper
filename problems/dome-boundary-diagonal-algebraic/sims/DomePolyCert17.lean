import Lean
open Lean.Grind
namespace DomePolyCert17
attribute [local instance] Semiring.natCast
set_option maxHeartbeats 8000000
structure Monom where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr
structure Term where
  m : Monom
  k : Nat
  deriving DecidableEq, Repr
abbrev Poly := List Term

def mAdd (u v : Monom) : Monom := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def tMul (u v : Term) : Term := ⟨mAdd u.m v.m,u.k*v.k⟩
def pMul (p q : Poly) : Poly := p.flatMap (fun t => q.map (tMul t))
def mLE (u v : Monom) : Bool :=
  if u.a ≠ v.a then u.a ≤ v.a else if u.b ≠ v.b then u.b ≤ v.b else
  if u.c ≠ v.c then u.c ≤ v.c else u.d ≤ v.d

def putHead (p : Nat) (t : Term) (r : Poly) : Poly :=
  match r with
  | [] => if t.k % p = 0 then [] else [⟨t.m,t.k%p⟩]
  | u::us => if t.m=u.m then
      if (t.k+u.k)%p=0 then us else ⟨t.m,(t.k+u.k)%p⟩::us
    else if t.k%p=0 then u::us else ⟨t.m,t.k%p⟩::u::us

def collapse (p : Nat) : Poly → Poly
  | [] => []
  | t::ts => putHead p t (collapse p ts)
def ins (p : Nat) (t : Term) : Poly → Poly
  | [] => putHead p t []
  | u::us => if mLE t.m u.m then putHead p t (u::us) else u::ins p t us

def norm (p : Nat) : Poly → Poly
  | [] => []
  | t::ts => ins p t (norm p ts)
def products : List (Poly × Poly) → Poly
  | [] => []
  | (a,b)::ps => pMul a b ++ products ps
def one : Poly := [⟨⟨0,0,0,0⟩,1⟩]

section Eval
variable {F : Type} [CommRing F]
def mEval (x y z w : F) (m : Monom) : F := x^m.a * y^m.b * z^m.c * w^m.d
def tEval (x y z w : F) (t : Term) : F := (NatCast.natCast t.k : F) * mEval x y z w t.m
def eval (x y z w : F) : Poly → F
  | [] => 0
  | t::ts => tEval x y z w t + eval x y z w ts

theorem eval_append (x y z w : F) (p q : Poly) : eval x y z w (p++q)=eval x y z w p+eval x y z w q := by
  induction p with
  | nil => simp [eval]; grind
  | cons t ts ih => simp [eval,ih]; grind

theorem mEval_add (x y z w : F) (a b : Monom) : mEval x y z w (mAdd a b)=mEval x y z w a*mEval x y z w b := by
  simp [mEval,mAdd,Semiring.pow_add]
  grind

theorem tEval_mul (x y z w : F) (a b : Term) : tEval x y z w (tMul a b)=tEval x y z w a*tEval x y z w b := by
  simp [tEval,tMul,mEval_add,Semiring.natCast_mul]
  grind

theorem eval_map_mul (x y z w : F) (t : Term) (q : Poly) : eval x y z w (q.map (tMul t))=tEval x y z w t * eval x y z w q := by
  induction q with
  | nil => simp [eval]; grind
  | cons u us ih => simp [eval,tEval_mul,ih]; grind

theorem eval_mul (x y z w : F) (p q : Poly) : eval x y z w (pMul p q)=eval x y z w p*eval x y z w q := by
  induction p with
  | nil => simp [pMul,eval]; grind
  | cons t ts ih => simp [pMul,eval,eval_append,eval_map_mul] at ih ⊢; grind

theorem eval_perm (x y z w : F) {p q : Poly} (h : List.Perm p q) : eval x y z w p=eval x y z w q := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [eval,ih]
  | swap a b ts => simp [eval]; grind
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem eval_one (x y z w : F) : eval x y z w one=1 := by
  simp [eval,one,tEval,mEval]; grind

theorem eval_products_zero (x y z w : F) (ps : List (Poly × Poly))
    (h : ∀ a b, (a,b) ∈ ps → eval x y z w b=0) : eval x y z w (products ps)=0 := by
  induction ps with
  | nil => rfl
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    have hb := h a b (by simp)
    have ht : ∀ a b, (a,b) ∈ ps → eval x y z w b=0 := by
      intro c d hm; exact h c d (by simp [hm])
    simp [products,eval_append,eval_mul,hb,ih ht] <;> grind

section Char
variable (p : Nat) [IsCharP F p]
theorem tEval_mod (x y z w : F) (t : Term) : tEval x y z w ⟨t.m,t.k%p⟩=tEval x y z w t := by
  simp [tEval,IsCharP.natCast_emod p]

theorem tEval_zero_mod (x y z w : F) (t : Term) (h : t.k%p=0) : tEval x y z w t=0 := by
  have he := tEval_mod p x y z w t
  rw [←he]
  simp [tEval,h]
  grind

theorem tEval_merge (x y z w : F) (t u : Term) (h : t.m=u.m) :
    tEval x y z w ⟨t.m,(t.k+u.k)%p⟩ = tEval x y z w t + tEval x y z w u := by
  simp [tEval,IsCharP.natCast_emod p,Semiring.natCast_add,h]
  grind

theorem putHead_eval (x y z w : F) (t : Term) (r : Poly) : eval x y z w (putHead p t r)=tEval x y z w t+eval x y z w r := by
  cases r with
  | nil =>
    simp only [putHead,eval]
    split
    · rename_i hz; rw [tEval_zero_mod p x y z w t hz]; simp [eval]; try grind
    · simp [eval,tEval_mod p] <;> grind
  | cons u us =>
    simp only [putHead]
    split
    · rename_i hm
      have he := tEval_merge p x y z w t u hm
      split
      · rename_i hz
        have h0 := tEval_zero_mod p x y z w (⟨t.m,t.k+u.k⟩ : Term) hz
        have he0 := tEval_mod p x y z w (⟨t.m,t.k+u.k⟩ : Term)
        simp only [eval]
        grind
      · simp only [eval]; rw [he]; grind
    · split
      · rename_i hz
        rw [tEval_zero_mod p x y z w t hz]; simp [eval]; try grind
      · simp only [eval]; rw [tEval_mod p]

theorem collapse_eval (x y z w : F) (s : Poly) : eval x y z w (collapse p s)=eval x y z w s := by
  induction s with
  | nil => rfl
  | cons t ts ih => simp [collapse,eval,putHead_eval p,ih]

theorem ins_eval (x y z w : F) (t : Term) (s : Poly) : eval x y z w (ins p t s)=tEval x y z w t+eval x y z w s := by
  induction s with
  | nil => exact putHead_eval p x y z w t []
  | cons u us ih =>
    simp only [ins]
    split
    · exact putHead_eval p x y z w t (u::us)
    · simp [eval,ih]; grind

theorem norm_eval (x y z w : F) (s : Poly) : eval x y z w (norm p s)=eval x y z w s := by
  induction s with
  | nil => rfl
  | cons t ts ih => simp [norm,ins_eval p,eval,ih]

theorem cert (x y z w : F) (target : Poly) (ps : List (Poly × Poly))
    (hc : norm p target = norm p (products ps))
    (h : ∀ a b, (a,b) ∈ ps → eval x y z w b=0) : eval x y z w target=0 := by
  have he := congrArg (eval x y z w) hc
  rw [norm_eval p,norm_eval p] at he
  exact he.trans (eval_products_zero x y z w ps h)
def AllZero (x y z w : F) : List (Poly × Poly) → Prop
  | [] => True
  | (_,b)::ps => eval x y z w b=0 ∧ AllZero x y z w ps

theorem allZero_sound (x y z w : F) (ps : List (Poly × Poly)) (h : AllZero x y z w ps) :
    ∀ a b, (a,b) ∈ ps → eval x y z w b=0 := by
  induction ps with
  | nil => simp
  | cons ab ps ih =>
    rcases ab with ⟨c,d⟩
    intro a b hm
    rcases h with ⟨hd,hs⟩
    rcases List.mem_cons.mp hm with he | ht
    · cases he; exact hd
    · exact ih hs a b ht

theorem certList (x y z w : F) (target : Poly) (ps : List (Poly × Poly))
    (hc : norm p target = norm p (products ps)) (h : AllZero x y z w ps) : eval x y z w target=0 :=
  cert p x y z w target ps hc (allZero_sound x y z w ps h)
end Char
end Eval
#print axioms cert
#print axioms certList
end DomePolyCert17
