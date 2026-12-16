import Std

namespace Curve117

/-- A competitor with an exponent close to a positive target power must lie
in this multiplicatively bounded band. -/
def band (D n m : Nat) : Prop := n ≤ 2*D*m ∧ m ≤ 2*D*n

def separated (D C : Nat) : List Nat → Prop
  | [] => True
  | n :: ns => 2*D*(C+1) ≤ n ∧
      (∀ a ∈ ns, 8*D*D*D*n + 2*D*(C+1) ≤ a) ∧ separated D C ns

def aligned (D : Nat) : List Nat → List Nat → Prop
  | [], [] => True
  | n::ns, m::ms => band D n m ∧ aligned D ns ms
  | _, _ => False

theorem match_of_close {D C n m k l : Nat} (hD : 1 ≤ D)
    (hn : 2*C+1 ≤ n) (hk : 1 ≤ k ∧ k ≤ D) (hl : 1 ≤ l ∧ l ≤ D)
    (h1 : k*n ≤ l*m + C) (h2 : l*m ≤ k*n + C) : band D n m := by
  have hkn := Nat.mul_le_mul_right n hk.1
  have hknD := Nat.mul_le_mul_right n hk.2
  have hlm := Nat.mul_le_mul_right m hl.1
  have hlmD := Nat.mul_le_mul_right m hl.2
  have hDn := Nat.mul_le_mul_right n hD
  simp only [Nat.one_mul] at hkn hlm hDn
  unfold band
  have e1 : 2*D*m = 2*(D*m) := by grind
  have e2 : 2*D*n = 2*(D*n) := by grind
  omega

theorem separation_lower {D C n m : Nat} (hD : 1 ≤ D)
    (hn : 2*D*(C+1) ≤ n) (hm : band D n m) : C < m := by
  have hpos : 0 < 2*D := by omega
  exact Nat.lt_of_succ_le (Nat.le_of_mul_le_mul_left (Nat.le_trans hn hm.1) hpos)

theorem power_separation {D C a b m n k l : Nat}
    (hD : 1 ≤ D) (hab : 8*D*D*D*a + 2*D*(C+1) ≤ b)
    (hm : band D a m) (hn : band D b n)
    (hk : 1 ≤ k ∧ k ≤ D) (hl : 1 ≤ l ∧ l ≤ D) : k*m + C < l*n := by
  have hpos : 0 < 2*D := by omega
  have hkm : k*m ≤ 2*D*D*a := by
    calc
      k*m ≤ D*m := Nat.mul_le_mul_right m hk.2
      _ ≤ D*(2*D*a) := Nat.mul_le_mul_left D hm.2
      _ = 2*D*D*a := by grind
  have hbig : 2*D*(2*D*D*a + C+1) ≤ b := by
    have hprod : 2*D*(2*D*D*a + C+1) = 4*D*D*D*a + 2*D*(C+1) := by grind
    have h4 : 4*D*D*D*a ≤ 8*D*D*D*a := by
      have he : 8*D*D*D*a = 2*(4*D*D*D*a) := by grind
      omega
    omega
  have hkn : k*m + C+1 ≤ n := by
    apply Nat.le_of_mul_le_mul_left _ hpos
    exact Nat.le_trans (Nat.mul_le_mul_left (2*D) (by omega)) (Nat.le_trans hbig hn.1)
  have hln := Nat.mul_le_mul_right n hl.1
  simp only [Nat.one_mul] at hln
  omega

theorem band_disjoint {D C a b m : Nat} (hD : 1 ≤ D)
    (hab : 8*D*D*D*a + 2*D*(C+1) ≤ b)
    (hm : band D a m) (hn : band D b m) : False := by
  have h := power_separation (C:=C) hD hab hm hn
    (k:=1) (l:=1) ⟨by omega,hD⟩ ⟨by omega,hD⟩
  simp only [Nat.one_mul] at h
  omega

