import Std

namespace TwoScalePlateau108

def MonoPos (f : Nat -> Nat) : Prop :=
  (forall n, 0 < n -> 0 < f n) /\
  (forall i j, 0 < i -> i <= j -> f i <= f j)

/-- A power gap with an explicit positive reserve. -/
theorem power_gap_many (X Y n : Nat) (h : Y < X) :
    Y^(n+1) + X^n + n*Y^n <= X^(n+1) := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have hp := Nat.pow_le_pow_left (Nat.le_of_lt h) n
    have h1 : Y^(n+1) + (n+1)*Y^n <= X^(n+1) := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    have h2 := Nat.mul_le_mul_right Y h1
    rw [Nat.add_mul, Nat.mul_assoc, <- Nat.pow_succ Y n, <- Nat.pow_succ Y (n+1)] at h2
    change Y^(n+1+1) + (n+1)*Y^(n+1) <= X^(n+1)*Y at h2
    change Y^(n+1+1) + X^(n+1) + (n+1)*Y^(n+1) <= X^(n+1+1)
    calc
      _ <= X^(n+1)*Y + X^(n+1) := by omega
      _ = X^(n+1)*(Y+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ <= X^(n+1)*X := Nat.mul_le_mul_left _ (by omega)
      _ = X^(n+1+1) := (Nat.pow_succ X (n+1)).symm

theorem power_gap_strict (X Y n : Nat) (h : Y < X)
    (hn : 0 < n) (hy : 0 < Y) :
    Y^(n+1) + X^n < X^(n+1) := by
  have hg := power_gap_many X Y n h
  have hterm : 0 < n * Y^n := Nat.mul_pos hn (Nat.pow_pos hy)
  omega

/-- If both scales are nondecreasing and positive, every solution is trapped
    on a single exponent-scale plateau. The base scale may have plateaus too. -/
theorem two_scale_plateau
    (F G : Nat -> Nat) (hF : MonoPos F) (hG : MonoPos G)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (eq : G a^(F a*F b) + G b^(F b*F c) = G c^(F a*F c)) :
    a < c /\ b < c /\ F a = F b /\ F b = F c := by
  let u := F a
  let v := F b
  let w := F c
  let A := G a
  let B := G b
  let C := G c
  change A^(u*v) + B^(v*w) = C^(u*w) at eq
  have hu : 0 < u := hF.1 a ha
  have hv : 0 < v := hF.1 b hb
  have hw : 0 < w := hF.1 c hc
  have hA : 0 < A := hG.1 a ha
  have hB : 0 < B := hG.1 b hb
  have hC : 0 < C := hG.1 c hc
  have hleft : A^(u*v) < C^(u*w) := by
    have hpos : 0 < B^(v*w) := Nat.pow_pos hB
    omega
  have hright : B^(v*w) < C^(u*w) := by
    have hpos : 0 < A^(u*v) := Nat.pow_pos hA
    omega
  have lroot : A^v < C^w := by
    apply (Nat.pow_lt_pow_iff_left (n := u) (by omega)).mp
    simpa only [<- Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hleft
  have rroot : B^v < C^u := by
    apply (Nat.pow_lt_pow_iff_left (n := w) (by omega)).mp
    simpa only [<- Nat.pow_mul] using hright
  have bc : b < c := by
    by_cases hbc : b < c
    case pos => exact hbc
    case neg =>
      have hcb : c <= b := by omega
      by_cases hca : c <= a
      case pos =>
        have hCA : C <= A := hG.2 c a hc hca
        have hwv : w <= v := hF.2 c b hc hcb
        have h1 : C^w <= A^w := Nat.pow_le_pow_left hCA w
        have h2 : A^w <= A^v := Nat.pow_le_pow_right hA hwv
        omega
      case neg =>
        have hab : a <= b := by omega
        have huv : u <= v := hF.2 a b ha hab
        have hCB : C <= B := hG.2 c b hc hcb
        have h1 : C^u <= B^u := Nat.pow_le_pow_left hCB u
        have h2 : B^u <= B^v := Nat.pow_le_pow_right hB huv
        omega
  have uv : u <= v := by
    by_cases huv : u <= v
    case pos => exact huv
    case neg =>
      have huv' : v < u := by omega
      have hgap := power_gap_strict (C^w) (A^v) (u-1) lroot (by omega) (Nat.pow_pos hA)
      have hu1 : u-1+1 = u := by omega
      rw [hu1] at hgap
      have hgap' : A^(u*v) + (C^w)^(u-1) < C^(u*w) := by
        simpa only [<- Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hgap
      have hGB : B <= C := hG.2 b c hb (Nat.le_of_lt bc)
      have h1 : B^(v*w) <= C^(v*w) := Nat.pow_le_pow_left hGB (v*w)
      have h2 : C^(v*w) <= (C^w)^(u-1) := by
        rw [<- Nat.pow_mul, Nat.mul_comm w (u-1)]
        exact Nat.pow_le_pow_right hC (Nat.mul_le_mul_right w (by omega))
      have hBterm : B^(v*w) <= (C^w)^(u-1) := Nat.le_trans h1 h2
      omega
  have ac : a < c := by
    by_cases hac : a < c
    case pos => exact hac
    case neg =>
      have hca : c <= a := by omega
      have hCA : C <= A := hG.2 c a hc hca
      have hwu : w <= u := hF.2 c a hc hca
      have hwv : w <= v := by omega
      have h1 : C^w <= A^w := Nat.pow_le_pow_left hCA w
      have h2 : A^w <= A^v := Nat.pow_le_pow_right hA hwv
      omega
  have wv : w <= v := by
    by_cases hwv : w <= v
    case pos => exact hwv
    case neg =>
      have hvw : v < w := by omega
      have hgap := power_gap_strict (C^u) (B^v) (w-1) rroot (by omega) (Nat.pow_pos hB)
      have hw1 : w-1+1 = w := by omega
      rw [hw1] at hgap
      have hBB : (B^v)^w = B^(v*w) := (Nat.pow_mul B v w).symm
      have hCC : (C^u)^w = C^(u*w) := (Nat.pow_mul C u w).symm
      have hgap' : B^(v*w) + (C^u)^(w-1) < C^(u*w) := by
        simpa only [hBB, hCC] using hgap
      have hGA : A <= C := hG.2 a c ha (Nat.le_of_lt ac)
      have h1 : A^(u*v) <= C^(u*v) := Nat.pow_le_pow_left hGA (u*v)
      have h2 : C^(u*v) <= (C^u)^(w-1) := by
        rw [<- Nat.pow_mul]
        exact Nat.pow_le_pow_right hC (Nat.mul_le_mul_left u (by omega))
      have hAterm : A^(u*v) <= (C^u)^(w-1) := Nat.le_trans h1 h2
      omega
  have vw : v <= w := hF.2 b c hb (Nat.le_of_lt bc)
  have veq : v = w := by omega
  have ueq : u = v := by
    by_cases huv : u = v
    case pos => exact huv
    case neg =>
      have huvlt : u < v := by omega
      have hab : a < b := by
        by_cases hab : a < b
        case pos => exact hab
        case neg =>
          have hba : b <= a := by omega
          have hvu : v <= u := hF.2 b a hb hba
          omega
      have hAB : A <= B := hG.2 a b ha (Nat.le_of_lt hab)
      have hrootB : B^w < C^u := by simpa [veq] using rroot
      have hrootC : C^u <= C^(w-1) := Nat.pow_le_pow_right hC (by omega)
      have hrootA : A^w < C^(w-1) := by
        have hAtoB : A^w <= B^w := Nat.pow_le_pow_left hAB w
        omega
      have hgap := power_gap_strict (C^u) (B^v) (w-1) rroot (by omega) (Nat.pow_pos hB)
      have hw1 : w-1+1 = w := by omega
      rw [hw1] at hgap
      have hBB : (B^v)^w = B^(v*w) := (Nat.pow_mul B v w).symm
      have hCC : (C^u)^w = C^(u*w) := (Nat.pow_mul C u w).symm
      have hgap' : B^(v*w) + (C^u)^(w-1) < C^(u*w) := by
        simpa only [hBB, hCC] using hgap
      have hAraise := Nat.pow_lt_pow_left hrootA (by omega : u ≠ 0)
      have hAraise' : A^(u*w) < (C^u)^(w-1) := by
        simpa only [<- Nat.pow_mul, Nat.mul_comm w u, Nat.mul_comm (w-1) u] using hAraise
      have heq' : A^(u*w) + B^(v*w) = C^(u*w) := by simpa [veq] using eq
      omega
  exact ⟨ac, bc, ueq, veq⟩

/-- Strict exponent growth rules out solutions even when the base scale has plateaus. -/
theorem strict_exponent_no_solution
    (F G : Nat -> Nat) (hFpos : forall n, 0 < n -> 0 < F n)
    (hFstrict : forall i j, 0 < i -> i < j -> F i < F j)
    (hG : MonoPos G) (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    Not (G a^(F a*F b) + G b^(F b*F c) = G c^(F a*F c)) := by
  intro heq
  have hFm : MonoPos F := by
    constructor
    · exact hFpos
    · intro i j hi hij
      by_cases h : i = j
      · subst j; omega
      · exact Nat.le_of_lt (hFstrict i j hi (by omega))
  have hp := two_scale_plateau F G hFm hG a b c ha hb hc heq
  have hFac : F a = F c := Eq.trans hp.2.2.1 hp.2.2.2
  have hstrict := hFstrict a c ha hp.1
  omega

def FLT : Prop :=
  forall n x y z : Nat, 2 < n -> 0 < x -> 0 < y -> 0 < z -> Not (x^n + y^n = z^n)

/-- Conditional exact classification for two nondecreasing scales.
    FLT is used only to eliminate a common exponent plateau of height >= 2. -/
theorem flt_classification
    (F G : Nat -> Nat) (hF : MonoPos F) (hG : MonoPos G)
    (hFLT : FLT) (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (G a^(F a*F b) + G b^(F b*F c) = G c^(F a*F c)) <->
      (F c = 1 /\ G a + G b = G c) := by
  constructor
  case mp =>
    intro heq
    have hp := two_scale_plateau F G hF hG a b c ha hb hc heq
    rcases hp with ⟨hac, hbc, hab, hbcF⟩
    by_cases hd : F c = 1
    case pos =>
      have hsum : G a + G b = G c := by
        simpa [hab, hbcF, hd] using heq
      exact ⟨hd, hsum⟩
    case neg =>
      have hFc : 0 < F c := hF.1 c hc
      have hFge : 1 < F c := by omega
      have hFc2 : 2 <= F c := by omega
      have hmul := Nat.mul_le_mul hFc2 hFc2
      have hn : 2 < F c * F c := by omega
      have hflt := hFLT (F c * F c) (G a) (G b) (G c) hn (hG.1 a ha) (hG.1 b hb) (hG.1 c hc)
      have hpow : G a^(F c*F c) + G b^(F c*F c) = G c^(F c*F c) := by
        simpa [hab, hbcF] using heq
      exact False.elim (hflt hpow)
  case mpr =>
    intro h
    rcases h with ⟨hFc, hsum⟩
    have hGa : G a < G c := by
      have hGbpos : 0 < G b := hG.1 b hb
      omega
    have hGb : G b < G c := by
      have hGapos : 0 < G a := hG.1 a ha
      omega
    have hac : a < c := by
      by_cases h : a < c
      case pos => exact h
      case neg =>
        have hca : c <= a := by omega
        have hle := hG.2 c a hc hca
        omega
    have hbc : b < c := by
      by_cases h : b < c
      case pos => exact h
      case neg =>
        have hcb : c <= b := by omega
        have hle := hG.2 c b hc hcb
        omega
    have hFa : F a = 1 := by
      have hle := hF.2 a c ha (Nat.le_of_lt hac)
      have hpos := hF.1 a ha
      omega
    have hFb : F b = 1 := by
      have hle := hF.2 b c hb (Nat.le_of_lt hbc)
      have hpos := hF.1 b hb
      omega
    simpa [hFa, hFb, hFc] using hsum

#print axioms power_gap_many
#print axioms power_gap_strict
#print axioms two_scale_plateau
#print axioms strict_exponent_no_solution
#print axioms flt_classification

end TwoScalePlateau108