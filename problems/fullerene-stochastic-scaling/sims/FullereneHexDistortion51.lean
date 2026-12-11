import Std

set_option warningAsError true

namespace FullereneHexDistortion51

def normal (f : Fin 6) (a b : Int) : Int :=
  match f.val with
  | 0 => a
  | 1 => a+b
  | 2 => b
  | 3 => -a
  | 4 => -(a+b)
  | _ => -b

def within (L a b : Int) : Prop :=
  -L ≤ a ∧ a ≤ L ∧ -L ≤ b ∧ b ≤ L ∧ -L ≤ a+b ∧ a+b ≤ L

def gauge (a b : Int) : Int := max (max a (-a)) (max (max b (-b)) (max (a+b) (-(a+b))))

def adjacent (i j : Fin 6) : Prop :=
  i = j ∨ (i.val+1)%6 = j.val ∨ (j.val+1)%6 = i.val
instance (i j : Fin 6) : Decidable (adjacent i j) := by unfold adjacent; infer_instance

theorem fin6_values (i : Fin 6) :
    i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 := by omega

theorem normal_le (i : Fin 6) (L a b : Int) (hw : within L a b) : normal i a b ≤ L := by
  rcases fin6_values i with h|h|h|h|h|h <;> simp [normal, within, h] at * <;> omega

theorem within_of_gauge (L a b : Int) (h : gauge a b ≤ L) : within L a b := by
  simp [gauge, within] at *
  omega

theorem gauge_attains (a b : Int) : ∃ f : Fin 6, normal f a b = gauge a b := by
  by_cases h0 : gauge a b = a
  · exact ⟨0,h0.symm⟩
  by_cases h1 : gauge a b = a+b
  · exact ⟨1,h1.symm⟩
  by_cases h2 : gauge a b = b
  · exact ⟨2,h2.symm⟩
  by_cases h3 : gauge a b = -a
  · exact ⟨3,h3.symm⟩
  by_cases h4 : gauge a b = -(a+b)
  · exact ⟨4,h4.symm⟩
  by_cases h5 : gauge a b = -b
  · exact ⟨5,h5.symm⟩
  simp [gauge] at *
  omega

theorem adjacent_of_high (i j : Fin 6) (L a b : Int) (_hL : 0<L)
    (hw : within L a b) (hi : L < 2*normal i a b) (hj : L < 2*normal j a b) : adjacent i j := by
  rcases fin6_values i with h0|h0|h0|h0|h0|h0 <;>
    rcases fin6_values j with h1|h1|h1|h1|h1|h1 <;>
    simp [normal, adjacent, within, h0, h1, Fin.ext_iff] at * <;> omega

theorem central_lower (c f : Fin 6) (L a b : Int) (_hL : 0<L)
    (hw : within L a b) (hf : L < 2*normal f a b) (ha : adjacent c f) :
    -L < 2*normal c a b := by
  rcases fin6_values c with h0|h0|h0|h0|h0|h0 <;>
    rcases fin6_values f with h1|h1|h1|h1|h1|h1 <;>
    simp [normal, adjacent, within, h0, h1, Fin.ext_iff] at * <;> omega

