import Std

namespace GreedyCertificate116

-- Literal strict (distinct positive summands) formulation.
def StrictSum (S : Nat → Prop) (n : Nat) : Prop :=
  ∃ a b : Nat, 0 < a ∧ a < b ∧ S a ∧ S b ∧ a + b = n

def Greedy (f g : Nat) (S : Nat → Prop) : Prop :=
  (∀ n : Nat, n ≤ g → (S n ↔ n = f ∨ n = g)) ∧
  (∀ n : Nat, g < n → (S n ↔ ¬ StrictSum S n))

def PeriodicFrom (S : Nat → Prop) (t p : Nat) : Prop :=
  ∀ n : Nat, t ≤ n → (S n ↔ S (n + p))

theorem recurrence_unique {f g : Nat} {S T : Nat → Prop}
    (hs : Greedy f g S) (ht : Greedy f g T) : ∀ n, S n ↔ T n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n ≤ g
    · exact (hs.1 n h).trans (ht.1 n h).symm
    · have hsum : StrictSum S n ↔ StrictSum T n := by
        constructor
        · rintro ⟨a,b,ha,hab,hsa,hsb,he⟩
          exact ⟨a,b,ha,hab,(ih a (by omega)).mp hsa,(ih b (by omega)).mp hsb,he⟩
        · rintro ⟨a,b,ha,hab,hta,htb,he⟩
          exact ⟨a,b,ha,hab,(ih a (by omega)).mpr hta,(ih b (by omega)).mpr htb,he⟩
      exact (hs.2 n (by omega)).trans ((not_congr hsum).trans (ht.2 n (by omega)).symm)

-- Complement/overlap certificate: nothing assumed about how S was found.
theorem exact_certificate {f g : Nat} {S : Nat → Prop}
    (seeds : ∀ n, n ≤ g → (S n ↔ n = f ∨ n = g))
    (disjoint : ∀ n, g < n → ¬ (S n ∧ StrictSum S n))
    (cover : ∀ n, g < n → S n ∨ StrictSum S n) : Greedy f g S := by
  refine ⟨seeds, ?_⟩
  intro n hn
  constructor
  · intro hnS hsum
    exact disjoint n hn ⟨hnS,hsum⟩
  · intro hnSum
    rcases cover n hn with hS | hsum
    · exact hS
    · exact False.elim (hnSum hsum)

theorem greedy_unbounded {f g : Nat} {S : Nat → Prop}
    (hs : Greedy f g S) (B : Nat) : ∃ n, B < n ∧ S n := by
  classical
  apply Classical.byContradiction
  intro hn
  have hsmall : ∀ a, S a → a ≤ B := by
    intro a ha
    by_cases h : a ≤ B
    · exact h
    · exact False.elim (hn ⟨a,by omega,ha⟩)
  let n := 2*B+g+1
  have hnot : ¬ StrictSum S n := by
    rintro ⟨a,b,ha,hab,hsa,hsb,he⟩
    have h1 := hsmall a hsa
    have h2 := hsmall b hsb
    dsimp [n] at he
    omega
  have hmem := (hs.2 n (by dsimp [n]; omega)).mpr hnot
  exact hn ⟨n,by dsimp [n]; omega,hmem⟩

