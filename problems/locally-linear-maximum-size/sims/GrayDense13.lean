import Std

namespace GrayDense13

-- A pair of integer vectors is encoded by its list of coordinate pairs.
def sums (p : List (Int × Int)) : List Int := p.map fun (a,b) => a+b
def energy : List (Int × Int) → Int
  | [] => 0
  | (a,b)::t => a*a+b*b+energy t
def sqdist : List (Int × Int) → Int
  | [] => 0
  | (a,b)::t => (a-b)*(a-b)+sqdist t
def squares : List Int → Int
  | [] => 0
  | a::t => a*a+squares t
def swapped (p : List (Int × Int)) : List (Int × Int) := p.map Prod.swap

theorem mulSelfNonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem sqdist_nonneg (p : List (Int × Int)) : 0 ≤ sqdist p := by
  induction p with
  | nil => decide
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    have h := mulSelfNonneg (a-b)
    simp only [sqdist]
    omega

theorem parallelogram (p : List (Int × Int)) :
    sqdist p + squares (sums p) = 2*energy p := by
  induction p with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    have he : (a-b)*(a-b)+(a+b)*(a+b)=2*(a*a+b*b) := by grind
    change (a-b)*(a-b)+sqdist t+((a+b)*(a+b)+squares (sums t)) =
      2*(a*a+b*b+energy t)
    omega

