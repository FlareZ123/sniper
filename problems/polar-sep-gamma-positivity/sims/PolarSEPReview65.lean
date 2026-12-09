import Std

/-! Independent kernel-checked combinatorial/arithmetic core of the general
polar symmetric edge polytope gamma theorem. No Mathlib or native_decide. -/
namespace PolarSEPReview65

-- The edge inequalities after odd-modulus division, including q=1.
theorem edge_quotient (q a b u v : Int) (hq : 0 < q)
    (hu : 0 ≤ u ∧ u < q) (hv : 0 ≤ v ∧ v < q) :
    -(q-1) ≤ q*a+u-(q*b+v) ∧ q*a+u-(q*b+v) ≤ q-1 ↔
    (-1 ≤ a-b ∧ a-b ≤ 1) ∧
      (a=b+1 → u<v) ∧ (b=a+1 → v<u) := by
  have h1 : q*(a-b) + (u-v) = q*a+u-(q*b+v) := by grind
  rw [← h1]
  constructor
  · intro h
    have hl : -1 ≤ a-b := by
      apply Classical.byContradiction
      intro hn
      have hd : a-b ≤ -2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hd (by omega : 0 ≤ q)
      omega
    have hh : a-b ≤ 1 := by
      apply Classical.byContradiction
      intro hn
      have hd : 2 ≤ a-b := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hd (by omega : 0 ≤ q)
      omega
    refine ⟨⟨hl,hh⟩, ?_, ?_⟩
    · intro he
      have hd : a-b=1 := by omega
      rw [hd, Int.mul_one] at h
      omega
    · intro he
      have hd : a-b= -1 := by omega
      rw [hd, Int.mul_neg, Int.mul_one] at h
      omega
  · rintro ⟨⟨hl,hh⟩,hab,hba⟩
    have he : a-b = -1 ∨ a-b=0 ∨ a-b=1 := by omega
    rcases he with he|he|he
    · have h := hba (by omega)
      rw [he, Int.mul_neg, Int.mul_one]
      omega
    · rw [he, Int.mul_zero]
      omega
    · have h := hab (by omega)
      rw [he, Int.mul_one]
      omega

-- Euclidean division works for negative as well as nonnegative potentials.
theorem divide_twice (t f : Int) (ht : 0 ≤ t) :
    let q := 2*t+1
    let h := (2*f)/q
    let w := (2*f)%q
    2*f = q*h+w ∧ 0 ≤ w ∧ w<q ∧ w%2=h%2 := by
  dsimp
  have hq : 0 < 2*t+1 := by omega
  have hb := Int.emod_add_mul_ediv (2*f) (2*t+1)
  have hn := Int.emod_nonneg (2*f) (by omega : 2*t+1 ≠ 0)
  have hh := Int.emod_lt_of_pos (2*f) hq
  refine ⟨by omega,hn,hh,?_⟩
  have hm : (2*t+1)*((2*f)/(2*t+1)) =
      2*(t*((2*f)/(2*t+1))) + ((2*f)/(2*t+1)) := by grind
  omega

theorem residue_cap (t u p : Int) (_ht : 0 ≤ t) (hp : p=0 ∨ p=1) :
    (0 ≤ 2*u+p ∧ 2*u+p<2*t+1) ↔
    (0 ≤ u ∧ u≤t ∧ (p=1 → u<t)) := by
  rcases hp with hp|hp <;> subst p <;> omega

theorem parity_edge (a b u v : Int) (hab : a=b+1) :
    (2*u+a%2 < 2*v+b%2) ↔ (u≤v ∧ (a%2=1 → u<v)) := by omega

theorem root_edge (q h w : Int) (_hq : 0 < q)
    (hw : 0 ≤ w ∧ w<q) (hp : w%2=h%2) :
    ((-1 ≤ h ∧ h≤1) ∧ (h=1 → w<0) ∧ (h= -1 → 0<w)) ↔
    (h= -1 ∨ h=0) := by omega

