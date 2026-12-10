import Std
set_option warningAsError true
namespace WeightedRoot53

-- The raw central-product coordinate law, with congruence by
-- p,p,p^2.  This section formalizes the actual explicit source,
-- not merely a generic algebraic identity.
structure Triple where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def one : Triple := ⟨0,0,0⟩
def mul (p : Int) (a b : Triple) : Triple :=
  ⟨a.x+b.x,a.y+b.y,a.z+b.z+p*a.x*b.y⟩
def inv (p : Int) (a : Triple) : Triple :=
  ⟨-a.x,-a.y,-a.z+p*a.x*a.y⟩
def rel (p : Int) (a b : Triple) : Prop :=
  ∃ i j k : Int, b.x=a.x+p*i ∧ b.y=a.y+p*j ∧ b.z=a.z+p*p*k

theorem mul_assoc (p : Int) (a b c : Triple) :
    mul p (mul p a b) c = mul p a (mul p b c) := by
  cases a; cases b; cases c
  simp only [mul,Triple.mk.injEq]
  grind

theorem one_mul (p : Int) (a : Triple) : mul p one a=a := by
  cases a; simp [mul,one]

theorem mul_one (p : Int) (a : Triple) : mul p a one=a := by
  cases a; simp [mul,one]

theorem inv_mul (p : Int) (a : Triple) : mul p (inv p a) a=one := by
  cases a
  simp only [mul,inv,one,Triple.mk.injEq]
  grind

theorem mul_inv (p : Int) (a : Triple) : mul p a (inv p a)=one := by
  cases a
  simp only [mul,inv,one,Triple.mk.injEq]
  grind

theorem rel_refl (p : Int) (a : Triple) : rel p a a := by
  exact ⟨0,0,0,by simp,by simp,by simp⟩

theorem rel_symm (p : Int) {a b : Triple} (h : rel p a b) : rel p b a := by
  rcases h with ⟨i,j,k,hx,hy,hz⟩
  exact ⟨-i,-j,-k,by grind,by grind,by grind⟩

