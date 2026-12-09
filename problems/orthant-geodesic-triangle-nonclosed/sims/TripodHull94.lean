import Std
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 800000

namespace TripodHull94

abbrev B := Fin 3
abbrev P := B × Rat
abbrev X := Fin 3 → P
abbrev V := Fin 3 → Rat

-- The zero radius has multiple names; normalize it to the distinguished branch.
def combineMass (j a b : B) (x y : Rat) : P :=
  if a = b then (a, x+y)
  else if x = y then (j, 0)
  else if y < x then (a, x-y) else (b, y-x)

def merge (j : B) (p q : P) (s t : Rat) : P :=
  combineMass j p.1 q.1 (s*p.2) (t*q.2)

def phi (k : B) (p : P) : Rat := if p.1 = k then -p.2 else p.2

def mix (s t : Rat) (p q : X) : X := fun j => merge j (p j) (q j) s t

def radNN (v : V) : X := fun j => (j, v j)

def nonneg (p : X) : Prop := ∀ j, 0 ≤ (p j).2

def sum3 (v : V) : Rat := v 0 + v 1 + v 2

def pot (p : X) : Rat := sum3 (fun j => phi j (p j))

def input (i : B) : X := fun j => (i, if j=i then 7 else 1)

-- Signed Busemann coordinates for every distinguished branch, with arbitrary
-- nonnegative weights.  No normalization of weights is needed for this lemma.
theorem mass_nn (j a b : B) (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ (combineMass j a b x y).2 := by
  by_cases hab : a=b <;> by_cases he : x=y <;> by_cases hlt : y<x <;>
    simp [combineMass, hab, he, hlt] <;> grind

theorem merge_nn (j : B) (p q : P) (s t : Rat)
    (hp : 0 ≤ p.2) (hq : 0 ≤ q.2) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    0 ≤ (merge j p q s t).2 := by
  exact mass_nn _ _ _ _ _ (Rat.mul_nonneg hs hp) (Rat.mul_nonneg ht hq)

theorem mass_phi (j k a b : B) (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    phi k (combineMass j a b x y) ≤ phi k (a,x) + phi k (b,y) := by
  by_cases hab : a=b <;> by_cases he : x=y <;> by_cases hlt : y<x <;>
    by_cases hak : a=k <;> by_cases hbk : b=k <;> by_cases hjk : j=k <;>
    simp only [combineMass, phi, hab, he, hlt, hak, hbk, hjk, ite_true, ite_false, Prod.fst, Prod.snd] <;> grind

theorem phi_scale (k : B) (p : P) (s : Rat) : phi k (p.1,s*p.2) = s * phi k p := by
  by_cases h : p.1=k <;> simp [phi,h,Rat.mul_neg]

theorem phi_merge (j k : B) (p q : P) (s t : Rat)
    (hp : 0 ≤ p.2) (hq : 0 ≤ q.2) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    phi k (merge j p q s t) ≤ s * phi k p + t * phi k q := by
  have h := mass_phi j k p.1 q.1 (s*p.2) (t*q.2) (Rat.mul_nonneg hs hp) (Rat.mul_nonneg ht hq)
  rw [phi_scale,phi_scale] at h
  exact h

theorem phi_conflict (j k : B) (p q : P) (s t : Rat)
    (hp : 0 < p.2) (hq : 0 < q.2) (hs : 0 < s) (ht : 0 < t)
    (hpk : p.1 ≠ k) (hqk : q.1 ≠ k) (hpq : p.1 ≠ q.1) :
    phi k (merge j p q s t) < s * phi k p + t * phi k q := by
  have ha := Rat.mul_pos hs hp
  have hb := Rat.mul_pos ht hq
  by_cases he : s*p.2=t*q.2 <;> by_cases hl : t*q.2<s*p.2 <;> by_cases hj : j=k <;>
    simp only [merge,combineMass,phi,hpk,hqk,hpq,he,hl,hj,ite_true,ite_false,Prod.fst,Prod.snd] <;> grind

-- These are the literal three signed coordinates and the common potential.
theorem input_nonneg (i : B) : nonneg (input i) := by
  intro j
  simp [input]
  split <;> decide

theorem input_pot (i : B) : pot (input i) = -5 := by
  revert i
  decide +kernel

theorem mix_nonneg (p q : X) (s t : Rat) (hp : nonneg p) (hq : nonneg q)
    (hs : 0 ≤ s) (ht : 0 ≤ t) : nonneg (mix s t p q) := by
  intro j
  exact merge_nn j (p j) (q j) s t (hp j) (hq j) hs ht

theorem pot_mix (p q : X) (s t : Rat) (hp : nonneg p) (hq : nonneg q)
    (hs : 0 ≤ s) (ht : 0 ≤ t) : pot (mix s t p q) ≤ s*pot p+t*pot q := by
  have h0 := phi_merge 0 0 (p 0) (q 0) s t (hp 0) (hq 0) hs ht
  have h1 := phi_merge 1 1 (p 1) (q 1) s t (hp 1) (hq 1) hs ht
  have h2 := phi_merge 2 2 (p 2) (q 2) s t (hp 2) (hq 2) hs ht
  simp [pot,sum3,mix,Rat.mul_add]
  grind

-- Every pair of different anchors has a conflict coordinate.
theorem other (i k : B) (hik : i ≠ k) : ∃ j : B, i ≠ j ∧ k ≠ j := by
  revert i k
  decide +kernel

theorem input_strict (i k : B) (s t : Rat) (hik : i ≠ k)
    (hs : 0 < s) (ht : 0 < t) (hst : s+t=1) : pot (mix s t (input i) (input k)) < -5 := by
  obtain ⟨j,hij,hkj⟩ := other i k hik
  have h0 := phi_merge 0 0 (input i 0) (input k 0) s t (input_nonneg i 0) (input_nonneg k 0) (Rat.le_of_lt hs) (Rat.le_of_lt ht)
  have h1 := phi_merge 1 1 (input i 1) (input k 1) s t (input_nonneg i 1) (input_nonneg k 1) (Rat.le_of_lt hs) (Rat.le_of_lt ht)
  have h2 := phi_merge 2 2 (input i 2) (input k 2) s t (input_nonneg i 2) (input_nonneg k 2) (Rat.le_of_lt hs) (Rat.le_of_lt ht)
  have hi : 0 < (input i j).2 := by simp [input,Ne.symm hij]; decide
  have hk : 0 < (input k j).2 := by simp [input,Ne.symm hkj]; decide
  have h := phi_conflict j j (input i j) (input k j) s t hi hk hs ht hij hkj hik
  have allj : ∀ j : B, j=0 ∨ j=1 ∨ j=2 := by decide +kernel
  have hj := allj j
  have pi := input_pot i
  have pk := input_pot k
  simp [pot,sum3] at pi pk
  have eqrhs : (s * phi 0 (input i 0) + t * phi 0 (input k 0)) +
      (s * phi 1 (input i 1) + t * phi 1 (input k 1)) +
      (s * phi 2 (input i 2) + t * phi 2 (input k 2)) = -5 := by
    calc
      _ = s * (phi 0 (input i 0) + phi 1 (input i 1) + phi 2 (input i 2)) +
          t * (phi 0 (input k 0) + phi 1 (input k 1) + phi 2 (input k 2)) := by grind
      _ = -5 := by rw [pi,pk]; grind
  simp [pot,sum3,mix]
  rcases hj with rfl|rfl|rfl <;> grind

-- Positive interpolation suffices: endpoints are already in the hull.
inductive Hull : X → Prop
  | gen (i : B) : Hull (input i)
  | step (p q : X) (s t : Rat) (hs : 0 < s) (ht : 0 < t) (hst : s+t=1)
      (hp : Hull p) (hq : Hull q) : Hull (mix s t p q)

theorem mix_same (p : X) (s t : Rat) (hst : s+t=1) : mix s t p p = p := by
  funext j
  simp [mix,merge,combineMass]
  have h : s*(p j).2+t*(p j).2=(p j).2 := by
    calc
      _ = (s+t)*(p j).2 := by grind
      _ = _ := by rw [hst]; simp
  rw [h]

def Barrier (p : X) : Prop := nonneg p ∧ (pot p < -5 ∨ ∃ i, p = input i)

theorem barrier_le (p : X) (h : Barrier p) : pot p ≤ -5 := by
  rcases h.2 with h | ⟨i,rfl⟩
  · exact Rat.le_of_lt h
  · rw [input_pot]; grind

theorem hull_barrier (p : X) (h : Hull p) : Barrier p := by
  induction h with
  | gen i => exact ⟨input_nonneg i, Or.inr ⟨i,rfl⟩⟩
  | step p q s t hs ht hst hp hq ihp ihq =>
    refine ⟨mix_nonneg p q s t ihp.1 ihq.1 (Rat.le_of_lt hs) (Rat.le_of_lt ht), ?_⟩
    have hb := pot_mix p q s t ihp.1 ihq.1 (Rat.le_of_lt hs) (Rat.le_of_lt ht)
    have lp := barrier_le p ihp
    have lq := barrier_le q ihq
    have ap := Rat.mul_le_mul_of_nonneg_left lp (Rat.le_of_lt hs)
    have aq := Rat.mul_le_mul_of_nonneg_left lq (Rat.le_of_lt ht)
    rcases ihp.2 with sp | ⟨i,hi⟩
    · have hlt := Rat.mul_lt_mul_of_pos_left sp hs
      exact Or.inl (by grind)
    · rcases ihq.2 with sq | ⟨k,hk⟩
      · have hlt := Rat.mul_lt_mul_of_pos_left sq ht
        exact Or.inl (by grind)
      · subst p; subst q
        by_cases e : i=k
        · subst k
          exact Or.inr ⟨i,mix_same _ _ _ hst⟩
        · exact Or.inl (input_strict i k s t e hs ht hst)

theorem nn_pot (v : V) : pot (radNN v) = -sum3 v := by
  simp [pot,sum3,radNN,phi]; grind

theorem no_NN_input (v : V) (i : B) : radNN v ≠ input i := by
  intro h
  have oth : ∀ i : B, ∃ j : B, j ≠ i := by decide +kernel
  obtain ⟨j,hji⟩ := oth i
  have e := congrArg (fun p : X => (p j).1) h
  exact hji e

theorem excluded_boundary (v : V) (hv : sum3 v = 5) : ¬ Hull (radNN v) := by
  intro h
  have hb := (hull_barrier _ h).2
  rcases hb with hs | ⟨i,hi⟩
  · rw [nn_pot,hv] at hs
    grind
  · exact no_NN_input v i hi

def mk3 (x y z : Rat) : V := fun j => if j=0 then x else if j=1 then y else z

def half (p q : X) : X := mix (1/2) (1/2) p q

theorem half_hull (p q : X) (hp : Hull p) (hq : Hull q) : Hull (half p q) :=
  Hull.step p q (1/2) (1/2) (by decide +kernel) (by decide +kernel) (by decide +kernel) hp hq

def seed : V := mk3 3 (3/2) (3/2)

theorem seed_hull : Hull (radNN seed) := by
  have h : half (half (input 0) (input 1)) (half (input 0) (input 2)) = radNN seed := by
    funext j
    have hj : ∀ j : B, j=0 ∨ j=1 ∨ j=2 := by decide +kernel
    rcases hj j with rfl|rfl|rfl <;> decide +kernel
  rw [← h]
  exact half_hull _ _ (half_hull _ _ (.gen 0) (.gen 1)) (half_hull _ _ (.gen 0) (.gen 2))

def anchor (i : B) (v : V) : V := fun j => if j=i then (7+v j)/2 else (v j-1)/2

theorem anchor_formula (i : B) (v : V) (hv : ∀ j : B, j≠i → 1 ≤ v j) :
    half (input i) (radNN v) = radNN (anchor i v) := by
  funext j
  by_cases h : j=i
  · subst j
    simp [half,mix,input,radNN,merge,combineMass,anchor]
    grind
  · have hh := hv j h
    have hi : i ≠ j := Ne.symm h
    by_cases e : v j=1
    · simp [half,mix,input,radNN,merge,combineMass,anchor,h,hi,e]
      decide +kernel
    · have hn : (1/2:Rat) ≠ (1/2:Rat)*v j := by grind
      have hl : ¬ ((1/2:Rat)*v j < (1/2:Rat)) := by grind
      simp [half,mix,input,radNN,merge,combineMass,anchor,h,hi,hn,hl]
      grind

def next (v : V) : V := mk3 ((v 0+25)/8) ((v 1+9)/8) ((v 2+1)/8)
def good (v : V) : Prop := 3 ≤ v 0 ∧ 1 ≤ v 1 ∧ 0 ≤ v 2

theorem fin3_all : ∀ j : B, j=0 ∨ j=1 ∨ j=2 := by decide +kernel

theorem cycle_formula (v : V) (hv : good v) :
    half (input 0) (half (input 1) (half (input 2) (radNN v))) = radNN (next v) := by
  obtain ⟨h0,h1,h2⟩ := hv
  have g2 : ∀ j : B, j ≠ 2 → 1 ≤ v j := by
    intro j hj
    rcases fin3_all j with rfl|rfl|rfl <;> grind
  have g1 : ∀ j : B, j ≠ 1 → 1 ≤ anchor 2 v j := by
    intro j hj
    rcases fin3_all j with rfl|rfl|rfl <;> simp [anchor] at * <;> grind
  have g0 : ∀ j : B, j ≠ 0 → 1 ≤ anchor 1 (anchor 2 v) j := by
    intro j hj
    rcases fin3_all j with rfl|rfl|rfl <;> simp [anchor] at * <;> grind
  rw [anchor_formula 2 v g2, anchor_formula 1 (anchor 2 v) g1,
    anchor_formula 0 (anchor 1 (anchor 2 v)) g0]
  funext j
  rcases fin3_all j with rfl|rfl|rfl <;> simp [radNN,anchor,next,mk3] <;> grind

theorem good_next (v : V) (h : good v) : good (next v) := by
  obtain ⟨h0,h1,h2⟩ := h
  simp [good,next,mk3]
  grind

def seq : Nat → V
  | 0 => seed
  | n+1 => next (seq n)

theorem seq_hull_good (n : Nat) : Hull (radNN (seq n)) ∧ good (seq n) := by
  induction n with
  | zero => exact ⟨seed_hull,by unfold good; decide +kernel⟩
  | succ n ih =>
    change Hull (radNN (next (seq n))) ∧ good (next (seq n))
    refine ⟨?_,good_next _ ih.2⟩
    rw [← cycle_formula _ ih.2]
    exact half_hull _ _ (.gen 0) (half_hull _ _ (.gen 1) (half_hull _ _ (.gen 2) ih.1))

def limit : V := mk3 (25/7) (9/7) (1/7)

theorem limit_excluded : ¬ Hull (radNN limit) :=
  excluded_boundary limit (by decide +kernel)

theorem next_error (v : V) (j : B) : 8*(next v j-limit j) = v j-limit j := by
  rcases fin3_all j with rfl|rfl|rfl <;> simp [next,limit,mk3] <;> grind

theorem exact_decay (n : Nat) (j : B) :
    (8:Rat)^n * (seq n j-limit j) = seed j-limit j := by
  induction n with
  | zero => simp [seq]
  | succ n ih =>
    calc
      _ = (8:Rat)^n * (8*(next (seq n) j-limit j)) := by
        simp [seq,Rat.pow_succ,Rat.mul_assoc]
      _ = _ := by rw [next_error,ih]

-- A common probability vector controls every folded Busemann coordinate of
-- every finite geodesic expression, for arbitrary three rational anchors.
inductive HullOf (g : B → X) : X → Prop
  | gen (i : B) : HullOf g (g i)
  | step (p q : X) (s t : Rat) (hs : 0 < s) (ht : 0 < t) (hst : s+t=1)
      (hp : HullOf g p) (hq : HullOf g q) : HullOf g (mix s t p q)

def simplex (w : V) : Prop := (∀ i, 0 ≤ w i) ∧ sum3 w = 1

def basis (i : B) : V := fun k => if k=i then 1 else 0

def wmix (s t : Rat) (u v : V) : V := fun i => s*u i+t*v i

def wval (w z : V) : Rat := w 0*z 0+w 1*z 1+w 2*z 2

def folded (g : B → X) (w : V) (j k : B) : Rat := wval w (fun i => phi k (g i j))

theorem basis_simplex (i : B) : simplex (basis i) := by
  refine ⟨?_,?_⟩
  · intro j; by_cases h : j=i <;> simp [basis,h] <;> grind
  · rcases fin3_all i with rfl|rfl|rfl <;> decide +kernel

theorem basis_wval (i : B) (z : V) : wval (basis i) z = z i := by
  rcases fin3_all i with rfl|rfl|rfl <;> simp [wval,basis] <;> grind

theorem wmix_simplex (u v : V) (s t : Rat) (hu : simplex u) (hv : simplex v)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : s+t=1) : simplex (wmix s t u v) := by
  refine ⟨?_,?_⟩
  · intro i
    exact Rat.add_nonneg (Rat.mul_nonneg hs (hu.1 i)) (Rat.mul_nonneg ht (hv.1 i))
  · calc
      sum3 (wmix s t u v) = s*sum3 u+t*sum3 v := by simp [sum3,wmix]; grind
      _ = 1 := by rw [hu.2,hv.2]; grind

theorem wmix_wval (u v z : V) (s t : Rat) :
    wval (wmix s t u v) z = s*wval u z+t*wval v z := by
  simp [wmix,wval]; grind

theorem common_weights (g : B → X) (hg : ∀ i, nonneg (g i)) (p : X) (hp : HullOf g p) :
    nonneg p ∧ ∃ w : V, simplex w ∧ ∀ j k : B, phi k (p j) ≤ folded g w j k := by
  induction hp with
  | gen i =>
    refine ⟨hg i, basis i, basis_simplex i, ?_⟩
    intro j k
    unfold folded
    rw [basis_wval]
    grind
  | step p q s t hs ht hst hp hq ihp ihq =>
    obtain ⟨hp0,u,hu,hpu⟩ := ihp
    obtain ⟨hq0,v,hv,hqv⟩ := ihq
    have hs0 := Rat.le_of_lt hs
    have ht0 := Rat.le_of_lt ht
    refine ⟨mix_nonneg p q s t hp0 hq0 hs0 ht0, wmix s t u v, wmix_simplex u v s t hu hv hs0 ht0 hst, ?_⟩
    intro j k
    have h := phi_merge j k (p j) (q j) s t (hp0 j) (hq0 j) hs0 ht0
    have h1 := Rat.mul_le_mul_of_nonneg_left (hpu j k) hs0
    have h2 := Rat.mul_le_mul_of_nonneg_left (hqv j k) ht0
    change phi k (merge j (p j) (q j) s t) ≤ folded g (wmix s t u v) j k
    unfold folded
    rw [wmix_wval]
    change phi k (merge j (p j) (q j) s t) ≤ s*folded g u j k+t*folded g v j k
    grind

theorem apex_necessity (g : B → X) (hg : ∀ i, nonneg (g i))
    (hp : HullOf g (radNN (fun _ => 0))) :
    ∃ w : V, simplex w ∧ ∀ j k : B, 0 ≤ folded g w j k := by
  obtain ⟨_,w,hw,h⟩ := common_weights g hg _ hp
  refine ⟨w,hw,?_⟩
  intro j k
  have e := h j k
  by_cases hk : j=k <;> simpa [radNN,phi,hk] using e

-- The zero-gap argument underlying the exact exposed N-orthant face.
theorem no_weighted_slack (c a b : V)
    (hc : ∀ j, 0 < c j) (hab : ∀ j, a j ≤ b j)
    (he : wval c a=wval c b) : ∀ j, a j=b j := by
  have h0 := Rat.mul_le_mul_of_nonneg_left (hab 0) (Rat.le_of_lt (hc 0))
  have h1 := Rat.mul_le_mul_of_nonneg_left (hab 1) (Rat.le_of_lt (hc 1))
  have h2 := Rat.mul_le_mul_of_nonneg_left (hab 2) (Rat.le_of_lt (hc 2))
  intro j
  by_cases hn : a j=b j
  · exact hn
  have hj : a j < b j := by have := hab j; grind
  have h := Rat.mul_lt_mul_of_pos_left hj (hc j)
  unfold wval at he
  rcases fin3_all j with rfl|rfl|rfl <;> grind

#print axioms mass_phi
#print axioms phi_conflict
#print axioms hull_barrier
#print axioms excluded_boundary
#print axioms seed_hull
#print axioms cycle_formula
#print axioms seq_hull_good
#print axioms exact_decay
#print axioms limit_excluded
#print axioms common_weights
#print axioms apex_necessity
#print axioms no_weighted_slack

end TripodHull94
