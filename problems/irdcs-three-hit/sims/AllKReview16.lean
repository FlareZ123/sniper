import Std

/-! Independent finite algebra for the all-k parity-cube absorber.
The analytic matching and random-reserve estimates are reviewed in the companion note. -/
namespace AllKReview16

def parity : List Bool → Bool
  | [] => false
  | b::bs => b.xor (parity bs)

def bitTerm (c : Int) (b : Bool) : Int := if b then c else 0

def eval (B : Int) : List Int → List Bool → Int
  | c::cs,b::bs => bitTerm c b + B * eval B cs bs
  | _,_ => 0

def sameActive : List Int → List Bool → List Bool → Prop
  | [],[],[] => True
  | c::cs,b::bs,d::ds => (c ≠ 0 → b=d) ∧ sameActive cs bs ds
  | _,_,_ => False

theorem separated_digit {B c x y : Int} (hB : 0 < B)
    (hc : -B < c ∧ c < B) (h : c+B*x = B*y) : c=0 ∧ x=y := by
  have h' : c=B*(y-x) := by rw [Int.mul_sub]; omega
  by_cases hxy : x=y
  · subst y; omega
  · have cases : x<y ∨ y<x := by omega
    rcases cases with hp|hn
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ y-x by omega) (show 0 ≤ B by omega)
      rw [Int.mul_one] at hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left (show y-x ≤ -1 by omega) (show 0 ≤ B by omega)
      simp at hmul
      omega

theorem eval_eq_sameActive (B : Int) (cs : List Int) (bs ds : List Bool)
    (hB : 0 < B) (hb : bs.length=cs.length) (hd : ds.length=cs.length)
    (hc : ∀ c ∈ cs, -B < c ∧ c < B)
    (he : eval B cs bs = eval B cs ds) : sameActive cs bs ds := by
  induction cs generalizing bs ds with
  | nil =>
    cases bs <;> cases ds <;> simp_all [sameActive]
  | cons c cs ih =>
    cases bs with
    | nil => simp at hb
    | cons b bs =>
      cases ds with
      | nil => simp at hd
      | cons d ds =>
        simp only [List.length_cons, Nat.succ.injEq] at hb hd
        have hr := hc c (by simp)
        have htail : ∀ x ∈ cs, -B < x ∧ x < B := fun x hx => hc x (by simp [hx])
        simp only [eval] at he
        have hdelta : -B < bitTerm c b-bitTerm c d ∧ bitTerm c b-bitTerm c d < B := by
          cases b <;> cases d <;> simp [bitTerm] <;> omega
        have hstep := separated_digit hB hdelta (show bitTerm c b-bitTerm c d+B*eval B cs bs=B*eval B cs ds by omega)
        constructor
        · intro hn
          cases b <;> cases d <;> simp_all [bitTerm]
        · exact ih bs ds hb hd htail hstep.2

