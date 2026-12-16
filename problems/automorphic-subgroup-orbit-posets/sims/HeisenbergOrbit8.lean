import Std
import Std.Tactic
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000
namespace Heisenberg8

-- Elementary prime predicate: positive prime p has exactly divisors 1,p.
def IsPrime (p : Nat) : Prop := 1 < p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

section ResidueField
variable (p : Nat) [NeZero p]
local notation "F" => Fin p

-- Explicit residue reduction and its homomorphism laws.
theorem cast_add (m n : Nat) : Fin.ofNat p (m+n) = Fin.ofNat p m + Fin.ofNat p n := by
  apply Fin.eq_of_val_eq
  change (m+n)%p = (m%p+n%p)%p
  exact Nat.add_mod m n p

theorem cast_mul (m n : Nat) : Fin.ofNat p (m*n) = Fin.ofNat p m * Fin.ofNat p n := by
  apply Fin.eq_of_val_eq
  change (m*n)%p = (m%p*(n%p))%p
  exact Nat.mul_mod m n p

-- Extended Euclid in the actual residue ring; no field axiom.
theorem gcd_combination (m n : Nat) :
    ∃ a b : F, Fin.ofNat p m*a + Fin.ofNat p n*b = Fin.ofNat p (m.gcd n) := by
  induction m using Nat.strongRecOn generalizing n with
  | ind m ih =>
    by_cases hm : m = 0
    · subst m
      refine ⟨0,1,?_⟩
      simp only [Nat.gcd_zero_left]
      grind
    · have hp : 0 < m := Nat.pos_of_ne_zero hm
      obtain ⟨a,b,hab⟩ := ih (n%m) (Nat.mod_lt n hp) m
      refine ⟨b-Fin.ofNat p (n/m)*a,a,?_⟩
      rw [Nat.gcd_rec]
      have h := congrArg (Fin.ofNat p) (Nat.mod_add_div n m)
      rw [cast_add,cast_mul] at h
      grind

theorem cast_p : Fin.ofNat p p = 0 := by
  apply Fin.eq_of_val_eq
  change p % p = 0
  exact Nat.mod_self p

theorem cast_val (a : F) : Fin.ofNat p a.val = a := by
  apply Fin.eq_of_val_eq
  change a.val % p = a.val
  exact Nat.mod_eq_of_lt a.isLt

theorem inverse_exists (hp : IsPrime p) {a : F} (ha : a ≠ 0) : ∃ b : F, a*b=1 := by
  have hdiv := Nat.gcd_dvd_left p a.val
  have hg : p.gcd a.val = 1 := by
    rcases hp.2 _ hdiv with h|h
    · exact h
    · have hd := Nat.gcd_dvd_right p a.val
      rw [h] at hd
      have hv := Nat.eq_zero_of_dvd_of_lt hd a.isLt
      exfalso
      apply ha
      apply Fin.eq_of_val_eq
      rw [hv, Fin.val_zero]
  obtain ⟨u,v,huv⟩ := gcd_combination p p a.val
  refine ⟨v,?_⟩
  rw [hg,cast_p,cast_val] at huv
  grind

theorem one_ne_zero (hp : IsPrime p) : (1:F) ≠ 0 := by
  intro h
  have hv := congrArg Fin.val h
  change 1 % p = 0 at hv
  rw [Nat.mod_eq_of_lt hp.1] at hv
  have := hp.1
  omega

theorem two_ne_zero (_hp : IsPrime p) (hodd : 2 < p) : (2:F) ≠ 0 := by
  intro h
  have hv := congrArg Fin.val h
  change 2 % p = 0 at hv
  rw [Nat.mod_eq_of_lt hodd] at hv
  omega

theorem half_exists (hp : IsPrime p) (hodd : 2 < p) : ∃ h : F, h+h=1 := by
  obtain ⟨h,hh⟩ := inverse_exists p hp (two_ne_zero p hp hodd)
  exact ⟨h,by grind⟩

end ResidueField

-- Coordinates for the symmetrized Heisenberg law and the UT(3) law.
structure Pt (p : Nat) where
  x : Fin p
  y : Fin p
  z : Fin p
  deriving DecidableEq

section Group
variable {p : Nat} [NeZero p]
local notation "F" => Fin p
local notation "P" => Pt p

def zero : P := ⟨0,0,0⟩
def eX : P := ⟨1,0,0⟩
def eY : P := ⟨0,1,0⟩
def eZ : P := ⟨0,0,1⟩
def det (a b : P) : F := a.x*b.y-a.y*b.x
def mul (h : F) (a b : P) : P := ⟨a.x+b.x,a.y+b.y,a.z+b.z+h*det a b⟩
def neg (a : P) : P := ⟨-a.x,-a.y,-a.z⟩
def scale (k : F) (a : P) : P := ⟨k*a.x,k*a.y,k*a.z⟩

theorem pt_ext {a b : P} (hx : a.x=b.x) (hy : a.y=b.y) (hz : a.z=b.z) : a=b := by
  cases a; cases b; simp_all

theorem mul_assoc (h : F) (a b c : P) : mul h (mul h a b) c = mul h a (mul h b c) := by
  apply pt_ext <;> simp only [mul,det] <;> grind

theorem zero_mul (h : F) (a : P) : mul h zero a = a := by
  apply pt_ext <;> simp only [mul,zero,det] <;> grind

