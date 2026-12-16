import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace MagicSpectrum1

/-- Split any integer in [2,2k-2] into two nonzero residues. -/
theorem split_sum (k y : Nat) (hk : 3 ≤ k) (hy : 2 ≤ y) (hu : y ≤ 2*(k-1)) :
    ∃ b c : Nat, 0<b ∧ b<k ∧ 0<c ∧ c<k ∧ b+c=y := by
  by_cases h : y ≤ k
  · exact ⟨1, y-1, by omega, by omega, by omega, by omega, by omega⟩
  · exact ⟨k-1, y-(k-1), by omega, by omega, by omega, by omega, by omega⟩

/-- All moduli >=3: a cubic factor and two quadratic factors suffice. -/
theorem scalar_three_two_two (k x : Nat) (hk : 3≤k) (hx : x<k) :
    ∃ a b c : Nat, 0<a ∧ a<k ∧ 0<b ∧ b<k ∧ 0<c ∧ c<k ∧
      ∃ q : Nat, 3*a+2*b+2*c=x+q*k := by
  by_cases hodd : x%2=1
  · let y := (x+2*k-3)/2
    have hl : 2≤y := by dsimp [y]; omega
    have hu : y≤2*(k-1) := by dsimp [y]; omega
    obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
    refine ⟨1,b,c,by omega,by omega,hb,hbk,hc,hck,2,?_⟩
    dsimp [y] at hy
    omega
  · by_cases hkodd : k%2=1
    · let y := (x+3*k-3)/2
      have hl : 2≤y := by dsimp [y]; omega
      have hu : y≤2*(k-1) := by dsimp [y]; omega
      obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
      refine ⟨1,b,c,by omega,by omega,hb,hbk,hc,hck,3,?_⟩
      dsimp [y] at hy
      omega
    · let y := (x+3*k-6)/2
      have hl : 2≤y := by dsimp [y]; omega
      have hu : y≤2*(k-1) := by dsimp [y]; omega
      obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
      refine ⟨2,b,c,by omega,by omega,hb,hbk,hc,hck,3,?_⟩
      dsimp [y] at hy
      omega

/-- The arithmetic part of the Tutte cut lower bound.
    t=number of small odd components, b=number of large odd components. -/
theorem minimum_order (r s t b n : Nat) (hr : 3≤r) (hs : 1≤s)
    (hq : s+2≤t+b) (hcut : r*t+b≤r*s)
    (hn : s+t+(r+2)*b≤n) : 3*r+7≤n := by
  have ht : t<s := by
    by_cases hst : t<s
    · exact hst
    · have hstle : s≤t := by omega
      have hm : r*s≤r*t := Nat.mul_le_mul_left r hstle
      have hz : b=0 := by omega
      have hst' : s<t := by omega
      have hm' : r*s<r*t := Nat.mul_lt_mul_of_pos_left hst' (by omega)
      omega
  have hb : 3≤b := by omega
  have hm : (r+2)*3≤(r+2)*b := Nat.mul_le_mul_left (r+2) hb
  omega

/-- For degree 5 and 7, no bridge forces at least three cut edges per odd lobe. -/
theorem bridgeless5_order (s t b n : Nat) (_hs : 1≤s)
    (hq : s+2≤t+b) (hcut : 5*t+3*b≤5*s)
    (hn : s+t+7*b≤n) : 38≤n := by omega

theorem bridgeless7_order (s t b n : Nat) (_hs : 1≤s)
    (hq : s+2≤t+b) (hcut : 7*t+3*b≤7*s)
    (hn : s+t+9*b≤n) : 38≤n := by omega

abbrev Edge := Nat × Nat

def incident (v : Nat) (e : Edge) : Bool := e.1 == v || e.2 == v

def deg (es : List Edge) (v : Nat) : Nat := es.countP (incident v)

abbrev valid (n : Nat) (es : List Edge) : Prop :=
  es.Nodup ∧ ∀ e ∈ es, e.1 < e.2 ∧ e.2 < n

def cutOK (s n : Nat) (es : List Edge) : Bool :=
  es.all (fun e => e.1 < s || e.2 < s || (e.1-s)/n == (e.2-s)/n)

