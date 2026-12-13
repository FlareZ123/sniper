import Std

/-! Rational core of the odd-diameter clipped reciprocal theorem.
    Counts are represented by rationals in the last theorem, with the
    integer dichotomy p=0 or p>=1 supplied by the graph interpretation. -/
namespace OddClipped28

def pp (x : Rat) : Rat := if x ≤ 0 then 0 else x

def lo (x y : Rat) : Rat := if x ≤ y then x else y

theorem lo_eq (x y : Rat) : lo x y = x-pp (x-y) := by
  unfold lo pp
  repeat' split <;> grind

theorem pp_nonneg (x : Rat) : 0 ≤ pp x := by unfold pp; split <;> grind

theorem pp_ge (x : Rat) : x ≤ pp x := by unfold pp; split <;> grind

theorem inv_convex (a b t d : Rat) (ha : 0 < a) (hb : 0 < b)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (hd : d = (1-t)*a+t*b) (hd0 : 0 < d) :
    1/d ≤ (1-t)/a+t/b := by
  have ha' := Rat.div_mul_cancel (a := (1:Rat)) (Rat.ne_of_gt ha)
  have hb' := Rat.div_mul_cancel (a := (1:Rat)) (Rat.ne_of_gt hb)
  have hd' := Rat.div_mul_cancel (a := (1:Rat)) (Rat.ne_of_gt hd0)
  have hpos : 0 < a*b*d := Rat.mul_pos (Rat.mul_pos ha hb) hd0
  have hs : 0 ≤ (a-b)*(a-b) := by
    rcases Rat.le_total (a := a) (b := b) with h | h
    · have h' : 0 ≤ b-a := by grind
      have := Rat.mul_nonneg h' h'
      grind
    · have h' : 0 ≤ a-b := by grind
      exact Rat.mul_nonneg h' h'
  have hnum := Rat.mul_nonneg (Rat.mul_nonneg ht0 (show 0 ≤ 1-t by grind)) hs
  have he : (((1-t)/a+t/b)-1/d)*(a*b*d) = t*(1-t)*((a-b)*(a-b)) := by
    grind
  apply Rat.le_of_mul_le_mul_right _ hpos
  grind

theorem pp_weighted (x a b t : Rat) (h : x ≤ (1-t)*a+t*b)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : pp x ≤ (1-t)*pp a+t*pp b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left (pp_ge a) (show 0 ≤ 1-t by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (pp_ge b) ht0
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (pp_nonneg a)
  have h4 := Rat.mul_nonneg ht0 (pp_nonneg b)
  by_cases hx : x ≤ 0
  · rw [show pp x = 0 from ite_eq_left hx]
    grind
  · rw [show pp x = x from ite_eq_right hx]
    grind

theorem reciprocal_part_convex (a b t d u : Rat)
    (ha : 0<a) (hb : 0<b) (ht0 : 0≤t) (ht1 : t≤1)
    (hd : d=(1-t)*a+t*b) (hd0 : 0<d) :
    pp (1/d-u) ≤ (1-t)*pp (1/a-u)+t*pp (1/b-u) := by
  have hi := inv_convex a b t d ha hb ht0 ht1 hd hd0
  apply pp_weighted _ _ _ _ _ ht0 ht1
  grind

def parts (d : Rat) (us : List Rat) : Rat := (us.map (fun u => pp (1/d-u))).sum

def leafDef (c d : Rat) (us : List Rat) : Rat := 2-(d+1)*c-2*parts d us

theorem parts_convex (a b t d : Rat) (us : List Rat)
    (ha : 0<a) (hb : 0<b) (ht0 : 0≤t) (ht1 : t≤1)
    (hd : d=(1-t)*a+t*b) (hd0 : 0<d) :
    parts d us ≤ (1-t)*parts a us+t*parts b us := by
  induction us with
  | nil => simp [parts]; grind
  | cons u us ih =>
    have hp := reciprocal_part_convex a b t d u ha hb ht0 ht1 hd hd0
    simp [parts, List.sum_cons] at ih ⊢
    grind

theorem leaf_concave (c a b t d : Rat) (us : List Rat)
    (ha : 0<a) (hb : 0<b) (ht0 : 0≤t) (ht1 : t≤1)
    (hd : d=(1-t)*a+t*b) (hd0 : 0<d) :
    (1-t)*leafDef c a us+t*leafDef c b us ≤ leafDef c d us := by
  have h := parts_convex a b t d us ha hb ht0 ht1 hd hd0
  unfold leafDef
  have he : (1-t)*(2-(a+1)*c-2*parts a us)+t*(2-(b+1)*c-2*parts b us) =
      2-(d+1)*c-2*((1-t)*parts a us+t*parts b us) := by
    rw [hd]
    grind
  rw [he]
  grind

theorem leaf_endpoint (c a b t d : Rat) (us : List Rat)
    (ha : 0<a) (hb : 0<b) (ht0 : 0≤t) (ht1 : t≤1)
    (hd : d=(1-t)*a+t*b) (hd0 : 0<d) :
    leafDef c a us ≤ leafDef c d us ∨ leafDef c b us ≤ leafDef c d us := by
  have hc := leaf_concave c a b t d us ha hb ht0 ht1 hd hd0
  by_cases hA : leafDef c a us ≤ leafDef c d us
  · exact Or.inl hA
  by_cases hB : leafDef c b us ≤ leafDef c d us
  · exact Or.inr hB
  exfalso
  have haL : leafDef c d us < leafDef c a us := by grind
  have hbL : leafDef c d us < leafDef c b us := by grind
  by_cases ht : t=0
  · grind
  have htpos : 0<t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt haL) (show 0≤1-t by grind)
  have h2 := Rat.mul_lt_mul_of_pos_left hbL htpos
  grind

