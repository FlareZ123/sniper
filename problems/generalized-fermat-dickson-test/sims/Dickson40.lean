import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-! Independent review of MO 311457, Agent 40.
The literal finite source assertion, integer recurrence, explicit family
congruence, progression compositeness and odd-index valuation factor are
kernel-checked. Finite-field cyclicity, Hensel and reciprocity arguments
for the general spectrum remain analytic in the companion manuscript. -/

namespace Dickson40

/-- Congruence of actual integer residues, with no axioms about a quotient ring. -/
def Cong (n a b : Int) : Prop := a % n = b % n

theorem Cong.refl (n a : Int) : Cong n a a := rfl

theorem Cong.symm {n a b : Int} (h : Cong n a b) : Cong n b a := Eq.symm h

theorem Cong.trans {n a b c : Int} (h : Cong n a b) (g : Cong n b c) : Cong n a c := Eq.trans h g

theorem Cong.add {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a+c) (b+d) := by
  unfold Cong at *
  calc
    (a+c)%n = (a%n+c%n)%n := Int.add_emod ..
    _ = (b%n+d%n)%n := by rw [h,g]
    _ = (b+d)%n := (Int.add_emod ..).symm

theorem Cong.sub {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a-c) (b-d) := by
  unfold Cong at *
  calc
    (a-c)%n = (a%n-c%n)%n := Int.sub_emod ..
    _ = (b%n-d%n)%n := by rw [h,g]
    _ = (b-d)%n := (Int.sub_emod ..).symm

theorem Cong.mul {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a*c) (b*d) := by
  unfold Cong at *
  calc
    (a*c)%n = (a%n*(c%n))%n := Int.mul_emod ..
    _ = (b%n*(d%n))%n := by rw [h,g]
    _ = (b*d)%n := (Int.mul_emod ..).symm

theorem Cong.pow {n a b : Int} (h : Cong n a b) (k : Nat) : Cong n (a^k) (b^k) := by
  induction k with
  | zero => simp [Cong]
  | succ k ih => simpa only [Int.pow_succ] using Cong.mul ih h

theorem Cong.of_multiple {n a b k : Int} (h : a-b=n*k) : Cong n a b := by
  unfold Cong
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  rw [h]
  exact Int.emod_eq_zero_of_dvd ⟨k,rfl⟩

theorem Cong.residue (n a : Int) : Cong n (a%n) a := by simp [Cong]

/-- Exact integral Dickson recurrence; D_0=2, D_1=a, D_(j+2)=a D_(j+1)-D_j. -/
def dpair (a : Int) : Nat → Int × Int
  | 0 => (2,a)
  | k+1 => let (u,v) := dpair a k; (v,a*v-u)

def dick (a : Int) (k : Nat) : Int := (dpair a k).1

/-- The recurrence with reduction after each multiplication, as in the actual test. -/
def mpair (n a : Int) : Nat → Int × Int
  | 0 => (2%n,a%n)
  | k+1 => let (u,v) := mpair n a k; (v,(a*v-u)%n)

def mdick (n a : Int) (k : Nat) : Int := (mpair n a k).1

theorem dpair_cong {n a b : Int} (h : Cong n a b) (k : Nat) :
    Cong n (dpair a k).1 (dpair b k).1 ∧ Cong n (dpair a k).2 (dpair b k).2 := by
  induction k with
  | zero => exact ⟨Cong.refl n 2,h⟩
  | succ k ih =>
    change Cong n (dpair a k).2 (dpair b k).2 ∧
      Cong n (a*(dpair a k).2-(dpair a k).1) (b*(dpair b k).2-(dpair b k).1)
    exact ⟨ih.2,Cong.sub (Cong.mul h ih.2) ih.1⟩

theorem mpair_correct (n a : Int) (k : Nat) :
    Cong n (mpair n a k).1 (dpair a k).1 ∧ Cong n (mpair n a k).2 (dpair a k).2 := by
  induction k with
  | zero => exact ⟨Cong.residue n 2,Cong.residue n a⟩
  | succ k ih =>
    change Cong n (mpair n a k).2 (dpair a k).2 ∧
      Cong n ((a*(mpair n a k).2-(mpair n a k).1)%n) (a*(dpair a k).2-(dpair a k).1)
    exact ⟨ih.2,Cong.trans (Cong.residue ..) (Cong.sub (Cong.mul (Cong.refl n a) ih.2) ih.1)⟩