theorem matching_permutation {D C : Nat} (hD : 1 ≤ D)
    (xs ys : List Nat) (hs : separated D C xs) (hl : ys.length ≤ xs.length)
    (hm : ∀ a ∈ xs, ∃ b ∈ ys, band D a b) :
    ∃ zs : List Nat, zs.Perm ys ∧ aligned D xs zs := by
  induction xs generalizing ys with
  | nil =>
    have he : ys = [] := by simpa using hl
    subst ys
    exact ⟨[],List.Perm.refl [],True.intro⟩
  | cons a xs ih =>
    rcases hs with ⟨ha,hsep,htail⟩
    obtain ⟨b,hb,hab⟩ := hm a (by simp)
    have hrest : ∀ a' ∈ xs, ∃ b' ∈ ys.erase b, band D a' b' := by
      intro a' ha'
      obtain ⟨b',hb',ha'b'⟩ := hm a' (by simp [ha'])
      have hne : b' ≠ b := by
        intro he
        subst b'
        exact band_disjoint hD (hsep a' ha') hab ha'b'
      exact ⟨b', (List.mem_erase_of_ne hne).mpr hb', ha'b'⟩
    have hlen : (ys.erase b).length ≤ xs.length := by
      rw [List.length_erase_of_mem hb]
      simp only [List.length_cons] at hl
      omega
    obtain ⟨zs,hp,hz⟩ := ih (ys.erase b) htail hlen hrest
    exact ⟨b::zs,(List.Perm.cons b hp).trans (List.perm_cons_erase hb).symm,⟨hab,hz⟩⟩

theorem aligned_length {D : Nat} (xs ys : List Nat) (h : aligned D xs ys) :
    xs.length = ys.length := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [aligned] at h ⊢
  | cons x xs ih =>
    cases ys with
    | nil => simp [aligned] at h
    | cons y ys =>
      exact congrArg Nat.succ (ih ys h.2)

theorem every_competitor_used {D C : Nat} (hD : 1 ≤ D)
    (xs ys : List Nat) (hs : separated D C xs) (hl : ys.length ≤ xs.length)
    (hm : ∀ a ∈ xs, ∃ b ∈ ys, band D a b) : ys.length = xs.length := by
  obtain ⟨zs,hp,ha⟩ := matching_permutation hD xs ys hs hl hm
  exact hp.length_eq.symm.trans (aligned_length xs zs ha).symm

theorem band_self {D n : Nat} (hD : 1 ≤ D) : band D n n := by
  have h := Nat.mul_le_mul_right n (show 1 ≤ 2*D by omega)
  simp only [Nat.one_mul] at h
  exact ⟨h,h⟩

/-- Nonzero powers belonging to two separately matched scale bands cannot
share a bounded-diameter block, even when either is negative. -/
theorem signed_power_separation {D C a b m n k l : Nat}
    (hD : 1 ≤ D) (hab : 8*D*D*D*a + 2*D*(C+1) ≤ b)
    (hm : band D a m) (hn : band D b n)
    (hk : 1 ≤ k ∧ k ≤ D) (hl : 1 ≤ l ∧ l ≤ D)
    (e f : Int) (he : e.natAbs = k*m) (hf : f.natAbs = l*n) :
    C < (e-f).natAbs := by
  have h := power_separation hD hab hm hn hk hl
  omega

/-- Every nonzero power of a matched large index is far from exponent zero. -/
theorem power_away_from_zero {D C a m k : Nat} (hD : 1 ≤ D)
    (ha : 2*D*(C+1) ≤ a) (hm : band D a m) (hk : 1 ≤ k)
    (e : Int) (he : e.natAbs = k*m) : C < e.natAbs := by
  have h := separation_lower hD ha hm
  have hmul := Nat.mul_le_mul_right m hk
  simp only [Nat.one_mul] at hmul
  omega

/-- Distinct powers of a single sufficiently large target cannot share a
bounded-diameter block. -/
theorem same_index_separation {C a k l : Nat} (ha : C < a) (hkl : k < l) :
    k*a + C < l*a := by
  have h := Nat.mul_le_mul_right a (show k+1 ≤ l by omega)
  simp only [Nat.add_mul,Nat.one_mul] at h
  omega

#print axioms match_of_close
#print axioms separation_lower
#print axioms power_separation
#print axioms band_disjoint
#print axioms matching_permutation
#print axioms aligned_length
#print axioms every_competitor_used
#print axioms band_self
#print axioms signed_power_separation
#print axioms power_away_from_zero
#print axioms same_index_separation

end Curve117
