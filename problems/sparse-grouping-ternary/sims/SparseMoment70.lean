import SparseChunk70

namespace SparseMoment70
open SparseInterval70 SparseGeometry70 SparsePrefix70 SparseProjection70 SparseChunk70
open SparseOscillation70 (Tree expect mean dev var Good Near dist)

def Q (alpha : Rat) : Rat := 1+32768*alpha*alpha

theorem Q_pos (alpha : Rat) (ha : 0≤alpha) : 0<Q alpha := by
  have h := Rat.mul_nonneg ha ha
  unfold Q; grind

def sqMass (f : Nat → Rat) (h w d : Nat) : Rat :=
  mass (fun j => mass f (h+j*w) w*mass f (h+j*w) w) 0 (2^d)

/-- One complete chunk has a quadratic second-moment loss, with literal
    offset and width and exactly-m avoidance. -/
theorem chunk_moment (f : Nat → Rat) (n m h v d : Nat) (alpha : Rat)
    (hm : 2≤m) (hvpos : 0<v) (hd : 2^d≤m)
    (ha : 0<alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hav : Avoids f n m (1-alpha)) (hb : h+2^d*(m*(m*v))≤n) :
    ((2^d:Nat):Rat)*sqMass f h (m*(m*v)) d≤Q alpha*(mass f h (2^d*(m*(m*v))))*(mass f h (2^d*(m*(m*v)))) := by
  let w := m*(m*v)
  let t := blockTree f h w d
  let r := (2^d:Nat)
  let T := mass f h (r*w)
  let c := mean t
  have hgood := literal_good f n m h v d alpha hm hvpos hd (by grind) ha1 hf hav hb
  have hvar := SparseOscillation70.sparse_chunk_moment alpha ha ha1 t hgood
  rw [SparseOscillation70.var_formula] at hvar
  change expect t (fun x => x*x)-2*c*c+c*c≤32768*alpha*alpha*c*c at hvar
  have hmoment : expect t (fun x => x*x)≤Q alpha*c*c := by unfold Q; grind
  have hmean := tree_mean_mul f h w d
  change (r:Rat)*c=T at hmean
  have hsum := tree_expect_mul f h w d (fun x => x*x)
  change (r:Rat)*expect t (fun x => x*x)=sqMass f h w d at hsum
  have hr : 0≤(r:Rat) := by have := Rat.natCast_pos.mpr (pow_two_pos d); change 0<(r:Rat) at this; grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hmoment (Rat.mul_nonneg hr hr)
  change (r:Rat)*sqMass f h w d≤Q alpha*T*T
  grind

/-- Composition of arbitrary balanced power-of-two partitions. Every summand
    corresponds to the same literal block in the fully refined partition. -/
theorem sqMass_partition (f : Nat → Rat) (h w u v : Nat) :
    sqMass f h w (u+v)=mass (fun j => sqMass f (h+j*(2^v*w)) w v) 0 (2^u) := by
  let g := fun j => mass f (h+j*w) w*mass f (h+j*w) w
  unfold sqMass at ⊢
  change mass g 0 (2^(u+v))=_
  rw [Nat.pow_add,mass_grid g 0 (2^v) (2^u)]
  apply mass_congr_on
  intro j _ _
  simp only [Nat.zero_add]
  have hshift := mass_shift g (j*2^v) 0 (2^v)
  simp only [Nat.add_zero] at hshift
  rw [←hshift]
  apply mass_congr_on
  intro i _ _
  dsimp [g]
  rw [Nat.add_mul,Nat.mul_assoc,Nat.add_assoc]

/-- Compose at most J chunks of at most H binary levels. This is a finite
    theorem with no logarithms or unstated asymptotic constants. -/
