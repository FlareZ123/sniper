import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RainbowBouquet106

-- A difference triple is primitive exactly when its only nonnegative
-- common integer divisor is one. No bound on profile entries is imposed.
def R (x y z : Int) : Prop := ∀ d : Nat, (d:Int) ∣ x → (d:Int) ∣ y → (d:Int) ∣ z → d=1

theorem oddSmall {d : Nat} {n : Int} (hodd : n%2=1)
    (hn : (d:Int) ∣ n) (h4 : (d:Int) ∣ (4:Int)) : d=1 := by
  have hd : d ∣ 4 := by simpa using Int.natAbs_dvd_natAbs.mpr h4
  have hle := Nat.le_of_dvd (by decide : 0<4) hd
  have cases : d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by
    have hne : d≠0 := by intro h; subst d; simp at hd
    omega
  rcases cases with h|h|h|h
  · exact h
  · subst d; rw [Int.dvd_iff_emod_eq_zero] at hn; omega
  · subst d; contradiction
  · subst d; rw [Int.dvd_iff_emod_eq_zero] at hn; omega

theorem oddTwo {d : Nat} {n : Int} (ho : n%2=1) (hn : (d:Int) ∣ n)
    (h2 : (d:Int) ∣ (2:Int)) : d=1 := by
  have h4 : (d:Int) ∣ (4:Int) := by simpa using Int.dvd_add h2 h2
  exact oddSmall ho hn h4

theorem Rgcd (x y z : Int) : R x y z ↔ Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs)=1 := by
  constructor
  · intro h
    let d := Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs)
    have hx : d ∣ x.natAbs := Nat.gcd_dvd_left _ _
    have hy : d ∣ y.natAbs := Nat.dvd_trans (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _)
    have hz : d ∣ z.natAbs := Nat.dvd_trans (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_right _ _)
    apply h d <;> apply Int.natAbs_dvd_natAbs.mp <;> simpa
  · intro h d hx hy hz
    have hX : d ∣ x.natAbs := by simpa using Int.natAbs_dvd_natAbs.mpr hx
    have hY : d ∣ y.natAbs := by simpa using Int.natAbs_dvd_natAbs.mpr hy
    have hZ : d ∣ z.natAbs := by simpa using Int.natAbs_dvd_natAbs.mpr hz
    have hg := Nat.dvd_gcd hX (Nat.dvd_gcd hY hZ)
    rw [h] at hg
    exact Nat.dvd_one.mp hg

theorem swap12 {x y z : Int} : R x y z → R y x z := by intro h d hy hx hz; exact h d hx hy hz
theorem swap23 {x y z : Int} : R x y z → R x z y := by intro h d hx hz hy; exact h d hx hy hz

theorem twoEven (a b : Nat) : R (-(b:Int)) a ((a:Int)-b) ↔ Nat.gcd a b=1 := by
  constructor
  · intro h
    let d := Nat.gcd a b
    have ha : (d:Int) ∣ (a:Int) := by exact_mod_cast Nat.gcd_dvd_left a b
    have hb : (d:Int) ∣ (b:Int) := by exact_mod_cast Nat.gcd_dvd_right a b
    exact h d (Int.dvd_neg.mpr hb) ha (Int.dvd_sub ha hb)
  · intro h d hb ha _
    have hA : d ∣ a := by exact_mod_cast ha
    have hB : d ∣ b := by exact_mod_cast Int.dvd_neg.mp hb
    have hh := Nat.dvd_gcd hA hB
    rw [h] at hh
    exact Nat.dvd_one.mp hh

-- (2,t,t) against any odd multiple of a pair vector; in particular this
-- supplies all neighbor tests for a zero hub with a small coordinate two.
theorem pairSafe (t w : Int) (ht : t%2=0) (hw : w%2=1) :
    R 2 (t-w) (t-w) ∧ R (2-w) t (t-w) := by
  constructor
  · intro d hd h _
    exact oddTwo (by omega : (t-w)%2=1) h hd
  · intro d h1 h2 h3
    have hW : (d:Int) ∣ w := by simpa only [show t-(t-w)=w by omega] using Int.dvd_sub h2 h3
    have hD : (d:Int) ∣ (2:Int) := by simpa only [show 2-w+w=2 by omega] using Int.dvd_add h1 hW
    exact oddTwo hw hW hD

