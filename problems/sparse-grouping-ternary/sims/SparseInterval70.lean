import SparseOscillation70

namespace SparseInterval70
open SparseOscillation70 (dist)

/-- Literal half-open interval sum, on rational-valued entries. -/
def mass (f : Nat → Rat) (h : Nat) : Nat → Rat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

theorem mass_add (f : Nat → Rat) (h k l : Nat) :
    mass f h (k+l) = mass f h k + mass f (h+k) l := by
  induction l with
  | zero => simp [mass] <;> grind
  | succ l ih =>
    rw [show k+(l+1) = (k+l)+1 by omega]
    simp only [mass, ih, Nat.add_assoc]
    grind

theorem mass_mono (f g : Nat → Rat) (h k : Nat)
    (H : ∀ i, h≤i → i<h+k → f i≤g i) : mass f h k≤mass g h k := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih =>
    simp only [mass]
    have hp := ih (fun i hi hj => H i hi (by omega))
    have hq := H (h+k) (by omega) (by omega)
    grind

theorem mass_zero (h k : Nat) : mass (fun _ => 0) h k=0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [mass,ih] <;> grind

theorem mass_nonneg (f : Nat → Rat) (h k : Nat) (H : ∀ i, 0≤f i) : 0≤mass f h k := by
  rw [← mass_zero h k]
  exact mass_mono _ _ _ _ (fun i _ _ => H i)

theorem mass_const (c : Rat) (h k : Nat) : mass (fun _ => c) h k=(k:Rat)*c := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih => simp only [mass,ih,Rat.natCast_add]; grind

theorem mass_plus (f g : Nat → Rat) (h k : Nat) :
    mass (fun i => f i+g i) h k=mass f h k+mass g h k := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih => simp only [mass,ih]; grind

theorem mass_scale (f : Nat → Rat) (c : Rat) (h k : Nat) :
    mass (fun i => c*f i) h k=c*mass f h k := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih => simp only [mass,ih]; grind

theorem mass_minus (f g : Nat → Rat) (h k : Nat) :
    mass (fun i => f i-g i) h k=mass f h k-mass g h k := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih => simp only [mass,ih]; grind

theorem mass_grid (f : Nat → Rat) (h L r : Nat) :
    mass f h (r*L)=mass (fun j => mass f (h+j*L) L) 0 r := by
  induction r with
  | zero => simp [mass] <;> grind
  | succ r ih => simp [Nat.add_mul,mass_add,ih,mass]

theorem mass_shift (f : Nat → Rat) (h s k : Nat) :
    mass (fun i => f (h+i)) s k = mass f (h+s) k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [mass,ih,Nat.add_assoc]

theorem mass_grid_offset (f : Nat → Rat) (h L s r : Nat) :
    mass (fun j => mass f (h+j*L) L) s r = mass f (h+s*L) (r*L) := by
  induction r with
  | zero => simp [mass] <;> grind
  | succ r ih => simp [mass,ih,Nat.add_mul,mass_add,Nat.add_assoc]

theorem mass_subset (f : Nat → Rat) (h s k N : Nat) (H : ∀ i, 0≤f i)
    (hb : s+k≤N) : mass f (h+s) k≤mass f h N := by
  have he : N=s+k+(N-(s+k)) := by omega
  have heq : mass f h N = mass f h s + mass f (h+s) k + mass f (h+(s+k)) (N-(s+k)) := by
    calc
      mass f h N = mass f h (s+k+(N-(s+k))) := congrArg (mass f h) he
      _ = _ := by rw [mass_add f h (s+k),mass_add f h s k]
  have h1 := mass_nonneg f h s H
  have h2 := mass_nonneg f (h+(s+k)) (N-(s+k)) H
  grind

theorem dist_le (x c B : Rat) (h1 : x-c≤B) (h2 : c-x≤B) : dist x c≤B := by
  unfold dist; split <;> assumption

