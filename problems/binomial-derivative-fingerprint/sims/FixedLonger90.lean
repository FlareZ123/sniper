import Fingerprint90

namespace Fingerprint90

-- Exact disjoint-block identity derived from the actual Pascal coefficients.
theorem disjoint_block_identity (k l t h : Nat) :
    pairChoose k (l+t+h) * rise l (t+h) =
      pairChoose (k+t) l * (rise (l+k+t) h * rise k t) := by
  have a := pairChoose_factorial k (l+t+h)
  have b := pairChoose_factorial (k+t) l
  have e : l+t+h = l+(t+h) := by omega
  rw [e,fac_add l (t+h)] at a
  have f : k+(l+(t+h))=(k+t+l)+h := by omega
  rw [f,fac_add (k+t+l) h,←b,fac_add k t] at a
  have g : k+t+l=l+k+t := by omega
  rw [g] at a
  have eq : (fac k*fac l)*(pairChoose k (l+t+h)*rise l (t+h)) =
      (fac k*fac l)*(pairChoose (k+t) l*(rise (l+k+t) h*rise k t)) := by
    rw [e]
    calc
      _ = pairChoose k (l+(t+h))*fac k*(fac l*rise l (t+h)) := by ac_rfl
      _ = _ := by rw [a]; ac_rfl
  exact Nat.mul_left_cancel (Nat.mul_pos (rise_pos 0 k) (rise_pos 0 l)) eq

theorem disjoint_block_iff (k l t h : Nat) :
    pairChoose k (l+t+h) = pairChoose (k+t) l ↔
      rise l (t+h) = rise (l+k+t) h * rise k t := by
  have z := disjoint_block_identity k l t h
  constructor
  · intro eq
    rw [eq] at z
    exact Nat.mul_left_cancel (pairChoose_pos (k+t) l) z
  · intro eq
    rw [eq] at z
    exact Nat.mul_right_cancel (Nat.mul_pos (rise_pos (l+k+t) h) (rise_pos k t)) z

-- Usual elementary prime predicate, in Std rather than Mathlib.
def IsPrime (p : Nat) : Prop := 1 < p ∧ ∀ d : Nat, d ∣ p → d=1 ∨ d=p

theorem prime_dvd_mul {p u v : Nat} (hp : IsPrime p) (h : p ∣ u*v) : p ∣ u ∨ p ∣ v := by
  obtain ⟨a,b,ha,hb,hab⟩ := Nat.dvd_mul.mp h
  have ap : a ∣ p := by
    rw [←hab]
    exact Nat.dvd_mul_right a b
  rcases hp.2 a ap with eq | eq
  · rw [eq,Nat.one_mul] at hab
    exact Or.inr (by simpa only [hab] using hb)
  · exact Or.inl (by simpa only [eq] using ha)

theorem prime_dvd_rise {p a n : Nat} (hp : IsPrime p) (h : p ∣ rise a n) :
    ∃ i : Nat, 1 ≤ i ∧ i ≤ n ∧ p ∣ a+i := by
  induction n with
  | zero =>
    rw [rise] at h
    have e := Nat.le_of_dvd (by decide : 0<1) h
    have hpp := hp.1
    omega
  | succ n ih =>
    rw [rise] at h
    rcases prime_dvd_mul hp h with hh | hh
    · obtain ⟨i,hi,hin,hdiv⟩ := ih hh
      exact ⟨i,hi,by omega,hdiv⟩
    · exact ⟨n+1,by omega,by omega,by simpa only [Nat.add_assoc] using hh⟩

theorem dvd_rise_of_dvd_term {p a n i : Nat} (hi : 1 ≤ i) (hin : i ≤ n) (hdiv : p ∣ a+i) :
    p ∣ rise a n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [rise]
    by_cases h : i ≤ n
    · exact Nat.dvd_trans (ih h) (Nat.dvd_mul_right _ _)
    · have eq : i=n+1 := by omega
      rw [eq] at hdiv
      exact Nat.dvd_trans (by simpa only [Nat.add_assoc] using hdiv) (Nat.dvd_mul_left _ _)

-- Every prime divisor of the low block is <= k+t+h-1.
-- The high and low blocks are disjoint when h<=k.
theorem low_block_smooth (k l t h p : Nat) (hh : 1 ≤ h) (hk : h ≤ k)
    (hp : IsPrime p) (eq : pairChoose k (l+t+h)=pairChoose (k+t) l)
    (hd : p ∣ rise l (t+h)) : p ≤ k+t+h-1 := by
  obtain ⟨i,hi,hih,hdl⟩ := prime_dvd_rise hp hd
  have cross := (disjoint_block_iff k l t h).mp eq
  rw [cross] at hd
  rcases prime_dvd_mul hp hd with hhigh | hsmall
  · obtain ⟨j,hj,hjh,hdj⟩ := prime_dvd_rise hp hhigh
    have dd := Nat.dvd_sub hdj hdl
    have pp : 0 < (l+k+t+j)-(l+i) := by omega
    have e := Nat.le_of_dvd pp dd
    omega
  · obtain ⟨j,hj,hjt,hdj⟩ := prime_dvd_rise hp hsmall
    have pp : 0<k+j := by omega
    have e := Nat.le_of_dvd pp hdj
    omega

-- Termwise version: a whole consecutive interval, not just its product.
theorem low_term_smooth (k l t h p i : Nat) (hh : 1 ≤ h) (hk : h ≤ k)
    (hp : IsPrime p) (eq : pairChoose k (l+t+h)=pairChoose (k+t) l)
    (hi : 1 ≤ i) (hih : i ≤ t+h) (hd : p ∣ l+i) : p ≤ k+t+h-1 :=
  low_block_smooth k l t h p hh hk hp eq (dvd_rise_of_dvd_term hi hih hd)

-- Literal binomial equality, with degree/complement substitutions proved.
theorem source_low_term_smooth (k l r s x p i : Nat) (_hkl : k<l) (hrs : s<r)
    (hr : r<k) (hq : l+k≤x+s)
    (hp : IsPrime p) (eq : binom (x+r) k = binom (x+s) l)
    (hi : 1≤i) (him : i≤(x+s-l-k)+(r-s)) (hd : p ∣ l+i) :
      p≤k+(x+s-l-k)+(r-s)-1 := by
  let t:=x+s-l-k
  let h:=r-s
  have a : x+r=k+(l+t+h) := by dsimp [t,h]; omega
  have b : x+s=(k+t)+l := by dsimp [t]; omega
  have c : binom (x+s) l = pairChoose (k+t) l := by
    rw [b]
    have d : k+t+l=l+(k+t) := by omega
    rw [d,binom_pair,pairChoose_symm]
  rw [a,binom_pair,c] at eq
  exact low_term_smooth k l t h p i (by dsimp [h]; omega) (by dsimp [h]; omega) hp eq hi him hd

#print axioms disjoint_block_identity
#print axioms disjoint_block_iff
#print axioms prime_dvd_mul
#print axioms prime_dvd_rise
#print axioms dvd_rise_of_dvd_term
#print axioms low_block_smooth
#print axioms low_term_smooth
#print axioms source_low_term_smooth
end Fingerprint90