-- The sorted labels within a tied block imply the terminal odd upper bound
-- suffices. Indices 0,...,last are the nonempty list of off-root vertices.
theorem terminal_cap (u l : Nat → Int) (last : Nat) (t : Int)
    (mono : ∀ i j, i<j → j≤last → u i≤u j)
    (ties : ∀ i j, i<j → j≤last → u i=u j → l i<l j)
    (_nz : ∀ i, i≤last → l i≠0) :
    (∀ i, i≤last → u i≤t ∧ (0<l i → u i<t)) ↔
    (u last≤t ∧ (0<l last → u last<t)) := by
  constructor
  · intro h; exact h last (Nat.le_refl _)
  · intro h i hi
    by_cases he : i=last
    · subst i; exact h
    have hi' : i<last := by omega
    have hu := mono i last hi' (Nat.le_refl _)
    refine ⟨by omega, ?_⟩
    intro hl
    apply Classical.byContradiction
    intro hn
    have eq : u i=u last := by omega
    have lt := ties i last hi' (Nat.le_refl _) eq
    have hlast : 0<l last := by omega
    have hh := h.2 hlast
    omega

-- Adjacent monotonicity and strict increase at every label descent force
-- the lexicographic sorted order, provided labels are distinct.
theorem sorted_from_adjacent (u l : Nat → Int) (last : Nat)
    (adj : ∀ i, i<last → u i≤u (i+1) ∧ (l (i+1)<l i → u i<u (i+1)))
    (distinct : ∀ i j, i<j → j≤last → l i≠l j) :
    ∀ i j, i<j → j≤last → u i≤u j ∧ (u i=u j → l i<l j) := by
  intro i j
  induction j with
  | zero => omega
  | succ j ih =>
    intro hij hj
    have hadj := adj j (by omega)
    by_cases he : i=j
    · subst i
      refine ⟨hadj.1, ?_⟩
      intro eq
      have hn := distinct j (j+1) (by omega) hj
      apply Classical.byContradiction
      intro h
      have hd : l (j+1)<l j := by omega
      have hh := hadj.2 hd
      omega
    · have hmid := ih (by omega) (by omega)
      refine ⟨by omega, ?_⟩
      intro eq
      have e1 : u i=u j := by omega
      have e2 : u j=u (j+1) := by omega
      have l1 := hmid.2 e1
      have hn := distinct j (j+1) (by omega) hj
      have l2 : l j<l (j+1) := by
        apply Classical.byContradiction
        intro h
        have hd : l (j+1)<l j := by omega
        have hh := hadj.2 hd
        omega
      omega

-- Exact gap translation, with endpoints included. This is the general
-- stars-and-bars bijection before taking the generating function.
def psum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => psum f n + f n

theorem psum_add (f g : Nat → Int) (n : Nat) :
    psum (fun i => f i+g i) n = psum f n+psum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [psum, ih]; omega

theorem psum_diff (u : Nat → Int) (n : Nat) :
    psum (fun i => u (i+1)-u i) n = u n-u 0 := by
  induction n with
  | zero => simp [psum]
  | succ n ih => simp only [psum, ih]; omega

theorem gap_sum (u s : Nat → Int) (n : Nat) :
    psum (fun i => u (i+1)-u i-s i) n = u n-u 0-psum s n := by
  induction n with
  | zero => simp [psum]
  | succ n ih => simp only [psum, ih]; omega

def ungap (g s : Nat → Int) (i : Nat) : Int := psum (fun j => g j+s j) i

theorem ungap_left (u s : Nat → Int) (i : Nat) (h0 : u 0=0) :
    ungap (fun j => u (j+1)-u j-s j) s i = u i := by
  induction i with
  | zero => simp [ungap, psum, h0]
  | succ i ih => simp only [ungap, psum] at ih ⊢; omega

theorem ungap_right (g s : Nat → Int) (i : Nat) :
    ungap g s (i+1)-ungap g s i-s i=g i := by
  simp only [ungap, psum]; omega

theorem gap_bijection_conditions (g s : Nat → Int) (n : Nat) (t : Int)
    (hg : ∀ i, i<n → 0≤g i) (hs : psum g n = t-psum s n) :
    ungap g s 0=0 ∧ ungap g s n=t ∧
    (∀ i, i<n → s i≤ungap g s (i+1)-ungap g s i) := by
  refine ⟨rfl,?_,?_⟩
  · simp only [ungap, psum_add]; omega
  · intro i hi
    have h := hg i hi
    have he := ungap_right g s i
    omega

-- We need only respect generator edges, not separately prove antichain
-- transitivity: opposite parity means that every generator crosses runs.
def respects {V : Type} (edge : V → V → Prop) (pos : V → Nat) : Prop :=
  ∀ a b, edge a b → pos a<pos b