theorem mul_zero (h : F) (a : P) : mul h a zero = a := by
  apply pt_ext <;> simp only [mul,zero,det] <;> grind

theorem neg_mul (h : F) (a : P) : mul h (neg a) a = zero := by
  apply pt_ext <;> simp only [mul,neg,zero,det] <;> grind

theorem mul_neg (h : F) (a : P) : mul h a (neg a) = zero := by
  apply pt_ext <;> simp only [mul,neg,zero,det] <;> grind

theorem scale_zero (a : P) : scale 0 a = zero := by
  apply pt_ext <;> simp only [scale,zero] <;> grind

theorem scale_one (a : P) : scale 1 a = a := by
  apply pt_ext <;> simp only [scale] <;> grind

theorem mul_scale (h k : F) (a : P) : mul h (scale k a) a = scale (k+1) a := by
  apply pt_ext <;> simp only [mul,scale,det] <;> grind

def comm (h : F) (a b : P) : P := mul h (mul h (mul h a b) (neg a)) (neg b)

theorem comm_formula (h : F) (hh : h+h=1) (a b : P) : comm h a b = ⟨0,0,det a b⟩ := by
  apply pt_ext <;> simp only [comm,mul,neg,det] <;> grind

def utMul (a b : P) : P := ⟨a.x+b.x,a.y+b.y,a.z+b.z+a.x*b.y⟩
def toUT (h : F) (a : P) : P := ⟨a.x,a.y,a.z+h*a.x*a.y⟩
def fromUT (h : F) (a : P) : P := ⟨a.x,a.y,a.z-h*a.x*a.y⟩

theorem toUT_mul (h : F) (hh : h+h=1) (a b : P) : toUT h (mul h a b) = utMul (toUT h a) (toUT h b) := by
  apply pt_ext <;> simp only [toUT,utMul,mul,det] <;> grind

theorem to_from (h : F) (a : P) : toUT h (fromUT h a) = a := by
  apply pt_ext <;> simp only [toUT,fromUT] <;> grind

theorem from_to (h : F) (a : P) : fromUT h (toUT h a) = a := by
  apply pt_ext <;> simp only [fromUT,toUT] <;> grind

-- Subgroups and automorphisms quantify over all predicates and all bijections.
structure Sub (h : F) where
  mem : P → Prop
  zero_mem : mem zero
  mul_mem : ∀ {a b}, mem a → mem b → mem (mul h a b)
  neg_mem : ∀ {a}, mem a → mem (neg a)

structure Aut (h : F) where
  f : P → P
  injective : Function.Injective f
  surjective : Function.Surjective f
  mul_map : ∀ a b, f (mul h a b) = mul h (f a) (f b)

variable {h : Fin p}

theorem Sub.scale_mem (H : Sub h) {a : P} (ha : H.mem a) (k : F) : H.mem (scale k a) := by
  have hn : ∀ n : Nat, H.mem (scale (Fin.ofNat p n) a) := by
    intro n
    induction n with
    | zero =>
      change H.mem (scale 0 a)
      rw [scale_zero]
      exact H.zero_mem
    | succ n ih =>
      rw [cast_add]
      change H.mem (scale (Fin.ofNat p n+1) a)
      rw [←mul_scale]
      exact H.mul_mem ih ha
  rw [←cast_val p k]
  exact hn k.val

theorem Sub.comm_mem (H : Sub h) {a b : P} (ha : H.mem a) (hb : H.mem b) : H.mem (comm h a b) :=
  H.mul_mem (H.mul_mem (H.mul_mem ha hb) (H.neg_mem ha)) (H.neg_mem hb)

def central (a : P) : Prop := a.x=0 ∧ a.y=0

theorem central_iff_commutes (hh : h+h=1) (a : P) : central a ↔ ∀ b : P, mul h a b=mul h b a := by
  constructor
  · intro ⟨hx,hy⟩ b
    apply pt_ext <;> simp only [mul,det,hx,hy] <;> grind
  · intro H
    have hx := congrArg Pt.z (H eY)
    have hy := congrArg Pt.z (H eX)
    simp only [eY,eX,mul,det] at hx hy
    constructor <;> grind

theorem Aut.zero_map (A : Aut h) : A.f zero=zero := by
  obtain ⟨b,hb⟩ := A.surjective zero
  have E := A.mul_map zero b
  rw [zero_mul,hb,mul_zero] at E
  exact E.symm

theorem Aut.central_map (A : Aut h) (hh : h+h=1) (a : P) : central (A.f a) ↔ central a := by
  rw [central_iff_commutes hh,central_iff_commutes hh]
  constructor
  · intro H b
    apply A.injective
    rw [A.mul_map,A.mul_map]
    exact H (A.f b)
  · intro H b
    obtain ⟨c,rfl⟩ := A.surjective b
    rw [←A.mul_map,←A.mul_map,H c]

def Aut.id : Aut h := ⟨fun a=>a,fun _ _ E=>E,fun a=>⟨a,rfl⟩,fun _ _=>rfl⟩

def Aut.comp (A B : Aut h) : Aut h where
  f := A.f ∘ B.f
  injective := fun _ _ E => B.injective (A.injective E)
  surjective := by
    intro a
    obtain ⟨b,rfl⟩ := A.surjective a
    obtain ⟨c,rfl⟩ := B.surjective b
    exact ⟨c,rfl⟩
  mul_map := by intro a b; simp only [Function.comp_apply,B.mul_map,A.mul_map]

