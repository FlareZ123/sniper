import Std
namespace HerzogMafiReview

-- t is the number of the first two generators; a is the count of the first.
-- e=c-1.  The third generator is z^(e+1)u^(e+1).
def JMem (e b k X Y Z U : Nat) : Prop :=
  ∃ t d a : Nat, t+d=k ∧ a≤t ∧ e*t+a≤X ∧ b*t≤Y ∧
    t-a+(e+1)*d≤Z ∧ (e+1)*d≤U

def Dmax (c k Z U : Nat) : Nat := min k (min (Z/c) (U/c))

theorem eliminate_split (e t d X Z : Nat) :
    (∃ a≤t, e*t+a≤X ∧ t-a+(e+1)*d≤Z) ↔
    e*t≤X ∧ (e+1)*d≤Z ∧ (e+1)*(t+d)≤X+Z := by
  have hm : (e+1)*(t+d)=e*t+t+(e+1)*d := by
    rw [Nat.mul_add, Nat.add_mul]
    simp
  constructor
  · rintro ⟨a,ha,hX,hZ⟩
    omega
  · rintro ⟨hX,hZ,hS⟩
    refine ⟨t+(e+1)*d-Z,by omega,by omega,by omega⟩

theorem dmax_le (c k Z U d : Nat) (hc : 0<c) :
    d≤Dmax c k Z U ↔ d≤k ∧ c*d≤Z ∧ c*d≤U := by
  simp only [Dmax, Nat.le_min]
  rw [Nat.mul_comm c d]
  rw [Nat.le_div_iff_mul_le hc, Nat.le_div_iff_mul_le hc]

theorem j_max (e b k X Y Z U : Nat) :
    JMem e b k X Y Z U ↔
    e*(k-Dmax (e+1) k Z U)≤X ∧ b*(k-Dmax (e+1) k Z U)≤Y ∧
      (e+1)*k≤X+Z := by
  let D := Dmax (e+1) k Z U
  have hD := (dmax_le (e+1) k Z U D (by omega)).mp (Nat.le_refl _)
  constructor
  · rintro ⟨t,d,a,htd,ha,hX,hY,hZ,hU⟩
    have he := (eliminate_split e t d X Z).mp ⟨a,ha,hX,hZ⟩
    have hd : d≤D := (dmax_le (e+1) k Z U d (by omega)).mpr ⟨by omega,he.2.1,hU⟩
    have h1 := Nat.mul_le_mul_left e (show k-D≤t by omega)
    have h2 := Nat.mul_le_mul_left b (show k-D≤t by omega)
    rw [htd] at he
    exact ⟨Nat.le_trans h1 he.1,Nat.le_trans h2 hY,he.2.2⟩
  · rintro ⟨hX,hY,hS⟩
    have htD : (k-D)+D=k := by omega
    have he := (eliminate_split e (k-D) D X Z).mpr ⟨hX,hD.2.1,by simpa [htD] using hS⟩
    obtain ⟨a,ha,hA,hZ⟩ := he
    exact ⟨k-D,D,a,htD,ha,hA,hY,hZ,hD.2.2⟩

-- Four pair constraints plus the extra (x,z)-primary constraint.
-- The c=1 case is included by allowing e=0, rather than dividing by e.
theorem j_pair_constraints (e b k X Y Z U : Nat) :
    JMem e b k X Y Z U ↔
    (e+1)*k≤X+Z ∧
    e*(k-min k (Z/(e+1)))≤X ∧
    e*(k-min k (U/(e+1)))≤X ∧
    b*(k-min k (Z/(e+1)))≤Y ∧
    b*(k-min k (U/(e+1)))≤Y := by
  rw [j_max]
  let dz := min k (Z/(e+1))
  let du := min k (U/(e+1))
  have he : Dmax (e+1) k Z U=min dz du := by
    dsimp [Dmax,dz,du]
    omega
  rw [he]
  change e*(k-min dz du)≤X ∧ b*(k-min dz du)≤Y ∧ (e+1)*k≤X+Z ↔
    (e+1)*k≤X+Z ∧ e*(k-dz)≤X ∧ e*(k-du)≤X ∧ b*(k-dz)≤Y ∧ b*(k-du)≤Y
  constructor
  · rintro ⟨hX,hY,hS⟩
    have hxz := Nat.mul_le_mul_left e (show k-dz≤k-min dz du by omega)
    have hxu := Nat.mul_le_mul_left e (show k-du≤k-min dz du by omega)
    have hyz := Nat.mul_le_mul_left b (show k-dz≤k-min dz du by omega)
    have hyu := Nat.mul_le_mul_left b (show k-du≤k-min dz du by omega)
    exact ⟨hS,Nat.le_trans hxz hX,Nat.le_trans hxu hX,Nat.le_trans hyz hY,Nat.le_trans hyu hY⟩
  · rintro ⟨hS,hxz,hxu,hyz,hyu⟩
    by_cases h : dz≤du
    · rw [Nat.min_eq_left h]
      exact ⟨hxz,hyz,hS⟩
    · rw [Nat.min_eq_right (by omega)]
      exact ⟨hxu,hyu,hS⟩