theorem permute_runs {V : Type} (edge : V → V → Prop) (p : V → Bool)
    (block : Nat → Nat) (old new : V → Nat)
    (mono : ∀ i j, i≤j → block i≤block j)
    (uniform : ∀ a b, block (old a)=block (old b) → p a=p b)
    (flip : ∀ a b, edge a b → p a≠p b)
    (same : ∀ v, block (new v)=block (old v))
    (h : respects edge old) : respects edge new := by
  intro a b hab
  have ho := h a b hab
  have hne : block (old a)≠block (old b) := fun he => flip a b hab (uniform a b he)
  have hb := mono (old a) (old b) (by omega)
  have hs : block (new a)<block (new b) := by rw [same, same]; omega
  apply Classical.byContradiction
  intro hn
  have hbad := mono (new b) (new a) (by omega)
  omega

-- Exact height reflection on nonroot vertices; fixed root neighbors are
-- precisely the admissible heights 0 and -1.
def reflected {V : Type} [DecidableEq V] (r : V) (h : V → Int) (v : V) : Int :=
  if v=r then 0 else -1-h v

theorem reflected_involution {V : Type} [DecidableEq V] (r : V) (h : V → Int)
    (hr : h r=0) : reflected r (reflected r h)=h := by
  funext v
  by_cases hv : v=r
  · subst v; simp [reflected, hr]
  · simp [reflected, hv]; omega

theorem reflected_neighbor {V : Type} [DecidableEq V] (r v : V) (h : V → Int)
    (hv : v≠r) (hh : h v=0 ∨ h v= -1) :
    reflected r h v=0 ∨ reflected r h v= -1 := by simp [reflected, hv]; omega

theorem reflected_tight {V : Type} [DecidableEq V] (r a b : V) (h : V → Int)
    (ha : a≠r) (hb : b≠r) :
    reflected r h a=reflected r h b+1 ↔ h b=h a+1 := by simp [reflected, ha,hb]; omega

theorem reflected_parity {V : Type} [DecidableEq V] (r a : V) (h : V → Int)
    (ha : a≠r) : (reflected r h a)%2=1-h a%2 := by simp [reflected, ha]; omega

theorem reverse_extension {V : Type} (edge : V → V → Prop) (pos : V → Nat)
    (d : Nat) (bound : ∀v,pos v<d) (h : respects edge pos) :
    respects (fun a b => edge b a) (fun v => d-1-pos v) := by
  intro a b hab
  have h1 := h b a hab
  have h2 := bound a
  have h3 := bound b
  change d-1-pos a < d-1-pos b
  omega

-- Count the odd-to-even transitions plus the terminal odd descent.
def cross : List Bool → Nat
  | [] => 0
  | [a] => if a then 1 else 0
  | a::b::xs => (if a && !b then 1 else 0)+cross (b::xs)

def odds : List Bool → Nat
  | [] => 0
  | a::xs => (if a then 1 else 0)+odds xs

def alternating : List Bool → Prop
  | [] => True
  | [_] => True
  | a::b::xs => a≠b ∧ alternating (b::xs)

theorem cross_odds (xs : List Bool) (ha : alternating xs) : cross xs=odds xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => simp [cross, odds]
    | cons b ys =>
      have h := ha.1
      have hh := ih ha.2
      cases a <;> cases b <;> simp_all [cross, odds, alternating]

def evens (xs : List Bool) : Nat := xs.length-odds xs

theorem odds_le (xs : List Bool) : odds xs≤xs.length := by
  induction xs with
  | nil => simp [odds]
  | cons a xs ih => cases a <;> simp [odds] <;> omega

theorem odds_complement (xs : List Bool) : odds (xs.map (!·))=evens xs := by
  induction xs with
  | nil => simp [odds,evens]
  | cons a xs ih =>
    have h := odds_le xs
    cases a <;> simp [odds,evens] at ih ⊢ <;> omega

theorem odds_append (xs ys : List Bool) : odds (xs++ys)=odds xs+odds ys := by
  induction xs with
  | nil => simp [odds]
  | cons a xs ih => cases a <;> simp [odds,ih] <;> omega

theorem odds_reverse (xs : List Bool) : odds xs.reverse=odds xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.reverse_cons, odds_append, ih, odds]; omega

theorem reflected_run_counts (xs : List Bool) :
    odds ((xs.reverse).map (!·))=evens xs ∧ evens ((xs.reverse).map (!·))=odds xs := by
  have h := odds_le xs
  rw [odds_complement]
  simp [evens, odds_reverse, odds_complement]
  omega

