import Std

namespace Sniper27.Sumfree

/-- The strict two-sum predicate. Both summands are positive and distinct. -/
def TwoSum (S : Nat → Prop) (n : Nat) : Prop :=
  ∃ a b, 0 < a ∧ a < b ∧ S a ∧ S b ∧ a + b = n

def Greedy (f g : Nat) (S : Nat → Prop) : Prop :=
  (∀ n, n ≤ g → (S n ↔ n = f ∨ n = g)) ∧
  (∀ n, g < n → (S n ↔ ¬ TwoSum S n))

theorem greedy_unique {f g : Nat} {S T : Nat → Prop}
    (hS : Greedy f g S) (hT : Greedy f g T) : ∀ n, S n ↔ T n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n ≤ g
    · exact (hS.1 n hn).trans (hT.1 n hn).symm
    · have hsum : TwoSum S n ↔ TwoSum T n := by
        constructor
        · rintro ⟨a,b,ha,hab,hsa,hsb,he⟩
          exact ⟨a,b,ha,hab,(ih a (by omega)).mp hsa,(ih b (by omega)).mp hsb,he⟩
        · rintro ⟨a,b,ha,hab,hta,htb,he⟩
          exact ⟨a,b,ha,hab,(ih a (by omega)).mpr hta,(ih b (by omega)).mpr htb,he⟩
      exact (hS.2 n (by omega)).trans ((not_congr hsum).trans (hT.2 n (by omega)).symm)

/-- Every solution of the greedy equations is unbounded. -/
theorem greedy_unbounded {f g : Nat} {S : Nat → Prop} (h : Greedy f g S) :
    ∀ B, ∃ n, B < n ∧ S n := by
  intro B
  classical
  by_cases hn : ∃ n, B < n ∧ S n
  · exact hn
  exfalso
  have hno : ∀ a, S a → a ≤ B := by
    intro a ha
    by_cases h : a ≤ B
    · exact h
    · exact False.elim (hn ⟨a,by omega,ha⟩)
  let n := 2*B+g+1
  have hnB : B < n := by omega
  have hng : g < n := by omega
  have ns : ¬ TwoSum S n := by
    rintro ⟨a,b,_,_,ha,hb,hs⟩
    have haB := hno a ha
    have hbB := hno b hb
    omega
  exact hn ⟨n,hnB,(h.2 n hng).mpr ns⟩

/-- Any periodic characteristic tail forces a periodic strict-sum tail.
    The backward direction handles the collision b-p=a by reducing a instead. -/
theorem twosum_periodic {S : Nat → Prop} {p t : Nat} (hp : 0 < p)
    (hS : ∀ n, t ≤ n → (S n ↔ S (n+p))) :
    ∀ n, 2*t+3*p ≤ n → (TwoSum S n ↔ TwoSum S (n+p)) := by
  intro n hn
  constructor
  · rintro ⟨a,b,ha,hab,hsa,hsb,hsum⟩
    have hbt : t ≤ b := by omega
    exact ⟨a,b+p,ha,by omega,hsa,(hS b hbt).mp hsb,by omega⟩
  · rintro ⟨a,b,ha,hab,hsa,hsb,hsum⟩
    have hbpt : t ≤ b-p := by omega
    have hbpos : 0 < b-p := by omega
    have hbe : b-p+p=b := by omega
    have hsb' : S (b-p) := (hS (b-p) hbpt).mpr (by simpa only [hbe] using hsb)
    by_cases hlt : a < b-p
    · exact ⟨a,b-p,ha,hlt,hsa,hsb',by omega⟩
    by_cases he : a=b-p
    · have hapt : t ≤ a-p := by omega
      have hape : a-p+p=a := by omega
      have hs' : S (a-p) := (hS (a-p) hapt).mpr (by simpa only [hape] using hsa)
      exact ⟨a-p,b,by omega,by omega,hs',hsb,by omega⟩
    · exact ⟨b-p,a,hbpos,by omega,hsb',hsa,by omega⟩