def incid (c i j k l m : Fin 6) : Nat :=
  (if c=i ∨ c=m then 1 else 0) + (if c=i ∨ c=j then 1 else 0) +
  (if c=j ∨ c=k then 1 else 0) + (if c=k ∨ c=l then 1 else 0) +
  (if c=l ∨ c=m then 1 else 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A closed walk of length five in the six-facet cycle has a central facet
    adjacent to every visited facet and incident to at least three edge positions. -/
theorem five_facet_three : ∀ i j k l m : Fin 6,
    adjacent i j → adjacent j k → adjacent k l → adjacent l m → adjacent m i →
    ∃ c : Fin 6, adjacent c i ∧ adjacent c j ∧ adjacent c k ∧ adjacent c l ∧ adjacent c m ∧ 3 ≤ incid c i j k l m := by
  decide

theorem normal_add (c : Fin 6) (a b x y : Int) :
    normal c (a+x) (b+y) = normal c a b + normal c x y := by
  rcases fin6_values c with h|h|h|h|h|h <;> simp [normal,h] <;> omega

theorem high_of_diagonal (f : Fin 6) (L a b x y : Int)
    (w : within L a b) (w' : within L x y)
    (h : 3*L < 2*normal f (a+x) (b+y)) :
    L < 2*normal f a b ∧ L < 2*normal f x y := by
  rw [normal_add] at h
  have h0 := normal_le f L a b w
  have h1 := normal_le f L x y w'
  omega

set_option maxHeartbeats 0 in
theorem no_high_diagonals (L a0 b0 a1 b1 a2 b2 a3 b3 a4 b4 : Int)
    (i j k l m : Fin 6) (hL : 0<L)
    (w0 : within L a0 b0) (w1 : within L a1 b1) (w2 : within L a2 b2)
    (w3 : within L a3 b3) (w4 : within L a4 b4)
    (d0 : 3*L < 2*normal i (a0+a1) (b0+b1))
    (d1 : 3*L < 2*normal j (a1+a2) (b1+b2))
    (d2 : 3*L < 2*normal k (a2+a3) (b2+b3))
    (d3 : 3*L < 2*normal l (a3+a4) (b3+b4))
    (d4 : 3*L < 2*normal m (a4+a0) (b4+b0))
    (sa : a0+a1+a2+a3+a4=0) (sb : b0+b1+b2+b3+b4=0) : False := by
  obtain ⟨i0,i1⟩ := high_of_diagonal i L a0 b0 a1 b1 w0 w1 d0
  obtain ⟨j1,j2⟩ := high_of_diagonal j L a1 b1 a2 b2 w1 w2 d1
  obtain ⟨k2,k3⟩ := high_of_diagonal k L a2 b2 a3 b3 w2 w3 d2
  obtain ⟨l3,l4⟩ := high_of_diagonal l L a3 b3 a4 b4 w3 w4 d3
  obtain ⟨m4,m0⟩ := high_of_diagonal m L a4 b4 a0 b0 w4 w0 d4
  obtain ⟨c,ci,cj,ck,cl,cm,hcount⟩ := five_facet_three i j k l m
    (adjacent_of_high i j L a1 b1 hL w1 i1 j1)
    (adjacent_of_high j k L a2 b2 hL w2 j2 k2)
    (adjacent_of_high k l L a3 b3 hL w3 k3 l3)
    (adjacent_of_high l m L a4 b4 hL w4 l4 m4)
    (adjacent_of_high m i L a0 b0 hL w0 m0 i0)
  have n0 := central_lower c i L a0 b0 hL w0 i0 ci
  have n1 := central_lower c j L a1 b1 hL w1 j1 cj
  have n2 := central_lower c k L a2 b2 hL w2 k2 ck
  have n3 := central_lower c l L a3 b3 hL w3 l3 cl
  have n4 := central_lower c m L a4 b4 hL w4 m4 cm
  have bnd0 : (c=i ∨ c=m) → L < 2*normal c a0 b0 := by intro h; rcases h with h|h <;> subst c <;> assumption
  have bnd1 : (c=i ∨ c=j) → L < 2*normal c a1 b1 := by intro h; rcases h with h|h <;> subst c <;> assumption
  have bnd2 : (c=j ∨ c=k) → L < 2*normal c a2 b2 := by intro h; rcases h with h|h <;> subst c <;> assumption
  have bnd3 : (c=k ∨ c=l) → L < 2*normal c a3 b3 := by intro h; rcases h with h|h <;> subst c <;> assumption
  have bnd4 : (c=l ∨ c=m) → L < 2*normal c a4 b4 := by intro h; rcases h with h|h <;> subst c <;> assumption
  have hs : normal c a0 b0 + normal c a1 b1 + normal c a2 b2 + normal c a3 b3 + normal c a4 b4 = 0 := by
    rw [← normal_add, ← normal_add, ← normal_add, ← normal_add, sa, sb]
    rcases fin6_values c with h|h|h|h|h|h <;> simp [normal,h]
  by_cases h0 : c=i ∨ c=m <;> by_cases h1 : c=i ∨ c=j <;>
    by_cases h2 : c=j ∨ c=k <;> by_cases h3 : c=k ∨ c=l <;> by_cases h4 : c=l ∨ c=m <;>
    simp [incid,h0,h1,h2,h3,h4] at hcount bnd0 bnd1 bnd2 bnd3 bnd4 <;> omega

/-- At least one distance-two diagonal of any closed five-edge polygon in the
    hexagonal norm is at most 3/2 times its longest edge, at every integer scale. -/
theorem c5_diagonal_bound (L a0 b0 a1 b1 a2 b2 a3 b3 a4 b4 : Int)
    (hL : 0<L) (e0 : gauge a0 b0 ≤ L) (e1 : gauge a1 b1 ≤ L)
    (e2 : gauge a2 b2 ≤ L) (e3 : gauge a3 b3 ≤ L) (e4 : gauge a4 b4 ≤ L)
    (sa : a0+a1+a2+a3+a4=0) (sb : b0+b1+b2+b3+b4=0) :
    2*gauge (a0+a1) (b0+b1) ≤ 3*L ∨ 2*gauge (a1+a2) (b1+b2) ≤ 3*L ∨
    2*gauge (a2+a3) (b2+b3) ≤ 3*L ∨ 2*gauge (a3+a4) (b3+b4) ≤ 3*L ∨
    2*gauge (a4+a0) (b4+b0) ≤ 3*L := by
  apply Classical.byContradiction
  intro h
  simp only [not_or] at h
  obtain ⟨i,hi⟩ := gauge_attains (a0+a1) (b0+b1)
  obtain ⟨j,hj⟩ := gauge_attains (a1+a2) (b1+b2)
  obtain ⟨k,hk⟩ := gauge_attains (a2+a3) (b2+b3)
  obtain ⟨l,hl⟩ := gauge_attains (a3+a4) (b3+b4)
  obtain ⟨m,hm⟩ := gauge_attains (a4+a0) (b4+b0)
  exact no_high_diagonals L a0 b0 a1 b1 a2 b2 a3 b3 a4 b4 i j k l m hL
    (within_of_gauge L a0 b0 e0) (within_of_gauge L a1 b1 e1)
    (within_of_gauge L a2 b2 e2) (within_of_gauge L a3 b3 e3) (within_of_gauge L a4 b4 e4)
    (by rw [hi]; omega) (by rw [hj]; omega) (by rw [hk]; omega) (by rw [hl]; omega)
    (by rw [hm]; omega) sa sb

/-- Exact optimum witnesses: at scale 2, all edges equal 2 and the five
    diagonals are 3,3,3,4,3 (multiplicative distortion 4/3). -/
theorem c5_distortion_witness :
    let es : List (Int × Int) := [(1,-2),(2,-1),(1,1),(-2,2),(-2,0)]
    es.foldl (fun (x : Int × Int) y => (x.1+y.1,x.2+y.2)) (0,0) = (0,0) ∧
    es.map (fun x => gauge x.1 x.2) = [2,2,2,2,2] ∧
    (es.zip (es.drop 1 ++ es.take 1)).map (fun xy => gauge (xy.1.1+xy.2.1) (xy.1.2+xy.2.2)) = [3,3,3,4,3] := by decide

/-- At scale 5, errors <= 1 on all ten pairs are attained; this is the
    sharp uniform additive error 1/5 for unit cycle edges. -/
theorem c5_additive_witness :
    let es : List (Int × Int) := [(3,-6),(6,-2),(0,5),(-4,4),(-5,-1)]
    es.foldl (fun (x : Int × Int) y => (x.1+y.1,x.2+y.2)) (0,0) = (0,0) ∧
    es.map (fun x => gauge x.1 x.2) = [6,6,5,4,6] ∧
    (es.zip (es.drop 1 ++ es.take 1)).map (fun xy => gauge (xy.1.1+xy.2.1) (xy.1.2+xy.2.2)) = [9,9,9,9,9] := by decide

theorem additive_lower (D E : Int) (h : 2*(2*D-E) ≤ 3*(D+E)) : D ≤ 5*E := by omega

#print axioms normal_le
#print axioms within_of_gauge
#print axioms gauge_attains
#print axioms adjacent_of_high
#print axioms central_lower
#print axioms five_facet_three
#print axioms normal_add
#print axioms high_of_diagonal
#print axioms no_high_diagonals
#print axioms c5_diagonal_bound
#print axioms c5_distortion_witness
#print axioms c5_additive_witness
#print axioms additive_lower

end FullereneHexDistortion51