theorem trace_recurrence {n a z w : Int} (ha : Cong n a (z+w)) (hzw : Cong n (z*w) 1) (k : Nat) :
    Cong n (dpair a k).1 (z^k+w^k) ∧ Cong n (dpair a k).2 (z^(k+1)+w^(k+1)) := by
  induction k with
  | zero => simpa [dpair,Int.pow_succ] using And.intro (Cong.refl n 2) ha
  | succ k ih =>
    change Cong n (dpair a k).2 (z^(k+1)+w^(k+1)) ∧
      Cong n (a*(dpair a k).2-(dpair a k).1) (z^(k+2)+w^(k+2))
    refine ⟨ih.2,Cong.trans (Cong.sub (Cong.mul ha ih.2) ih.1) ?_⟩
    have he : (z+w)*(z^(k+1)+w^(k+1))-(z^k+w^k) =
        (z^(k+2)+w^(k+2))+(z*w*(z^k+w^k)-(z^k+w^k)) := by
      rw [show k+2=k+1+1 by omega,Int.pow_succ z (k+1),Int.pow_succ w (k+1),Int.pow_succ z k,Int.pow_succ w k]
      grind
    rw [he]
    have hz : Cong n (z*w*(z^k+w^k)) (1*(z^k+w^k)) := Cong.mul hzw (Cong.refl ..)
    have hzero : Cong n (z*w*(z^k+w^k)-(z^k+w^k)) 0 := by
      simpa using Cong.sub hz (Cong.refl n (z^k+w^k))
    simpa using Cong.add (Cong.refl n (z^(k+2)+w^(k+2))) hzero

theorem trace_mod {n a z w : Int} (ha : Cong n a (z+w)) (hzw : Cong n (z*w) 1) (k : Nat) :
    Cong n (mdick n a k) (z^k+w^k) :=
  Cong.trans (mpair_correct n a k).1 (trace_recurrence ha hzw k).1

theorem trace_comp {n a z w : Int} (ha : Cong n a (z+w)) (hzw : Cong n (z*w) 1) (k l : Nat) :
    Cong n (mdick n (mdick n a k) l) (z^(k*l)+w^(k*l)) := by
  have hunit : Cong n (z^k*w^k) 1 := by
    simpa only [Int.mul_pow,Int.one_pow] using Cong.pow hzw k
  have h := trace_mod (trace_mod ha hzw k) hunit l
  simpa only [Int.pow_mul] using h

/-- Explicit b=2c^2 family; positive polynomial starting value a=z+w. -/
def base (c : Int) : Int := 2*c^2
def modulus (c : Int) : Int := (base c)^4+1
def zroot (c : Int) : Int := c*((base c)^3-base c)
def wroot (c : Int) : Int := c*((base c)^2-1)
def start (c : Int) : Int := c*(base c-1)*(base c+1)^2

theorem root_sum (c : Int) : start c = zroot c+wroot c := by
  unfold start zroot wroot base
  grind

theorem root_product (c : Int) : Cong (modulus c) (zroot c*wroot c) 1 := by
  apply Cong.of_multiple (k:=2*c^4-1)
  simp only [modulus, zroot, wroot, base]
  grind

theorem root_square (c : Int) : Cong (modulus c) (zroot c^2) (base c) := by
  apply Cong.of_multiple (k:=2*c^2*(2*c^4-1))
  simp only [modulus, zroot, base]
  grind

theorem root_fourth_neg (c : Int) : Cong (modulus c) (wroot c^4) (-(base c)^2) := by
  apply Cong.of_multiple (k:=c^4*(16*c^8-16*c^4+5))
  simp only [modulus, wroot, base]
  grind