-- The run count difference is at most one. A stronger alternating-head
-- formula makes the result immediate by structural induction.
theorem head_balance (a : Bool) (xs : List Bool) (ha : alternating (a::xs)) :
    if a then evens (a::xs)≤odds (a::xs) ∧ odds (a::xs)≤evens (a::xs)+1
    else odds (a::xs)≤evens (a::xs) ∧ evens (a::xs)≤odds (a::xs)+1 := by
  induction xs generalizing a with
  | nil => cases a <;> simp [odds, evens]
  | cons b xs ih =>
    have h := ha.1
    have hh := ih b ha.2
    have hl := odds_le (b::xs)
    cases a <;> cases b
    · contradiction
    · simp [odds, evens] at hh hl ⊢
      omega
    · simp [odds, evens] at hh hl ⊢
      omega
    · contradiction

-- A gamma term has coefficient c and degree parameter 2*j+s.
def basis (z : Int) (j s : Nat) : Int := z^j*(1+z)^s

theorem basis_mul (z : Int) (j s k t : Nat) :
    basis z j s*basis z k t=basis z (j+k) (s+t) := by
  simp only [basis, Int.pow_add]; ac_rfl

theorem basis_shift (z : Int) (j s b : Nat) :
    z^b*basis z j s=basis z (j+b) s := by
  simp only [basis, Int.pow_add]; ac_rfl

theorem basis_pair (z : Int) (j s b : Nat) :
    z^b*basis z j s+z^(b+1)*basis z j s=basis z (j+b) (s+1) := by
  simp only [basis, Int.pow_add, Int.pow_one]
  grind

-- Differential Eulerian operator on an individual gamma monomial.
def derivBasis (z : Int) (j s : Nat) : Int :=
  (j:Int)*z^(j-1)*(1+z)^s+(s:Int)*z^j*(1+z)^(s-1)

theorem eulerian_basis (z : Int) (j s : Nat) :
    (1+((2*j+s+1:Nat):Int)*z)*basis z j s+
      z*(1-z)*derivBasis z j s =
    ((j+1:Nat):Int)*basis z j (s+1)+2*(s:Int)*basis z (j+1) (s-1) := by
  cases j <;> cases s <;>
    simp [basis, derivBasis, Int.pow_succ] <;> grind

-- Exact nonnegative gamma coefficient recurrence, starting at A_1=1.
def gamma : Nat → Nat → Int
  | 0,k => if k=0 then 1 else 0
  | m+1,0 => gamma m 0
  | m+1,k+1 => ((k:Int)+2)*gamma m (k+1)+2*((m:Int)-2*(k:Int))*gamma m k

theorem gamma_support (m k : Nat) (h : m<2*k) : gamma m k=0 := by
  induction m generalizing k with
  | zero =>
    have hk : k≠0 := by omega
    simp [gamma,hk]
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [gamma]
      rw [ih _ (by omega : m<2*(k+1))]
      by_cases hh : m<2*k
      · rw [ih _ hh]; simp
      · have hz : (m:Int)-2*(k:Int)=0 := by omega
        rw [hz]; simp

theorem gamma_nonneg (m k : Nat) : 0≤gamma m k := by
  induction m generalizing k with
  | zero => simp [gamma]; split <;> omega
  | succ m ih =>
    cases k with
    | zero => exact ih 0
    | succ k =>
      simp only [gamma]
      have hm : 0≤((k:Int)+2)*gamma m (k+1) := Int.mul_nonneg (by omega) (ih _)
      by_cases hh : m<2*k
      · rw [gamma_support _ _ hh]; simpa using hm
      · exact Int.add_nonneg hm (Int.mul_nonneg (by omega) (ih _))

-- Every supported Eulerian gamma coefficient is strictly positive.
theorem gamma_positive (m k : Nat) (h : 2*k≤m) : 0<gamma m k := by
  induction m generalizing k with
  | zero =>
    have hk : k=0 := by omega
    subst k
    decide
  | succ m ih =>
    cases k with
    | zero => exact ih 0 (by omega)
    | succ k =>
      simp only [gamma]
      have hn : 0≤2*((m:Int)-2*(k:Int))*gamma m k :=
        Int.mul_nonneg (by omega) (gamma_nonneg m k)
      by_cases hh : 2*(k+1)≤m
      · have hp : 0<((k:Int)+2)*gamma m (k+1) := Int.mul_pos (by omega) (ih _ hh)
        omega
      · have hp : 0<2*((m:Int)-2*(k:Int))*gamma m k :=
          Int.mul_pos (by omega) (ih _ (by omega))
        have hq : 0≤((k:Int)+2)*gamma m (k+1) :=
          Int.mul_nonneg (by omega) (gamma_nonneg m (k+1))
        omega

