import Std

/-! Weighted directed paths, rank two. Vertices are indexed 0,...,n-1.
    cut i=true means the edge between i-1 and i points left.
    Sentinel cut 0=false, cut n=true encode the absence of boundary edges.
    All statements below are exact integer/Nat statements; no analytic axiom. -/
namespace ForestPathMaxPole91

def mass (w : Nat → Nat) (l : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass w l k + w (l+k)

def bit (b : Bool) : Int := if b then 1 else 0

def exponent (w : Nat → Nat) (cut : Nat → Bool) (M j : Nat) : Int :=
  (w j : Int) + (M : Int) * (bit (cut (j+1)) - bit (cut j))

def esum (w : Nat → Nat) (cut : Nat → Bool) (M l : Nat) : Nat → Int
  | 0 => 0
  | k+1 => esum w cut M l k + exponent w cut M (l+k)

def source (cut : Nat → Bool) (j : Nat) : Prop :=
  cut j = true ∧ cut (j+1) = false

def ideal (cut : Nat → Bool) (n l k : Nat) : Prop :=
  0 < k ∧ l+k ≤ n ∧ (l=0 ∨ cut l=true) ∧ (l+k=n ∨ cut (l+k)=false)

def outdeg (cut : Nat → Bool) (j : Nat) : Nat :=
  (if cut j then 1 else 0) + (if cut (j+1) then 0 else 1)

def member (l k j : Nat) : Prop := l≤j ∧ j<l+k

-- Literal down-set condition on every oriented edge of the path.
def downset (cut : Nat → Bool) (n l k : Nat) : Prop :=
  ∀ i, 0<i → i<n →
    if cut i then (member l k (i-1) → member l k i)
    else (member l k i → member l k (i-1))

 theorem exponent_outdegree (w : Nat → Nat) (cut : Nat → Bool) (M j : Nat) :
    exponent w cut M j = (w j : Int) + (M : Int)*(1-(outdeg cut j : Int)) := by
  cases h : cut j <;> cases h' : cut (j+1) <;> simp [exponent,bit,outdeg,h,h'] <;> omega

 theorem source_iff_outdegree (cut : Nat → Bool) (j : Nat) :
    source cut j ↔ outdeg cut j=2 := by
  cases h : cut j <;> cases h' : cut (j+1) <;> simp [source,outdeg,h,h']

 theorem interval_downset_iff (cut : Nat → Bool) (n l k : Nat)
    (hk : 0<k) (hr : l+k≤n) :
    downset cut n l k ↔ ideal cut n l k := by
  constructor
  · intro h
    refine ⟨hk,hr,?_,?_⟩
    · by_cases hl : l=0
      · exact Or.inl hl
      · right
        cases hdir : cut l with
        | true => rfl
        | false =>
          have hmem := h l (by omega) (by omega)
          simp only [hdir, Bool.false_eq_true, ↓reduceIte] at hmem
          have hbad := hmem (by unfold member; omega)
          unfold member at hbad
          omega
    · by_cases hright : l+k=n
      · exact Or.inl hright
      · right
        cases hdir : cut (l+k) with
        | false => rfl
        | true =>
          have hmem := h (l+k) (by omega) (by omega)
          simp only [hdir, ↓reduceIte] at hmem
          have hbad := hmem (by unfold member; omega)
          unfold member at hbad
          omega
  · intro h i hi hi'
    cases hdir : cut i with
    | true =>
      simp only [↓reduceIte]
      intro hmem
      unfold member at hmem ⊢
      have hR := h.2.2.2
      rcases hR with he|he
      · omega
      · by_cases heq : i=l+k
        · rw [←heq] at he
          simp [he] at hdir
        · omega
    | false =>
      simp only [Bool.false_eq_true, ↓reduceIte]
      intro hmem
      unfold member at hmem ⊢
      have hL := h.2.2.1
      rcases hL with he|he
      · omega
      · by_cases heq : i=l
        · rw [←heq] at he
          simp [he] at hdir
        · omega

 theorem mass_add (w : Nat → Nat) (l k j : Nat) :
    mass w l (k+j) = mass w l k + mass w (l+k) j := by
  induction j with
  | zero => simp [mass]
  | succ j ih =>
    rw [Nat.add_succ, mass, mass, ih]
    simp [Nat.add_assoc]

 theorem esum_telescopes (w : Nat → Nat) (cut : Nat → Bool) (M l k : Nat) :
    esum w cut M l k = (mass w l k : Int) +
      (M : Int) * (bit (cut (l+k)) - bit (cut l)) := by
  induction k with
  | zero => simp [esum, mass]
  | succ k ih =>
    rw [esum, ih, mass, exponent]
    simp only [Int.natCast_add, Nat.add_succ, Nat.add_zero]
    rw [Int.mul_sub, Int.mul_sub, Int.mul_sub]
    omega

 theorem full_exponent (w : Nat → Nat) (cut : Nat → Bool) (n : Nat)
    (h0 : cut 0=false) (hn : cut n=true) :
    esum w cut (mass w 0 n) 0 n = 2 * (mass w 0 n : Int) := by
  rw [esum_telescopes]
  simp [h0, hn, bit]
  omega

 theorem interior_exponent (w : Nat → Nat) (cut : Nat → Bool) (M n l k : Nat)
    (h : ideal cut n l k) (hl : 0<l) (hr : l+k<n) :
    esum w cut M l k = (mass w l k : Int) - (M : Int) := by
  rcases h with ⟨_,_,hL,hR⟩
  have hL' : cut l = true := hL.resolve_left (by omega)
  have hR' : cut (l+k) = false := hR.resolve_left (by omega)
  rw [esum_telescopes]
  simp [bit,hL',hR']
  omega

 theorem prefix_exponent (w : Nat → Nat) (cut : Nat → Bool) (M n k : Nat)
    (h0 : cut 0=false) (h : ideal cut n 0 k) (hk : k<n) :
    esum w cut M 0 k = (mass w 0 k : Int) := by
  have hR : cut k=false := by
    rcases h.2.2.2 with he | hb
    · omega
    · simpa using hb
  rw [esum_telescopes]
  simp [bit,h0,hR]

 theorem suffix_exponent (w : Nat → Nat) (cut : Nat → Bool) (M n l k : Nat)
    (hn : cut n=true) (h : ideal cut n l k) (hl : 0<l) (hr : l+k=n) :
    esum w cut M l k = (mass w l k : Int) := by
  have hL : cut l=true := h.2.2.1.resolve_left (by omega)
  rw [esum_telescopes]
  simp [bit,hL,hr,hn]

 theorem mass_positive (w : Nat → Nat) (l k : Nat)
    (hw : ∀ j, l≤j → j<l+k → 0<w j) (hk : 0<k) : 0 < mass w l k := by
  cases k with
  | zero => omega
  | succ k =>
    rw [mass]
    have hp := hw (l+k) (by omega) (by omega)
    omega

 theorem source_in_interval (cut : Nat → Bool) (l k : Nat)
    (hl : cut l=true) (hr : cut (l+k)=false) :
    ∃ j, l≤j ∧ j<l+k ∧ source cut j := by
  induction k with
  | zero => simp_all
  | succ k ih =>
    cases h : cut (l+k) with
    | false =>
      obtain ⟨j,hj,hj',hs⟩ := ih h
      exact ⟨j,hj,by omega,hs⟩
    | true =>
      exact ⟨l+k,by omega,by omega,h,by simpa only [Nat.add_succ] using hr⟩

 theorem mass_contains (w : Nat → Nat) (l k j : Nat)
    (hl : l≤j) (hr : j<l+k) :
    w j ≤ mass w l k := by
  have hsplit : k = (j-l)+1+(l+k-j-1) := by omega
  calc
    w j ≤ mass w l ((j-l)+1) := by
      rw [mass]
      have he : l+(j-l)=j := by omega
      rw [he]
      omega
    _ ≤ mass w l k := by
      have hm := mass_add w l ((j-l)+1) (l+k-j-1)
      rw [←hsplit] at hm
      omega

 theorem mass_eq_vertex (w : Nat → Nat) (l k j : Nat)
    (hl : l≤j) (hr : j<l+k)
    (hw : ∀ i, l≤i → i<l+k → 0<w i)
    (he : mass w l k = w j) : k=1 ∧ j=l := by
  have hsplit : k = (j-l)+1+(l+k-j-1) := by omega
  have hmass : mass w l k = mass w l (j-l) + w j + mass w (j+1) (l+k-j-1) := by
    have hm := mass_add w l ((j-l)+1) (l+k-j-1)
    rw [←hsplit] at hm
    have h1 : l+(j-l)=j := by omega
    have h2 : l+(j-l+1)=j+1 := by omega
    rw [mass, h1, h2] at hm
    exact hm
  have hleft : mass w l (j-l)=0 := by omega
  have hright : mass w (j+1) (l+k-j-1)=0 := by omega
  by_cases hj : j=l
  · have hk : k=1 := by
      by_cases hn : k=1
      · exact hn
      · have hp := mass_positive w (j+1) (l+k-j-1) (by
          intro i hi hi'; exact hw i (by omega) (by omega)) (by omega)
        omega
    exact ⟨hk,hj⟩
  · have hp := mass_positive w l (j-l) (by
      intro i hi hi'; exact hw i hi (by omega)) (by omega)
    omega

 theorem interior_minimum (w : Nat → Nat) (cut : Nat → Bool) (n l k c : Nat)
    (h : ideal cut n l k) (hl : 0<l) (hr : l+k<n)
    (hw : ∀ j, j<n → 0<w j)
    (hmin : ∀ j, j<n → source cut j → c≤w j) :
    c≤mass w l k ∧
      (mass w l k=c → k=1 ∧ source cut l ∧ w l=c) := by
  have hL := h.2.2.1.resolve_left (by omega)
  have hR := h.2.2.2.resolve_left (by omega)
  obtain ⟨j,hj,hj',hs⟩ := source_in_interval cut l k hL hR
  have hm := hmin j (by omega) hs
  have hc := mass_contains w l k j hj hj'
  refine ⟨by omega,?_⟩
  intro he
  have he' : mass w l k=w j := by omega
  obtain ⟨hk,hj0⟩ := mass_eq_vertex w l k j hj hj' (by
    intro i hi hi'; exact hw i (by omega)) he'
  subst j
  exact ⟨hk,hs,by omega⟩

 theorem prefix_minimum_complement (w : Nat → Nat) (n k c : Nat)
    (hk : k<n) (hw : ∀ j, j<n → 0<w j) (hmin : c≤w (n-1)) :
    mass w 0 k + c ≤ mass w 0 n ∧
      (mass w 0 k + c = mass w 0 n → k=n-1 ∧ w (n-1)=c) := by
  have hsplit : n=k+(n-k) := by omega
  have hm : mass w 0 n = mass w 0 k + mass w k (n-k) := by
    have h := mass_add w 0 k (n-k)
    rw [←hsplit] at h
    simpa only [Nat.zero_add] using h
  have hc := mass_contains w k (n-k) (n-1) (by omega) (by omega)
  refine ⟨by omega,?_⟩
  intro he
  have he' : mass w k (n-k)=w (n-1) := by omega
  obtain ⟨h1,h2⟩ := mass_eq_vertex w k (n-k) (n-1) (by omega) (by omega)
    (by intro i hi hi'; exact hw i (by omega)) he'
  exact ⟨by omega,by omega⟩

 theorem suffix_minimum_complement (w : Nat → Nat) (n l k c : Nat)
    (hl : 0<l) (hr : l+k=n) (hw : ∀ j, j<n → 0<w j) (hmin : c≤w 0) :
    mass w l k + c ≤ mass w 0 n ∧
      (mass w l k + c = mass w 0 n → l=1 ∧ w 0=c) := by
  have hm : mass w 0 n = mass w 0 l + mass w l k := by
    rw [←hr,mass_add]
    simp
  have hc := mass_contains w 0 l 0 (by omega) (by omega)
  refine ⟨by omega,?_⟩
  intro he
  have he' : mass w 0 l=w 0 := by omega
  obtain ⟨h1,h2⟩ := mass_eq_vertex w 0 l 0 (by omega) (by omega)
    (by intro i hi hi'; exact hw i (by omega)) he'
  exact ⟨h1,by omega⟩

 theorem maximal_exponent_classification (w : Nat → Nat) (cut : Nat → Bool)
    (n l k c : Nat) (h0 : cut 0=false) (hn : cut n=true)
    (h : ideal cut n l k) (hproper : l≠0 ∨ l+k≠n)
    (hw : ∀ j, j<n → 0<w j)
    (hc0 : c≤w 0) (hcn : c≤w (n-1))
    (hmin : ∀ j, j<n → source cut j → c≤w j) :
    (let M := mass w 0 n;
    let E := esum w cut M l k;
    -(M : Int)+(c : Int) ≤ E ∧ E ≤ (M : Int)-(c : Int) ∧
      (E = -(M : Int)+(c : Int) → 0<l ∧ l+k<n ∧ k=1 ∧ source cut l ∧ w l=c ∨
        M=c) ∧
      (E=(M : Int)-(c : Int) →
        (l=0 ∧ k=n-1 ∧ w (n-1)=c) ∨ (l=1 ∧ l+k=n ∧ w 0=c) ∨ M=c)) := by
  dsimp
  have hp := h.1
  have hb := h.2.1
  have hmass : mass w l k ≤ mass w 0 n := by
    have he : n=l+k+(n-l-k) := by omega
    have hs : mass w 0 n = mass w 0 l + mass w l k + mass w (l+k) (n-l-k) := by
      have h := mass_add w 0 (l+k) (n-l-k)
      rw [←he] at h
      have h' := mass_add w 0 l k
      simp only [Nat.zero_add] at h h'
      omega
    omega
  have hmc : c≤mass w 0 n := by
    have hn0 : 0<n := by omega
    have hc := mass_contains w 0 n 0 (by omega) (by omega)
    omega
  by_cases hl : l=0
  · subst l
    have hk : k<n := by omega
    have he := prefix_exponent w cut (mass w 0 n) n k h0 h hk
    obtain ⟨hm,heq⟩ := prefix_minimum_complement w n k c hk hw hcn
    rw [he]
    refine ⟨by omega,by omega,?_,?_⟩
    · intro he'
      exact Or.inr (by omega)
    · intro he'
      obtain ⟨h1,h2⟩ := heq (by omega)
      exact Or.inl ⟨rfl,h1,h2⟩
  · by_cases hr : l+k=n
    · have he := suffix_exponent w cut (mass w 0 n) n l k hn h (by omega) hr
      obtain ⟨hm,heq⟩ := suffix_minimum_complement w n l k c (by omega) hr hw hc0
      rw [he]
      refine ⟨by omega,by omega,?_,?_⟩
      · intro he'
        exact Or.inr (by omega)
      · intro he'
        obtain ⟨h1,h2⟩ := heq (by omega)
        exact Or.inr (Or.inl ⟨h1,hr,h2⟩)
    · have he := interior_exponent w cut (mass w 0 n) n l k h (by omega) (by omega)
      obtain ⟨hm,heq⟩ := interior_minimum w cut n l k c h (by omega) (by omega) hw hmin
      rw [he]
      refine ⟨by omega,by omega,?_,?_⟩
      · intro he'
        obtain ⟨h1,h2,h3⟩ := heq (by omega)
        exact Or.inl ⟨by omega,by omega,h1,h2,h3⟩
      · intro he'
        exact Or.inr (Or.inr (by omega))

 theorem maximum_isolated_order (M c : Nat) (h : 2*c<M) (E : Int)
    (hE : -(M : Int)+(c : Int) ≤ E ∧ E≤(M : Int)-(c : Int))
    (h0 : E≠0) (hd : ∃ t : Int, E=((M-c : Nat):Int)*t) :
    E=(M : Int)-(c : Int) ∨ E = -(M : Int)+(c : Int) := by
  obtain ⟨t,ht⟩ := hd
  have hK : 0<(M-c : Nat) := by omega
  have hc : ((M-c : Nat):Int) = (M : Int)-(c : Int) := by omega
  have hti : -1≤t ∧ t≤1 := by
    constructor
    · by_cases hn : -1≤t
      · exact hn
      · have hh := Int.mul_le_mul_of_nonneg_left (show t≤ -2 by omega) (show 0≤((M-c : Nat):Int) by omega)
        have hmul : ((M-c : Nat):Int) * (-2) = -2*((M-c : Nat):Int) := Int.mul_comm _ _
        rw [hmul] at hh
        omega
    · by_cases hn : t≤1
      · exact hn
      · have hh := Int.mul_le_mul_of_nonneg_left (show 2≤t by omega) (show 0≤((M-c : Nat):Int) by omega)
        have hmul : ((M-c : Nat):Int) * 2 = 2*((M-c : Nat):Int) := Int.mul_comm _ _
        rw [hmul] at hh
        omega
  have ht0 : t≠0 := by intro he; simp [he] at ht; contradiction
  have htt : t=1 ∨ t= -1 := by omega
  rcases htt with he|he
  · left; simp [he,hc] at ht; exact ht
  · right; simp [he,hc] at ht; omega

 theorem component_exponent_bound (M c w removed other : Nat)
    (hM : M=w+removed+other) (hR : 2*c≤removed) (hO : 0<other) :
    w+c<M-c := by omega

 theorem singleton_component_bound (M c w other : Nat)
    (hM : M=w+c+other) (hO : c<other) :
    w+c<M-c := by omega

 theorem full_factor_not_divisible (M c : Nat) (hc : 0<c) (hM : 3*c<M) :
    2*(M-c)<2*M ∧ 2*M<3*(M-c) := by omega

 theorem two_sink_numerator_bound (K U a : Nat) (hU : U<K) (ha : 0<a ∧ a<U)
    (hne : U+a≠K) : 0<U+a ∧ U+a<2*K ∧ U+a≠K := by omega

 theorem pure_mass_ternary_order (M c h t v : Nat)
    (hM : M=h*v) (hK : M-c=h*t) (hc : 0<c) (hcM : 3*c<M)
    ( _hh : 0<h) (ht : 0<t) : 2<t := by
  have hv : t<v := by
    by_cases htv : t<v
    · exact htv
    · have hm := Nat.mul_le_mul_left h (show v≤t by omega)
      omega
  have htv : 3*t>2*v := by
    by_cases he : 3*t>2*v
    · exact he
    · have hm := Nat.mul_le_mul_left h (show 3*t≤2*v by omega)
      rw [←Nat.mul_assoc, Nat.mul_comm h 3, Nat.mul_assoc, ←Nat.mul_assoc h 2 v, Nat.mul_comm h 2, Nat.mul_assoc,←hK,←hM] at hm
      omega
  omega

#print axioms exponent_outdegree
#print axioms source_iff_outdegree
#print axioms interval_downset_iff
#print axioms mass_add
#print axioms esum_telescopes
#print axioms full_exponent
#print axioms interior_exponent
#print axioms prefix_exponent
#print axioms suffix_exponent
#print axioms source_in_interval
#print axioms mass_eq_vertex
#print axioms interior_minimum
#print axioms maximal_exponent_classification
#print axioms maximum_isolated_order
#print axioms component_exponent_bound
#print axioms singleton_component_bound
#print axioms full_factor_not_divisible
#print axioms two_sink_numerator_bound
#print axioms pure_mass_ternary_order
end ForestPathMaxPole91
