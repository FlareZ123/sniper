import Std
namespace MonotoneApery40
-- If shifting a summand to the last lower-height index produces an
-- earlier target (or a nonpositive index), its prefix is wide enough.
theorem prefix_compare (i a b bprev iprev wrap : Int)
    (hi : i=a+b-wrap) (hprev : 0≤iprev)
    (hshift : a+bprev-wrap≤0 ∨ a+bprev-wrap≤iprev) :
    i-iprev≤b-bprev := by omega

-- The congruence-preserving shift never leaves the summand's plateau.
theorem modular_prefix_shift (la lb K : Nat) (hla : 0<la)
    (h : la≤lb) (hK : 0<K) :
    let delta := (lb-la)%K
    delta<K ∧ delta<lb ∧ lb-delta≥la ∧ (lb-delta)%K=la%K := by
  dsimp
  have h1 := Nat.mod_lt (lb-la) hK
  have h2 := Nat.mod_le (lb-la) K
  refine ⟨h1, by omega, by omega, ?_⟩
  have he : lb = la + (lb-la)/K*K + (lb-la)%K := by
    have hh := Nat.mod_add_div (lb-la) K
    rw [Nat.mul_comm K] at hh
    omega
  have hdiff : lb-(lb-la)%K=la+(lb-la)/K*K := by omega
  rw [hdiff]
  simp [Nat.add_mod]

-- Shifting a negative-side summand increases its actual value by
-- at most (K-1)*alpha, smaller than the other nonzero summand.
theorem shifted_weight_smaller (wa wb m alpha delta K : Nat)
    (hd : delta<K) (hK : (K-1)*alpha<m) (hwa : m≤wa) :
    wb+delta*alpha<wa+wb := by
  have hb : delta*alpha≤(K-1)*alpha := Nat.mul_le_mul_right alpha (by omega)
  omega

-- Monotone profile plus a wrap tightness equation forces both source
-- heights at most alpha.
theorem negative_wrap_height (a b c alpha : Int)
    (ha : c≤a) (hb : c≤b) (h : a+b-alpha=c) :
    a≤alpha ∧ b≤alpha := by omega

-- A wrapped complementary sum on the negative side has height at
-- least the positive top height, above the budget of h.
theorem wrapped_complement_impossible (a b alpha C slack : Int)
    (h : C+alpha≤a+b) (hs : 0≤slack) :
    C-1<a+b-alpha+slack := by omega

theorem positive_wrap_impossible (a b alpha C slack : Int)
    (h : C≤a+b) (ha : 0<alpha) (hs : 0≤slack) :
    C-1<a+b+alpha+slack := by omega

-- Counting decomposable maxima gives the type bound. Equality
-- forces saturation of the positive-side width bound.
theorem count_saturation (n t Ap Am Pp Dp Dm D : Nat)
    (hn : n+D=1+Ap+Am+t) (hD : D≤Dp+Dm)
    (hp1 : Dp≤Pp) (hp2 : Pp≤Ap) (hm : Dm≤Am) :
    t+1≤n ∧ (n=t+1 → Pp=Ap ∧ Dp=Pp ∧ Dm=Am ∧ D=Dp+Dm) := by omega

#print axioms prefix_compare
#print axioms modular_prefix_shift
#print axioms shifted_weight_smaller
#print axioms negative_wrap_height
#print axioms wrapped_complement_impossible
#print axioms positive_wrap_impossible
#print axioms count_saturation
end MonotoneApery40