theorem composed_moment (f : Nat → Rat) (n m h r H J : Nat) (alpha : Rat)
    (hm : 2≤m) (hH : 2^H≤m) (hr : r≤J*H)
    (ha : 0<alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hav : Avoids f n m (1-alpha)) (hb : h+2^r*(m*m)≤n) :
    ((2^r:Nat):Rat)*sqMass f h (m*m) r≤(Q alpha)^J*(mass f h (2^r*(m*m)))*(mass f h (2^r*(m*m))) := by
  induction J generalizing h r with
  | zero =>
    have he : r=0 := by omega
    subst r
    simp [sqMass,mass,Rat.pow_zero]; grind
  | succ J ih =>
    let u := min r H
    let v := r-u
    let w := m*m
    let K := 2^u
    let R := 2^v
    let W := R*w
    let T := mass f h (2^r*w)
    let A := fun j => mass f (h+j*W) W
    let P := Q alpha
    have huv : u+v=r := by dsimp [u,v]; have := Nat.min_le_left r H; omega
    have hu : u≤H := Nat.min_le_right r H
    have hvr : v≤J*H := by
      dsimp [u,v]
      rw [Nat.succ_mul] at hr
      by_cases hh : r≤H
      · rw [Nat.min_eq_left hh]; omega
      · rw [Nat.min_eq_right (by omega)]; omega
    have hpow : 2^r=K*R := by dsimp [K,R]; rw [←Nat.pow_add,huv]
    have hw : K*W=2^r*w := by dsimp [W]; rw [hpow,Nat.mul_assoc]
    have hB : h+K*W≤n := by rwa [hw]
    have hKm : K≤m := Nat.le_trans (Nat.pow_le_pow_right (by decide : 0<(2:Nat)) hu) hH
    have hR : 0<R := pow_two_pos v
    have hK : 0<K := pow_two_pos u
    have hW : W=m*(m*R) := by dsimp [W,w]; rw [←Nat.mul_assoc,Nat.mul_comm R m,Nat.mul_assoc,Nat.mul_comm R m]
    have hc := chunk_moment f n m h R u alpha hm hR hKm ha ha1 hf hav (by rwa [←hW])
    rw [←hW] at hc
    change (K:Rat)*sqMass f h W u≤P*(mass f h (K*W))*(mass f h (K*W)) at hc
    rw [hw] at hc
    change (K:Rat)*sqMass f h W u≤P*T*T at hc
    have hlocal : ∀ j, j<K → (R:Rat)*sqMass f (h+j*W) w v≤P^J*A j*A j := by
      intro j hj
      have hbound : h+j*W+R*w≤n := by
        change h+j*W+W≤n
        have hh := Nat.mul_le_mul_right W (show j+1≤K by omega)
        rw [Nat.add_mul,Nat.one_mul] at hh
        omega
      exact ih (h+j*W) v hvr hbound
    have hsum := mass_mono (fun j => (R:Rat)*sqMass f (h+j*W) w v)
      (fun j => P^J*(A j*A j)) 0 K (fun j _ hj => by have hh := hlocal j (by omega); grind)
    rw [mass_scale,mass_scale] at hsum
    have hpart := sqMass_partition f h w u v
    rw [huv] at hpart
    change sqMass f h w r=mass (fun j => sqMass f (h+j*W) w v) 0 K at hpart
    rw [←hpart] at hsum
    change (R:Rat)*sqMass f h w r≤P^J*sqMass f h W u at hsum
    have hKnon : 0≤(K:Rat) := by have := Rat.natCast_pos.mpr hK; grind
    have hPnon : 0≤P := by have := Q_pos alpha (by grind); grind
    have hm1 := Rat.mul_le_mul_of_nonneg_left hsum hKnon
    have hm2 := Rat.mul_le_mul_of_nonneg_left hc (Rat.pow_nonneg (n:=J) hPnon)
    change ((2^r:Nat):Rat)*sqMass f h w r≤P^(J+1)*T*T
    rw [hpow,Rat.natCast_mul,Rat.pow_succ]
    grind

#print axioms chunk_moment
#print axioms composed_moment

end SparseMoment70