def G5 : List Edge := [(0,1),(0,4),(0,6),(0,8),(0,15),(1,2),(1,4),(1,5),(1,7),(2,3),(2,5),(2,6),(2,7),(3,4),(3,5),(3,6),(3,7),(4,5),(4,7),(5,6),(6,7),(8,9),(8,11),(8,12),(8,14),(9,10),(9,12),(9,13),(9,14),(10,11),(10,12),(10,13),(10,14),(11,12),(11,13),(11,14),(12,13),(13,14),(15,16),(15,18),(15,19),(15,21),(16,17),(16,19),(16,20),(16,21),(17,18),(17,19),(17,20),(17,21),(18,19),(18,20),(18,21),(19,20),(20,21)]
def G5H : List Edge := [(0,1),(0,8),(0,15),(1,2),(1,7),(2,3),(2,5),(3,4),(3,6),(4,5),(4,7),(5,6),(6,7),(8,9),(8,14),(9,10),(9,12),(10,11),(10,13),(11,12),(11,14),(12,13),(13,14),(15,16),(15,21),(16,17),(16,19),(17,18),(17,20),(18,19),(18,21),(19,20),(20,21)]
theorem G5_valid : valid 22 G5 ∧ valid 22 G5H := by decide
theorem G5_regular : ∀ v : Fin 22, deg G5 v.val = 5 ∧ deg G5H v.val = 3 := by decide
theorem G5_factor : ∀ e ∈ G5H, e ∈ G5 := by decide
theorem G5_cut : cutOK 1 7 G5 = true := by decide
def G5neg : List Edge := [(0,15),(1,5),(2,7),(3,7),(4,7),(6,7),(8,9),(9,10),(9,12),(9,13),(11,14),(15,16),(15,18),(15,19),(16,17),(16,20),(16,21)]
theorem G5_neg : valid 22 G5neg ∧ (∀ e ∈ G5neg, e ∈ G5) := by decide
theorem G5_z3_zero : ∀ v : Fin 22, (5+3-(2*deg G5neg v.val)%3)%3 = 0 := by decide

def B5 : List Edge := [(0,3),(0,10),(0,17),(0,29),(0,34),(1,6),(1,13),(1,20),(1,24),(1,36),(2,8),(2,15),(2,22),(2,27),(2,31),(3,4),(3,6),(3,7),(3,9),(4,5),(4,7),(4,8),(4,9),(5,6),(5,7),(5,8),(5,9),(6,7),(6,9),(7,8),(8,9),(10,11),(10,13),(10,14),(10,16),(11,12),(11,14),(11,15),(11,16),(12,13),(12,14),(12,15),(12,16),(13,14),(13,16),(14,15),(15,16),(17,18),(17,20),(17,21),(17,23),(18,19),(18,21),(18,22),(18,23),(19,20),(19,21),(19,22),(19,23),(20,21),(20,23),(21,22),(22,23),(24,25),(24,27),(24,28),(24,30),(25,26),(25,28),(25,29),(25,30),(26,27),(26,28),(26,29),(26,30),(27,28),(27,30),(28,29),(29,30),(31,32),(31,34),(31,35),(31,37),(32,33),(32,35),(32,36),(32,37),(33,34),(33,35),(33,36),(33,37),(34,35),(34,37),(35,36),(36,37)]
def B5H : List Edge := [(0,3),(0,10),(0,17),(1,6),(1,13),(1,24),(2,8),(2,15),(2,31),(3,4),(3,9),(4,5),(4,7),(5,6),(5,9),(6,7),(7,8),(8,9),(10,11),(10,16),(11,12),(11,14),(12,13),(12,16),(13,14),(14,15),(15,16),(17,18),(17,23),(18,19),(18,21),(19,20),(19,22),(20,21),(20,23),(21,22),(22,23),(24,25),(24,30),(25,26),(25,28),(26,27),(26,29),(27,28),(27,30),(28,29),(29,30),(31,32),(31,37),(32,33),(32,35),(33,34),(33,36),(34,35),(34,37),(35,36),(36,37)]
theorem B5_valid : valid 38 B5 ∧ valid 38 B5H := by decide
theorem B5_regular : ∀ v : Fin 38, deg B5 v.val = 5 ∧ deg B5H v.val = 3 := by decide
theorem B5_factor : ∀ e ∈ B5H, e ∈ B5 := by decide
theorem B5_cut : cutOK 3 7 B5 = true := by decide
def B5neg : List Edge := [(0,34),(1,24),(2,8),(3,4),(5,9),(6,7),(10,14),(11,14),(12,14),(13,16),(14,15),(17,18),(18,21),(18,22),(18,23),(19,20),(25,28),(26,29),(27,30),(31,35),(32,37),(33,36)]
theorem B5_neg : valid 38 B5neg ∧ (∀ e ∈ B5neg, e ∈ B5) := by decide
theorem B5_z3_zero : ∀ v : Fin 38, (5+3-(2*deg B5neg v.val)%3)%3 = 0 := by decide
def B5color1 : List Edge := [(0,3),(0,10),(0,17),(1,36),(2,27),(3,6),(3,7),(4,7),(5,9),(7,8),(10,11),(10,14),(11,12),(11,14),(12,13),(12,15),(13,14),(13,16),(17,21),(17,23),(18,21),(19,20),(21,22),(24,28),(25,28),(26,27),(27,30),(28,29),(31,37),(32,37),(33,36),(34,35),(36,37)]
def B5color2 : List Edge := [(0,34),(1,6),(1,13),(1,24),(2,22),(3,4),(4,5),(4,8),(6,7),(6,9),(10,16),(11,16),(12,14),(15,16),(17,20),(18,19),(19,21),(19,22),(22,23),(24,25),(24,30),(25,29),(25,30),(26,30),(27,28),(31,34),(32,36),(33,35),(34,37)]
def B5color3 : List Edge := [(0,29),(1,20),(2,8),(2,15),(2,31),(3,9),(4,9),(5,6),(5,7),(5,8),(8,9),(10,13),(11,15),(12,16),(14,15),(17,18),(18,22),(18,23),(19,23),(20,21),(20,23),(24,27),(25,26),(26,28),(26,29),(29,30),(31,32),(31,35),(32,33),(32,35),(33,34),(33,37),(35,36)]
theorem B5_color_partition : (B5color1 ++ B5color2 ++ B5color3).Nodup ∧ (∀ e ∈ B5, e ∈ B5color1 ++ B5color2 ++ B5color3) ∧ (∀ e ∈ B5color1 ++ B5color2 ++ B5color3, e ∈ B5) := by decide
theorem B5_z22_zero : ∀ v : Fin 38, deg B5color1 v.val % 2 = 1 ∧ deg B5color2 v.val % 2 = 1 ∧ deg B5color3 v.val % 2 = 1 := by decide

