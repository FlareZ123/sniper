import SparseGeometry70

namespace SparsePrefix70
open SparseInterval70 SparseGeometry70
open SparseOscillation70 (dist)

/-- The maximum of a finite rational sequence including both endpoints. -/
def peak (f : Nat → Rat) : Nat → Nat
  | 0 => 0
  | n+1 => if f (peak f n) ≤ f (n+1) then n+1 else peak f n

theorem peak_le (f : Nat → Rat) (n : Nat) : peak f n≤n := by
  induction n with
  | zero => simp [peak]
  | succ n ih => unfold peak; split <;> omega

theorem peak_max (f : Nat → Rat) (n j : Nat) (hj : j≤n) : f j≤f (peak f n) := by
  induction n with
  | zero => have he : j=0 := by omega
            subst j
            change f 0≤f 0
            grind
  | succ n ih =>
    unfold peak
    by_cases h : j=n+1
    · rw [h]; split <;> grind
    · have hp := ih (by omega)
      split <;> grind

/-- Near equality of all adjacent equal-length masses on the integer grid. -/
def Adjacent (f : Nat → Rat) (N : Nat) (gamma : Rat) : Prop :=
  ∀ h k, 0<k → h+2*k≤N →
    dist (mass f h k) (mass f (h+k) k)≤gamma*mass f h (2*k)

theorem half_dist (x y : Rat) : dist x ((x+y)/2) = dist x y/2 := by
  unfold dist; split <;> split <;> grind

theorem midpoint_dist (x y a b : Rat) : dist ((x+y)/2) ((a+b)/2)≤(dist x a+dist y b)/2 := by
  have h1 := SparseOscillation70.dist_ge x a
  have h2 := SparseOscillation70.dist_ge y b
  apply dist_le <;> grind

/-- Uniform finite prefix discrepancy from two-neighbor relative mass control.
    No dyadic alignment or evenness assumption is imposed on the whole interval. -/