-- Quotient by x-y: generator exponent triples (A+1,0,0), (A,1,0), (0,c,c).
def HMem (A c k X Z U : Nat) : Prop :=
  ∃ t d a : Nat, t+d=k ∧ a≤t ∧ A*t+a≤X ∧ t-a+c*d≤Z ∧ c*d≤U

theorem h_eliminate (A c k X Z U : Nat) :
    HMem A c k X Z U ↔
    ∃ t d : Nat, t+d=k ∧ A*t≤X ∧ c*d≤Z ∧ c*d≤U ∧ (A+1)*t+c*d≤X+Z := by
  constructor
  · rintro ⟨t,d,a,htd,ha,hX,hZ,hU⟩
    refine ⟨t,d,htd,by omega,by omega,hU,?_⟩
    rw [Nat.add_mul,Nat.one_mul]
    omega
  · rintro ⟨t,d,htd,hX,hZ,hU,hS⟩
    rw [Nat.add_mul,Nat.one_mul] at hS
    exact ⟨t,d,t+c*d-Z,htd,by omega,by omega,by omega,hU⟩

theorem h_max (A c k X Z U : Nat) (hc : 0<c) (hAc : c≤A+1) :
    HMem A c k X Z U ↔
    A*(k-Dmax c k Z U)≤X ∧ (A+1)*(k-Dmax c k Z U)+c*Dmax c k Z U≤X+Z := by
  let D := Dmax c k Z U
  have hD := (dmax_le c k Z U D hc).mp (Nat.le_refl _)
  rw [h_eliminate]
  constructor
  · rintro ⟨t,d,htd,hX,hZ,hU,hS⟩
    have hd : d≤D := (dmax_le c k Z U d hc).mpr ⟨by omega,hZ,hU⟩
    have h1 := Nat.mul_le_mul_left A (show k-D≤t by omega)
    have h2 : (A+1)*(k-D)+c*D≤(A+1)*t+c*d := by
      let E := D-d
      have ht : t=(k-D)+E := by omega
      have hdd : D=d+E := by omega
      have h3 := Nat.mul_le_mul_right E hAc
      calc
        (A+1)*(k-D)+c*D = (A+1)*(k-D)+c*d+c*E := by rw [hdd,Nat.mul_add]; omega
        _ ≤ (A+1)*(k-D)+c*d+(A+1)*E := by omega
        _ = (A+1)*t+c*d := by rw [ht,Nat.mul_add]; omega
    exact ⟨Nat.le_trans h1 hX,Nat.le_trans h2 hS⟩
  · rintro ⟨hX,hS⟩
    exact ⟨k-D,D,by omega,hX,hD.2.1,hD.2.2,hS⟩

-- A monomial socle point for H^k, using exactly the three variables.
def HSocle (A c k X Z U : Nat) : Prop :=
  ¬ HMem A c k X Z U ∧ HMem A c k (X+1) Z U ∧
  HMem A c k X (Z+1) U ∧ HMem A c k X Z (U+1)