theorem active_all_inj (cs : List Int) (bs ds : List Bool)
    (h : sameActive cs bs ds) (hz : 0 ∉ cs) : bs=ds := by
  induction cs generalizing bs ds with
  | nil => cases bs <;> cases ds <;> simp_all [sameActive]
  | cons c cs ih =>
    cases bs with
    | nil => simp [sameActive] at h
    | cons b bs =>
      cases ds with
      | nil => simp [sameActive] at h
      | cons d ds =>
        rcases h with ⟨ha,ht⟩
        have hn : c ≠ 0 := fun h0 => hz (by simp [h0])
        have hz' : 0 ∉ cs := fun hm => hz (by simp [hm])
        rw [ha hn,ih bs ds ht hz']

theorem active_parity_inj (cs : List Int) (bs ds : List Bool)
    (h : sameActive cs bs ds) (hz : cs.count 0 ≤ 1) (hp : parity bs=parity ds) : bs=ds := by
  induction cs generalizing bs ds with
  | nil => cases bs <;> cases ds <;> simp_all [sameActive]
  | cons c cs ih =>
    cases bs with
    | nil => simp [sameActive] at h
    | cons b bs =>
      cases ds with
      | nil => simp [sameActive] at h
      | cons d ds =>
        rcases h with ⟨ha,ht⟩
        simp only [List.count_cons] at hz
        by_cases hc : c=0
        · subst c
          simp at hz
          have hzero : 0 ∉ cs := List.count_eq_zero.mp (by omega)
          have ht' := active_all_inj cs bs ds ht hzero
          subst ds
          cases b <;> cases d <;> cases hpar : parity bs <;> simp_all [parity]
        · have hb : b=d := ha hc
          subst d
          have hz' : cs.count 0 ≤ 1 := by omega
          have hp' : parity bs=parity ds := by
            cases b <;> simp_all [parity]
          exact congrArg (List.cons b) (ih bs ds ht hz' hp')

-- Distinct moduli: no zero coefficient in the digit word.
theorem moduli_injective (B : Int) (cs : List Int) (bs ds : List Bool)
    (hB : 0 < B) (hb : bs.length=cs.length) (hd : ds.length=cs.length)
    (hc : ∀ c ∈ cs, -B < c ∧ c < B) (hz : 0 ∉ cs)
    (he : eval B cs bs=eval B cs ds) : bs=ds :=
  active_all_inj cs bs ds (eval_eq_sameActive B cs bs ds hB hb hd hc he) hz

-- Within a parity class, a layer with at most one paired coordinate is collision-free.
theorem parity_layer_injective (B : Int) (cs : List Int) (bs ds : List Bool)
    (hB : 0 < B) (hb : bs.length=cs.length) (hd : ds.length=cs.length)
    (hc : ∀ c ∈ cs, -B < c ∧ c < B) (hz : cs.count 0 ≤ 1)
    (he : eval B cs bs=eval B cs ds) (hp : parity bs=parity ds) : bs=ds :=
  active_parity_inj cs bs ds (eval_eq_sameActive B cs bs ds hB hb hd hc he) hz hp

-- Signed number of occurrences at a fixed point in the full subset cube.
-- The first coordinate is excluded in the first term and included in the second.
def signedCount : List Int → Int → Int
  | [],x => if x=0 then 1 else 0
  | c::cs,x => signedCount cs x - signedCount cs (x-c)

theorem paired_layer_cancel (cs : List Int) (x : Int) (h : 0 ∈ cs) : signedCount cs x=0 := by
  induction cs generalizing x with
  | nil => simp at h
  | cons c cs ih =>
    simp only [List.mem_cons] at h
    rcases h with hc|ht
    · subst c; simp [signedCount]
    · simp [signedCount,ih x ht,ih (x-c) ht]

-- Independently relate the signed recurrence to actual even/odd multisets.
def values : List Int → Bool → List Int
  | [],b => if b then [] else [0]
  | c::cs,b => values cs b ++ (values cs (!b)).map (fun x => c+x)

theorem count_shift (xs : List Int) (c x : Int) :
    List.count x (xs.map (fun v => c+v)) = List.count (x-c) xs := by
  induction xs with
  | nil => simp
  | cons v vs ih =>
    simp only [List.map_cons,List.count_cons,ih]
    have he : (c+v == x)=(v == x-c) := by
      by_cases h : c+v=x
      · have hv : v=x-c := by omega
        rw [beq_iff_eq.mpr h,beq_iff_eq.mpr hv]
      · have hv : v≠x-c := by omega
        rw [beq_eq_false_iff_ne.mpr h,beq_eq_false_iff_ne.mpr hv]
    rw [he]

theorem signedCount_counts (cs : List Int) (x : Int) :
    signedCount cs x = Int.ofNat (List.count x (values cs false)) -
      Int.ofNat (List.count x (values cs true)) := by
  induction cs generalizing x with
  | nil =>
    by_cases hx : x=0
    · subst x; decide
    · have h0 : 0 ≠ x := Ne.symm hx
      simp [signedCount,values,hx,List.count_singleton,beq_eq_false_iff_ne.mpr h0]
  | cons c cs ih =>
    simp only [signedCount,values,Bool.not_false,Bool.not_true,List.count_append,count_shift]
    rw [ih x,ih (x-c)]
    simp only [Int.ofNat_eq_natCast,Int.natCast_add]
    omega

theorem paired_layer_multiset (cs : List Int) (x : Int) (h : 0∈cs) :
    List.count x (values cs false) = List.count x (values cs true) := by
  have he := signedCount_counts cs x
  rw [paired_layer_cancel cs x h] at he
  simp only [Int.ofNat_eq_natCast] at he
  omega

-- Quantitative nonzero slopes, preserving linear candidate counts.
theorem positive_modulus_slope {D c : Int} (hc : -D < c) : 0 < D+c := by omega

theorem nonzero_other_layer_slope {D c j j0 : Int} (hD : 0<D)
    (hc : -D<c ∧ c<D) (hj : j≠j0) : (j-j0)*D+c≠0 := by
  intro h
  have cases : j<j0 ∨ j0<j := by omega
  rcases cases with hl|hr
  · have hm := Int.mul_le_mul_of_nonneg_right (show j-j0≤ -1 by omega) (show 0≤D by omega)
    simp at hm
    omega
  · have hm := Int.mul_le_mul_of_nonneg_right (show 1≤j-j0 by omega) (show 0≤D by omega)
    simp at hm
    omega

-- End-point exact full-row check. The empty subset has one extra hit.
def Full (n a d k : Int) : Prop :=
  1≤a ∧ a≤d ∧ 1<d ∧ 1≤k ∧ a+(k-1)*d≤n ∧ n<a+k*d

theorem full_endpoint_empty {n a d k x : Int} (ha : 1≤a) (had : a≤d)
    (hd : 1<d) (hk : 1≤k) (hx : x=a+k*d) (hxn : x≤n) (hn : n<x+d) :
    Full n a d (k+1) := by
  unfold Full
  have hprod : (k+1)*d=k*d+d := by rw [Int.add_mul,Int.one_mul]
  have he : k+1-1=k := by omega
  rw [he,hprod]
  omega

theorem full_endpoint_nonempty {n a d k : Int} (ha : 1≤a) (had : a≤d)
    (hd : 1<d) (hk : 1≤k) (hlast : a+(k-1)*d≤n) (hnext : n<a+k*d) :
    Full n a d k := ⟨ha,had,hd,hk,hlast,hnext⟩

-- Membership in the full congruence class, using integer quotients.
theorem literal_full_membership {n a d k x : Int} (h : Full n a d k)
    (hx : 1≤x ∧ x≤n) :
    (∃ j : Int, x=a+j*d) ↔ (∃ j : Int, 0≤j ∧ j<k ∧ x=a+j*d) := by
  rcases h with ⟨ha,had,hd,hk,hlast,hnext⟩
  constructor
  · rintro ⟨j,hj⟩
    have h0 : 0≤j := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_le_mul_of_nonneg_right (show j≤ -1 by omega) (show 0≤d by omega)
      simp at hm
      omega
    have h1 : j<k := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_le_mul_of_nonneg_right (show k≤j by omega) (show 0≤d by omega)
      omega
    exact ⟨j,h0,h1,hj⟩
  · rintro ⟨j,_,_,hj⟩
    exact ⟨j,hj⟩

-- Scaling by a positive step does not introduce collisions.
theorem scaled_injective {h a x y : Int} (hh : 0<h)
    (he : a+h*x=a+h*y) : x=y :=
  Int.eq_of_mul_eq_mul_left (by omega : h≠0) (by omega)

-- Reflection changes the first phase but preserves the full row.
theorem full_reflect {n a d k : Int} (h : Full n a d k) :
    Full n (n+1-(a+(k-1)*d)) d k := by
  rcases h with ⟨ha,had,hd,hk,hlast,hnext⟩
  have hm : (k-1)*d=k*d-d := by rw [Int.sub_mul,Int.one_mul]
  unfold Full
  omega

-- All modular shifts preserve the prescribed arithmetic progression.
theorem progression_preserve {d b q h s : Int} (hd : ∃ t : Int, d=b+q*t)
    (hh : ∃ t : Int, h=q*t) : ∃ t : Int, d+s*h=b+q*t := by
  rcases hd with ⟨u,hu⟩
  rcases hh with ⟨v,hv⟩
  refine ⟨u+s*v,?_⟩
  rw [hu,hv,Int.mul_add]
  have h : s*(q*v)=q*(s*v) := by rw [← Int.mul_assoc,Int.mul_comm s q,Int.mul_assoc]
  rw [h,Int.add_assoc]

-- The two states of the recursive switch have equal incidence except for
-- the one additional target. Counts are integers, so cancellation is exact.
theorem absorber_count_composition (common odd even target bases : Int) :
    (common+even+target)+(bases+odd)=(common+odd)+(bases+even)+target := by omega

#print axioms separated_digit
#print axioms eval_eq_sameActive
#print axioms active_all_inj
#print axioms active_parity_inj
#print axioms moduli_injective
#print axioms parity_layer_injective
#print axioms paired_layer_cancel
#print axioms count_shift
#print axioms signedCount_counts
#print axioms paired_layer_multiset
#print axioms positive_modulus_slope
#print axioms nonzero_other_layer_slope
#print axioms full_endpoint_empty
#print axioms full_endpoint_nonempty
#print axioms literal_full_membership
#print axioms scaled_injective
#print axioms full_reflect
#print axioms progression_preserve
#print axioms absorber_count_composition
end AllKReview16
