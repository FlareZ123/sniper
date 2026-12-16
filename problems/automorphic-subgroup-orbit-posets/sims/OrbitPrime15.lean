import Std
import Std.Tactic

namespace OrbitPrime15

structure Profile where
  height : Nat
  orderExp : Nat
  deriving DecidableEq, Repr

def Dominates (x y : Profile) : Prop := x.height ≤ y.height ∧ y.orderExp ≤ x.orderExp

theorem dom_refl (x : Profile) : Dominates x x := ⟨Nat.le_refl _,Nat.le_refl _⟩

theorem dom_trans {x y z : Profile} (h : Dominates x y) (k : Dominates y z) :
    Dominates x z := ⟨Nat.le_trans h.1 k.1,Nat.le_trans k.2 h.2⟩

theorem dom_antisymm {x y : Profile} (h : Dominates x y) (k : Dominates y x) : x=y := by
  cases x; cases y
  simp [Dominates] at h k
  congr <;> omega

def Maximal (xs : List Profile) (x : Profile) : Prop :=
  x ∈ xs ∧ ∀ y ∈ xs, Dominates y x → y=x

def Covers (xs ys : List Profile) : Prop := ∀ y ∈ ys, ∃ x ∈ xs, Dominates x y

-- Mutual coordinate domination determines the irredundant antichain exactly.
theorem maximal_invariant {xs ys : List Profile} (xy : Covers xs ys) (yx : Covers ys xs)
    (x : Profile) : Maximal xs x ↔ Maximal ys x := by
  have one : ∀ (as bs : List Profile), Covers as bs → Covers bs as → Maximal as x → Maximal bs x := by
    intro as bs ab ba h
    obtain ⟨y,hy,yx⟩ := ba x h.1
    obtain ⟨z,hz,zy⟩ := ab y hy
    have zx := h.2 z hz (dom_trans zy yx)
    subst z
    have ex := dom_antisymm yx zy
    subst y
    refine ⟨hy, ?_⟩
    intro w hw wx
    obtain ⟨z,hz,zw⟩ := ab w hw
    have e := h.2 z hz (dom_trans zw wx)
    subst z
    exact dom_antisymm wx zw
  exact ⟨one xs ys xy yx,one ys xs yx xy⟩

-- Exact valuation condition for one cyclic-coordinate shear to remove another.
def transferHeight (srcExp srcOrd dstExp : Nat) : Nat :=
  srcExp-srcOrd+(dstExp-srcExp)

theorem transfer_iff_dominates {s t u v : Nat} (hu : u ≤ s) (hv : v ≤ t) :
    transferHeight s u t ≤ t-v ↔ Dominates ⟨s-u,u⟩ ⟨t-v,v⟩ := by
  simp only [transferHeight,Dominates]
  omega

def powerProfile (q : Nat) (x : Profile) : Profile := ⟨x.height+q,x.orderExp-q⟩

-- Multiplying by p^q preserves all dominance comparisons among survivors.
theorem power_dom_iff {q : Nat} {x y : Profile} (hx : q < x.orderExp) (hy : q < y.orderExp) :
    Dominates (powerProfile q x) (powerProfile q y) ↔ Dominates x y := by
  simp only [Dominates,powerProfile]
  omega

theorem survival_cutoff {u w t : Nat} (hw : w≤u) (ht : t≤u) :
    ¬ (u-t<w) ↔ t≤u-w := by omega

def Separated (a b c : Nat) : Prop := 2≤c ∧ c+2≤b ∧ b+2≤a

def high (a : Nat) : Profile := ⟨a-4,4⟩
def mid (b : Nat) : Profile := ⟨b-3,3⟩
def low (c : Nat) : Profile := ⟨c-2,2⟩

-- All three normalized cyclic coordinates are indispensable for separated
-- exponent levels. This is the unique order profile with cutoffs 2 and 1.
theorem triple_antichain {a b c : Nat} (h : Separated a b c) :
    ¬ Dominates (high a) (mid b) ∧ ¬ Dominates (mid b) (high a) ∧
    ¬ Dominates (high a) (low c) ∧ ¬ Dominates (low c) (high a) ∧
    ¬ Dominates (mid b) (low c) ∧ ¬ Dominates (low c) (mid b) := by
  unfold Separated at h
  simp only [Dominates,high,mid,low]
  omega