noncomputable def Aut.inv (A : Aut h) : Aut h := by
  let g : P → P := fun a => Classical.choose (A.surjective a)
  have hg : ∀ a, A.f (g a)=a := fun a => Classical.choose_spec (A.surjective a)
  have hg' : ∀ a, g (A.f a)=a := fun a => A.injective (hg (A.f a))
  exact ⟨g,by intro a b E; rw [←hg a,←hg b,E],fun a=>⟨A.f a,hg' a⟩,by
    intro a b
    apply A.injective
    rw [hg,A.mul_map,hg,hg]⟩

theorem Aut.inv_apply (A : Aut h) (a : P) : A.inv.f (A.f a)=a := by
  apply A.injective
  exact Classical.choose_spec (A.surjective (A.f a))

theorem Aut.apply_inv (A : Aut h) (a : P) : A.f (A.inv.f a)=a := Classical.choose_spec (A.surjective a)

def Same (H K : Sub h) : Prop := ∃ A : Aut h, ∀ a, H.mem a ↔ K.mem (A.f a)
def Le (H K : Sub h) : Prop := ∃ A : Aut h, ∀ a, H.mem a → K.mem (A.f a)

theorem same_refl (H : Sub h) : Same H H := ⟨Aut.id,fun _=>Iff.rfl⟩
theorem same_symm {H K : Sub h} (E : Same H K) : Same K H := by
  obtain ⟨A,HA⟩ := E
  refine ⟨A.inv,?_⟩
  intro a
  have E := HA (A.inv.f a)
  rw [A.apply_inv] at E
  exact E.symm

theorem same_trans {H K L : Sub h} (E : Same H K) (D : Same K L) : Same H L := by
  obtain ⟨A,HA⟩ := E
  obtain ⟨B,HB⟩ := D
  exact ⟨B.comp A,fun a=>(HA a).trans (HB (A.f a))⟩

theorem same_le {H K : Sub h} (E : Same H K) : Le H K := by
  obtain ⟨A,HA⟩ := E
  exact ⟨A,fun a=> (HA a).mp⟩

theorem le_trans {H K L : Sub h} (E : Le H K) (D : Le K L) : Le H L := by
  obtain ⟨A,HA⟩ := E
  obtain ⟨B,HB⟩ := D
  exact ⟨B.comp A,fun a Ha=>HB (A.f a) (HA a Ha)⟩

-- A nonzero determinant forces the whole group.
theorem Sub.center_all (hp : IsPrime p) (H : Sub h) {a : P}
    (ha : H.mem a) (hc : central a) (hn : a ≠ zero) (t : F) : H.mem ⟨0,0,t⟩ := by
  obtain ⟨hx,hy⟩ := hc
  have hz : a.z ≠ 0 := by
    intro E
    apply hn
    exact pt_ext hx hy E
  obtain ⟨r,hr⟩ := inverse_exists p hp hz
  have E : scale (t*r) a = ⟨0,0,t⟩ := by
    apply pt_ext <;> simp only [scale,hx,hy] <;> grind
  rw [←E]
  exact H.scale_mem ha _

theorem Sub.full_of_det (hp : IsPrime p) (hh : h+h=1) (H : Sub h) {a b : P}
    (ha : H.mem a) (hb : H.mem b) (hd : det a b ≠ 0) : ∀ v, H.mem v := by
  intro v
  have hc : H.mem ⟨0,0,det a b⟩ := by
    rw [←comm_formula h hh]
    exact H.comm_mem ha hb
  have C : ∀ t : F, H.mem ⟨0,0,t⟩ := by
    intro t
    apply H.center_all hp hc ⟨rfl,rfl⟩ _
    intro E
    exact hd (congrArg Pt.z E)
  obtain ⟨r,hr⟩ := inverse_exists p hp hd
  let k := r*(v.x*b.y-v.y*b.x)
  let l := r*(a.x*v.y-a.y*v.x)
  let w := mul h (scale k a) (scale l b)
  have hw : H.mem w := H.mul_mem (H.scale_mem ha k) (H.scale_mem hb l)
  have hx : w.x=v.x := by simp only [w,k,l,mul,scale]; simp only [det] at hr; grind
  have hy : w.y=v.y := by simp only [w,k,l,mul,scale]; simp only [det] at hr; grind
  have E : mul h w ⟨0,0,v.z-w.z⟩=v := by
    apply pt_ext <;> simp only [mul,det,hx,hy] <;> grind
  rw [←E]
  exact H.mul_mem hw (C _)

theorem proj_dep (hp : IsPrime p) {a b : P} (ha : ¬central a) (hd : det a b=0) :
    ∃ k : F, b.x=k*a.x ∧ b.y=k*a.y := by
  by_cases hx : a.x=0
  · have hy : a.y ≠ 0 := fun E=>ha ⟨hx,E⟩
    obtain ⟨r,hr⟩ := inverse_exists p hp hy
    refine ⟨b.y*r,?_,?_⟩ <;> simp only [det] at hd <;> grind
  · obtain ⟨r,hr⟩ := inverse_exists p hp hx
    refine ⟨b.x*r,?_,?_⟩ <;> simp only [det] at hd <;> grind

