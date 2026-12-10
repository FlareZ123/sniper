import MaximalTorus46

namespace TightTorus46

/-- The complement of a block of a-j gaps is b-1 full a-windows. -/
theorem complement_span_lower (g : Nat → Nat) (a b K j L n s i : Nat)
    (hb : 1≤b) (hj : j≤a) (hK : K+j=a*b) (hs : n+s=b*L)
    (total : ∀ i, span g i K=n) (cap : ∀ i, span g i a≤L) :
    L≤span g i (a-j)+s := by
  have e1 : a*b=a*(b-1)+a := by
    calc a*b=a*((b-1)+1) := congrArg (fun z=>a*z) (by omega)
      _ = _ := by simp [Nat.mul_add]
  have e2 : b*L=(b-1)*L+L := by
    calc b*L=((b-1)+1)*L := congrArg (fun z=>z*L) (by omega)
      _ = _ := by simp [Nat.add_mul]
  have h1 := span_add g i (a-j) (a*(b-1))
  rw [show (a-j)+a*(b-1)=K by omega,total] at h1
  have h2 := span_blocks g (i+(a-j)) a (b-1) L cap
  omega

/-- If all k gaps are <=D, equality of their sum forces each to equal D. -/
theorem span_saturation (g : Nat → Nat) (i k D : Nat)
    (lo : k*D≤span g i k) (hi : ∀ t, t<k → g (i+t)≤D) :
    ∀ t, t<k → g (i+t)=D := by
  induction k with
  | zero => intro t ht; omega
  | succ k ih =>
    have hpre := span_bound g i k D (fun t ht=>hi t (by omega))
    have hlast := hi k (by omega)
    simp only [span,Nat.succ_mul] at lo
    have hl : g (i+k)=D := by omega
    have hp : k*D≤span g i k := by omega
    intro t ht
    by_cases h : t=k
    · simpa [h] using hl
    · exact ih hp (fun t ht=>hi t (by omega)) t (by omega)

/-- Preceding neighbors of a flexible gap are at most D, just like
    following neighbors; the index is in an unwrapped periodic lift. -/