-- If the sum of low degree excesses is <=2 beta, assigning each
-- low-low edge to its larger-degree endpoint yields m<=2R+2 beta.
-- The per-vertex inequality below is the actual charge k/d.
theorem charge_le (d k : Rat) (hd : 2≤d) (_hk0 : 0≤k) (hk : k≤d) :
    k ≤ 2*(k/d)+(d-2) := by
  have hdp : 0<d := by grind
  have he := Rat.div_mul_cancel (a:=k) (Rat.ne_of_gt hdp)
  have hi := Rat.le_of_mul_le_mul_right (show (k/d)*d ≤ 1*d by grind) hdp
  have h := Rat.mul_le_mul_of_nonneg_left hi (show 0≤d-2 by grind)
  grind

theorem odd_core_bound (j c p beta m R : Rat)
    (hj : 2≤j) (hc : 0<c) (hcj : c*j=1)
    (hp : p=0 ∨ 1≤p) (hb : 0≤beta)
    (hR : p+1/2≤R) (hRcount : c*m≤R)
    (hExcess : m-2*beta≤2*R) (hMax : m≤2*R*(beta+1)) :
    p+1-2*c ≤ 2*R-c*(m-beta+1) := by
  have hc0 : 0≤c := Rat.le_of_lt hc
  have hj0 : 0<j := by grind
  have hc2 : c≤1/2 := by
    have := Rat.mul_le_mul_of_nonneg_left hj hc0
    grind
  by_cases hGood : p+1-2*c ≤ 2*R-c*(m-beta+1)
  · exact hGood
  exfalso
  have hBad : 2*R-c*(m-beta+1) < p+1-2*c := by grind
  by_cases hBig : j/2-1≤beta
  · have := Rat.mul_le_mul_of_nonneg_left hBig hc0
    grind
  have hSmall : beta < j/2-1 := by grind
  have hlt : p < c*(m-beta-1) := by grind
  have hM0 := Rat.mul_lt_mul_of_pos_left hlt hj0
  have hM0eq : j * (c*(m-beta-1)) = m-beta-1 := by grind
  rw [hM0eq] at hM0
  have hM : j*p+beta+1<m := by grind
  rcases hp with hp0 | hp1
  · have hm0 : 0≤m-beta-1 := by grind
    have hbc : (beta+1)*c≤1 := by
      have h := Rat.mul_le_mul_of_nonneg_right (show beta+1≤j by grind) hc0
      grind
    have hprod := Rat.mul_le_mul_of_nonneg_right hbc hm0
    have hh : (1+c*(m-beta-1))*(beta+1) ≤ 2*R*(beta+1) := by grind
    have hR' := Rat.le_of_mul_le_mul_right hh (show 0<beta+1 by grind)
    grind
  · have h := Rat.mul_lt_mul_of_pos_left hM (show 0<1-c by grind)
    have he : (1-c)*(j*p+beta+1) = (j-1)*p+(1-c)*(beta+1) := by grind
    rw [he] at h
    have hbet : (j-2)*p<beta := by grind
    have h' := Rat.mul_le_mul_of_nonneg_left hp1 (show 0≤j-2 by grind)
    grind


-- Exact local defect with an arbitrary number of fixed neighbours.
-- The list us contains max(c, reciprocal degree) for those neighbours.
def rawLeafDef (c d : Rat) (us : List Rat) : Rat :=
  (d-1)*c+2*(d-(us.length:Rat))*(1/d-c)+
    2*(us.map (fun u => lo (1/d-c) (u-c))).sum