theorem companion (hp : IsPrime p) {a : P} (ha : ¬central a) : ∃ b : P, det a b=1 := by
  by_cases hx : a.x=0
  · have hy : a.y ≠ 0 := fun E=>ha ⟨hx,E⟩
    obtain ⟨r,hr⟩ := inverse_exists p hp hy
    exact ⟨⟨-r,0,0⟩,by simp only [det]; grind⟩
  · obtain ⟨r,hr⟩ := inverse_exists p hp hx
    exact ⟨⟨0,r,0⟩,by simp only [det]; grind⟩

-- Determinant-one changes of horizontal basis with a central shear.
def basisMap (a b v : P) : P :=
  ⟨v.x*a.x+v.y*b.x,v.x*a.y+v.y*b.y,v.z+v.x*a.z+v.y*b.z⟩

def basisInv (a b v : P) : P :=
  let x := v.x*b.y-v.y*b.x
  let y := a.x*v.y-a.y*v.x
  ⟨x,y,v.z-x*a.z-y*b.z⟩

theorem basis_left (a b : P) (hd : det a b=1) (v : P) : basisInv a b (basisMap a b v)=v := by
  apply pt_ext <;> simp only [basisInv,basisMap,det] at * <;> grind

theorem basis_right (a b : P) (hd : det a b=1) (v : P) : basisMap a b (basisInv a b v)=v := by
  apply pt_ext <;> simp only [basisInv,basisMap,det] at * <;> grind

def basisAut (a b : P) (hd : det a b=1) : Aut h where
  f := basisMap a b
  injective := by
    intro v w E
    have E' := congrArg (basisInv a b) E
    rw [basis_left a b hd,basis_left a b hd] at E'
    exact E'
  surjective := fun v=>⟨basisInv a b v,basis_right a b hd v⟩
  mul_map := by
    intro v w
    apply pt_ext <;> simp only [basisMap,mul,det] at * <;> grind

inductive Kind where
  | trivial | center | line | plane | whole
  deriving DecidableEq, Repr

def pred : Kind → P → Prop
  | .trivial, v => v=zero
  | .center, v => central v
  | .line, v => v.y=0 ∧ v.z=0
  | .plane, v => v.y=0
  | .whole, _ => True

def representative (i : Kind) : Sub h where
  mem := pred i
  zero_mem := by cases i <;> simp [pred,zero,central]
  mul_mem := by
    intro a b Ha Hb
    cases i <;> simp only [pred,central] at *
    · rw [Ha,Hb,zero_mul]
    · constructor <;> simp only [mul] <;> grind
    · constructor <;> simp only [mul,det] <;> grind
    · simp only [mul]; grind
  neg_mem := by
    intro a Ha
    cases i <;> simp only [pred,central] at *
    · rw [Ha]; apply pt_ext <;> simp only [neg,zero] <;> grind
    · constructor <;> simp only [neg] <;> grind
    · constructor <;> simp only [neg] <;> grind
    · simp only [neg]; grind