/-- A finite certificate suffices for the greedy equation on an infinite periodic tail. -/
theorem finite_certificate {f g t p N : Nat} {S : Nat → Prop}
    (hp : 0 < p) (hN : g < N) (ht : 2*t+3*p ≤ N)
    (hperiod : ∀ n, t ≤ n → (S n ↔ S (n+p)))
    (hseed : ∀ n, n ≤ g → (S n ↔ n=f ∨ n=g))
    (hcheck : ∀ n, g < n → n < N+p → (S n ↔ ¬ TwoSum S n)) : Greedy f g S := by
  refine ⟨hseed,?_⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hng
    by_cases h : n < N+p
    · exact hcheck n hng h
    · have hlt : n-p < n := by omega
      have hng' : g < n-p := by omega
      have htail : t ≤ n-p := by omega
      have htail2 : 2*t+3*p ≤ n-p := by omega
      have hstep : n-p+p=n := by omega
      have h := (hperiod (n-p) htail).symm.trans ((ih (n-p) hlt hng').trans
        (not_congr (twosum_periodic hp hperiod (n-p) htail2)))
      simpa only [hstep] using h

/-- Exact three-digit encoding of a nonnegative integer for fixed positive f,m. -/
def Encode (f m j q r : Nat) := j*m + q*f + r

theorem encode_exists {f m : Nat} (hf : 0 < f) (hm : 0 < m) (n : Nat) :
    ∃ j q r, r < f ∧ q*f+r < m ∧ Encode f m j q r = n := by
  let j := n/m
  let s := n%m
  let q := s/f
  let r := s%f
  have hr : r < f := Nat.mod_lt _ hf
  have hs : s < m := Nat.mod_lt _ hm
  have hqr : q*f+r=s := by
    dsimp [q,r]
    rw [Nat.mul_comm]
    exact Nat.div_add_mod _ _
  have hj : j*m+s=n := by
    dsimp [j,s]
    rw [Nat.mul_comm]
    exact Nat.div_add_mod _ _
  exact ⟨j,q,r,hr,by omega,by unfold Encode; omega⟩

theorem digit_unique {f q r q' r' : Nat} (hf : 0 < f)
    (hr : r < f) (hr' : r' < f) (h : q*f+r=q'*f+r') : q=q' ∧ r=r' := by
  have h1 : (q*f+r)/f=q := by
    rw [Nat.mul_comm q f, Nat.mul_add_div hf, Nat.div_eq_of_lt hr, Nat.add_zero]
  have h2 : (q'*f+r')/f=q' := by
    rw [Nat.mul_comm q' f, Nat.mul_add_div hf, Nat.div_eq_of_lt hr', Nat.add_zero]
  have hq : q=q' := by rw [← h1, h, h2]
  subst q'
  exact ⟨rfl,by omega⟩

theorem encode_unique {f m j q r j' q' r' : Nat} (hf : 0 < f) (hm : 0 < m)
    (hr : r < f) (hr' : r' < f) (hs : q*f+r < m) (hs' : q'*f+r' < m)
    (he : Encode f m j q r = Encode f m j' q' r') : j=j' ∧ q=q' ∧ r=r' := by
  unfold Encode at he
  have h : j*m+(q*f+r) = j'*m+(q'*f+r') := by omega
  obtain ⟨hj,hsame⟩ := digit_unique hm hs hs' h
  exact ⟨hj,digit_unique hf hr hr' hsame⟩

/-- Residue bounds are precisely lexicographic in the digit pair. -/
theorem digit_lt {f q r q' r' : Nat} (hr : r < f) (hr' : r' < f) :
    q*f+r < q'*f+r' ↔ q<q' ∨ (q=q' ∧ r<r') := by
  constructor
  · intro h
    by_cases hq : q<q'
    · exact Or.inl hq
    · have hge : q' ≤ q := by omega
      by_cases he : q=q'
      · exact Or.inr ⟨he,by subst q'; omega⟩
      · have hle : q'+1 ≤ q := by omega
        have hm := Nat.mul_le_mul_right f hle
        rw [Nat.add_mul, Nat.one_mul] at hm
        omega
  · rintro (h|⟨rfl,h⟩)
    · have hle : q+1 ≤ q' := by omega
      have hm := Nat.mul_le_mul_right f hle
      rw [Nat.add_mul,Nat.one_mul] at hm
      omega
    · omega

/-- Addition of two bounded residues requires exactly a carry 0 or 1. -/
theorem residue_carry {a b m : Nat} (ha : a<m) (hb : b<m) :
    ∃ c r : Nat, c≤1 ∧ r<m ∧ a+b=c*m+r := by
  by_cases h : a+b<m
  · exact ⟨0,a+b,by decide,h,by simp⟩
  · exact ⟨1,a+b-m,by decide,by omega,by simp; omega⟩

/-- Signed digit normalization: the raw digit for a sum or cyclic difference
    lies in (-f,2f), so a carry from {-1,0,1} is exhaustive. -/
theorem signed_digit_carry {f v : Int} (_hf : 0 < f) (hl : -f < v) (hu : v < 2*f) :
    ∃ t r : Int, -1 ≤ t ∧ t ≤ 1 ∧ 0 ≤ r ∧ r < f ∧ v=t*f+r := by
  by_cases h : v < 0
  · exact ⟨-1,v+f,by decide,by decide,by omega,by omega,by simp; omega⟩
  by_cases h' : v<f
  · exact ⟨0,v,by decide,by decide,by omega,h',by simp⟩
  · exact ⟨1,v-f,by decide,by decide,by omega,by omega,by simp; omega⟩

/-- Proof of the modular subtraction carry 0 or 1, independently of any library. -/
theorem residue_difference {a b m : Nat} (ha : a<m) (hb : b<m) :
    ∃ c d : Nat, c≤1 ∧ d<m ∧ a+d=b+c*m := by
  by_cases h : a≤b
  · exact ⟨0,b-a,by decide,by omega,by simp; omega⟩
  · exact ⟨1,b+m-a,by decide,by omega,by simp; omega⟩

/-- An arithmetic test for a nontrivial cyclic rotation of a finite binary word.
    A rotation stabilizes the word iff no accepted residue is sent to a rejected
    one, because the rotation is a permutation of the finite residue set.
    This version uses the stronger symmetric mismatch predicate. -/
def Rotates (R : Nat → Prop) (m d : Nat) : Prop :=
  ∀ a, a<m → (R a ↔ R ((a+d)%m))

theorem rotation_iff_no_mismatch {R : Nat → Prop} {m d : Nat} :
    Rotates R m d ↔ ¬ ∃ a, a<m ∧ ¬(R a ↔ R ((a+d)%m)) := by
  classical
  simp [Rotates]

/-- The one-sided forbidden-difference test used by the ISL checker. -/
theorem forward_rotation {R : Nat → Prop} {m d : Nat} (hm : 0 < m)
    (hf : ∀ a, a<m → R a → R ((a+d)%m)) : Rotates R m d := by
  have iter : ∀ k a, a<m → R a → R ((a+k*d)%m) := by
    intro k
    induction k with
    | zero => intro a ha hr; simpa [Nat.mod_eq_of_lt ha] using hr
    | succ k ih =>
      intro a ha hr
      have hh := hf ((a+k*d)%m) (Nat.mod_lt _ hm) (ih a ha hr)
      rw [Nat.mod_add_mod] at hh
      simpa only [Nat.succ_mul, Nat.add_assoc] using hh
  intro a ha
  constructor
  · exact hf a ha
  · intro h
    have hh := iter (m-1) ((a+d)%m) (Nat.mod_lt _ hm) h
    rw [Nat.mod_add_mod] at hh
    have he : d+(m-1)*d=m*d := by
      calc d+(m-1)*d = (1+(m-1))*d := by rw [Nat.add_mul,Nat.one_mul]
        _ = m*d := by congr 1 <;> omega
    rw [Nat.add_assoc,he,Nat.add_mod,Nat.mul_mod_right,Nat.add_zero,Nat.mod_mod,Nat.mod_eq_of_lt ha] at hh
    exact hh

def Tail (S R : Nat → Prop) (m t : Nat) : Prop :=
  ∀ n, t≤n → (S n ↔ R (n%m))

def PeriodFrom (S : Nat → Prop) (p t : Nat) : Prop :=
  ∀ n, t≤n → (S n ↔ S (n+p))

theorem eventual_period_rotation {S R : Nat → Prop} {m t p : Nat}
    (hm : 0<m) (ht : Tail S R m t) :
    (∃ u, PeriodFrom S p u) ↔ Rotates R m p := by
  constructor
  · rintro ⟨u,hu⟩ a ha
    let n := (t+u)*m+a
    have hmul : t+u ≤ (t+u)*m := by
      have h := Nat.mul_le_mul_left (t+u) (show 1≤m by omega)
      simpa using h
    have hnt : t≤n := by dsimp [n]; omega
    have hnu : u≤n := by dsimp [n]; omega
    have hnp : t≤n+p := by omega
    have hmod : n%m=a := by
      dsimp [n]
      rw [Nat.add_mod,Nat.mul_mod_left,Nat.zero_add,Nat.mod_mod,Nat.mod_eq_of_lt ha]
    have hpmod : (n+p)%m=(a+p)%m := by
      rw [Nat.add_mod,hmod]
      rw [Nat.add_comm a, Nat.mod_add_mod, Nat.add_comm]
    have h := (ht n hnt).symm.trans ((hu n hnu).trans (ht (n+p) hnp))
    simpa only [hmod,hpmod] using h
  · intro h
    refine ⟨t,?_⟩
    intro n hn
    have he : ((n%m)+p)%m=(n+p)%m := Nat.mod_add_mod _ _ _
    exact (ht n hn).trans ((h (n%m) (Nat.mod_lt _ hm)).trans (by rw [he]; exact (ht (n+p) (by omega)).symm))

/-- If only zero modulo m stabilizes the tail, m is its least positive period. -/
theorem least_period {S R : Nat → Prop} {m t : Nat} (hm : 0<m)
    (ht : Tail S R m t) (hzero : ∀ d, d<m → Rotates R m d → d=0) :
    (∃ u, PeriodFrom S m u) ∧
    ∀ p, 0<p → (∃ u, PeriodFrom S p u) → m≤p := by
  refine ⟨?_,?_⟩
  · apply (eventual_period_rotation hm ht).mpr
    intro a ha
    rw [Nat.add_mod_right,Nat.mod_eq_of_lt ha]
  · intro p hp h
    have hr := (eventual_period_rotation hm ht).mp h
    have hrot : Rotates R m (p%m) := by
      intro a ha
      have he : (a+p%m)%m=(a+p)%m := by
        rw [Nat.add_comm a, Nat.mod_add_mod, Nat.add_comm]
      simpa only [he] using hr a ha
    have hz := hzero (p%m) (Nat.mod_lt _ hm) hrot
    by_cases hlt : p<m
    · rw [Nat.mod_eq_of_lt hlt] at hz; omega
    · omega

/-- Any periodic tail of the greedy set agrees with the canonical periodic
    extension, even if it starts before the initially certified tail. -/
theorem earlier_tail_agrees {S R : Nat → Prop} {m t p u : Nat}
    (hm : 0<m) (hp : 0<p) (ht : Tail S R m t) (hu : PeriodFrom S p u) :
    Tail S R m u := by
  have hrot := (eventual_period_rotation hm ht).mp ⟨u,hu⟩
  have both : ∀ k n, u≤n → (S n ↔ S (n+k*p)) ∧ (R (n%m) ↔ R ((n+k*p)%m)) := by
    intro k
    induction k with
    | zero => intro n hn; simp
    | succ k ih =>
      intro n hn
      obtain ⟨hs,hr⟩ := ih n hn
      have hsn := hu (n+k*p) (by omega)
      have hrn := hrot ((n+k*p)%m) (Nat.mod_lt _ hm)
      rw [Nat.mod_add_mod] at hrn
      rw [Nat.succ_mul,← Nat.add_assoc]
      exact ⟨hs.trans hsn,hr.trans hrn⟩
  intro n hn
  have hmul : t≤t*p := by
    have h := Nat.mul_le_mul_left t (show 1≤p by omega)
    simpa using h
  obtain ⟨hs,hr⟩ := both t n hn
  exact hs.trans ((ht (n+t*p) (by omega)).trans hr.symm)

/-- A witnessed last mismatch forces the claimed earliest onset for any
    positive eventual period. -/
theorem onset_minimal {S R : Nat → Prop} {m L : Nat} (hm : 0<m)
    (ht : Tail S R m (L+1)) (hbad : ¬(S L ↔ R (L%m))) :
    ∀ p u, 0<p → PeriodFrom S p u → L+1≤u := by
  intro p u hp hu
  by_cases h : u≤L
  · exact False.elim (hbad (earlier_tail_agrees hm hp ht hu L h))
  · omega

#print axioms greedy_unique
#print axioms greedy_unbounded
#print axioms twosum_periodic
#print axioms finite_certificate
#print axioms encode_exists
#print axioms encode_unique
#print axioms digit_lt
#print axioms residue_carry
#print axioms signed_digit_carry
#print axioms residue_difference
#print axioms rotation_iff_no_mismatch
#print axioms forward_rotation
#print axioms eventual_period_rotation
#print axioms least_period
#print axioms earlier_tail_agrees
#print axioms onset_minimal

end Sniper27.Sumfree