-- Distinct-sum membership is periodic from the explicit cutoff 2t+3p.
-- The collision b-p=a is the reason a second summand must be movable.
theorem strictSum_periodic {S : Nat → Prop} {t p : Nat}
    (hp : 0 < p) (hpos : ¬ S 0) (hper : PeriodicFrom S t p) :
    PeriodicFrom (StrictSum S) (2*t+3*p) p := by
  intro n hn
  constructor
  · rintro ⟨a,b,ha,hab,hsa,hsb,he⟩
    have ht : t ≤ b := by omega
    exact ⟨a,b+p,ha,by omega,hsa,(hper b ht).mp hsb,by omega⟩
  · rintro ⟨a,b,ha,hab,hsa,hsb,he⟩
    have hbt : t ≤ b-p := by omega
    have hbp : b-p+p=b := by omega
    have hsb' : S (b-p) := (hper (b-p) hbt).mpr (by simpa only [hbp] using hsb)
    have hbp_pos : 0 < b-p := by
      apply Classical.byContradiction
      intro h
      have hz : b-p=0 := by omega
      exact hpos (hz ▸ hsb')
    by_cases hc : a = b-p
    · have hat : t ≤ a-p := by omega
      have hap : a-p+p=a := by omega
      have hsa' : S (a-p) := (hper (a-p) hat).mpr (by simpa only [hap] using hsa)
      have hap_pos : 0 < a-p := by
        apply Classical.byContradiction
        intro h
        have hz : a-p=0 := by omega
        exact hpos (hz ▸ hsa')
      exact ⟨a-p,b,hap_pos,by omega,hsa',hsb,by omega⟩
    · by_cases hh : a < b-p
      · exact ⟨a,b-p,ha,hh,hsa,hsb',by omega⟩
      · exact ⟨b-p,a,hbp_pos,by omega,hsb',hsa,by omega⟩

-- Every certificate whose eventual period is known may be checked on the
-- literal finite interval g<n<max(g+1,2t+3p)+p.  No extrapolation premise.
theorem finite_certificate {S : Nat → Prop} {f g t p : Nat}
    (hp : 0 < p) (hpos : ¬ S 0) (hper : PeriodicFrom S t p)
    (hseed : ∀ n, n ≤ g → (S n ↔ n=f ∨ n=g))
    (hfinite : ∀ n, g<n → n < max (g+1) (2*t+3*p)+p →
        (S n ↔ ¬ StrictSum S n)) : Greedy f g S := by
  refine ⟨hseed, ?_⟩
  have hs := strictSum_periodic hp hpos hper
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hb : n < max (g+1) (2*t+3*p)+p
    · exact hfinite n hn hb
    · have hnp : n-p+p=n := by omega
      have hgt : g<n-p := by omega
      have hi := ih (n-p) (by omega) hgt
      have ht := hper (n-p) (by omega)
      have hsum := hs (n-p) (by omega)
      rw [hnp] at ht hsum
      exact ht.symm.trans (hi.trans (not_congr hsum))

-- Normalization of one digit in an integer sum, including negative carry.
theorem digit_carry (f z : Int) (hf : 0<f) (hz1 : -f<z) (hz2 : z<2*f) :
    ∃ d r : Int, (d = -1 ∨ d=0 ∨ d=1) ∧ r=z-d*f ∧ 0≤r ∧ r<f := by
  by_cases hn : z<0
  · refine ⟨-1,z+f,Or.inl rfl,?_,by omega,by omega⟩
    simp
  · by_cases hh : z<f
    · exact ⟨0,z,Or.inr (Or.inl rfl),by simp,by omega,hh⟩
    · exact ⟨1,z-f,Or.inr (Or.inr rfl),by simp,by omega,by omega⟩

-- Sum of two normalized block residues requires only one binary block carry.
theorem block_carry (m a b : Int) (hm : 0<m) (ha : 0≤a ∧ a<m)
    (hb : 0≤b ∧ b<m) : ∃ c s : Int,
    (c=0 ∨ c=1) ∧ s=a+b-c*m ∧ 0≤s ∧ s<m := by
  by_cases hh : a+b<m
  · exact ⟨0,a+b,Or.inl rfl,by simp,by omega,hh⟩
  · exact ⟨1,a+b-m,Or.inr rfl,by simp,by omega,by omega⟩

-- Source case f=1, g odd: positive seed 1 and every odd n≥g.
def oddOne (g n : Nat) : Prop := n=1 ∨ (g≤n ∧ n%2=1)

theorem odd_first_seed (g : Nat) (hg : 1<g) (ho : g%2=1) :
    Greedy 1 g (oddOne g) := by
  refine ⟨?_,?_⟩
  · intro n hn
    simp only [oddOne]
    omega
  · intro n hn
    constructor
    · intro hmem hsum
      rcases hsum with ⟨a,b,ha,hab,hsa,hsb,he⟩
      simp only [oddOne] at hmem hsa hsb
      omega
    · intro hnot
      simp only [oddOne]
      apply Classical.byContradiction
      intro hnodd
      have hnEven : n%2=0 := by omega
      apply hnot
      refine ⟨1,n-1,by omega,by omega,Or.inl rfl,Or.inr ⟨by omega,by omega⟩,by omega⟩

#print axioms recurrence_unique
#print axioms exact_certificate
#print axioms greedy_unbounded
#print axioms strictSum_periodic
#print axioms finite_certificate
#print axioms digit_carry
#print axioms block_carry
#print axioms odd_first_seed
end GreedyCertificate116