theorem cutoff_identifies_profile {u v w : Nat} (hu : u=4) (hv : v≤u) (hw : w≤u)
    (cutMid : u-v=1) (cutLow : u-w=2) : v=3 ∧ w=2 := by omega

-- Tail terms with valuations at least k+1 disappear after reducing mod p^(k+1).
def evalTerms (p : Nat) (ts : List (Nat × Nat)) : Nat :=
  ts.foldr (fun t rest => p^t.1*t.2+rest) 0

theorem tail_dvd (p k : Nat) (ts : List (Nat × Nat))
    (h : ∀ t ∈ ts, k≤t.1) : p^k ∣ evalTerms p ts := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    have ht : k≤t.1 := h t (List.mem_cons_self)
    have hr : ∀ t ∈ ts,k≤t.1 := fun t ht=>h t (List.mem_cons_of_mem _ ht)
    simp only [evalTerms,List.foldr_cons]
    exact Nat.dvd_add (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p ht) t.2) (ih hr)

theorem leading_eq {p n k A B : Nat} (hp : 0<p) (hk : k<n)
    (ts us : List (Nat × Nat)) (ht : ∀ t ∈ ts,k+1≤t.1) (hu : ∀ t ∈ us,k+1≤t.1)
    (eq : (p^k*A+evalTerms p ts)%p^n = (p^k*B+evalTerms p us)%p^n) : A%p=B%p := by
  have hdiv : p^(k+1) ∣ p^n := Nat.pow_dvd_pow p (by omega)
  have he := congrArg (fun z : Nat => z % p^(k+1)) eq
  simp only [Nat.mod_mod_of_dvd _ hdiv] at he
  have htz : evalTerms p ts % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) ts ht)
  have huz : evalTerms p us % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) us hu)
  have left : (p^k*A+evalTerms p ts)%p^(k+1) = (p^k*A)%p^(k+1) := by
    rw [Nat.add_mod,htz]
    simp
  have right : (p^k*B+evalTerms p us)%p^(k+1) = (p^k*B)%p^(k+1) := by
    rw [Nat.add_mod,huz]
    simp
  rw [left,right] at he
  rw [Nat.pow_succ, Nat.mul_mod_mul_left, Nat.mul_mod_mul_left] at he
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he

-- Cancellation by a residue with an explicit inverse. This is independent
-- of primality; the finite-field unit in the group argument provides inv.
theorem cancel_mod_unit {p x y unit inv : Nat} (hx : x<p) (hy : y<p)
    (hinv : (unit*inv)%p=1) (h : (x*unit)%p=(y*unit)%p) : x=y := by
  have h1 : (x*(unit*inv))%p=x := by
    rw [Nat.mul_mod, hinv, Nat.mul_one,Nat.mod_mod,Nat.mod_eq_of_lt hx]
  have h2 : (y*(unit*inv))%p=y := by
    rw [Nat.mul_mod, hinv, Nat.mul_one,Nat.mod_mod,Nat.mod_eq_of_lt hy]
  have h3 := congrArg (fun t : Nat => (t*inv)%p) h
  simp only [Nat.mod_mul_mod] at h3
  rw [Nat.mul_assoc,Nat.mul_assoc,h1,h2] at h3
  exact h3

-- Actual generator congruences for the separated triple. Columns of the
-- ambient map, with high->low arbitrary and low->high forced p-power
-- coefficients, are encoded by aa,ab,...,cc. The formula below is obtained
-- by applying such a homomorphism to
--   u=(p^(a-4),p^(b-3),p^(c-2)), v=(0,p^(b-2),lambda*p^(c-1)).
-- A,B,C,D are coefficients of the images in <u,v_mu>:
--   f(u)=A*u+B*v_mu and f(v_lambda)=p^2*C*u+D*v_mu.
-- The unused high equation for f(v) need not be assumed for this obstruction.
structure MatrixCoeffs where
  aa : Nat
  ab : Nat
  ac : Nat
  ba : Nat
  bb : Nat
  bc : Nat
  ca : Nat
  cb : Nat
  cc : Nat