-- An even zero bouquet, subtracting the odd neighbor's two equal core
-- ports, gives (2,t-2,t). Only omission of the core color is excluded.
theorem evenZeroOdd (t w : Int) (ht : t%2=0) (hw : w%2=1) :
    R 2 (t-2-w) (t-w) ∧ R (2-w) (t-2-w) t := by
  constructor
  · intro d h2 h _; exact oddTwo (by omega : (t-2-w)%2=1) h h2
  · intro d h1 h2 h3
    have hh : (d:Int) ∣ t-4 := by
      have h := Int.dvd_sub h2 h1
      simpa only [show t-2-w-(2-w)=t-4 by omega] using h
    have h4 : (d:Int) ∣ (4:Int) := by
      have h := Int.dvd_sub h3 hh
      simpa only [show t-(t-4)=4 by omega] using h
    exact oddSmall (by omega : (2-w)%2=1) h1 h4

-- Odd zero bouquet with equal core ports: (4,t,t), t=m-1 even.
-- An even nonzero neighbor never omits the shared core color.
theorem fourSafe (t w : Int) (ht : t%2=0) (hw : w%2=1) :
    R (4-w) t (t-w) ∧ R 4 (t-1) (t-1) ∧ R 3 (t-1) t := by
  constructor
  · intro d h1 h2 h3
    have hW : (d:Int) ∣ w := by simpa only [show t-(t-w)=w by omega] using Int.dvd_sub h2 h3
    have h4 : (d:Int) ∣ (4:Int) := by simpa only [show 4-w+w=4 by omega] using Int.dvd_add h1 hW
    exact oddSmall hw hW h4
  constructor
  · intro d h4 h _; exact oddSmall (by omega : (t-1)%2=1) h h4
  · intro d _ h1 h2
    have h : (d:Int) ∣ (1:Int) := by simpa only [show t-(t-1)=1 by omega] using Int.dvd_sub h2 h1
    have hn : d ∣ 1 := by exact_mod_cast h
    exact Nat.dvd_one.mp hn

-- Odd zero with unequal core ports: (2,t,t+2) against even nonzero
-- neighbors is safe unless their omitted color is the middle coordinate.
theorem oddZeroEven (t w : Int) (ht : t%2=0) (hw : w%2=1) :
    R 2 (t-w) (t+2-w) ∧ R (2-w) (t-w) (t+2) := by
  constructor
  · intro d h2 h _; exact oddTwo (by omega : (t-w)%2=1) h h2
  · intro d h1 h2 h3
    have hh : (d:Int) ∣ t-2 := by
      have h := Int.dvd_sub h2 h1
      simpa only [show t-w-(2-w)=t-2 by omega] using h
    have h4 : (d:Int) ∣ (4:Int) := by
      have h := Int.dvd_sub h3 hh
      simpa only [show t+2-(t-2)=4 by omega] using h
    exact oddSmall (by omega : (2-w)%2=1) h1 h4

-- The other odd neighbor when the high coordinate follows one of the
-- two unequal ports: only its omission of the high color is excluded.
theorem oddZeroOdd (t w : Int) (ht : t%2=0) (hw : w%2=1) :
    R 2 (t-2-w) (t+2-w) ∧ R (2-w) (t-2) (t+2-w) := by
  constructor
  · intro d h2 h _; exact oddTwo (by omega : (t-2-w)%2=1) h h2
  · intro d h1 h2 h3
    have hh : (d:Int) ∣ t := by
      have h := Int.dvd_sub h3 h1
      simpa only [show t+2-w-(2-w)=t by omega] using h
    have h2' : (d:Int) ∣ (2:Int) := by
      have h := Int.dvd_sub hh h2
      simpa only [show t-(t-2)=2 by omega] using h
    exact oddTwo (by omega : (2-w)%2=1) h1 h2'