/-- If two integer residues are opposite, every odd common power is opposite. -/
theorem odd_power_cancel {n z w x : Int} (hz : Cong n z x) (hw : Cong n w (-x)) (j : Nat) :
    Cong n (z^(2*j+1)+w^(2*j+1)) 0 := by
  have h := Cong.add (Cong.pow hz (2*j+1)) (Cong.pow hw (2*j+1))
  have he : x^(2*j+1)+(-x)^(2*j+1)=0 := by
    rw [Int.pow_add,Int.pow_add,Int.pow_mul,Int.pow_mul]
    simp [Int.pow_succ]
    grind
  simpa only [he] using h

theorem mpair_reduced (n a : Int) (k : Nat) :
    (mpair n a k).1%n=(mpair n a k).1 ∧ (mpair n a k).2%n=(mpair n a k).2 := by
  induction k with
  | zero => simp [mpair]
  | succ k ih =>
    change (mpair n a k).2%n=(mpair n a k).2 ∧
      ((a*(mpair n a k).2-(mpair n a k).1)%n)%n=(a*(mpair n a k).2-(mpair n a k).1)%n
    exact ⟨ih.2,Int.emod_emod ..⟩

theorem extend_trace {n s z w : Int} {k : Nat} (hs : Cong n s (z^k+w^k))
    (hzw : Cong n (z*w) 1) (l : Nat) :
    Cong n (mdick n s l) (z^(k*l)+w^(k*l)) := by
  have hu : Cong n (z^k*w^k) 1 := by
    simpa only [Int.mul_pow,Int.one_pow] using Cong.pow hzw k
  simpa only [Int.pow_mul] using trace_mod hs hu l

/-- The actual source indices b/2,b/2,b,b for n=2. -/
def baseNat (c : Nat) : Nat := 2*c^2
def S0 (c : Nat) : Int := mdick (modulus c) (mdick (modulus c) (start c) (baseNat c/2)) (baseNat c/2)
def S1 (c : Nat) : Int := mdick (modulus c) (S0 c) (baseNat c)
def S2 (c : Nat) : Int := mdick (modulus c) (S1 c) (baseNat c)

theorem source_family_zero (c : Nat) (hc : c%2=1) : S2 c=0 := by
  let n := modulus c
  let z := zroot c
  let w := wroot c
  let a := start c
  have ha : Cong n a (z+w) := by rw [show a=z+w from root_sum c]; exact Cong.refl ..
  have hzw : Cong n (z*w) 1 := root_product c
  have h0 := trace_comp ha hzw (baseNat c/2) (baseNat c/2)
  have h1 := extend_trace h0 hzw (baseNat c)
  have h2 := extend_trace h1 hzw (baseNat c)
  have hk : baseNat c/2 * (baseNat c/2) * baseNat c * baseNat c=4*c^8 := by
    simp only [baseNat, Nat.mul_div_cancel_left _ (by decide : 0<2)]
    grind
  rw [hk] at h2
  have hz4 : Cong n (z^4) ((base c)^2) := by
    have h := Cong.pow (root_square c) 2
    simpa only [←Int.pow_mul] using h
  have hw4 : Cong n (w^4) (-(base c)^2) := root_fourth_neg c
  have hc8 : c^8%2=1 := by rw [Nat.pow_mod,hc]
  let j := c^8/2
  have hj : c^8=2*j+1 := by dsimp [j]; omega
  have hf := odd_power_cancel hz4 hw4 j
  rw [←Int.pow_mul,←Int.pow_mul,←hj] at hf
  have hzero : Cong n (S2 c) 0 := Cong.trans h2 hf
  unfold Cong at hzero
  have hred : S2 c%n=S2 c := (mpair_reduced (modulus c) (S1 c) (baseNat c)).1
  rw [hred,Int.zero_emod] at hzero
  exact hzero

/-- All c=3+226k give odd c, positive admissible indices, and a fixed divisor 113. -/
theorem progression_factor (k : Nat) : Cong 113 (modulus (3+226*k : Nat)) 0 := by
  have hc : Cong 113 ((3+226*k : Nat):Int) 3 := by
    apply Cong.of_multiple (k:=2*(k:Int))
    simp
    grind
  have hb : Cong 113 (base (3+226*k : Nat)) (base 3) := by
    unfold base
    exact Cong.mul (Cong.refl ..) (Cong.pow hc 2)
  have hm := Cong.add (Cong.pow hb 4) (Cong.refl 113 1)
  exact Cong.trans hm (by unfold Cong; decide : Cong 113 (modulus 3) 0)