theorem sum_lo (c d : Rat) (us : List Rat) :
    (us.map (fun u => lo (1/d-c) (u-c))).sum =
      (us.length:Rat)*(1/d-c)-parts d us := by
  induction us with
  | nil => simp [parts]; grind
  | cons u us ih =>
    have he := lo_eq (1/d-c) (u-c)
    have he' : (1/d-c)-(u-c)=1/d-u := by grind
    rw [he'] at he
    simp [parts, List.sum_cons, Rat.natCast_add] at ih ⊢
    grind

theorem leaf_formula (c d : Rat) (us : List Rat) (hd : 0<d) :
    rawLeafDef c d us = leafDef c d us := by
  unfold rawLeafDef leafDef
  rw [sum_lo]
  have he := Rat.div_mul_cancel (a:=(1:Rat)) (Rat.ne_of_gt hd)
  grind

def excess (ds : List Nat) : Nat := (ds.map (fun d => d-2)).sum

def leaves (ds : List Nat) : Nat := (ds.map (fun d => if d=1 then 1 else 0)).sum

theorem degree_count (ds : List Nat) (h : ∀ d ∈ ds, 1≤d) :
    ds.sum+leaves ds = 2*ds.length+excess ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    have hd := h d (by simp)
    have hr := ih (fun z hz => h z (by simp [hz]))
    simp [excess, leaves, List.sum_cons] at hr ⊢
    split <;> omega

theorem core_excess (ds : List Nat) (m b h beta : Nat)
    (hp : ∀ d ∈ ds, 1≤d) (hdeg : ds.sum=2*m+b)
    (hcycle : m+b+1=h+ds.length+beta) (hcross : 2*h≤b)
    (hLeaf : leaves ds≤2) : excess ds≤2*beta := by
  have := degree_count ds hp
  omega

theorem member_degree_bound (ds : List Nat) (d : Nat) (hd : d ∈ ds) :
    d≤excess ds+2 := by
  induction ds with
  | nil => simp at hd
  | cons a ds ih =>
    simp [List.mem_cons] at hd
    simp [excess, List.sum_cons] at ih ⊢
    rcases hd with h | h
    · omega
    · have := ih h
      omega

structure Charge where
  d : Nat
  k : Nat

def edgeCount (xs : List Charge) : Nat := (xs.map Charge.k).sum

def weightSum (xs : List Charge) : Rat := (xs.map (fun x => (x.k:Rat)/(x.d:Rat))).sum

theorem nat_sub_two (d : Nat) (h : 2≤d) : ((d-2:Nat):Rat)=(d:Rat)-2 := by
  have he : d-2+2=d := by omega
  have he' := congrArg (fun x : Nat => (x:Rat)) he
  simp [Rat.natCast_add] at he'
  grind

theorem charge_total (xs : List Charge)
    (h : ∀ x ∈ xs, x.k≤x.d ∧ (0<x.k → 2≤x.d)) :
    (edgeCount xs:Rat) ≤ 2*weightSum xs+(excess (xs.map Charge.d):Rat) := by
  induction xs with
  | nil => simp [edgeCount, weightSum, excess]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun z hz => h z (by simp [hz]))
    have he : (x.k:Rat)≤2*((x.k:Rat)/(x.d:Rat))+((x.d-2:Nat):Rat) := by
      by_cases hk : x.k=0
      · rw [hk]
        simp
        grind
      · have hd : 2≤x.d := hx.2 (by omega)
        have hd' : (2:Rat)≤(x.d:Rat) := Rat.natCast_le_natCast.mpr hd
        have hk' : (x.k:Rat)≤(x.d:Rat) := Rat.natCast_le_natCast.mpr hx.1
        rw [nat_sub_two x.d hd]
        exact charge_le _ _ hd' (by grind) hk'
    simp [edgeCount, weightSum, excess, List.sum_cons, Rat.natCast_add] at hr ⊢
    grind

theorem charge_weight_bound (xs : List Charge) (M : Nat)
    (h : ∀ x ∈ xs, 1≤x.d ∧ x.d≤M) :
    (edgeCount xs:Rat)≤weightSum xs*(M:Rat) := by
  induction xs with
  | nil => simp [edgeCount, weightSum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun z hz => h z (by simp [hz]))
    have hdNat : 0<x.d := by omega
    have hdp : 0<(x.d:Rat) := Rat.natCast_lt_natCast.mpr hdNat
    have hdk : (x.d:Rat)≤(M:Rat) := Rat.natCast_le_natCast.mpr hx.2
    have hinv := (Rat.inv_pos).mpr hdp
    have hkn : 0≤(x.k:Rat) := by grind
    have hw : 0≤(x.k:Rat)/(x.d:Rat) := Rat.mul_nonneg hkn (Rat.le_of_lt hinv)
    have hc := Rat.mul_le_mul_of_nonneg_left hdk hw
    have he := Rat.div_mul_cancel (a:=(x.k:Rat)) (Rat.ne_of_gt hdp)
    simp [edgeCount, weightSum, List.sum_cons, Rat.natCast_add] at hr ⊢
    grind