-- Different bouquet parity: the identical core edge is present at the
-- even hub, and occurs twice at the odd hub. Distinct missing colors
-- therefore guarantee an invariant two and an odd coordinate.
theorem crossParity (e o : Int) (ho : o%2=1) :
    R (-o) (e-2) (e-o) ∧ R (-o) (e-o-2) e := by
  constructor
  · intro d h1 h2 h3
    have hO := Int.dvd_neg.mp h1
    have hE : (d:Int) ∣ e := by
      have h := Int.dvd_add h3 hO
      simpa only [show e-o+o=e by omega] using h
    have hD : (d:Int) ∣ (2:Int) := by
      have h := Int.dvd_sub hE h2
      simpa only [show e-(e-2)=2 by omega] using h
    exact oddTwo ho hO hD
  · intro d h1 h2 h3
    have hO := Int.dvd_neg.mp h1
    have hh : (d:Int) ∣ e-o := by simpa using Int.dvd_sub h3 hO
    have hD : (d:Int) ∣ (2:Int) := by
      have h := Int.dvd_sub hh h2
      simpa only [show e-o-(e-o-2)=2 by omega] using h
    exact oddTwo ho hO hD

-- Nonzero even parity codes force a unique omission color. The omission
-- support O is a nonempty three-bit mask. Every realized omission i creates
-- two neighbors with pair parity codes other than i.
def bit (x : Fin 8) (i : Fin 3) : Bool := (x.val / 2^i.val)%2=1
def pair (i : Fin 3) : Fin 8 := Fin.ofNat 8 (7-2^i.val)
def evenCode (x : Fin 8) : Prop := x=0 ∨ x=3 ∨ x=5 ∨ x=6

theorem codePair : ∀ p : Fin 8, evenCode p → p≠0 → ∃ i : Fin 3, p=pair i := by
  unfold evenCode
  decide

theorem supportBit : ∀ O : Fin 8, O≠0 → ∃ i : Fin 3, bit O i=true := by decide

theorem parityUniform : ∀ p O : Fin 8, evenCode p → p≠0 → O≠0 →
    (∀ i j : Fin 3, bit O i=true → i≠j → p≠pair j) →
    ∃ i : Fin 3, p=pair i ∧ bit O i=true ∧ ∀ j : Fin 3, bit O j=true → j=i := by
  intro p O he hp hO h
  obtain ⟨i,hi⟩ := codePair p he hp
  have unique : ∀ j : Fin 3, bit O j=true → j=i := by
    intro j hj
    by_cases hn : j=i
    · exact hn
    · exfalso
      exact h j i hj hn hi
  obtain ⟨j,hj⟩ := supportBit O hO
  exact ⟨i,hi,(unique j hj) ▸ hj,unique⟩

def coreCode (a b : Fin 3) : Fin 8 := Fin.ofNat 8 ((2^a.val) ^^^ (2^b.val))
def xor (x y : Fin 8) : Fin 8 := Fin.ofNat 8 (x.val ^^^ y.val)

theorem uniformCore : ∀ (a b i : Fin 3) (odd : Bool),
    xor (coreCode a b) (if odd then pair i else 0)=pair i →
    (if odd then a=b else a≠b ∧ a≠i ∧ b≠i) := by decide

-- Literal feasibility of omission counts, using q0+q1+q2=2.
theorem evenZeroFeasible (m q1 q2 : Nat) (hm : 2≤m) (hq : q1+q2=2) :
    (m-2)+q1+q2=m ∧ m-(m-2)=2 ∧ m+q1-q1=m ∧ m+q2-q2=m := by omega

theorem oddSameFeasible (m : Nat) (hm : 3≤m) :
    (m-2)+1+1=m ∧ m+2-(m-2)=4 ∧ m-1+1=m := by omega

theorem oddMixedFeasible (m q1 q2 : Nat) (hm : 3≤m) (hq : q1+q2=1) :
    (m+q1-2)+(q2+1)=m ∧ m+q1-(m+q1-2)=2 ∧
    m+q2-(q2+1)=m-1 := by omega

#print axioms Rgcd
#print axioms twoEven
#print axioms pairSafe
#print axioms evenZeroOdd
#print axioms fourSafe
#print axioms oddZeroEven
#print axioms oddZeroOdd
#print axioms crossParity
#print axioms parityUniform
#print axioms uniformCore
#print axioms evenZeroFeasible
#print axioms oddSameFeasible
#print axioms oddMixedFeasible
end RainbowBouquet106