theorem mass_dist (f : Nat → Rat) (c : Rat) (h k : Nat) :
    dist (mass f h k) ((k:Rat)*c) ≤ mass (fun i => dist (f i) c) h k := by
  have hd := SparseOscillation70.dist_ge
  induction k with
  | zero => simp [mass,dist] <;> grind
  | succ k ih =>
    have hx := hd (f (h+k)) c
    have hy := hd (mass f h k) ((k:Rat)*c)
    simp only [mass,Rat.natCast_add]
    apply dist_le <;> grind

def deficit (x c : Rat) : Rat := if x≤c then c-x else 0

def flag (x c eps : Rat) : Rat := if eps*c≤x then 1 else 0

theorem deficit_nonneg (x c : Rat) : 0≤deficit x c := by unfold deficit; split <;> grind

theorem deficit_ge (x c : Rat) : c-x≤deficit x c := by unfold deficit; split <;> grind

theorem deficit_relation (x c : Rat) : deficit c x-deficit x c=x-c := by
  unfold deficit; split <;> split <;> grind

theorem dist_deficit (x c : Rat) : dist x c=2*deficit x c+(x-c) := by
  unfold dist deficit; split <;> split <;> grind

theorem deficit_bound (x c alpha : Rat) (hx : 0≤x) (hc : 0≤c) (ha : 0≤alpha) :
    deficit x c≤alpha*c+c*(1-flag x c (1-alpha)) := by
  have hprod := Rat.mul_nonneg ha hc
  unfold deficit flag
  split <;> split <;> grind

/-- Original inclusive rational sparsity definition, counting with exact 0/1 weights. -/
def Sparse (f : Nat → Rat) (n : Nat) (eps : Rat) : Prop :=
  mass (fun i => flag (f i) (mass f 0 n/(n:Rat)) eps) 0 n ≤ eps*(n:Rat)

/-- All valid groupings have exactly m blocks, no smaller-grouping premise. -/
def Avoids (f : Nat → Rat) (n m : Nat) (eps : Rat) : Prop :=
  ∀ h k, 0<k → h+m*k≤n → ¬Sparse (fun j => mass f (h+j*k) k) m eps

theorem div_nonneg (x y : Rat) (hx : 0≤x) (hy : 0<y) : 0≤x/y := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg hx (by have := Rat.inv_pos.mpr hy; grind)

theorem mean_mul (x : Rat) (m : Nat) (hm : 0<m) : (m:Rat)*(x/(m:Rat))=x := by
  have h : (0:Rat)<(m:Rat) := Rat.natCast_pos.mpr hm
  have hne : (m:Rat)≠0 := by grind
  rw [Rat.mul_comm,Rat.div_mul_cancel hne]

/-- Literal non-sparsity implies small total negative deviation. -/
theorem window_deficit (b : Nat → Rat) (m : Nat) (alpha : Rat)
    (hm : 0<m) (ha : 0≤alpha) (hb : ∀ i, 0≤b i) (hv : ¬Sparse b m (1-alpha)) :
    mass (fun j => deficit (b j) (mass b 0 m/(m:Rat))) 0 m≤2*alpha*mass b 0 m := by
  let T := mass b 0 m
  let c := T/(m:Rat)
  let H := mass (fun j => flag (b j) c (1-alpha)) 0 m
  have hT : 0≤T := mass_nonneg b 0 m hb
  have hmR := Rat.natCast_pos.mpr hm
  have hc : 0≤c := div_nonneg T (m:Rat) hT hmR
  have hcm : (m:Rat)*c=T := mean_mul T m hm
  have hH : (1-alpha)*(m:Rat)<H := by
    change ¬H≤(1-alpha)*(m:Rat) at hv
    grind
  have hD := mass_mono (fun j => deficit (b j) c)
    (fun j => alpha*c+c*(1-flag (b j) c (1-alpha))) 0 m
    (fun j _ _ => deficit_bound (b j) c alpha (hb j) hc ha)
  rw [mass_plus,mass_const,mass_scale,mass_minus,mass_const] at hD
  change mass (fun j => deficit (b j) c) 0 m≤2*alpha*T
  have hlight : (m:Rat)-H≤alpha*(m:Rat) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hlight hc
  change mass (fun j => deficit (b j) c) 0 m ≤ (m:Rat)*(alpha*c)+c*((m:Rat)*1-H) at hD
  have he : c*(alpha*(m:Rat))=alpha*T := by grind
  have he2 : (m:Rat)*(alpha*c)=alpha*T := by grind
  grind