-- The degree list, incidence count, leaf count, and edge-orientation counts
-- are explicit, not numerical guesses. Only the graph reductions and the
-- published R' diameter inequality are external hypotheses here.
theorem normalized_odd_bound (j q h beta b : Nat) (xs : List Charge)
    (hj : 2≤j) (_hh : h≤q)
    (hD : ((q-h:Nat):Rat)+1/2 ≤ weightSum xs)
    (hdeg : (xs.map Charge.d).sum=2*edgeCount xs+b)
    (hcycle : edgeCount xs+b+1=h+xs.length+beta)
    (hcross : 2*h≤b) (hLeaf : leaves (xs.map Charge.d)≤2)
    (hp : ∀ x ∈ xs, 1≤x.d ∧ x.d≤j ∧ x.k≤x.d ∧ (0<x.k → 2≤x.d)) :
    ((q-h:Nat):Rat)+1-2/(j:Rat) ≤
      2*weightSum xs-(1/(j:Rat))*((edgeCount xs:Rat)-(beta:Rat)+1) := by
  let ds := xs.map Charge.d
  have hpos : ∀ d ∈ ds, 1≤d := by
    intro d hd
    rcases List.mem_map.mp hd with ⟨x,hx,rfl⟩
    exact (hp x hx).1
  have hE := core_excess ds (edgeCount xs) b h beta hpos hdeg (by simpa [ds] using hcycle) hcross hLeaf
  have hErat : (excess ds:Rat)≤2*(beta:Rat) := by
    have he := Rat.natCast_le_natCast.mpr hE
    simpa [Rat.natCast_mul] using he
  have hC := charge_total xs (fun x hx => ⟨(hp x hx).2.2.1,(hp x hx).2.2.2⟩)
  have hEx : (edgeCount xs:Rat)-2*(beta:Rat)≤2*weightSum xs := by
    change (edgeCount xs:Rat)≤2*weightSum xs+(excess ds:Rat) at hC
    grind
  have hM := charge_weight_bound xs (2*beta+2) (fun x hx => ⟨(hp x hx).1,by
    have hd : x.d ∈ ds := List.mem_map.mpr ⟨x,hx,rfl⟩
    have := member_degree_bound ds x.d hd
    omega⟩)
  have hM' : (edgeCount xs:Rat)≤2*weightSum xs*((beta:Rat)+1) := by
    simp [Rat.natCast_add, Rat.natCast_mul] at hM
    grind
  have hjr : (2:Rat)≤(j:Rat) := Rat.natCast_le_natCast.mpr hj
  have hjp : 0<(j:Rat) := by grind
  have hc : 0<1/(j:Rat) := by
    have := Rat.inv_pos.mpr hjp
    grind
  have hcj := Rat.div_mul_cancel (a:=(1:Rat)) (Rat.ne_of_gt hjp)
  have hRj := charge_weight_bound xs j (fun x hx => ⟨(hp x hx).1,(hp x hx).2.1⟩)
  have hRjc := Rat.mul_le_mul_of_nonneg_right hRj (Rat.le_of_lt hc)
  have hRcount : (1/(j:Rat))*(edgeCount xs:Rat)≤weightSum xs := by grind
  have hdich : ((q-h:Nat):Rat)=0 ∨ (1:Rat)≤((q-h:Nat):Rat) := by
    by_cases hz : q-h=0
    · left; simp [hz]
    · right
      have hn : 1≤q-h := by omega
      exact Rat.natCast_le_natCast.mpr hn
  have hbr : 0≤(beta:Rat) := by grind
  have hcore := odd_core_bound (j:Rat) (1/(j:Rat)) ((q-h:Nat):Rat) (beta:Rat)
    (edgeCount xs:Rat) (weightSum xs) hjr hc hcj hdich hbr hD hRcount hEx hM'
  grind

#print axioms lo_eq
#print axioms inv_convex
#print axioms reciprocal_part_convex
#print axioms parts_convex
#print axioms leaf_concave
#print axioms leaf_endpoint
#print axioms charge_le
#print axioms odd_core_bound
#print axioms leaf_formula
#print axioms core_excess
#print axioms charge_total
#print axioms charge_weight_bound
#print axioms normalized_odd_bound
end OddClipped28