def B7 : List Edge := [(0,1),(0,2),(0,7),(0,11),(0,16),(0,25),(0,34),(1,9),(1,18),(1,20),(1,27),(1,29),(1,36),(2,3),(2,5),(2,6),(2,7),(2,8),(2,10),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(5,6),(5,8),(5,9),(5,10),(6,7),(6,9),(6,10),(7,8),(7,10),(8,9),(8,10),(9,10),(11,12),(11,14),(11,15),(11,16),(11,17),(11,19),(12,13),(12,14),(12,15),(12,16),(12,17),(12,18),(13,14),(13,15),(13,16),(13,17),(13,18),(13,19),(14,15),(14,17),(14,18),(14,19),(15,16),(15,18),(15,19),(16,17),(16,19),(17,18),(17,19),(18,19),(20,21),(20,23),(20,24),(20,25),(20,26),(20,28),(21,22),(21,23),(21,24),(21,25),(21,26),(21,27),(22,23),(22,24),(22,25),(22,26),(22,27),(22,28),(23,24),(23,26),(23,27),(23,28),(24,25),(24,27),(24,28),(25,26),(25,28),(26,27),(26,28),(27,28),(29,30),(29,32),(29,33),(29,34),(29,35),(29,37),(30,31),(30,32),(30,33),(30,34),(30,35),(30,36),(31,32),(31,33),(31,34),(31,35),(31,36),(31,37),(32,33),(32,35),(32,36),(32,37),(33,34),(33,36),(33,37),(34,35),(34,37),(35,36),(35,37),(36,37)]
def B7H : List Edge := [(0,1),(0,2),(0,11),(1,20),(1,29),(2,3),(2,10),(3,4),(3,7),(4,5),(4,8),(5,6),(5,9),(6,7),(6,10),(7,8),(8,9),(9,10),(11,12),(11,19),(12,13),(12,16),(13,14),(13,17),(14,15),(14,18),(15,16),(15,19),(16,17),(17,18),(18,19),(20,21),(20,28),(21,22),(21,25),(22,23),(22,26),(23,24),(23,27),(24,25),(24,28),(25,26),(26,27),(27,28),(29,30),(29,37),(30,31),(30,34),(31,32),(31,35),(32,33),(32,36),(33,34),(33,37),(34,35),(35,36),(36,37)]
theorem B7_valid : valid 38 B7 ∧ valid 38 B7H := by decide
theorem B7_regular : ∀ v : Fin 38, deg B7 v.val = 7 ∧ deg B7H v.val = 3 := by decide
theorem B7_factor : ∀ e ∈ B7H, e ∈ B7 := by decide
theorem B7_cut : cutOK 2 9 B7 = true := by decide

end MagicSpectrum1
#print axioms MagicSpectrum1.scalar_three_two_two
#print axioms MagicSpectrum1.minimum_order
#print axioms MagicSpectrum1.bridgeless5_order
#print axioms MagicSpectrum1.bridgeless7_order
#print axioms MagicSpectrum1.G5_valid
#print axioms MagicSpectrum1.G5_regular
#print axioms MagicSpectrum1.G5_factor
#print axioms MagicSpectrum1.G5_cut
#print axioms MagicSpectrum1.G5_neg
#print axioms MagicSpectrum1.G5_z3_zero
#print axioms MagicSpectrum1.B5_valid
#print axioms MagicSpectrum1.B5_regular
#print axioms MagicSpectrum1.B5_factor
#print axioms MagicSpectrum1.B5_cut
#print axioms MagicSpectrum1.B5_neg
#print axioms MagicSpectrum1.B5_z3_zero
#print axioms MagicSpectrum1.B5_color_partition
#print axioms MagicSpectrum1.B5_z22_zero
#print axioms MagicSpectrum1.B7_valid
#print axioms MagicSpectrum1.B7_regular
#print axioms MagicSpectrum1.B7_factor
#print axioms MagicSpectrum1.B7_cut