theorem prefix_bound (f : Nat → Rat) (N h L : Nat) (gamma : Rat)
    (hg : 0≤gamma) (hf : ∀ i, 0≤f i) (ha : Adjacent f N gamma)
    (hb : h+L≤N) (hl : 0<L) (j : Nat) (hj : j≤L) :
    dist (mass f h j) ((j:Rat)*(mass f h L/(L:Rat)))≤gamma*mass f h L := by
  let T := mass f h L
  let c := T/(L:Rat)
  let F := fun j => mass f h j
  let E := fun j => dist (F j) ((j:Rat)*c)
  let p := peak E L
  let M := E p
  have hp : p≤L := peak_le E L
  have hmax : ∀ i, i≤L → E i≤M := fun i hi => peak_max E L i hi
  have hT : 0≤T := mass_nonneg f h L hf
  have hLc : (L:Rat)*c=T := mean_mul T L hl
  have hstep : ∀ i, i≤L → E i≤M/2+gamma*T/2 := by
    intro i hi
    by_cases hi0 : i=0
    · subst i
      have hm0 := SparseOscillation70.dist_nonneg (F p) ((p:Rat)*c)
      change 0≤M at hm0
      have hgt := Rat.mul_nonneg hg hT
      dsimp [E,F,mass,dist]; grind
    by_cases hiL : i=L
    · subst i
      have hm0 := SparseOscillation70.dist_nonneg (F p) ((p:Rat)*c)
      change 0≤M at hm0
      have hgt := Rat.mul_nonneg hg hT
      change dist T ((L:Rat)*c)≤M/2+gamma*T/2
      rw [hLc]; unfold dist; split <;> grind
    by_cases hhalf : 2*i≤L
    · let A := F i
      let B := mass f (h+i) i
      have hs : F (2*i)=A+B := by dsimp [F,A,B]; rw [show 2*i=i+i by omega,mass_add]
      have hn := ha h i (by omega) (by omega)
      change dist A B≤gamma*F (2*i) at hn
      have hsub := mass_subset f h 0 (2*i) L hf (by omega)
      simp only [Nat.add_zero] at hsub
      change F (2*i)≤T at hsub
      have hgsub := Rat.mul_le_mul_of_nonneg_left hsub hg
      have hmid : dist A (F (2*i)/2)≤gamma*T/2 := by rw [hs,half_dist]; grind
      have he : (↑(2*i):Rat)*c/2=(i:Rat)*c := by rw [Rat.natCast_mul]; grind
      have hE := hmax (2*i) hhalf
      have h1 := dist_triangle A (F (2*i)/2) ((i:Rat)*c)
      have h2' : dist (F (2*i)/2) ((i:Rat)*c)=E (2*i)/2 := by
        change dist (F (2*i)/2) ((i:Rat)*c)=dist (F (2*i)) ((↑(2*i):Rat)*c)/2
        rw [←he]
        unfold dist; split <;> split <;> grind
      change dist A ((i:Rat)*c)≤M/2+gamma*T/2
      grind
    · let k := L-i
      let q := i-k
      let A := mass f (h+q) k
      let B := mass f (h+i) k
      have hqk : q+k=i := by dsimp [q,k]; omega
      have hik : i+k=L := by dsimp [k]; omega
      have hq2 : q+2*k=L := by omega
      have hk : 0<k := by dsimp [k]; omega
      have hA : F i=F q+A := by dsimp [F,A]; rw [←hqk,mass_add]
      have hB : T=F i+B := by dsimp [T,F,B]; rw [←hik,mass_add]
      have hab : mass f (h+q) (2*k)=A+B := by rw [show 2*k=k+k by omega,mass_add]; dsimp [A,B]; rw [Nat.add_assoc,hqk]
      have hn := ha (h+q) k hk (by omega)
      rw [Nat.add_assoc,hqk,hab] at hn
      change dist A B≤gamma*(A+B) at hn
      have hsub : A+B≤T := by
        have hnn := mass_nonneg f h q hf
        change 0≤F q at hnn
        grind
      have hgsub := Rat.mul_le_mul_of_nonneg_left hsub hg
      have hmid : dist (F i) ((F q+T)/2)≤gamma*T/2 := by
        have he : F i-(F q+T)/2=(A-B)/2 := by grind
        have he' : (F q+T)/2-F i=(B-A)/2 := by grind
        have hdist := SparseOscillation70.dist_ge A B
        apply dist_le <;> grind
      have hcast : (q:Rat)+(k:Rat)=(i:Rat) := by rw [←Rat.natCast_add,hqk]
      have hcast' : (i:Rat)+(k:Rat)=(L:Rat) := by rw [←Rat.natCast_add,hik]
      have he : ((q:Rat)*c+(L:Rat)*c)/2=(i:Rat)*c := by grind
      have hEq := hmax q (by omega)
      have h2 := midpoint_dist (F q) T ((q:Rat)*c) ((L:Rat)*c)
      rw [he,hLc] at h2
      have hzero : dist T T=0 := by unfold dist; split <;> grind
      rw [hzero] at h2
      change dist ((F q+T)/2) ((i:Rat)*c)≤(E q+0)/2 at h2
      have htri := dist_triangle (F i) ((F q+T)/2) ((i:Rat)*c)
      change dist (F i) ((i:Rat)*c)≤M/2+gamma*T/2
      grind
  have hpstep := hstep p hp
  have hM : M≤gamma*T := by change M≤M/2+gamma*T/2 at hpstep; grind
  exact Rat.le_trans (hmax j hj) hM

/-- Compressing into width-m cells preserves the exact adjacent-mass identity. -/
theorem coarse_adjacent (f : Nat → Rat) (n m h L : Nat) (alpha : Rat)
    (hm : 2≤m) (ha : 0≤alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hv : Avoids f n m (1-alpha)) (hb : h+m*L≤n) :
    Adjacent (fun j => mass f (h+j*m) m) L (12*alpha) := by
  intro i k hk hi
  rw [mass_grid_offset,mass_grid_offset,mass_grid_offset]
  have he : h+(i+k)*m=h+i*m+m*k := by rw [Nat.add_mul,Nat.mul_comm k m]; omega
  rw [he,Nat.mul_comm k m]
  have hbound : h+i*m+2*(m*k)≤n := by
    have hh := Nat.mul_le_mul_right m hi
    rw [Nat.add_mul,Nat.mul_assoc,Nat.mul_comm k m,Nat.mul_comm L m] at hh
    omega
  have hadj := adjacent f n m (h+i*m) k alpha hm ha ha1 hf hv hk hbound
  rw [show (2*k)*m=2*(m*k) by rw [Nat.mul_assoc,Nat.mul_comm k m]]
  exact hadj

#print axioms prefix_bound
#print axioms coarse_adjacent

end SparsePrefix70