theorem window_dev (b : Nat → Rat) (m : Nat) (alpha : Rat)
    (hm : 0<m) (ha : 0≤alpha) (hb : ∀ i, 0≤b i) (hv : ¬Sparse b m (1-alpha)) :
    mass (fun j => dist (b j) (mass b 0 m/(m:Rat))) 0 m≤4*alpha*mass b 0 m := by
  let T := mass b 0 m
  let c := T/(m:Rat)
  have hcm : (m:Rat)*c=T := mean_mul T m hm
  have hd := window_deficit b m alpha hm ha hb hv
  change mass (fun j => deficit (b j) c) 0 m≤2*alpha*T at hd
  have he : (fun j => dist (b j) c) = (fun j => 2*deficit (b j) c+(b j-c)) := by
    funext j; exact dist_deficit (b j) c
  change mass (fun j => dist (b j) c) 0 m≤4*alpha*T
  rw [he,mass_plus,mass_scale,mass_minus,mass_const]
  change 2*mass (fun j => deficit (b j) c) 0 m+(T-(m:Rat)*c)≤4*alpha*T
  grind

/-- Every contiguous subset of the m cells has discrepancy at most 2αT. -/
theorem window_subset (b : Nat → Rat) (m s k : Nat) (alpha : Rat)
    (hm : 0<m) (ha : 0≤alpha) (hb : ∀ i, 0≤b i) (hv : ¬Sparse b m (1-alpha))
    (hs : s+k≤m) :
    dist (mass b s k) ((k:Rat)*(mass b 0 m/(m:Rat)))≤2*alpha*mass b 0 m := by
  let T := mass b 0 m
  let c := T/(m:Rat)
  have hcm : (m:Rat)*c=T := mean_mul T m hm
  have hd := window_deficit b m alpha hm ha hb hv
  change mass (fun j => deficit (b j) c) 0 m≤2*alpha*T at hd
  have hsurp : mass (fun j => deficit c (b j)) 0 m=mass (fun j => deficit (b j) c) 0 m := by
    have he : (fun j => deficit c (b j)-deficit (b j) c) = (fun j => b j-c) := by
      funext j; exact deficit_relation (b j) c
    have hh := congrArg (fun f => mass f 0 m) he
    rw [mass_minus,mass_minus,mass_const] at hh
    change mass (fun j => deficit c (b j)) 0 m-mass (fun j => deficit (b j) c) 0 m=T-(m:Rat)*c at hh
    grind
  have hupper := mass_mono (fun j => b j-c) (fun j => deficit c (b j)) s k
    (fun j _ _ => deficit_ge c (b j))
  have hlower := mass_mono (fun j => c-b j) (fun j => deficit (b j) c) s k
    (fun j _ _ => deficit_ge (b j) c)
  rw [mass_minus,mass_const] at hupper hlower
  have hsubU := mass_subset (fun j => deficit c (b j)) 0 s k m (fun j => deficit_nonneg c (b j)) hs
  have hsubL := mass_subset (fun j => deficit (b j) c) 0 s k m (fun j => deficit_nonneg (b j) c) hs
  simp only [Nat.zero_add] at hsubU hsubL
  change dist (mass b s k) ((k:Rat)*c)≤2*alpha*T
  apply dist_le <;> grind

#print axioms window_deficit
#print axioms window_dev
#print axioms window_subset

end SparseInterval70
