import Std

namespace PSTTwoPoleMin13

-- The all-order analytic reduction says that an s=2 tree has
-- m=2*l*(v^2-u^2)*(x^2-w^2), odd reduced support pairs and
-- A*d=2*l*v^2*x^2, D=l*u^2*w^2, d>=3.
-- D_*(X)=A*X^2-(A+D-1)*X+D strictly interlaces their squares.

-- The reduction from all small edge counts to exactly three support pairs.
theorem small_edges (m : Nat) (hm : 256 ≤ m) (hd : 128 ∣ m) (h : m < 512) :
    m=256 ∨ m=384 := by
  obtain ⟨k,hk⟩ := hd
  omega

theorem small_gap_factors (m l g h : Nat) (hl : 1≤l) (hg : 8≤g) (hh : 8≤h)
    (hdg : 8∣g) (hdh : 8∣h) (hs : g≤h) (hne : ¬(g=8 ∧ h=8))
    (hm : m=2*l*g*h) (hm2 : m<512) : l=1 ∧ g=8 ∧ (h=16 ∨ h=24) := by
  have hg8 : g=8 := by
    by_cases hne8 : g=8
    · exact hne8
    exfalso
    obtain ⟨k,hk⟩ := hdg
    have h16 : 16≤g := by omega
    have h16' : 16≤h := by omega
    have h1 := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl 2) hl) h16) h16'
    omega
  subst g
  obtain ⟨k,hk⟩ := hdh
  have h16 : 16≤h := by omega
  have hl1 : l=1 := by
    by_cases hn : l=1
    · exact hn
    exfalso
    have hl2 : 2≤l := by omega
    have h1 := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl 2) hl2) (Nat.le_refl 8)) h16
    omega
  subst l
  omega

