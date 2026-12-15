import CodeGauss112

namespace CodeWeight112
open CodeGauss112

def bit (b : Bool) : Nat := if b then 1 else 0
def wt (g : List (BitVec k → Bool)) (x : BitVec k) : Nat := (g.map (fun f => bit (f x))).sum
def ip (g : List (BitVec k → Bool)) (x y : BitVec k) : Bool := g.foldr (fun f b => Bool.xor (f x && f y) b) false
def Linear (g : List (BitVec k → Bool)) : Prop := ∀ f ∈ g, ∀ x y, f (x ^^^ y)=Bool.xor (f x) (f y)

theorem ip_left (g : List (BitVec k → Bool)) (h : Linear g) (x y z : BitVec k) :
    ip g (x ^^^ y) z = Bool.xor (ip g x z) (ip g y z) := by
  induction g with
  | nil => rfl
  | cons f g ih =>
    have hf := h f (by simp) x y
    have hg : Linear g := fun f hf => h f (by simp [hf])
    simp only [ip,List.foldr_cons,hf]
    change Bool.xor ((Bool.xor (f x) (f y)) && f z) (ip g (x ^^^ y) z) = Bool.xor (Bool.xor (f x && f z) (ip g x z)) (Bool.xor (f y && f z) (ip g y z))
    rw [ih hg]
    cases f x <;> cases f y <;> cases f z <;> cases ip g x z <;> cases ip g y z <;> rfl

theorem ip_symm (g : List (BitVec k → Bool)) (x y : BitVec k) : ip g x y=ip g y x := by
  induction g with
  | nil => rfl
  | cons f g ih => simp only [ip,List.foldr_cons]; change Bool.xor (f x && f y) (ip g x y) = Bool.xor (f y && f x) (ip g y x); rw [ih,Bool.and_comm]

theorem ip_right (g : List (BitVec k → Bool)) (h : Linear g) (x y z : BitVec k) :
    ip g x (y ^^^ z) = Bool.xor (ip g x y) (ip g x z) := by
  rw [ip_symm g x _,ip_left g h,ip_symm g y x,ip_symm g z x]

theorem wt_identity (g : List (BitVec k → Bool)) (h : Linear g) (x y : BitVec k) :
    wt g (x ^^^ y) % 4 = (wt g x+wt g y+2*bit (ip g x y))%4 := by
  induction g with
  | nil => rfl
  | cons f g ih =>
    have hf := h f (by simp) x y
    have hg : Linear g := fun f hf => h f (by simp [hf])
    have he := ih hg
    change (bit (f (x ^^^ y))+wt g (x ^^^ y)) % 4 = (bit (f x)+wt g x+(bit (f y)+wt g y)+2*bit (Bool.xor (f x && f y) (ip g x y)))%4
    rw [hf]
    cases f x <;> cases f y <;> cases hp : ip g x y <;> simp [bit, hp] at he ⊢ <;> omega

def q (g : List (BitVec k → Bool)) (x : BitVec k) : Fin 4 := Fin.ofNat 4 (wt g x)

theorem q_zero (g : List (BitVec k → Bool)) (h : Linear g) : q g 0=0 := by
  have hw : wt g 0=0 := by
    induction g with
    | nil => rfl
    | cons f g ih =>
      have hf := h f (by simp) (0 : BitVec k) (0 : BitVec k)
      have hg : Linear g := fun f hf => h f (by simp [hf])
      have hz : f 0=false := by
        have he : f (0 : BitVec k)=Bool.xor (f 0) (f 0) := by simpa using hf
        cases hh : f 0 <;> simp_all
      change bit (f 0)+wt g 0=0
      rw [hz,ih hg]; rfl
  change Fin.ofNat 4 (wt g (0 : BitVec k)) = 0
  rw [hw]; rfl

theorem q_refinement (g : List (BitVec k → Bool)) (h : Linear g) (x y : BitVec k) :
    q g (x ^^^ y)=phaseAdd (q g x) (q g y) (ip g x y) := by
  apply Fin.ext
  change wt g (x ^^^ y)%4 = (wt g x%4+wt g y%4+2*bit (ip g x y))%4
  rw [wt_identity g h]
  omega

theorem code_gauss_dichotomy (g : List (BitVec k → Bool)) (h : Linear g) :
    let N := (sumF (messages k) (fun x => re (q g x)))^2+(sumF (messages k) (fun x => im (q g x)))^2
    (∀ v, radicalFlag k (ip g) v=true → q g v=0) ∧ N=(2^k : Nat)*(((messages k).filter (radicalFlag k (ip g))).length : Int)
      ∨ (∃ w, radicalFlag k (ip g) w=true ∧ q g w=2) ∧ N=0 :=
  gauss_norm_dichotomy k (q g) (ip g) (q_zero g h) (q_refinement g h) (ip_left g h) (ip_right g h)

end CodeWeight112
#print axioms CodeWeight112.ip_left
#print axioms CodeWeight112.ip_symm
#print axioms CodeWeight112.ip_right
#print axioms CodeWeight112.wt_identity
#print axioms CodeWeight112.q_zero
#print axioms CodeWeight112.q_refinement
#print axioms CodeWeight112.code_gauss_dichotomy