theorem Sub.classify (hp : IsPrime p) (hh : h+h=1) (H : Sub h) :
    ∃ i : Kind, Same (representative i) H := by
  classical
  by_cases hfull : ∃ a b : P, H.mem a ∧ H.mem b ∧ det a b ≠ 0
  · obtain ⟨a,b,ha,hb,hd⟩ := hfull
    exact ⟨.whole,Aut.id,fun v=>⟨fun _=>H.full_of_det hp hh ha hb hd v,fun _=>True.intro⟩⟩
  have dep : ∀ a b, H.mem a → H.mem b → det a b=0 := by
    intro a b Ha Hb
    by_cases E : det a b=0
    · exact E
    · exact False.elim (hfull ⟨a,b,Ha,Hb,E⟩)
  by_cases hn : ∃ a : P, H.mem a ∧ ¬central a
  · obtain ⟨a,ha,hac⟩ := hn
    obtain ⟨b,hd⟩ := companion hp hac
    let A : Aut h := basisAut a b hd
    have proj : ∀ v, H.mem v → ∃ k : F, v.x=k*a.x ∧ v.y=k*a.y := by
      intro v Hv
      exact proj_dep hp hac (dep a v ha Hv)
    have yzero : ∀ v, H.mem (A.f v) → v.y=0 := by
      intro v Hv
      obtain ⟨k,hx,hy⟩ := proj (A.f v) Hv
      change v.x*a.x+v.y*b.x=k*a.x at hx
      change v.x*a.y+v.y*b.y=k*a.y at hy
      simp only [det] at hd
      grind
    by_cases hc : ∃ c : P, H.mem c ∧ central c ∧ c ≠ zero
    · obtain ⟨c,hc,hcz,hcn⟩ := hc
      refine ⟨.plane,A,?_⟩
      intro v
      change v.y=0 ↔ H.mem (A.f v)
      constructor
      · intro hv
        have E : A.f v = mul h (scale v.x a) ⟨0,0,v.z⟩ := by
          change basisMap a b v = _
          apply pt_ext <;> simp only [basisMap,mul,scale,det,hv] <;> grind
        rw [E]
        exact H.mul_mem (H.scale_mem ha _) (H.center_all hp hc hcz hcn _)
      · exact yzero v
    · refine ⟨.line,A,?_⟩
      intro v
      change (v.y=0 ∧ v.z=0) ↔ H.mem (A.f v)
      constructor
      · intro ⟨hy,hz⟩
        have E : A.f v = scale v.x a := by
          change basisMap a b v = _
          apply pt_ext <;> simp only [basisMap,scale,hy,hz] <;> grind
        rw [E]
        exact H.scale_mem ha _
      · intro Hv
        have hy := yzero v Hv
        have E : mul h (A.f v) (neg (scale v.x a)) = ⟨0,0,v.z⟩ := by
          change mul h (basisMap a b v) (neg (scale v.x a)) = _
          apply pt_ext <;> simp only [basisMap,mul,scale,neg,det,hy] <;> grind
        have HM := H.mul_mem Hv (H.neg_mem (H.scale_mem ha v.x))
        rw [E] at HM
        refine ⟨hy,?_⟩
        by_cases E' : v.z=0
        · exact E'
        · exact False.elim (hc ⟨⟨0,0,v.z⟩,HM,⟨rfl,rfl⟩,fun E=>E' (congrArg Pt.z E)⟩)
  have allC : ∀ a, H.mem a → central a := by
    intro a Ha
    by_cases E : central a
    · exact E
    · exact False.elim (hn ⟨a,Ha,E⟩)
  by_cases hc : ∃ c : P, H.mem c ∧ c ≠ zero
  · obtain ⟨c,hc,hcn⟩ := hc
    refine ⟨.center,Aut.id,?_⟩
    intro v
    change central v ↔ H.mem v
    constructor
    · intro ⟨hx,hy⟩
      have E : v=⟨0,0,v.z⟩ := pt_ext hx hy rfl
      rw [E]
      exact H.center_all hp hc (allC c hc) hcn _
    · exact allC v
  · refine ⟨.trivial,Aut.id,?_⟩
    intro v
    change v=zero ↔ H.mem v
    constructor
    · rintro rfl; exact H.zero_mem
    · intro Hv
      by_cases E : v=zero
      · exact E
      · exact False.elim (hc ⟨v,Hv,E⟩)

-- Three monotone properties distinguish the five subgroup types.
def HasC (H : Sub h) : Prop := ∃ a : P, H.mem a ∧ central a ∧ a ≠ zero
def HasN (H : Sub h) : Prop := ∃ a : P, H.mem a ∧ ¬central a
def Full (H : Sub h) : Prop := ∀ a : P, H.mem a

theorem hasC_mono (hh : h+h=1) {H K : Sub h} (E : Le H K) : HasC H → HasC K := by
  obtain ⟨A,HA⟩ := E
  rintro ⟨a,Ha,Hc,Hn⟩
  refine ⟨A.f a,HA a Ha,(A.central_map hh a).mpr Hc,?_⟩
  intro Z
  rw [←A.zero_map] at Z
  exact Hn (A.injective Z)

theorem hasN_mono (hh : h+h=1) {H K : Sub h} (E : Le H K) : HasN H → HasN K := by
  obtain ⟨A,HA⟩ := E
  rintro ⟨a,Ha,Hn⟩
  exact ⟨A.f a,HA a Ha,fun C=>Hn ((A.central_map hh a).mp C)⟩

theorem full_mono {H K : Sub h} (E : Le H K) : Full H → Full K := by
  obtain ⟨A,HA⟩ := E
  intro HF a
  obtain ⟨b,rfl⟩ := A.surjective a
  exact HA b (HF b)

def centerFlag : Kind → Bool
  | .trivial | .line => false
  | _ => true

def noncenterFlag : Kind → Bool
  | .trivial | .center => false
  | _ => true

def fullFlag : Kind → Bool
  | .whole => true
  | _ => false

theorem rep_hasC (hp : IsPrime p) (i : Kind) : HasC (representative (h:=h) i) ↔ centerFlag i=true := by
  have hn := one_ne_zero p hp
  cases i <;> simp only [HasC,representative,pred,centerFlag]
  · constructor
    · rintro ⟨a,rfl,_,H⟩; exact False.elim (H rfl)
    · intro E; contradiction
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eZ,⟨rfl,rfl⟩,⟨rfl,rfl⟩,fun E=>hn (congrArg Pt.z E)⟩
  · constructor
    · rintro ⟨a,⟨hy,hz⟩,⟨hx,_⟩,H⟩
      exact False.elim (H (pt_ext hx hy hz))
    · intro E; contradiction
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eZ,rfl,⟨rfl,rfl⟩,fun E=>hn (congrArg Pt.z E)⟩
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eZ,True.intro,⟨rfl,rfl⟩,fun E=>hn (congrArg Pt.z E)⟩

theorem rep_hasN (hp : IsPrime p) (i : Kind) : HasN (representative (h:=h) i) ↔ noncenterFlag i=true := by
  have hn := one_ne_zero p hp
  cases i <;> simp only [HasN,representative,pred,noncenterFlag]
  · constructor
    · rintro ⟨a,rfl,H⟩; exact False.elim (H ⟨rfl,rfl⟩)
    · intro E; contradiction
  · constructor
    · rintro ⟨a,H,C⟩; exact False.elim (C H)
    · intro E; contradiction
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eX,⟨rfl,rfl⟩,fun E=>hn E.1⟩
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eX,rfl,fun E=>hn E.1⟩
  · constructor
    · intro _; trivial
    · intro _
      exact ⟨eX,True.intro,fun E=>hn E.1⟩

theorem rep_full (hp : IsPrime p) (i : Kind) : Full (representative (h:=h) i) ↔ fullFlag i=true := by
  have hn := one_ne_zero p hp
  cases i <;> simp only [Full,representative,pred,fullFlag]
  · constructor
    · intro H; exact False.elim (hn (congrArg Pt.x (H eX)))
    · intro E; contradiction
  · constructor
    · intro H; exact False.elim (hn (H eX).1)
    · intro E; contradiction
  · constructor
    · intro H; exact False.elim (hn (H eY).1)
    · intro E; contradiction
  · constructor
    · intro H; exact False.elim (hn (H eY))
    · intro E; contradiction
  · constructor
    · intro _; trivial
    · intro _ _; trivial

-- Exactly the desired Hasse diagram: bottom, two atoms, their join, top.
def KindLe (i j : Kind) : Prop := i=j ∨ i=.trivial ∨ j=.whole ∨ ((i=.center ∨ i=.line) ∧ j=.plane)
instance (i j : Kind) : Decidable (KindLe i j) := by unfold KindLe; infer_instance

theorem kindLe_flags (i j : Kind) : KindLe i j ↔
    (centerFlag i=true → centerFlag j=true) ∧
    (noncenterFlag i=true → noncenterFlag j=true) ∧
    (fullFlag i=true → fullFlag j=true) := by
  cases i <;> cases j <;> decide

theorem kindLe_antisymm (i j : Kind) : KindLe i j → KindLe j i → i=j := by
  cases i <;> cases j <;> decide

theorem rep_le_iff (hp : IsPrime p) (hh : h+h=1) (i j : Kind) :
    Le (representative (h:=h) i) (representative j) ↔ KindLe i j := by
  constructor
  · intro E
    apply (kindLe_flags i j).mpr
    exact ⟨fun H=>(rep_hasC hp j).mp (hasC_mono hh E ((rep_hasC hp i).mpr H)),
      fun H=>(rep_hasN hp j).mp (hasN_mono hh E ((rep_hasN hp i).mpr H)),
      fun H=>(rep_full hp j).mp (full_mono E ((rep_full hp i).mpr H))⟩
  · intro E
    rcases E with E|E|E|E
    · subst j; exact same_le (same_refl _)
    · subst i
      refine ⟨Aut.id,?_⟩
      intro v Hv
      change v=zero at Hv
      change (representative j).mem v
      rw [Hv]
      exact (representative j).zero_mem
    · subst j
      exact ⟨Aut.id,fun _ _=>True.intro⟩
    · obtain ⟨E,E'⟩ := E
      subst j
      rcases E with E|E <;> subst i
      · exact ⟨Aut.id,fun _ H=>H.2⟩
      · exact ⟨Aut.id,fun _ H=>H.1⟩

-- Literal quotient by the equivalence relation of automorphic images.
def orbitSetoid (h : F) : Setoid (Sub h) where
  r := Same
  iseqv := ⟨same_refl,same_symm,same_trans⟩

abbrev Orbit (h : F) := Quotient (orbitSetoid h)
def cls (H : Sub h) : Orbit h := Quotient.mk _ H

def OrbitLe : Orbit h → Orbit h → Prop := Quotient.lift₂ Le (by
  intro A B A' B' HA HB
  apply propext
  constructor
  · intro E
    exact le_trans (same_le (same_symm HA)) (le_trans E (same_le HB))
  · intro E
    exact le_trans (same_le HA) (le_trans E (same_le (same_symm HB))))

theorem orbitLe_cls (A B : Sub h) : OrbitLe (cls A) (cls B) ↔ Le A B := Iff.rfl

def label (i : Kind) : Orbit h := cls (representative i)

theorem label_bijective (hp : IsPrime p) (hh : h+h=1) :
    Function.Injective (label (h:=h)) ∧ Function.Surjective (label (h:=h)) := by
  constructor
  · intro i j E
    have H : Same (representative (h:=h) i) (representative j) := Quotient.exact E
    exact kindLe_antisymm i j ((rep_le_iff hp hh i j).mp (same_le H))
      ((rep_le_iff hp hh j i).mp (same_le (same_symm H)))
  · intro O
    refine Quotient.inductionOn O ?_
    intro H
    obtain ⟨i,E⟩ := H.classify hp hh
    exact ⟨i,Quotient.sound E⟩

theorem label_order (hp : IsPrime p) (hh : h+h=1) (i j : Kind) :
    OrbitLe (label (h:=h) i) (label j) ↔ KindLe i j := rep_le_iff hp hh i j


-- Transport to the original upper unitriangular matrix group, whose
-- coordinates (x,y,z) are entries (1,2), (2,3), (1,3).
def utNeg (a : P) : P := ⟨-a.x,-a.y,-a.z+a.x*a.y⟩

theorem toUT_zero (h : F) : toUT h (zero : P)=zero := by
  apply pt_ext <;> simp only [toUT,zero] <;> grind

theorem fromUT_zero (h : F) : fromUT h (zero : P)=zero := by
  apply pt_ext <;> simp only [fromUT,zero] <;> grind

theorem toUT_neg (h : F) (hh : h+h=1) (a : P) : toUT h (neg a)=utNeg (toUT h a) := by
  apply pt_ext <;> simp only [toUT,neg,utNeg] <;> grind

theorem fromUT_neg (h : F) (hh : h+h=1) (a : P) : fromUT h (utNeg a)=neg (fromUT h a) := by
  apply pt_ext <;> simp only [fromUT,neg,utNeg] <;> grind

theorem fromUT_mul (h : F) (hh : h+h=1) (a b : P) : fromUT h (utMul a b)=mul h (fromUT h a) (fromUT h b) := by
  apply pt_ext <;> simp only [fromUT,utMul,mul,det] <;> grind

structure UTSub (p : Nat) [NeZero p] where
  mem : Pt p → Prop
  zero_mem : mem zero
  mul_mem : ∀ {a b}, mem a → mem b → mem (utMul a b)
  neg_mem : ∀ {a}, mem a → mem (utNeg a)

structure UTAut (p : Nat) where
  f : Pt p → Pt p
  injective : Function.Injective f
  surjective : Function.Surjective f
  mul_map : ∀ a b, f (utMul a b)=utMul (f a) (f b)

def UTSub.pull (hh : h+h=1) (H : UTSub p) : Sub h where
  mem := fun a=>H.mem (toUT h a)
  zero_mem := by rw [toUT_zero]; exact H.zero_mem
  mul_mem := by intro a b Ha Hb; rw [toUT_mul h hh]; exact H.mul_mem Ha Hb
  neg_mem := by intro a Ha; rw [toUT_neg h hh]; exact H.neg_mem Ha

def Sub.push (hh : h+h=1) (H : Sub h) : UTSub p where
  mem := fun a=>H.mem (fromUT h a)
  zero_mem := by rw [fromUT_zero]; exact H.zero_mem
  mul_mem := by intro a b Ha Hb; rw [fromUT_mul h hh]; exact H.mul_mem Ha Hb
  neg_mem := by intro a Ha; rw [fromUT_neg h hh]; exact H.neg_mem Ha

theorem pull_push_mem (hh : h+h=1) (H : Sub h) (a : P) : ((H.push hh).pull hh).mem a ↔ H.mem a := by
  change H.mem (fromUT h (toUT h a)) ↔ H.mem a
  rw [from_to]

def UTAut.pull (hh : h+h=1) (A : UTAut p) : Aut h where
  f := fun a=>fromUT h (A.f (toUT h a))
  injective := by
    intro a b E
    have E' := congrArg (toUT h) E
    rw [to_from,to_from] at E'
    have E'' := congrArg (fromUT h) (A.injective E')
    rw [from_to,from_to] at E''
    exact E''
  surjective := by
    intro a
    obtain ⟨b,E⟩ := A.surjective (toUT h a)
    refine ⟨fromUT h b,?_⟩
    change fromUT h (A.f (toUT h (fromUT h b)))=a
    rw [to_from,E,from_to]
  mul_map := by
    intro a b
    rw [toUT_mul h hh,A.mul_map,fromUT_mul h hh]

def Aut.push (hh : h+h=1) (A : Aut h) : UTAut p where
  f := fun a=>toUT h (A.f (fromUT h a))
  injective := by
    intro a b E
    have E' := congrArg (fromUT h) E
    rw [from_to,from_to] at E'
    have E'' := congrArg (toUT h) (A.injective E')
    rw [to_from,to_from] at E''
    exact E''
  surjective := by
    intro a
    obtain ⟨b,E⟩ := A.surjective (fromUT h a)
    refine ⟨toUT h b,?_⟩
    change toUT h (A.f (fromUT h (toUT h b)))=a
    rw [from_to,E,to_from]
  mul_map := by
    intro a b
    rw [fromUT_mul h hh,A.mul_map,toUT_mul h hh]

def UTSame (H K : UTSub p) : Prop := ∃ A : UTAut p, ∀ a, H.mem a ↔ K.mem (A.f a)
def UTLe (H K : UTSub p) : Prop := ∃ A : UTAut p, ∀ a, H.mem a → K.mem (A.f a)

theorem utSame_pull (hh : h+h=1) (H K : UTSub p) : UTSame H K ↔ Same (H.pull hh) (K.pull hh) := by
  constructor
  · rintro ⟨A,E⟩
    refine ⟨A.pull hh,?_⟩
    intro a
    change H.mem (toUT h a) ↔ K.mem (toUT h (fromUT h (A.f (toUT h a))))
    rw [to_from]
    exact E _
  · rintro ⟨A,E⟩
    refine ⟨A.push hh,?_⟩
    intro a
    have E' := E (fromUT h a)
    change H.mem (toUT h (fromUT h a)) ↔ K.mem (toUT h (A.f (fromUT h a))) at E'
    rw [to_from] at E'
    exact E'

theorem utLe_pull (hh : h+h=1) (H K : UTSub p) : UTLe H K ↔ Le (H.pull hh) (K.pull hh) := by
  constructor
  · rintro ⟨A,E⟩
    refine ⟨A.pull hh,?_⟩
    intro a
    change H.mem (toUT h a) → K.mem (toUT h (fromUT h (A.f (toUT h a))))
    rw [to_from]
    exact E _
  · rintro ⟨A,E⟩
    refine ⟨A.push hh,?_⟩
    intro a
    have E' := E (fromUT h a)
    change H.mem (toUT h (fromUT h a)) → K.mem (toUT h (A.f (fromUT h a))) at E'
    rw [to_from] at E'
    exact E'

-- The Setoid relation itself is independent of the choice of half.
def utSetoid (hh : h+h=1) : Setoid (UTSub p) where
  r := UTSame
  iseqv := ⟨fun H=>(utSame_pull hh H H).mpr (same_refl _),
    fun E=>(utSame_pull hh _ _).mpr (same_symm ((utSame_pull hh _ _).mp E)),
    fun E D=>(utSame_pull hh _ _).mpr (same_trans ((utSame_pull hh _ _).mp E) ((utSame_pull hh _ _).mp D))⟩

abbrev UTOrbit (hh : h+h=1) := Quotient (utSetoid hh)
def utCls (hh : h+h=1) (H : UTSub p) : UTOrbit hh := Quotient.mk _ H

def UTOrbitLe (hh : h+h=1) : UTOrbit hh → UTOrbit hh → Prop := Quotient.lift₂ UTLe (by
  intro A B A' B' HA HB
  apply propext
  rw [utLe_pull hh,utLe_pull hh]
  have HA' := (utSame_pull hh A A').mp HA
  have HB' := (utSame_pull hh B B').mp HB
  constructor
  · intro E
    exact le_trans (same_le (same_symm HA')) (le_trans E (same_le HB'))
  · intro E
    exact le_trans (same_le HA') (le_trans E (same_le (same_symm HB'))))