theorem small_int (a : Int) (h : a*a ≤ 1) : a = -1 ∨ a=0 ∨ a=1 := by
  by_cases ha : a ≥ 2
  · have h1 := Int.mul_le_mul_of_nonneg_right ha (show 0 ≤ a by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left ha (show (0:Int) ≤ 2 by decide)
    omega
  · by_cases hb : a ≤ -2
    · have h1 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ -a by omega) (show 0 ≤ -a by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (show 2 ≤ -a by omega) (show (0:Int) ≤ 2 by decide)
      have h3 : (-a)*(-a)=a*a := by grind
      omega
    · omega

theorem unordered_coordinate (a b c d : Int) (hs : a+b=c+d)
    (hp : (a-b)*(a-b) ≤ 1) (hq : (c-d)*(c-d) ≤ 1) :
    (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  rcases small_int (a-b) hp with h|h|h <;>
    rcases small_int (c-d) hq with k|k|k <;> omega

theorem zero_dist_same (p q : List (Int × Int))
    (hs : sums p = sums q) (hp : sqdist p = 0) (hq : sqdist q = 0) :
    q = p ∧ swapped p = p := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => simp [swapped]
    | cons h t => simp [sums] at hs
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    cases q with
    | nil => simp [sums] at hs
    | cons k u =>
      rcases k with ⟨c,d⟩
      change (a+b) :: sums t = (c+d) :: sums u at hs
      have ⟨hhead, htail⟩ := List.cons.inj hs
      change (a-b)*(a-b)+sqdist t=0 at hp
      change (c-d)*(c-d)+sqdist u=0 at hq
      have hpt := sqdist_nonneg t
      have hqu := sqdist_nonneg u
      have hab := mulSelfNonneg (a-b)
      have hcd := mulSelfNonneg (c-d)
      have ht : sqdist t=0 := by omega
      have hu : sqdist u=0 := by omega
      have h1 : a=b := by
        rcases small_int (a-b) (by omega) with hh|hh|hh
        · rw [hh] at hp; omega
        · omega
        · rw [hh] at hp; omega
      have h2 : c=d := by
        rcases small_int (c-d) (by omega) with hh|hh|hh
        · rw [hh] at hq; omega
        · omega
        · rw [hh] at hq; omega
      have h3 : c=a := by omega
      obtain ⟨heq, hswap⟩ := ih u htail ht hu
      subst u
      subst b; subst c; subst d
      constructor
      · rfl
      · change (a,a)::swapped t = (a,a)::t
        rw [hswap]

theorem small_dist_unique (p q : List (Int × Int))
    (hs : sums p = sums q) (hp : sqdist p ≤ 1) (hq : sqdist q ≤ 1) :
    q = p ∨ q = swapped p := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => exact Or.inl rfl
    | cons h t => simp [sums] at hs
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    cases q with
    | nil => simp [sums] at hs
    | cons k u =>
      rcases k with ⟨c,d⟩
      change (a+b) :: sums t = (c+d) :: sums u at hs
      have ⟨hhead, htail⟩ := List.cons.inj hs
      change (a-b)*(a-b)+sqdist t ≤ 1 at hp
      change (c-d)*(c-d)+sqdist u ≤ 1 at hq
      have hpt := sqdist_nonneg t
      have hqu := sqdist_nonneg u
      have hab := mulSelfNonneg (a-b)
      have hcd := mulSelfNonneg (c-d)
      have h1 : (a-b)*(a-b) ≤ 1 := by omega
      have h2 : (c-d)*(c-d) ≤ 1 := by omega
      by_cases he : a=b
      · have ⟨hc,hd⟩ : a=c ∧ b=d := by
          rcases unordered_coordinate a b c d hhead h1 h2 with h|h <;> omega
        subst b; subst c; subst d
        rcases ih u htail (by omega) (by omega) with h|h
        · exact Or.inl (by rw [h])
        · exact Or.inr (by simp [swapped, h])
      · have hn : (a-b)*(a-b)=1 := by
          rcases small_int (a-b) h1 with hh|hh|hh
          · rw [hh]; decide
          · omega
          · rw [hh]; decide
        have hm : (c-d)*(c-d)=1 := by
          rcases unordered_coordinate a b c d hhead h1 h2 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
          · exact hn
          · have hh : (b-a)*(b-a)=(a-b)*(a-b) := by grind
            omega
        obtain ⟨heq, hswap⟩ := zero_dist_same t u htail (by omega) (by omega)
        subst u
        rcases unordered_coordinate a b c d hhead h1 h2 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
        · exact Or.inl rfl
        · apply Or.inr
          change (b,a)::t = (b,a)::swapped t
          rw [hswap]

-- All representations of the lifted sum of a repeated point or a grid edge
-- are the same unordered pair. This is the key no-unintended-triangle step.
theorem lifted_sum_unique (p q : List (Int × Int))
    (hs : sums p = sums q) (he : energy p = energy q) (hp : sqdist p ≤ 1) :
    q=p ∨ q=swapped p := by
  have h1 := parallelogram p
  have h2 := parallelogram q
  rw [hs,he] at h1
  have hq : sqdist q ≤ 1 := by omega
  exact small_dist_unique p q hs hp hq


-- A path is represented by distinct integer positions with adjacency exactly
-- at unit distance. The tag selects one of the two opposite vertex parts.
def step (x y : Nat) : Prop := x+1=y ∨ y+1=x

def outerPos (a : Bool) (i : Nat) : Nat := 2*i + if a then 1 else 0
def outerAdj (a b : Bool) (i j : Nat) : Prop :=
  a ≠ b ∧ (if a then i=j ∨ i+1=j else i=j ∨ j+1=i)

theorem outer_path (a b : Bool) (i j : Nat) :
    outerAdj a b i j ↔ step (outerPos a i) (outerPos b j) := by
  cases a <;> cases b <;> simp [outerAdj, outerPos, step] <;> omega

theorem outer_range (k i : Nat) (a : Bool) (hi : i<k) : outerPos a i < 2*k := by
  cases a <;> simp [outerPos] <;> omega

theorem outer_inj (a b : Bool) (i j : Nat) (h : outerPos a i=outerPos b j) :
    a=b ∧ i=j := by
  cases a <;> cases b <;> simp [outerPos] at h ⊢ <;> omega

theorem outer_surj (k p : Nat) (h : p<2*k) :
    ∃ a : Bool, ∃ i<k, outerPos a i=p := by
  by_cases he : p%2=0
  · exact ⟨false,p/2,by omega,by simp [outerPos]; omega⟩
  · exact ⟨true,p/2,by omega,by simp [outerPos]; omega⟩

def middlePos (k : Nat) (a : Bool) (i : Nat) : Nat :=
  if (a=true ∧ i%2=0) ∨ (a=false ∧ i%2=1) then k-1-i else k+i

def middleAdj (a b : Bool) (i j : Nat) : Prop :=
  a ≠ b ∧ ((i=0 ∧ j=0) ∨ i+1=j ∨ j+1=i)

theorem middle_path (k i j : Nat) (a b : Bool) (hi : i<k) (hj : j<k) :
    middleAdj a b i j ↔ step (middlePos k a i) (middlePos k b j) := by
  cases a <;> cases b <;> simp [middleAdj,middlePos,step] <;>
    split <;> split <;> omega

theorem middle_range (k i : Nat) (a : Bool) (hi : i<k) : middlePos k a i<2*k := by
  unfold middlePos
  split <;> omega

theorem middle_inj (k i j : Nat) (a b : Bool) (hi : i<k) (hj : j<k)
    (h : middlePos k a i=middlePos k b j) : a=b ∧ i=j := by
  cases a <;> cases b <;> simp [middlePos] at h ⊢ <;>
    split at h <;> split at h <;> omega

theorem middle_surj (k p : Nat) (h : p<2*k) :
    ∃ a : Bool, ∃ i<k, middlePos k a i=p := by
  by_cases hp : p<k
  · let i := k-1-p
    have hi : i<k := by omega
    by_cases he : i%2=0
    · exact ⟨true,i,hi,by simp [middlePos,he]; omega⟩
    · have hodd : i%2=1 := by omega
      exact ⟨false,i,hi,by simp [middlePos,hodd]; omega⟩
  · let i := p-k
    have hi : i<k := by omega
    by_cases he : i%2=0
    · have hn : i%2≠1 := by omega
      exact ⟨false,i,hi,by simp [middlePos,hn]; omega⟩
    · exact ⟨true,i,hi,by simp [middlePos,he]; omega⟩

#print axioms lifted_sum_unique
#print axioms outer_path
#print axioms outer_range
#print axioms outer_inj
#print axioms outer_surj
#print axioms middle_path
#print axioms middle_range
#print axioms middle_inj
#print axioms middle_surj

end GrayDense13
