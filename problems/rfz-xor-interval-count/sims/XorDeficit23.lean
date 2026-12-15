import Std

namespace XorDeficit23

def distance (B u : Nat) : Nat := min u (2*B-u)
def loss (h d : Nat) : Nat := d*(h-d)

theorem distance_le_half (B u : Nat) (hu : u ≤ 2*B) : distance B u ≤ B := by
  unfold distance
  omega

theorem remainder_deficit (B h u : Nat) (hh : B ≤ h) (hu : u ≤ 2*B) :
    (if u ≤ B then u*u else B*B+(u-B)*(u-B)+2*(u-B)*(h-B)) +
      loss h (distance B u) = u*h := by
  by_cases hs : u ≤ B
  · rw [ite_eq_left hs]
    have hd : distance B u = u := by unfold distance; omega
    rw [hd, loss, ← Nat.mul_add]
    congr 1
    omega
  · rw [ite_eq_right hs]
    have hd : distance B u = 2*B-u := by unfold distance; omega
    rw [hd, loss]
    let v := u-B
    let d := 2*B-u
    let c := h-B
    have hb : B = v+d := by dsimp [v,d]; omega
    have he : u = B+v := by dsimp [v]; omega
    have hh' : h = B+c := by dsimp [c]; omega
    have hd' : h-(2*B-u) = v+c := by dsimp [v,c]; omega
    rw [hd']
    change B*B+v*v+2*v*c+d*(v+c)=u*h
    rw [he, hh', hb]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    rw [Nat.mul_comm d v]
    omega

theorem cumulative_deficit (s h B u : Nat) (hh : B ≤ h) (hu : u ≤ 2*B)
    (hus : u ≤ s) :
    ((s-u)*h + (if u ≤ B then u*u else B*B+(u-B)*(u-B)+2*(u-B)*(h-B))) +
      loss h (distance B u) = s*h := by
  rw [Nat.add_assoc, remainder_deficit B h u hh hu, ← Nat.add_mul]
  congr 1
  omega

theorem loss_add (h x y : Nat) (hxy : x+y ≤ h) :
    loss h x + loss h y = loss h (x+y) + 2*x*y := by
  unfold loss
  let c := h-(x+y)
  have hx : h-x = y+c := by dsimp [c]; omega
  have hy : h-y = x+c := by dsimp [c]; omega
  rw [hx,hy]
  change x*(y+c)+y*(x+c)=(x+y)*c+2*x*y
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  rw [Nat.mul_comm y x]
  omega

theorem loss_sub (h x y : Nat) (hyx : y ≤ x) (hxh : x ≤ h) :
    loss h x + loss h y = loss h (x-y) + 2*y*(h-x) := by
  unfold loss
  let a := x-y
  let c := h-x
  have hx : x = a+y := by dsimp [a]; omega
  have hy : h-y = a+c := by dsimp [a,c]; omega
  have ha : h-(x-y) = y+c := by dsimp [c]; omega
  rw [hy,ha]
  change x*c+y*(a+c)=a*(y+c)+2*y*c
  rw [hx]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  rw [Nat.mul_comm y a]
  omega

theorem loss_wrap (B h x y : Nat) (hx : x ≤ B) (hy : y ≤ B)
    (hh : B ≤ h) (hs : B ≤ x+y) :
    loss h x + loss h y = loss h (2*B-(x+y)) +
      2*(h-B)*(x+y-B)+2*(B-x)*(B-y) := by
  unfold loss
  let p := B-x
  let q := B-y
  let r := x+y-B
  let c := h-B
  have hx' : x = q+r := by dsimp [q,r]; omega
  have hy' : y = p+r := by dsimp [p,r]; omega
  have hb : B = p+q+r := by dsimp [p,q,r]; omega
  have h1 : h-x = p+c := by dsimp [p,c]; omega
  have h2 : h-y = q+c := by dsimp [q,c]; omega
  have h3 : 2*B-(x+y) = p+q := by dsimp [p,q]; omega
  have h4 : h-(p+q) = r+c := by dsimp [p,q,r,c]; omega
  rw [h1,h2,h3,h4]
  change x*(p+c)+y*(q+c)=(p+q)*(r+c)+2*c*r+2*p*q
  rw [hx',hy']
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  rw [Nat.mul_comm q p,Nat.mul_comm r p,Nat.mul_comm r q,Nat.mul_comm r c]
  omega

-- Strict subadditivity of the loss for two nonzero unsigned distances,
-- whenever the threshold is strictly above the half-block size.
theorem strict_same (B h x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (hxb : x ≤ B) (hyb : y ≤ B) (hh : B < h) :
    loss h (if x+y ≤ B then x+y else 2*B-(x+y)) < loss h x+loss h y := by
  by_cases hs : x+y ≤ B
  · rw [ite_eq_left hs, loss_add h x y (by omega)]
    have hp : 0 < 2*x*y := Nat.mul_pos (Nat.mul_pos (by decide) hx) hy
    omega
  · rw [ite_eq_right hs, loss_wrap B h x y hxb hyb (by omega) (by omega)]
    have hp : 0 < 2*(h-B)*(x+y-B) := Nat.mul_pos (Nat.mul_pos (by decide) (by omega)) (by omega)
    omega

theorem strict_opposite (B h x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (hxb : x ≤ B) (hyb : y ≤ B) (hh : B < h) :
    loss h (if y ≤ x then x-y else y-x) < loss h x+loss h y := by
  by_cases hs : y ≤ x
  · rw [ite_eq_left hs, loss_sub h x y hs (by omega)]
    have hp : 0 < 2*y*(h-x) := Nat.mul_pos (Nat.mul_pos (by decide) hy) (by omega)
    omega
  · rw [ite_eq_right hs, Nat.add_comm, loss_sub h y x (by omega) (by omega)]
    have hp : 0 < 2*x*(h-y) := Nat.mul_pos (Nat.mul_pos (by decide) hx) (by omega)
    omega

theorem distance_low (B u : Nat) (hu : u ≤ B) : distance B u = u := by
  unfold distance
  omega

theorem distance_high (B u : Nat) (hu : B ≤ u) (hu' : u ≤ 2*B) :
    distance B u = 2*B-u := by
  unfold distance
  omega

theorem merge_strict (B h u v : Nat) (hh : B < h)
    (hu : 0 < u) (hu' : u < 2*B) (hv : 0 < v) (hv' : v < 2*B) :
    loss h (distance B ((u+v)%(2*B))) < loss h (distance B u)+loss h (distance B v) := by
  have hw : (u+v)%(2*B) = if u+v < 2*B then u+v else u+v-2*B := by
    by_cases hsum : u+v < 2*B
    · rw [ite_eq_left hsum, Nat.mod_eq_of_lt hsum]
    · rw [ite_eq_right hsum, Nat.mod_eq_sub_mod (by omega : 2*B ≤ u+v), Nat.mod_eq_of_lt (by omega)]
  by_cases hul : u ≤ B <;> by_cases hvl : v ≤ B
  · rw [distance_low B u hul, distance_low B v hvl]
    have he : distance B ((u+v)%(2*B)) = if u+v ≤ B then u+v else 2*B-(u+v) := by
      rw [hw, distance]
      split <;> split <;> omega
    rw [he]
    exact strict_same B h u v hu hv hul hvl hh
  · rw [distance_low B u hul, distance_high B v (by omega) (by omega)]
    have he : distance B ((u+v)%(2*B)) = if 2*B-v ≤ u then u-(2*B-v) else (2*B-v)-u := by
      rw [hw, distance]
      split <;> split <;> omega
    rw [he]
    exact strict_opposite B h u (2*B-v) hu (by omega) hul (by omega) hh
  · rw [distance_high B u (by omega) (by omega), distance_low B v hvl]
    have he : distance B ((u+v)%(2*B)) = if v ≤ 2*B-u then (2*B-u)-v else v-(2*B-u) := by
      rw [hw, distance]
      split <;> split <;> omega
    rw [he]
    exact strict_opposite B h (2*B-u) v (by omega) hv (by omega) hvl hh
  · rw [distance_high B u (by omega) (by omega), distance_high B v (by omega) (by omega)]
    have he : distance B ((u+v)%(2*B)) = if (2*B-u)+(2*B-v) ≤ B then (2*B-u)+(2*B-v) else 2*B-((2*B-u)+(2*B-v)) := by
      rw [hw, distance]
      split <;> split <;> omega
    rw [he]
    exact strict_same B h (2*B-u) (2*B-v) (by omega) (by omega) (by omega) (by omega) hh

def residualLoss (B h u : Nat) := loss h (distance B (u%(2*B)))

theorem residual_merge_le (B h u v : Nat) (hB : 0 < B) (hh : B < h) :
    residualLoss B h (u+v) ≤ residualLoss B h u + residualLoss B h v := by
  unfold residualLoss
  rw [Nat.add_mod u v (2*B)]
  by_cases hu : u%(2*B) = 0
  · simp [hu, distance, loss]
  · by_cases hv : v%(2*B) = 0
    · simp [hv, distance, loss]
    · exact Nat.le_of_lt (merge_strict B h _ _ hh (by omega) (Nat.mod_lt _ (by omega)) (by omega) (Nat.mod_lt _ (by omega)))

theorem residual_merge_strict (B h u v : Nat) (hB : 0 < B) (hh : B < h)
    (hu : u%(2*B) ≠ 0) (hv : v%(2*B) ≠ 0) :
    residualLoss B h (u+v) < residualLoss B h u + residualLoss B h v := by
  unfold residualLoss
  rw [Nat.add_mod u v (2*B)]
  exact merge_strict B h _ _ hh (by omega) (Nat.mod_lt _ (by omega)) (by omega) (Nat.mod_lt _ (by omega))

-- A list of occupied block cardinalities always has total loss at least
-- the residual loss of the total cardinality, strictly so if two entries
-- are nonmultiples of the block size.
theorem total_loss_le (B h : Nat) (us : List Nat) (hB : 0 < B) (hh : B < h) :
    residualLoss B h us.sum ≤ (us.map (residualLoss B h)).sum := by
  induction us with
  | nil => simp [residualLoss,distance,loss]
  | cons u us ih =>
    simp only [List.sum_cons,List.map_cons]
    exact Nat.le_trans (residual_merge_le B h u us.sum hB hh) (Nat.add_le_add_left ih _)

theorem total_loss_strict_head (B h u v : Nat) (us : List Nat) (hB : 0 < B) (hh : B < h)
    (hu : u%(2*B) ≠ 0) (hv : v%(2*B) ≠ 0) :
    residualLoss B h (u+v+us.sum) < residualLoss B h u+residualLoss B h v+(us.map (residualLoss B h)).sum := by
  have h1 := residual_merge_le B h (u+v) us.sum hB hh
  have h2 := residual_merge_strict B h u v hB hh hu hv
  have h3 := total_loss_le B h us hB hh
  omega

-- Conversion from the original two-case direct formula, stated with the
-- literal counts left as parameters so this file is independent of its proof.
theorem direct_deficit (r C s h B u : Nat) (hh : B ≤ h) (hu : u ≤ 2*B)
    (hus : u ≤ s) (hpair : r+C=s*s)
    (hC : C=(s-u)*h+(if u ≤ B then u*u else B*B+(u-B)*(u-B)+2*(u-B)*(h-B))) :
    r+s*h=s*s+loss h (distance B u) := by
  have H := cumulative_deficit s h B u hh hu hus
  rw [← hC] at H
  omega

-- A regular symmetric block with u occupied vertices and c internal
-- ordered pairs.  c' is the complement's internal count.  The identity
-- hc expresses regularity, with row sum h.  Both clique bounds are exact.
theorem block_bound (B h u c c' : Nat) (hh : B ≤ h) (hu : u ≤ 2*B)
    (hsmall : c ≤ u*u) (hlarge : c' ≤ (2*B-u)*(2*B-u))
    (hc : c+2*(2*B-u)*h=2*B*h+c') :
    c+loss h (distance B u) ≤ u*h := by
  by_cases hs : u ≤ B
  · rw [distance_low B u hs]
    have hsum : u*u+loss h u = u*h := by
      unfold loss
      rw [← Nat.mul_add]
      congr 1
      omega
    omega
  · rw [distance_high B u (by omega) hu]
    let d := 2*B-u
    have hd : d ≤ h := by dsimp [d]; omega
    have he : d*d+loss h d = d*h := by
      unfold loss
      rw [← Nat.mul_add]
      congr 1
      omega
    have hD : 2*B=u+d := by dsimp [d]; omega
    change c+2*d*h=2*B*h+c' at hc
    change c' ≤ d*d at hlarge
    rw [hD,Nat.add_mul,Nat.mul_assoc] at hc
    change c+loss h d ≤ u*h
    omega

theorem block_equality (B h u c c' : Nat) (hh : B ≤ h) (hu : u ≤ 2*B)
    (hc : c+2*(2*B-u)*h=2*B*h+c') :
    (c+loss h (distance B u)=u*h) ↔
      (if u ≤ B then c=u*u else c'=(2*B-u)*(2*B-u)) := by
  by_cases hs : u ≤ B
  · rw [ite_eq_left hs,distance_low B u hs]
    have hsum : u*u+loss h u=u*h := by
      unfold loss
      rw [← Nat.mul_add]
      congr 1
      omega
    omega
  · rw [ite_eq_right hs,distance_high B u (by omega) hu]
    let d := 2*B-u
    have hd : d ≤ h := by dsimp [d]; omega
    have he : d*d+loss h d=d*h := by
      unfold loss
      rw [← Nat.mul_add]
      congr 1
      omega
    have hD : 2*B=u+d := by dsimp [d]; omega
    change c+2*d*h=2*B*h+c' at hc
    rw [hD,Nat.add_mul,Nat.mul_assoc] at hc
    change (c+loss h d=u*h) ↔ c'=d*d
    omega

-- Global numerical bound, after partition into aligned blocks.
theorem total_block_bound (B h : Nat) (xs : List (Nat × Nat))
    (hB : 0 < B) (hh : B < h)
    (hlocal : ∀ p ∈ xs, p.2+residualLoss B h p.1 ≤ p.1*h) :
    (xs.map Prod.snd).sum+residualLoss B h (xs.map Prod.fst).sum ≤ (xs.map Prod.fst).sum*h := by
  induction xs with
  | nil => simp [residualLoss,distance,loss]
  | cons p xs ih =>
    have hp := hlocal p (by simp)
    have hi := ih (fun q hq => hlocal q (by simp [hq]))
    have hm := residual_merge_le B h p.1 (xs.map Prod.fst).sum hB hh
    simp only [List.map_cons,List.sum_cons,Nat.add_mul]
    omega

-- If two occupied block sizes are proper positive residues, no equality
-- is possible. Any two blocks can be placed first in the indexing list.
theorem total_block_strict_head (B h : Nat) (p q : Nat × Nat)
    (xs : List (Nat × Nat)) (hB : 0 < B) (hh : B < h)
    (hp : p.1%(2*B) ≠ 0) (hq : q.1%(2*B) ≠ 0)
    (hlocal : ∀ a ∈ p::q::xs, a.2+residualLoss B h a.1 ≤ a.1*h) :
    p.2+q.2+(xs.map Prod.snd).sum+
      residualLoss B h (p.1+q.1+(xs.map Prod.fst).sum) <
      (p.1+q.1+(xs.map Prod.fst).sum)*h := by
  have h1 := hlocal p (by simp)
  have h2 := hlocal q (by simp)
  have h3 := total_block_bound B h xs hB hh (fun a ha => hlocal a (by simp [ha]))
  have h4 := residual_merge_strict B h p.1 q.1 hB hh hp hq
  have h5 := residual_merge_le B h (p.1+q.1) (xs.map Prod.fst).sum hB hh
  simp only [Nat.add_mul]
  omega

#print axioms remainder_deficit
#print axioms cumulative_deficit
#print axioms loss_add
#print axioms loss_sub
#print axioms loss_wrap
#print axioms strict_same
#print axioms strict_opposite
#print axioms merge_strict
#print axioms residual_merge_le
#print axioms residual_merge_strict
#print axioms total_loss_le
#print axioms total_loss_strict_head
#print axioms direct_deficit
#print axioms block_bound
#print axioms block_equality
#print axioms total_block_bound
#print axioms total_block_strict_head

end XorDeficit23