def GeneratorCongruences (p a b c lam mu A B C D : Nat) (m : MatrixCoeffs) : Prop :=
  (p^(a-4)*m.aa + evalTerms p [(a-3,m.ab),(a-2,m.ac)])%p^a =
    (p^(a-4)*A + evalTerms p [])%p^a ∧
  (p^(b-3)*m.bb + evalTerms p [(a-4,m.ba),(b-2,m.bc)])%p^b =
    (p^(b-3)*A + evalTerms p [(b-2,B)])%p^b ∧
  (p^(c-2)*m.cc + evalTerms p [(a-4,m.ca),(b-3,m.cb)])%p^c =
    (p^(c-2)*A + evalTerms p [(c-1,mu*B)])%p^c ∧
  (p^(b-2)*m.bb + evalTerms p [(b-1,lam*m.bc)])%p^b =
    (p^(b-2)*D + evalTerms p [(b-1,C)])%p^b ∧
  (p^(c-1)*(lam*m.cc) + evalTerms p [(b-2,m.cb)])%p^c =
    (p^(c-1)*(mu*D) + evalTerms p [(c,C)])%p^c

-- These are the exact necessary leading-residue equalities. This proof
-- checks the modular congruences of generator images, rather than assuming
-- the residue equalities as additional axioms.
theorem generator_residues {p a b c lam mu A B C D : Nat} (hp : 0<p)
    (gap : Separated a b c) (m : MatrixCoeffs)
    (h : GeneratorCongruences p a b c lam mu A B C D m) :
    m.aa%p=A%p ∧ m.bb%p=A%p ∧ m.cc%p=A%p ∧ m.bb%p=D%p ∧
      (lam*m.cc)%p=(mu*D)%p := by
  unfold Separated at gap
  unfold GeneratorCongruences at h
  rcases h with ⟨h1,h2,h3,h4,h5⟩
  refine ⟨?_,?_,?_,?_,?_⟩
  · apply leading_eq hp (n:=a) (k:=a-4) (ts:=[(a-3,m.ab),(a-2,m.ac)]) (us:=[]) <;> try exact h1
    · omega
    · simp; omega
    · simp
  · apply leading_eq hp (n:=b) (k:=b-3) (ts:=[(a-4,m.ba),(b-2,m.bc)]) (us:=[(b-2,B)]) <;> try exact h2
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=c) (k:=c-2) (ts:=[(a-4,m.ca),(b-3,m.cb)]) (us:=[(c-1,mu*B)]) <;> try exact h3
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=b) (k:=b-2) (ts:=[(b-1,lam*m.bc)]) (us:=[(b-1,C)]) <;> try exact h4
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=c) (k:=c-1) (ts:=[(b-2,m.cb)]) (us:=[(c,C)]) <;> try exact h5
    · omega
    · simp; omega
    · simp; omega

-- Parameter rigidity: any actual automorphism carrying one member of the
-- Birkhoff family to another supplies these congruences and a unit cc.
theorem separated_parameter_rigidity {p a b c lam mu A B C D inv : Nat}
    (hp : 0<p) (gap : Separated a b c) (hl : lam<p) (hm : mu<p)
    (m : MatrixCoeffs) (unit : (m.cc*inv)%p=1)
    (h : GeneratorCongruences p a b c lam mu A B C D m) : lam=mu := by
  rcases generator_residues hp gap m h with ⟨_,bb,cc,bd,last⟩
  have same : D%p=m.cc%p := bd.symm.trans (bb.trans cc.symm)
  have eq : (lam*m.cc)%p=(mu*m.cc)%p := by
    calc
      (lam*m.cc)%p = (mu*D)%p := last
      _ = (mu*(D%p))%p := (Nat.mul_mod_mod _ _ _).symm
      _ = (mu*(m.cc%p))%p := by rw [same]
      _ = (mu*m.cc)%p := Nat.mul_mod_mod _ _ _
  exact cancel_mod_unit hl hm unit eq

#print axioms maximal_invariant
#print axioms transfer_iff_dominates
#print axioms power_dom_iff
#print axioms survival_cutoff
#print axioms triple_antichain
#print axioms cutoff_identifies_profile
#print axioms leading_eq
#print axioms generator_residues
#print axioms separated_parameter_rigidity
end OrbitPrime15