theorem rel_trans (p : Int) {a b c : Triple} (h : rel p a b)
    (h' : rel p b c) : rel p a c := by
  rcases h with ⟨i,j,k,hx,hy,hz⟩
  rcases h' with ⟨i',j',k',hx',hy',hz'⟩
  exact ⟨i+i',j+j',k+k',by grind,by grind,by grind⟩

theorem mul_rel (p : Int) {a b c d : Triple} (h : rel p a b)
    (h' : rel p c d) : rel p (mul p a c) (mul p b d) := by
  rcases h with ⟨i,j,k,hx,hy,hz⟩
  rcases h' with ⟨i',j',k',hx',hy',hz'⟩
  refine ⟨i+i',j+j',k+k'+a.x*j'+i*c.y+p*i*j',?_,?_,?_⟩
  · simp only [mul]; grind
  · simp only [mul]; grind
  · simp only [mul]; grind

def sourceSetoid (p : Int) : Setoid Triple where
  r := rel p
  iseqv := ⟨rel_refl p,rel_symm p,rel_trans p⟩

def Source (p : Int) := Quotient (sourceSetoid p)
def mk (p : Int) (a : Triple) : Source p := Quotient.mk _ a

def gmul (p : Int) (a b : Source p) : Source p :=
  Quotient.liftOn₂ a b (fun x y => mk p (mul p x y))
    (fun _ _ _ _ h h' => Quotient.sound (mul_rel p h h'))

theorem gmul_mk (p : Int) (a b : Triple) :
    gmul p (mk p a) (mk p b)=mk p (mul p a b) := rfl

theorem gmul_assoc (p : Int) (a b c : Source p) :
    gmul p (gmul p a b) c=gmul p a (gmul p b c) := by
  induction a using Quotient.inductionOn
  induction b using Quotient.inductionOn
  induction c using Quotient.inductionOn
  change mk p (mul p (mul p _ _) _)=mk p (mul p _ (mul p _ _))
  rw [mul_assoc]

theorem gmul_one (p : Int) (a : Source p) : gmul p a (mk p one)=a := by
  induction a using Quotient.inductionOn
  change mk p (mul p _ one)=mk p _
  rw [mul_one]

theorem g_one_mul (p : Int) (a : Source p) : gmul p (mk p one) a=a := by
  induction a using Quotient.inductionOn
  change mk p (mul p one _)=mk p _
  rw [one_mul]

theorem g_inverse_exists (p : Int) (a : Source p) :
    ∃ b : Source p, gmul p a b=mk p one ∧ gmul p b a=mk p one := by
  induction a using Quotient.inductionOn with
  | _ x =>
    exact ⟨mk p (inv p x),congrArg (mk p) (mul_inv p x),
      congrArg (mk p) (inv_mul p x)⟩

def rawPow (p : Int) (a : Triple) : Nat → Triple
  | 0 => one
  | n+1 => mul p (rawPow p a n) a

theorem rawPow_coords (p : Int) (a : Triple) (n : Nat) :
    (rawPow p a n).x=(n:Int)*a.x ∧
    (rawPow p a n).y=(n:Int)*a.y ∧
    2*(rawPow p a n).z=2*(n:Int)*a.z+p*(n:Int)*((n:Int)-1)*a.x*a.y := by
  induction n with
  | zero => simp [rawPow,one]
  | succ n ih =>
    simp only [rawPow,mul,Int.natCast_succ]
    rcases ih with ⟨hx,hy,hz⟩
    constructor
    · grind
    constructor
    · grind
    · grind

theorem odd_power_coords (n k : Nat) (hn : n=2*k+1) (a : Triple) :
    (rawPow (n:Int) a n).z=(n:Int)*a.z+(n:Int)*(n:Int)*(k:Int)*a.x*a.y := by
  have hc := (rawPow_coords (n:Int) a n).2.2
  have he : (n:Int)-1=2*(k:Int) := by omega
  rw [he] at hc
  grind

theorem p_power_rel (n k : Nat) (hn : n=2*k+1) (a : Triple) :
    rel (n:Int) (rawPow (n:Int) a n) one ↔ ∃ m : Int, a.z=(n:Int)*m := by
  have hx := (rawPow_coords (n:Int) a n).1
  have hy := (rawPow_coords (n:Int) a n).2.1
  have hz := odd_power_coords n k hn a
  have hp : (n:Int) ≠ 0 := by omega
  constructor
  · rintro ⟨i,j,l,_,_,hl⟩
    simp only [one] at hl
    have hh : (n:Int)*(a.z+(n:Int)*((k:Int)*a.x*a.y+l))=0 := by grind
    have h0 := (Int.mul_eq_zero.mp hh).resolve_left hp
    exact ⟨-((k:Int)*a.x*a.y+l),by grind⟩
  · rintro ⟨m,hm⟩
    refine ⟨-a.x,-a.y,-m-(k:Int)*a.x*a.y,?_,?_,?_⟩
    · simp only [one]; grind
    · simp only [one]; grind
    · simp only [one]; grind

def gpow (p : Int) (a : Source p) : Nat → Source p
  | 0 => mk p one
  | n+1 => gmul p (gpow p a n) a

theorem gpow_mk (p : Int) (a : Triple) (n : Nat) :
    gpow p (mk p a) n=mk p (rawPow p a n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [gpow,rawPow,ih,gmul_mk]

def root (p : Int) (a : Source p) : Int :=
  Quotient.liftOn a (fun x => x.z % p) (by
    intro x y h
    rcases h with ⟨i,j,k,_,_,hz⟩
    rw [hz]
    rw [show p*p*k=p*(p*k) by grind,Int.add_mul_emod_self_left])

theorem root_mk (p : Int) (a : Triple) : root p (mk p a)=a.z%p := rfl

theorem root_mul (p : Int) (a b : Source p) :
    root p (gmul p a b)=(root p a+root p b)%p := by
  induction a using Quotient.inductionOn
  induction b using Quotient.inductionOn
  change (_+_+p*_*_)%p=(_%p+_%p)%p
  rw [Int.mul_assoc p]
  rw [Int.add_mul_emod_self_left,Int.add_emod]

theorem root_zero_iff_order_p (n k : Nat) (hn : n=2*k+1) (a : Source (n:Int)) :
    root (n:Int) a=0 ↔ gpow (n:Int) a n=mk (n:Int) one := by
  induction a using Quotient.inductionOn with
  | _ x =>
    change x.z%(n:Int)=0 ↔ gpow (n:Int) (mk (n:Int) x) n=mk (n:Int) one
    rw [gpow_mk]
    constructor
    · intro h
      apply Quotient.sound
      change rel (n:Int) (rawPow (n:Int) x n) one
      apply (p_power_rel n k hn x).mpr
      exact Int.dvd_of_emod_eq_zero h
    · intro h
      have hr : rel (n:Int) (rawPow (n:Int) x n) one := Quotient.exact h
      rcases (p_power_rel n k hn x).mp hr with ⟨m,hm⟩
      rw [hm,Int.mul_emod_right]


-- Canonical representatives, and an exact finite coordinate bijection.
def canon (p : Int) (a : Triple) : Triple :=
  ⟨a.x%p,a.y%p,a.z%(p*p)⟩

theorem canon_related (p : Int) (a : Triple) : rel p a (canon p a) := by
  refine ⟨-(a.x/p),-(a.y/p),-(a.z/(p*p)),?_,?_,?_⟩
  · have h := Int.emod_add_mul_ediv a.x p
    simp only [canon]; grind
  · have h := Int.emod_add_mul_ediv a.y p
    simp only [canon]; grind
  · have h := Int.emod_add_mul_ediv a.z (p*p)
    simp only [canon]; grind

theorem canon_same (p : Int) {a b : Triple} (h : rel p a b) :
    canon p a=canon p b := by
  rcases h with ⟨i,j,k,hx,hy,hz⟩
  simp only [canon,hx,hy,hz,Int.add_mul_emod_self_left]

def reprTriple (p : Int) (g : Source p) : Triple :=
  Quotient.liftOn g (canon p) (fun _ _ h => canon_same p h)

theorem repr_mk (p : Int) (a : Triple) :
    reprTriple p (mk p a)=canon p a := rfl

theorem mk_repr (p : Int) (g : Source p) : mk p (reprTriple p g)=g := by
  induction g using Quotient.inductionOn with
  | _ a =>
    change mk p (canon p a)=mk p a
    exact Quotient.sound (rel_symm p (canon_related p a))

theorem repr_bounds (p : Int) (hp : 0<p) (g : Source p) :
    0≤(reprTriple p g).x ∧ (reprTriple p g).x<p ∧
    0≤(reprTriple p g).y ∧ (reprTriple p g).y<p ∧
    0≤(reprTriple p g).z ∧ (reprTriple p g).z<p*p := by
  induction g using Quotient.inductionOn with
  | _ a =>
    change 0≤a.x%p ∧ a.x%p<p ∧ 0≤a.y%p ∧ a.y%p<p ∧
      0≤a.z%(p*p) ∧ a.z%(p*p)<p*p
    have hpp : 0<p*p := Int.mul_pos hp hp
    exact ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hp,
      Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hp,
      Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hpp⟩

def xgen : Triple := ⟨1,0,0⟩
def ygen : Triple := ⟨0,1,0⟩
def tgen : Triple := ⟨0,0,1⟩

theorem t_central (p : Int) (a : Source p) :
    gmul p (mk p tgen) a=gmul p a (mk p tgen) := by
  induction a using Quotient.inductionOn with
  | _ a =>
    apply congrArg (mk p)
    cases a
    simp [mul,tgen,Int.add_comm]

theorem rawPow_t (p : Int) (n : Nat) :
    rawPow p tgen n=⟨0,0,(n:Int)⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [rawPow,ih]
    simp [mul,tgen,Int.natCast_succ]

theorem source_commutator_relation (n : Nat) :
    gmul (n:Int) (mk (n:Int) xgen) (mk (n:Int) ygen)=
      gmul (n:Int) (gmul (n:Int) (mk (n:Int) ygen) (mk (n:Int) xgen))
        (gpow (n:Int) (mk (n:Int) tgen) n) := by
  simp [gmul_mk,gpow_mk,rawPow_t,mul,xgen,ygen]

theorem generator_x_power (n k : Nat) (hn : n=2*k+1) :
    gpow (n:Int) (mk (n:Int) xgen) n=mk (n:Int) one := by
  apply (root_zero_iff_order_p n k hn _).mp
  simp [root_mk,xgen]

theorem generator_y_power (n k : Nat) (hn : n=2*k+1) :
    gpow (n:Int) (mk (n:Int) ygen) n=mk (n:Int) one := by
  apply (root_zero_iff_order_p n k hn _).mp
  simp [root_mk,ygen]

theorem generator_t_square_power (n : Nat) :
    gpow (n:Int) (mk (n:Int) tgen) (n*n)=mk (n:Int) one := by
  rw [gpow_mk,rawPow_t]
  apply Quotient.sound
  change rel (n:Int) _ one
  exact ⟨0,0,-1,by simp [one],by simp [one],
    by simp [one,Int.natCast_mul] <;> grind⟩

theorem generator_t_nontrivial_power (n k : Nat) (hn : n=2*k+1)
    (hp : 1<n) :
    gpow (n:Int) (mk (n:Int) tgen) n≠mk (n:Int) one := by
  intro h
  have hh := (root_zero_iff_order_p n k hn _).mpr h
  rw [root_mk] at hh
  change (1:Int)%(n:Int)=0 at hh
  rw [Int.emod_eq_of_lt (by omega) (by omega)] at hh
  omega

-- Safe root sets: all possible transfer residues lie in a fixed
-- subspace Q, and no active character in Q has a nonzero residue.
theorem safe_root {V : Type} (zero f g : V)
    (sub : V → V → V) (Q : V → Prop) (S : V → V → Prop)
    (hQf : Q f) (hg : g≠zero)
    (hsub : ∀ a b, S a b → Q b)
    (hclosed : Q f → Q (sub g f) → Q g)
    (hcut : ∀ a b, a≠zero → Q a → S a b → b=zero)
    (heq : sub g f=zero → g=f)
    (hs : S g (sub g f)) : g=f := by
  have hQg := hclosed hQf (hsub _ _ hs)
  exact heq (hcut _ _ hg hQg hs)

theorem no_self_from_cut {V : Type} (zero : V) (Q : V → Prop)
    (S : V → V → Prop)
    (hsub : ∀ a b, S a b → Q b)
    (hcut : ∀ a b, a≠zero → Q a → S a b → b=zero)
    (g : V) (hg : g≠zero) : ¬S g g := by
  intro h
  exact hg (hcut g g hg (hsub g g h) h)

-- Weighted restriction: S need not be an integer or a character
-- count.  A fixed negative monomial factor makes v_p(S)<=0;
-- then choosing p^B-1 divisible by its numerator gives c∈N.
def scaledZ (c t : Rat) : List Rat → Rat
  | [] => 0
  | u::us => c*u+scaledZ c t us+t*u*scaledZ c t us

theorem scaled_expansion (c t S : Rat) (h : c*S=t) (us : List Rat) :
    1+S*scaledZ c t us=(us.map (fun u=>1+t*u)).prod := by
  induction us with
  | nil => simp [scaledZ] <;> grind
  | cons u us ih =>
    simp only [scaledZ,List.map_cons,List.prod_cons]
    rw [← ih]
    grind

theorem eventual_dominance (A B vA vB N : Int)
    (hAB : A<B) (hN : 0≤N) (h : vA-vB<N) :
    vA+N*A < vB+N*B := by
  have hd : 1≤B-A := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hd hN
  simp only [Int.one_mul] at hm
  grind

theorem eventual_negative (A v N : Int) (hA : A≤-1)
    (hN : 0≤N) (h : v≤N) : v+N*A≤0 := by
  have hh := Int.mul_le_mul_of_nonneg_right hA hN
  grind

-- This is the weighted signed reciprocal identity. The physical
-- construction uses ONLY nonnegative integer coefficients:
-- d0>=0, k=d0*S-1>=0 integral, Z has integral coefficients.
theorem weighted_sign_identity (X Ppos Pneg Z S d0 k : Rat) (t : Nat)
    (hS : S≠0) (hk : k+1=d0*S)
    (hP : X^t*(Ppos-Pneg)=1) :
    X^t*(d0*Pneg+Z*(Ppos+k*Pneg))+1/S =
      X^t*(Z+1/S)*(Ppos+k*Pneg) := by
  have hSinv : 1/S*S=1 := Rat.div_mul_cancel hS
  grind

theorem weighted_sum_cancel (S : Rat) (hS : S≠0)
    (xs : List (Rat × Rat)) (h : (xs.map Prod.fst).sum=S) :
    1+(xs.map (fun x=>x.1*x.2)).sum =
      (xs.map (fun x=>x.1*(x.2+1/S))).sum := by
  have hsum : (xs.map (fun x=>x.1*(x.2+1/S))).sum =
      (xs.map (fun x=>x.1*x.2)).sum+(xs.map Prod.fst).sum*(1/S) := by
    clear h hS
    induction xs with
    | nil => simp <;> grind
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons,ih]
      grind
  rw [hsum,h]
  have hi : 1/S*S=1 := Rat.div_mul_cancel hS
  grind

theorem explicit_restriction_counts (p : Int) :
    p^3*(1+(p+1)*(p^3-1))=p^4*(p^3+p^2-1) := by grind

#print axioms mul_assoc
#print axioms mul_rel
#print axioms gmul_assoc
#print axioms gmul_one
#print axioms g_one_mul
#print axioms g_inverse_exists
#print axioms rawPow_coords
#print axioms root_mul
#print axioms root_zero_iff_order_p
#print axioms canon_related
#print axioms canon_same
#print axioms mk_repr
#print axioms repr_bounds
#print axioms t_central
#print axioms source_commutator_relation
#print axioms generator_x_power
#print axioms generator_y_power
#print axioms generator_t_square_power
#print axioms generator_t_nontrivial_power
#print axioms safe_root
#print axioms no_self_from_cut
#print axioms scaled_expansion
#print axioms eventual_dominance
#print axioms eventual_negative
#print axioms weighted_sign_identity
#print axioms weighted_sum_cancel
#print axioms explicit_restriction_counts
end WeightedRoot53