theorem h_socle_necessary (A c k X Z U : Nat) (hc : 0<c) (hAc : c≤A+1)
    (hs : HSocle A c k X Z U) : c+1≤k := by
  obtain ⟨hn,hx,hz,hu⟩ := hs
  let q := Dmax c k Z U
  let qu := Dmax c k Z (U+1)
  let qz := Dmax c k (Z+1) U
  have hq := (dmax_le c k Z U q hc).mp (Nat.le_refl _)
  have hqu := (dmax_le c k Z (U+1) qu hc).mp (Nat.le_refl _)
  have hqz := (dmax_le c k (Z+1) U qz hc).mp (Nat.le_refl _)
  have hle : q≤qu := (dmax_le c k Z (U+1) q hc).mpr ⟨hq.1,hq.2.1,by omega⟩
  have hlt : q+1≤qu := by
    apply Classical.byContradiction
    intro h
    have heq : qu=q := by omega
    apply hn
    apply (h_max A c k X Z U hc hAc).mpr
    have h := (h_max A c k X Z (U+1) hc hAc).mp hu
    change A*(k-qu)≤X ∧ (A+1)*(k-qu)+c*qu≤X+Z at h
    change A*(k-q)≤X ∧ (A+1)*(k-q)+c*q≤X+Z
    simpa [heq] using h
  have hZ : c*(q+1)≤Z := Nat.le_trans (Nat.mul_le_mul_left c hlt) hqu.2.1
  have hqz_eq : qz=q := by
    have hle' : q≤qz := (dmax_le c k (Z+1) U q hc).mpr ⟨hq.1,by omega,hq.2.2⟩
    apply Classical.byContradiction
    intro hne
    have hgt : q+1≤qz := by omega
    have hU : c*(q+1)≤U := Nat.le_trans (Nat.mul_le_mul_left c hgt) hqz.2.2
    have hh := (dmax_le c k Z U (q+1) hc).mpr ⟨by omega,hZ,hU⟩
    change q+1≤q at hh
    omega
  have hz' := (h_max A c k X (Z+1) U hc hAc).mp hz
  change A*(k-qz)≤X ∧ (A+1)*(k-qz)+c*qz≤X+(Z+1) at hz'
  rw [hqz_eq] at hz'
  have hsum : X+Z < (A+1)*(k-q)+c*q := by
    apply Classical.byContradiction
    intro h
    apply hn
    apply (h_max A c k X Z U hc hAc).mpr
    change A*(k-q)≤X ∧ (A+1)*(k-q)+c*q≤X+Z
    exact ⟨hz'.1,by omega⟩
  rw [Nat.add_mul,Nat.one_mul] at hsum
  rw [Nat.mul_add,Nat.mul_one] at hZ
  omega

theorem h_socle_sufficient (A c k : Nat) (hc : 0<c) (hAc : c≤A) (hk : c+1≤k) :
    HSocle A c k ((A+1)*k-c-1) c (c-1) := by
  let X := (A+1)*k-c-1
  have h1 : (A+1)*k=A*k+k := by rw [Nat.add_mul,Nat.one_mul]
  have h2 : A*k=A*(k-1)+A := by
    have he : k=(k-1)+1 := by omega
    calc
      _ = _ * ((k-1)+1) := congrArg (fun x => _ * x) he
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have h3 : (A+1)*k=(A+1)*(k-1)+(A+1) := by
    have he : k=(k-1)+1 := by omega
    calc
      _ = _ * ((k-1)+1) := congrArg (fun x => _ * x) he
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have hX : A*k≤X := by omega
  have hS : X+c+1=(A+1)*k := by omega
  have hq : Dmax c k c (c-1)=0 := by
    have hd := (dmax_le c k c (c-1) (Dmax c k c (c-1)) hc).mp (Nat.le_refl _)
    apply Classical.byContradiction
    intro h
    have hh := Nat.mul_le_mul_left c (show 1≤Dmax c k c (c-1) by omega)
    rw [Nat.mul_one] at hh
    omega
  change ¬HMem A c k X c (c-1) ∧ HMem A c k (X+1) c (c-1) ∧
    HMem A c k X (c+1) (c-1) ∧ HMem A c k X c (c-1+1)
  refine ⟨?_,?_,?_,?_⟩
  · intro hm
    have hh := (h_max A c k X c (c-1) hc (by omega)).mp hm
    rw [hq,Nat.sub_zero,Nat.mul_zero,Nat.add_zero] at hh
    omega
  · apply (h_eliminate A c k (X+1) c (c-1)).mpr
    exact ⟨k,0,by omega,by omega,by simp,by simp,by simp; omega⟩
  · apply (h_eliminate A c k X (c+1) (c-1)).mpr
    exact ⟨k,0,by omega,hX,by simp,by simp,by simp; omega⟩
  · apply (h_eliminate A c k X c (c-1+1)).mpr
    refine ⟨k-1,1,by omega,by omega,by simp,by simp; omega,?_⟩
    simp only [Nat.mul_one]
    omega

theorem h_socle_iff (A c k : Nat) (hc : 0<c) (hAc : c≤A) :
    (∃ X Z U, HSocle A c k X Z U) ↔ c+1≤k := by
  constructor
  · rintro ⟨X,Z,U,h⟩
    exact h_socle_necessary A c k X Z U hc (by omega) h
  · intro hk
    exact ⟨_,_,_,h_socle_sufficient A c k hc hAc hk⟩

#print axioms j_pair_constraints
#print axioms h_socle_iff
end HerzogMafiReview