-- Graph inclusion preserves the allowed height vectors and extensions.
def admissible {V : Type} (E : V → V → Prop) (r : V) (h : V → Int) : Prop :=
  h r=0 ∧ (∀ a b, E a b → -1≤h a-h b ∧ h a-h b≤1) ∧
  (∀ v, E r v → h v=0 ∨ h v= -1)

def tight {V : Type} (E : V → V → Prop) (r : V) (h : V → Int) (a b : V) : Prop :=
  a≠r ∧ b≠r ∧ E a b ∧ h a=h b+1

theorem admissible_mono {V : Type} (E F : V → V → Prop) (r : V) (h : V → Int)
    (incl : ∀ a b, E a b → F a b) (hf : admissible F r h) : admissible E r h := by
  exact ⟨hf.1, fun a b he => hf.2.1 a b (incl a b he), fun v he => hf.2.2 v (incl r v he)⟩

theorem extension_mono {V : Type} (E F : V → V → Prop) (r : V) (h : V → Int) (pos : V → Nat)
    (incl : ∀ a b, E a b → F a b) (hf : respects (tight F r h) pos) : respects (tight E r h) pos := by
  intro a b he
  exact hf a b ⟨he.1, he.2.1, incl a b he.2.2.1, he.2.2.2⟩

-- A missing edge rb yields a balanced run class lost on inserting that edge.
def spike {V : Type} [DecidableEq V] (b : V) (v : V) : Int := if v=b then 1 else 0

theorem spike_lost {V : Type} [DecidableEq V] (E F : V → V → Prop) (r b : V)
    (hr : r≠b) (he : ¬ E r b) (hf : F r b) :
    admissible E r (spike b) ∧ ¬ admissible F r (spike b) := by
  constructor
  · refine ⟨by simp [spike,hr],?_,?_⟩
    · intro a c _
      by_cases ha : a=b <;> by_cases hc : c=b <;> simp [spike,ha,hc]
    · intro v hv
      have hvb : v≠b := by intro hh; subst v; exact he hv
      simp [spike,hvb]
  · intro h
    have hb := h.2.2 b hf
    simp [spike] at hb

theorem spike_tight {V : Type} [DecidableEq V] (E : V → V → Prop) (r b a c : V)
    (h : tight E r (spike b) a c) : a=b ∧ c≠b := by
  have ht := h.2.2.2
  by_cases ha : a=b <;> by_cases hc : c=b <;> simp [spike,ha,hc] at ht ⊢

theorem spike_first_extension {V : Type} [DecidableEq V] (E : V → V → Prop) (r b : V) (pos : V → Nat)
    (first : ∀ v, v≠r → v≠b → pos b<pos v) : respects (tight E r (spike b)) pos := by
  intro a c h
  have hs := spike_tight E r b a c h
  rw [hs.1]
  exact first c h.2.1 hs.2

theorem reflected_spike_lost {V : Type} [DecidableEq V] (F : V → V → Prop) (r b : V)
    (hr : r≠b) (hf : F r b) : ¬ admissible F r (reflected r (spike b)) := by
  intro h
  have hb := h.2.2 b hf
  have hbr : b≠r := Ne.symm hr
  simp [reflected,spike,hbr] at hb

#print axioms edge_quotient
#print axioms divide_twice
#print axioms residue_cap
#print axioms parity_edge
#print axioms root_edge
#print axioms terminal_cap
#print axioms sorted_from_adjacent
#print axioms gap_sum
#print axioms ungap_left
#print axioms ungap_right
#print axioms gap_bijection_conditions
#print axioms permute_runs
#print axioms reflected_involution
#print axioms reflected_neighbor
#print axioms reflected_tight
#print axioms reflected_parity
#print axioms reverse_extension
#print axioms cross_odds
#print axioms reflected_run_counts
#print axioms head_balance
#print axioms basis_mul
#print axioms basis_shift
#print axioms basis_pair
#print axioms eulerian_basis
#print axioms gamma_support
#print axioms gamma_nonneg
#print axioms gamma_positive
#print axioms admissible_mono
#print axioms extension_mono
#print axioms spike_lost
#print axioms spike_tight
#print axioms spike_first_extension
#print axioms reflected_spike_lost
end PolarSEPReview65