def utLabel (hh : h+h=1) (i : Kind) : UTOrbit hh := utCls hh ((representative i).push hh)

theorem pull_push_same (hh : h+h=1) (H : Sub h) : Same ((H.push hh).pull hh) H :=
  ⟨Aut.id,pull_push_mem hh H⟩

theorem utLabel_order (hp : IsPrime p) (hh : h+h=1) (i j : Kind) :
    UTOrbitLe hh (utLabel hh i) (utLabel hh j) ↔ KindLe i j := by
  change UTLe ((representative i).push hh) ((representative j).push hh) ↔ _
  rw [utLe_pull hh,←rep_le_iff hp hh i j]
  have I := pull_push_same hh (representative i)
  have J := pull_push_same hh (representative j)
  constructor
  · intro E
    exact le_trans (same_le (same_symm I)) (le_trans E (same_le J))
  · intro E
    exact le_trans (same_le I) (le_trans E (same_le (same_symm J)))

theorem utLabel_bijective (hp : IsPrime p) (hh : h+h=1) :
    Function.Injective (utLabel hh) ∧ Function.Surjective (utLabel hh) := by
  constructor
  · intro i j E
    have A : UTSame ((representative i).push hh) ((representative j).push hh) := Quotient.exact E
    have H := (utSame_pull hh _ _).mp A
    have I := pull_push_same hh (representative i)
    have J := pull_push_same hh (representative j)
    have H' := same_trans (same_symm I) (same_trans H J)
    exact kindLe_antisymm i j ((rep_le_iff hp hh i j).mp (same_le H'))
      ((rep_le_iff hp hh j i).mp (same_le (same_symm H')))
  · intro O
    refine Quotient.inductionOn O ?_
    intro H
    obtain ⟨i,E⟩ := (H.pull hh).classify hp hh
    refine ⟨i,Quotient.sound ((utSame_pull hh _ _).mpr ?_)⟩
    exact same_trans (pull_push_same hh (representative i)) E

-- All odd primes, actual upper-unitriangular multiplication, literal
-- quotient of ALL subgroups by ALL group automorphisms, exact order.
theorem heisenberg_odd_prime (hp : IsPrime p) (hodd : 2<p) :
    ∃ (half : F) (hh : half+half=1),
      Function.Injective (utLabel hh) ∧ Function.Surjective (utLabel hh) ∧
      ∀ i j, UTOrbitLe hh (utLabel hh i) (utLabel hh j) ↔ KindLe i j := by
  obtain ⟨half,hh⟩ := half_exists p hp hodd
  exact ⟨half,hh,(utLabel_bijective hp hh).1,(utLabel_bijective hp hh).2,utLabel_order hp hh⟩

theorem kindLe_refl (i : Kind) : KindLe i i := Or.inl rfl

theorem kindLe_trans (i j k : Kind) : KindLe i j → KindLe j k → KindLe i k := by
  cases i <;> cases j <;> cases k <;> decide

#print axioms gcd_combination
#print axioms inverse_exists
#print axioms mul_assoc
#print axioms toUT_mul
#print axioms Sub.classify
#print axioms utLabel_order
#print axioms heisenberg_odd_prime
end Group

-- No extra instance hypothesis: primality and 2<p provide NeZero p.
theorem all_odd_primes (p : Nat) (hp : IsPrime p) (hodd : 2<p) :
    letI : NeZero p := ⟨by omega⟩
    ∃ (half : Fin p) (hh : half+half=1),
      Function.Injective (utLabel hh) ∧ Function.Surjective (utLabel hh) ∧
      ∀ i j, UTOrbitLe hh (utLabel hh i) (utLabel hh j) ↔ KindLe i j := by
  letI : NeZero p := ⟨by omega⟩
  exact heisenberg_odd_prime hp hodd

#print axioms all_odd_primes
end Heisenberg8