theorem gap_eq24 (u v : Nat) (hu : 1≤u) (hv : u<v)
    (huo : u%2=1) (hvo : v%2=1) (he : v*v-u*u=24) :
    (u=1 ∧ v=5) ∨ (u=5 ∧ v=7) := by
  have hle : u≤v := by omega
  have hsqle := Nat.mul_le_mul hle hle
  have hfact : (v-u)*(v+u)=24 := by
    rw [Nat.sub_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm u v]
    omega
  have h2 : 2≤v-u := by omega
  have hprod := Nat.mul_le_mul h2 (Nat.le_refl (v+u))
  have hs : v+u≤12 := by omega
  by_cases h : v-u=2
  · rw [h] at hfact
    omega
  by_cases h' : v-u=4
  · rw [h'] at hfact
    omega
  have h6 : 6≤v-u := by omega
  have h8 : 8≤v+u := by omega
  have hprod2 := Nat.mul_le_mul h6 h8
  omega

def pv (A D u v : Nat) : Int :=
  let a : Int := (u : Int)*(u : Int)
  let b : Int := (v : Int)*(v : Int)
  (A : Int)*a*a-((A : Int)+(D : Int)-1)*a*b+(D : Int)*b*b

def centerOK (m lead D u v w x d : Nat) : Prop :=
  3 ≤ d ∧ d ≤ 2+(m-2)/2 ∧ d ∣ lead ∧ 0 < pv (lead/d) D u v ∧ pv (lead/d) D w x < 0

instance (m lead D u v w x d : Nat) : Decidable (centerOK m lead D u v w x d) := by
  unfold centerOK; infer_instance

theorem centers256 (d : Nat) (h : centerOK 256 450 9 1 3 3 5 d) :
    d=6 ∨ d=9 ∨ d=10 ∨ d=15 := by
  have ht : ∀ i : Fin 130, centerOK 256 450 9 1 3 3 5 i.val →
      i.val=6 ∨ i.val=9 ∨ i.val=10 ∨ i.val=15 := by decide +kernel
  exact ht ⟨d, by have := h.2.1; omega⟩ h

theorem centers384a (d : Nat) (h : centerOK 384 450 1 1 5 1 3 d) :
    d=18 ∨ d=25 ∨ d=30 := by
  have ht : ∀ i : Fin 194, centerOK 384 450 1 1 5 1 3 i.val →
      i.val=18 ∨ i.val=25 ∨ i.val=30 := by decide +kernel
  exact ht ⟨d, by have := h.2.1; omega⟩ h

theorem centers384b (d : Nat) (h : centerOK 384 882 25 1 3 5 7 d) :
    d=6 ∨ d=7 ∨ d=9 ∨ d=14 := by
  have ht : ∀ i : Fin 194, centerOK 384 882 25 1 3 5 7 i.val →
      i.val=6 ∨ i.val=7 ∨ i.val=9 ∨ i.val=14 := by decide +kernel
  exact ht ⟨d, by have := h.2.1; omega⟩ h

-- Rational poles would give D_*=(L1 X-L1+1)(L2 X-L2+1).
-- Check all eleven (A,D) cases, no reliance on a floating discriminant.
def starPossible (A D L : Nat) : Prop :=
  2 ≤ L ∧ L ∣ A ∧ 2 ≤ A/L ∧ L ≠ A/L ∧ (L-1)*(A/L-1)=D

instance (A D L : Nat) : Decidable (starPossible A D L) := by
  unfold starPossible; infer_instance

def AD : Fin 11 → Nat × Nat
  | 0 => (75,9)
  | 1 => (50,9)
  | 2 => (45,9)
  | 3 => (30,9)
  | 4 => (25,1)
  | 5 => (18,1)
  | 6 => (15,1)
  | 7 => (147,25)
  | 8 => (126,25)
  | 9 => (98,25)
  | 10 => (63,25)

theorem no_stars_finite : ∀ i : Fin 11, ∀ L : Fin 148,
    ¬ starPossible (AD i).1 (AD i).2 L.val := by decide +kernel

theorem ad_le : ∀ i : Fin 11, (AD i).1 ≤ 147 := by decide +kernel

theorem no_stars (i : Fin 11) (L : Nat) : ¬ starPossible (AD i).1 (AD i).2 L := by
  intro h
  have ha := ad_le i
  have hpos : 0 < (AD i).1 := by
    have ht : ∀ i : Fin 11, 0 < (AD i).1 := by decide +kernel
    exact ht i
  have hl := Nat.le_of_dvd hpos h.2.1
  exact no_stars_finite i ⟨L,by omega⟩ h

-- Each child deficit equals t-1 for a positive divisor t of L:
-- t=1 star, t=L leaf, or t=r+1 for a depth-two zero-supported child.
theorem odd_divisor (L t : Nat) (hL : L % 2 = 1) (hd : t ∣ L) : t % 2 = 1 := by
  obtain ⟨q,hq⟩ := hd
  have h := congrArg (fun x : Nat => x % 2) hq
  rw [Nat.mul_mod] at h
  by_cases ht : t % 2 = 1
  · exact ht
  · have ht0 : t % 2 = 0 := by omega
    rw [ht0] at h
    simp at h
    omega

theorem deficit_even (L : Nat) (hL : L % 2 = 1) (ts : List Nat)
    (ht : ∀ t ∈ ts, t ∣ L) : (ts.map (fun t => t-1)).sum % 2 = 0 := by
  induction ts with
  | nil => decide
  | cons t ts ih =>
    have ht1 := odd_divisor L t hL (ht t (by simp))
    have htail := ih (fun q hq => ht q (by simp [hq]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem branch_even (L D : Nat) (ts : List Nat)
    (ht : ∀ t ∈ ts, t ∣ L) (he : D=(ts.map (fun t => t-1)).sum)
    (hD : D % 2 = 1) : L % 2 = 0 := by
  by_cases h : L % 2 = 1
  · have hh := deficit_even L h ts ht
    omega
  · omega

-- Necessary branch L, after D odd and no star branches.
def good (A L : Nat) : Prop := 2 ≤ L ∧ L ∣ A ∧ 2*L ≤ A ∧ L % 2 = 0
instance (A L : Nat) : Decidable (good A L) := by unfold good; infer_instance

theorem no_good_odd (A L : Nat) (ha : A%2=1) (h : good A L) : False := by
  have hh := odd_divisor A L ha h.2.1
  have he := h.2.2.2
  omega

theorem good50 (L : Nat) (h : good 50 L) : L%8=2 := by
  have ht : ∀ i : Fin 51, good 50 i.val → i.val%8=2 := by decide +kernel
  exact ht ⟨L,by have := h.2.2.1; omega⟩ h

theorem good30 (L : Nat) (h : good 30 L) : L%4=2 := by
  have ht : ∀ i : Fin 31, good 30 i.val → i.val%4=2 := by decide +kernel
  exact ht ⟨L,by have := h.2.2.1; omega⟩ h

theorem good126 (L : Nat) (h : good 126 L) : L%4=2 := by
  have ht : ∀ i : Fin 127, good 126 i.val → i.val%4=2 := by decide +kernel
  exact ht ⟨L,by have := h.2.2.1; omega⟩ h

theorem good98 (L : Nat) (h : good 98 L) : L≤14 := by
  have ht : ∀ i : Fin 99, good 98 i.val → i.val≤14 := by decide +kernel
  exact ht ⟨L,by have := h.2.2.1; omega⟩ h

theorem sum_mod8 (ls : List Nat) (h : ∀ L ∈ ls, L%8=2) :
    ls.sum%8=(2*ls.length)%8 := by
  induction ls with
  | nil => decide
  | cons L ls ih =>
    have hL := h L (by simp)
    have hh := ih (fun t ht => h t (by simp [ht]))
    simp only [List.sum_cons,List.length_cons]
    omega

theorem sum_mod4 (ls : List Nat) (h : ∀ L ∈ ls, L%4=2) :
    ls.sum%4=(2*ls.length)%4 := by
  induction ls with
  | nil => decide
  | cons L ls ih =>
    have hL := h L (by simp)
    have hh := ih (fun t ht => h t (by simp [ht]))
    simp only [List.sum_cons,List.length_cons]
    omega

theorem sum_lower (ls : List Nat) (c : Nat) (h : ∀ L ∈ ls, c≤L) : c*ls.length≤ls.sum := by
  induction ls with
  | nil => simp
  | cons L ls ih =>
    have hL := h L (by simp)
    have hh := ih (fun t ht => h t (by simp [ht]))
    simp only [List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

theorem sum_upper (ls : List Nat) (c : Nat) (h : ∀ L ∈ ls, L≤c) : ls.sum≤c*ls.length := by
  induction ls with
  | nil => simp
  | cons L ls ih =>
    have hL := h L (by simp)
    have hh := ih (fun t ht => h t (by simp [ht]))
    simp only [List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

theorem no_nonempty_odd (A : Nat) (hA : A%2=1) (ls : List Nat) (hn : 0<ls.length)
    (h : ∀ L ∈ ls, good A L) : False := by
  cases ls with
  | nil => simp at hn
  | cons L ls => exact no_good_odd A L hA (h L (by simp))

-- m=2+k(A-D+1)-sum L, k=d-2.  Write the equation without subtraction.
-- The eleven center candidates are all rejected using only necessary conditions.
theorem reject256 (d : Nat) (ls : List Nat)
    (hc : centerOK 256 450 9 1 3 3 5 d) (hk : ls.length=d-2)
    (hb : ∀ L ∈ ls, good (450/d) L)
    (hm : 256+ls.sum=2+ls.length*(450/d-9+1)) : False := by
  rcases centers256 d hc with h|h|h|h <;> subst d
  · exact no_nonempty_odd 75 (by decide) ls (by omega) hb
  · have h := sum_mod8 ls (fun L hL => good50 L (hb L hL))
    simp at hm hk
    omega
  · exact no_nonempty_odd 45 (by decide) ls (by omega) hb
  · have h := sum_mod4 ls (fun L hL => good30 L (hb L hL))
    simp at hm hk
    omega

theorem reject384a (d : Nat) (ls : List Nat)
    (hc : centerOK 384 450 1 1 5 1 3 d) (hk : ls.length=d-2)
    (hb : ∀ L ∈ ls, good (450/d) L)
    (hm : 384+ls.sum=2+ls.length*(450/d-1+1)) : False := by
  have hl := sum_lower ls 2 (fun L hL => (hb L hL).1)
  rcases centers384a d hc with h|h|h <;> subst d <;> simp at hm hk <;> omega

theorem reject384b (d : Nat) (ls : List Nat)
    (hc : centerOK 384 882 25 1 3 5 7 d) (hk : ls.length=d-2)
    (hb : ∀ L ∈ ls, good (882/d) L)
    (hm : 384+ls.sum=2+ls.length*(882/d-25+1)) : False := by
  rcases centers384b d hc with h|h|h|h <;> subst d
  · exact no_nonempty_odd 147 (by decide) ls (by omega) hb
  · have h := sum_mod4 ls (fun L hL => good126 L (hb L hL))
    simp at hm hk
    omega
  · have h := sum_upper ls 14 (fun L hL => good98 L (hb L hL))
    simp at hm hk
    omega
  · exact no_nonempty_odd 63 (by decide) ls (by omega) hb

-- Explicit 513-vertex tree: 10 copies with L=4, six leaves and eight
-- three-leaf stars; three copies with L=3, nine leaves and ten two-leaf stars.
-- Their D_* is 60 X^2-77 X+18, numerators 4X-3 and 3X-2.
theorem witness_counts :
    1+6+8*4=39 ∧ 1+9+10*3=40 ∧ 3+10*39+3*40=513 ∧
    4*(6+8+1)=60 ∧ 3*6=18 ∧ 3*(9+10+1)=60 ∧ 2*9=18 ∧
    10*4+3*3=49 ∧ 10*3+3*2=36 := by decide

-- Coefficient lists (descending): (15X-2)(60X^2-77X+18)-X(49X-36)
-- and 4(X-1)(9X-1)(25X-9). Equality verifies both positive support roots.
theorem witness_polynomial :
    ([15*60, -15*77-2*60-49, 15*18+2*77+36, -2*18] : List Int) =
    [4*9*25, -4*(9*25+9*9+25), 4*(9*9+25+9), -4*9] := by decide

-- A second minimal tree has center eccentricity four: 2 branches
-- with L=10, 2 leaf children and 6 stars, and 6 with L=9,
-- nine depth-two children of type t=3 (two stars of size three).
theorem witness_radius4_counts :
    1+2+6*10=63 ∧ 1+9*(1+2*3)=64 ∧ 3+2*63+6*64=513 ∧
    10*(2+6+1)=90 ∧ 9*2=18 ∧ 9*(9+1)=90 ∧ (3-1)*9=18 ∧
    2*10+6*9=74 ∧ 2*9+6*8=66 := by decide

theorem witness_radius4_polynomial :
    ([10*90, -10*107-2*90-74, 10*18+2*107+66, -2*18] : List Int) =
    [4*9*25, -4*(9*25+9*9+25), 4*(9*9+25+9), -4*9] := by decide

end PSTTwoPoleMin13
#print axioms PSTTwoPoleMin13.centers256
#print axioms PSTTwoPoleMin13.centers384a
#print axioms PSTTwoPoleMin13.centers384b
#print axioms PSTTwoPoleMin13.no_stars_finite
#print axioms PSTTwoPoleMin13.no_stars
#print axioms PSTTwoPoleMin13.odd_divisor
#print axioms PSTTwoPoleMin13.deficit_even
#print axioms PSTTwoPoleMin13.branch_even
#print axioms PSTTwoPoleMin13.good50
#print axioms PSTTwoPoleMin13.good30
#print axioms PSTTwoPoleMin13.good126
#print axioms PSTTwoPoleMin13.good98
#print axioms PSTTwoPoleMin13.reject256
#print axioms PSTTwoPoleMin13.reject384a
#print axioms PSTTwoPoleMin13.reject384b
#print axioms PSTTwoPoleMin13.witness_counts
#print axioms PSTTwoPoleMin13.witness_polynomial
#print axioms PSTTwoPoleMin13.small_edges
#print axioms PSTTwoPoleMin13.small_gap_factors
#print axioms PSTTwoPoleMin13.gap_eq24
#print axioms PSTTwoPoleMin13.ad_le
#print axioms PSTTwoPoleMin13.no_good_odd
#print axioms PSTTwoPoleMin13.sum_mod8
#print axioms PSTTwoPoleMin13.sum_mod4
#print axioms PSTTwoPoleMin13.sum_lower
#print axioms PSTTwoPoleMin13.sum_upper
#print axioms PSTTwoPoleMin13.no_nonempty_odd
#print axioms PSTTwoPoleMin13.witness_radius4_counts
#print axioms PSTTwoPoleMin13.witness_radius4_polynomial