theorem flexible_prev_small (g : Nat → Nat) (a P D i t : Nat)
    (ha : 2≤a) (hi : a≤i) (ht : 1≤t) (ht' : t≤a-1)
    (cap : ∀ k, span g k a≤P+D) (flex : Flexible g a P i) :
    g (i-t)≤D := by
  let k := i-t
  have h1 := flex (k+1) (by dsimp [k]; omega) (by dsimp [k]; omega)
  have h2 := cap k
  have h3 := span_add g k 1 (a-1)
  rw [show 1+(a-1)=a by omega] at h3
  simp only [span,Nat.add_zero,Nat.zero_add] at h3
  dsimp [k] at *
  omega

/-- Each of a-1 adjacent gaps equals D if every subspan of length a-j
    costs at least (a-j)D. This is the minimal-residue plateau rigidity. -/
theorem saturate_neighbors (g : Nat → Nat) (a j D i : Nat)
    (ha : 2≤a) (hj : 1≤j) (hj' : j≤a-1)
    (low : ∀ k, (a-j)*D≤span g k (a-j))
    (hi : ∀ t, t<a-1 → g (i+t)≤D) :
    ∀ t, t<a-1 → g (i+t)=D := by
  intro t ht
  let k := min t (j-1)
  have hk : k≤t := Nat.min_le_left ..
  have hk' : k≤j-1 := Nat.min_le_right ..
  have hkt : t-k<a-j := by
    dsimp [k]
    omega
  have hsum := low (i+k)
  have hupper : ∀ z, z<a-j → g ((i+k)+z)≤D := by
    intro z hz
    rw [Nat.add_assoc]
    exact hi (k+z) (by omega)
  have h := span_saturation g (i+k) (a-j) D hsum hupper (t-k) hkt
  rw [Nat.add_assoc,show k+(t-k)=t by omega] at h
  exact h

/-- At the sharp vertical residue, a flexible gap has exactly a-1 baseline
    neighbors on both sides, all equal to D. -/
theorem exact_flexible_neighbors (g : Nat → Nat) (a j P D i : Nat)
    (ha : 2≤a) (hj : 1≤j) (hj' : j≤a-1) (hi : a≤i)
    (low : ∀ k, (a-j)*D≤span g k (a-j))
    (cap : ∀ k, span g k a≤P+D) (flex : Flexible g a P i) :
    (∀ t, 1≤t → t≤a-1 → g (i+t)=D) ∧
    (∀ t, 1≤t → t≤a-1 → g (i-t)=D) := by
  constructor
  · have H := saturate_neighbors g a j D (i+1) ha hj hj' low (by
      intro t ht; rw [Nat.add_assoc]
      exact flexible_next_small g a P D i (1+t) ha hi (by omega) (by omega) cap flex)
    intro t ht ht'
    have h := H (t-1) (by omega)
    rw [Nat.add_assoc,show 1+(t-1)=t by omega] at h
    exact h
  · have H := saturate_neighbors g a j D (i-(a-1)) ha hj hj' low (by
      intro t ht
      have e : i-(a-1)+t=i-((a-1)-t) := by omega
      rw [e]
      exact flexible_prev_small g a P D i ((a-1)-t) ha hi (by omega) (by omega) cap flex)
    intro t ht ht'
    have h := H ((a-1)-t) (by omega)
    rw [show i-(a-1)+((a-1)-t)=i-t by omega] at h
    exact h

/-- Exact equality of a span with baseline when every term is baseline. -/
theorem constant_span (g : Nat → Nat) (i k D : Nat)
    (h : ∀ t, t<k → g (i+t)=D) : span g i k=k*D := by
  have h1 := span_bound g i k D (fun t ht=>by rw [h t ht]; exact Nat.le_refl _)
  have h2 := span_lower g i k D (fun t ht=>by rw [h t ht]; exact Nat.le_refl _)
  omega

/-- A flexible peak at s=R+jD is exactly R+D, and its a-window is L.
    This is why two phase transitions cannot occur within one L-row window. -/
theorem exact_flexible_peak (g : Nat → Nat) (a j P D R i : Nat)
    (ha : 2≤a) (hj : 1≤j) (hj' : j≤a-1) (hi : a≤i)
    (hR : R+(a-1)*D=P)
    (low : ∀ k, (a-j)*D≤span g k (a-j))
    (jcap : ∀ k, span g k j≤R+j*D)
    (cap : ∀ k, span g k a≤P+D) (flex : Flexible g a P i) :
    g i=R+D ∧ span g i a=P+D := by
  have neigh := (exact_flexible_neighbors g a j P D i ha hj hj' hi low cap flex).1
  have hl := flexible_peak_lower g a P D R i ha hi hR cap flex
  have hu := jcap i
  have h1 := span_add g i 1 (j-1)
  rw [show 1+(j-1)=j by omega] at h1
  simp only [span,Nat.add_zero,Nat.zero_add] at h1
  have he := constant_span g (i+1) (j-1) D (by
    intro t ht; rw [Nat.add_assoc]; exact neigh (1+t) (by omega) (by omega))
  have ej : j*D=(j-1)*D+D := by
    calc j*D=((j-1)+1)*D := congrArg (fun z=>z*D) (by omega)
      _ = _ := by simp [Nat.add_mul]
  have eq : g i=R+D := by omega
  refine ⟨eq,?_⟩
  have h2 := span_add g i 1 (a-1)
  rw [show 1+(a-1)=a by omega] at h2
  simp only [span,Nat.add_zero,Nat.zero_add] at h2
  have e2 := constant_span g (i+1) (a-1) D (by
    intro t ht; rw [Nat.add_assoc]; exact neigh (1+t) (by omega) (by omega))
  omega

/-- A lifted difference at least d+1 away from both ends of a cycle
    cannot be close within radius d, without using floating-point distances. -/
theorem not_close_between (m d : Nat) (x y : Int)
    (hl : (d:Int)+1≤y-x) (hu : y-x+(d:Int)+1≤(m:Int)) : ¬Close m d x y := by
  intro h
  obtain ⟨q,h1,h2⟩ := h
  by_cases hq : 0≤q
  · have hm : 0≤q*(m:Int) := Int.mul_nonneg hq (by omega)
    omega
  · have hm : 0≤(-q-1)*(m:Int) := Int.mul_nonneg (by omega) (by omega)
    rw [Int.sub_mul,Int.neg_mul,Int.one_mul] at hm
    omega

/-- Two translated tight grids whose relative phase is at most D cannot
    dominate the x-cycle if they both omit a common abstract column.
    The witness is an actual uncovered integer coordinate, not just a
    real-interval width comparison. The omitted column is normalized to 0. -/
theorem missing_column_hole (a P D d : Nat) (delta : Int)
    (_ha : 3≤a) (tight : 2*D<P) (hL : P+D=2*d+1)
    (hdlo : -(D:Int)≤delta) (hdhi : delta≤(D:Int)) :
    ∃ x : Int, ∀ k : Nat, 1≤k → k<a →
       ¬Close (a*P) d x ((k:Int)*(P:Int)) ∧
       ¬Close (a*P) d x ((k:Int)*(P:Int)+delta) := by
  let hi := max delta 0
  let lo := min delta 0
  let x := -(P:Int)+hi+(d:Int)+1
  have hspread : hi-lo≤(D:Int) := by dsimp [hi,lo]; omega
  have h1 : lo≤0 := by dsimp [lo]; omega
  have h2 : 0≤hi := by dsimp [hi]; omega
  have h3 : lo≤delta := by dsimp [lo]; omega
  have h4 : delta≤hi := by dsimp [hi]; omega
  refine ⟨x,?_⟩
  intro k hk hk'
  have hmin : (P:Int)≤(k:Int)*(P:Int) := by
    have h := Nat.mul_le_mul_right P hk
    simp only [Nat.one_mul] at h
    exact_mod_cast h
  have hmax : (k:Int)*(P:Int)+(P:Int)≤(a*P:Nat) := by
    have h := Nat.mul_le_mul_right P (show k+1≤a by omega)
    rw [Nat.add_mul,Nat.one_mul] at h
    exact_mod_cast h
  have hole : ∀ e : Int, lo≤e → e≤hi → ¬Close (a*P) d x ((k:Int)*(P:Int)+e) := by
    intro e he1 he2
    apply not_close_between
    · dsimp [x]; omega
    · dsimp [x]; omega
  exact ⟨by simpa using hole 0 h1 h2, hole delta h3 h4⟩

end TightTorus46

#print axioms TightTorus46.complement_span_lower
#print axioms TightTorus46.span_saturation
#print axioms TightTorus46.flexible_prev_small
#print axioms TightTorus46.saturate_neighbors
#print axioms TightTorus46.exact_flexible_neighbors
#print axioms TightTorus46.constant_span
#print axioms TightTorus46.exact_flexible_peak
#print axioms TightTorus46.not_close_between
#print axioms TightTorus46.missing_column_hole