/-- Constant and linear terms, with exact integer quotients. -/
theorem low_terms (x : Int) (r : Nat) :
    ∃ u v : Int, (dpair x (2*r)).1=2*(-1)^r+x^2*u ∧
      (dpair x (2*r)).2=(2*(r:Int)+1)*(-1)^r*x+x^3*v := by
  induction r with
  | zero => exact ⟨0,0,by simp [dpair],by simp [dpair]⟩
  | succ r ih =>
    obtain ⟨u,v,hu,hv⟩ := ih
    let uu := (2*(r:Int)+1)*(-1)^r+x^2*v-u
    let vv := uu-v
    refine ⟨uu,vv,?_ ,?_⟩
    · rw [show 2*(r+1)=2*r+1+1 by omega]
      change x*(dpair x (2*r)).2-(dpair x (2*r)).1=2*(-1)^(r+1)+x^2*uu
      rw [hu,hv,Int.pow_succ]
      dsimp [uu]
      grind
    · rw [show 2*(r+1)=2*r+1+1 by omega]
      change x*(x*(dpair x (2*r)).2-(dpair x (2*r)).1)-(dpair x (2*r)).2=
        (2*((r+1:Nat):Int)+1)*(-1)^(r+1)*x+x^3*vv
      rw [hu,hv,Int.pow_succ]
      dsimp [uu,vv]
      grind

/-- The factor left after dividing D_q(q*y) by q^2*y is a signed unit mod q.
No primality hypothesis is needed for this identity itself. -/
theorem odd_index_lift (q : Nat) (hq : q%2=1) (y : Int) :
    ∃ t : Int, dick ((q:Int)*y) q=(q:Int)*((q:Int)*y)*t ∧
      Cong q t ((-1)^(q/2)) := by
  let r := q/2
  have hr : q=2*r+1 := by dsimp [r]; omega
  obtain ⟨u,v,hu,hv⟩ := low_terms ((q:Int)*y) r
  let t := (-1)^r+(q:Int)*y^2*v
  refine ⟨t,?_ ,?_⟩
  · have hh : dick ((q:Int)*y) q=(2*(r:Int)+1)*(-1)^r*((q:Int)*y)+((q:Int)*y)^3*v := by
      calc
        dick ((q:Int)*y) q = dick ((q:Int)*y) (2*r+1) := congrArg (dick ((q:Int)*y)) hr
        _ = _ := hv
    rw [hh]
    have hcast : (q:Int)=2*(r:Int)+1 := by omega
    dsimp [t]
    grind
  · apply Cong.of_multiple (k:=y^2*v)
    dsimp [t,r]
    grind

/-- Finite bounded divisor definition of primality, logically equivalent to the usual one. -/
def Prime (p : Nat) : Prop := 1<p ∧ ∀ d : Fin p, 2≤d.val → p%d.val≠0
instance (p : Nat) : Decidable (Prime p) := inferInstanceAs (Decidable (_ ∧ _))

/-- Square-based definition of the Legendre sign (used only for prime p). -/
def legendre (a : Int) (p : Nat) : Int :=
  if a%(p:Int)=0 then 0 else
    if (List.range p).any (fun x => ((x*x:Nat):Int)%(p:Int)==a%(p:Int)) then 1 else -1

def jacobiFactors (a : Int) (fs : List Nat) : Int := (fs.map (legendre a)).prod

def admissible (N : Nat) (a : Int) : Prop := ∃ fs : List Nat,
  fs.prod=N ∧ (∀ p ∈ fs, Prime p) ∧ jacobiFactors (a-2) fs=(-1) ∧ jacobiFactors (a+2) fs=(-1)

def sourceN (b n : Nat) : Nat := b^(2^n)+1

def sourceS0 (b n : Nat) (a : Int) : Int :=
  mdick (sourceN b n) (mdick (sourceN b n) a (b/2)) (b/2)

def sourceIter (b n : Nat) (a : Int) : Nat → Int
  | 0 => sourceS0 b n a
  | t+1 => mdick (sourceN b n) (sourceIter b n a t) b

def sourceFinal (b n : Nat) (a : Int) : Int := sourceIter b n a (2^n-2)

/-- The precise MO 311457 universal assertion, with Jacobi signs defined from prime factors. -/
def sourceClaim : Prop := ∀ (b n : Nat) (a : Int),
  0<b → b%2=0 → 2≤n → 2<a → admissible (sourceN b n) a →
  (Prime (sourceN b n) ↔ sourceFinal b n a=0)

theorem witness_admissible : admissible (sourceN 18 2) 7579 := by
  refine ⟨[113,929],by decide,?_,by decide,by decide⟩
  intro p hp
  simp at hp
  rcases hp with h|h <;> subst p <;> decide

theorem witness_not_prime : ¬Prime (sourceN 18 2) := by
  intro h
  have hdiv := h.2 ⟨113,by decide⟩ (by decide)
  exact hdiv (by decide)

theorem witness_literal_recurrence : sourceS0 18 2 7579=7579 ∧
    sourceIter 18 2 7579 1=18820 ∧ sourceFinal 18 2 7579=0 := by decide

theorem source_false : ¬sourceClaim := by
  intro h
  have hprime := (h 18 2 7579 (by decide) (by decide) (by decide) (by decide) witness_admissible).2 witness_literal_recurrence.2.2
  exact witness_not_prime hprime

theorem source_modulus_eq (c : Nat) : (sourceN (baseNat c) 2 : Int)=modulus c := by
  simp [sourceN,baseNat,modulus,base,Int.natCast_add,Int.natCast_mul,Int.natCast_pow]

theorem source_family_literal (c : Nat) (hc : c%2=1) : sourceFinal (baseNat c) 2 (start c)=0 := by
  unfold sourceFinal
  change mdick (sourceN (baseNat c) 2)
    (mdick (sourceN (baseNat c) 2)
      (mdick (sourceN (baseNat c) 2) (mdick (sourceN (baseNat c) 2) (start c) (baseNat c/2)) (baseNat c/2)) (baseNat c)) (baseNat c)=0
  simp only [source_modulus_eq]
  exact source_family_zero c hc

theorem progression_modulus_gt (k : Nat) : 113 < modulus (3+226*k:Nat) := by
  let c := 3+226*k
  have h : 3≤c := by dsimp [c]; omega
  have hp := Nat.pow_le_pow_left h 8
  have he : modulus (c:Int) = (16*(c^8)+1:Nat) := by
    simp only [modulus,base,Int.natCast_add,Int.natCast_mul,Int.natCast_pow]
    grind
  change 113<modulus (c:Int)
  rw [he]
  omega

theorem progression_not_prime (k : Nat) : ¬Prime (sourceN (baseNat (3+226*k)) 2) := by
  let c := 3+226*k
  intro h
  have hgt : 113<sourceN (baseNat c) 2 := by
    have he := progression_modulus_gt k
    change 113<modulus (c:Int) at he
    rw [←source_modulus_eq c] at he
    omega
  have hdiv : sourceN (baseNat c) 2 %113=0 := by
    have hh := progression_factor k
    change modulus (c:Int)%113=0 at hh
    rw [←source_modulus_eq c] at hh
    omega
  exact h.2 ⟨113,hgt⟩ (by change 2 ≤ 113; decide) hdiv

#print axioms trace_recurrence
#print axioms trace_comp
#print axioms root_sum
#print axioms root_product
#print axioms root_square
#print axioms root_fourth_neg
#print axioms odd_power_cancel
#print axioms source_family_zero
#print axioms progression_factor
#print axioms low_terms
#print axioms odd_index_lift
#print axioms witness_admissible
#print axioms witness_not_prime
#print axioms witness_literal_recurrence
#print axioms source_false
#print axioms source_family_literal
#print axioms progression_not_prime

end Dickson40
