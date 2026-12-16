import Std

namespace Exterior104

-- Natural representatives of field elements: all equalities used modulo five.
def F (t a : Nat → Nat) (i j k l m : Nat) : Nat :=
  a i*t j*t k*t l*t m + t i*a j*t k*t l*t m +
  t i*t j*a k*t l*t m + t i*t j*t k*a l*t m + t i*t j*t k*t l*a m

def W (t a : Nat → Nat) (i j k l m n : Nat) : Nat :=
  t i*F t a j k l m n + t j*F t a i k l m n +
  t k*F t a i j l m n + t l*F t a i j k m n +
  t m*F t a i j k l n + t n*F t a i j k l m

def G (t a : Nat → Nat) (i j k l m n : Nat) : Nat :=
  a i*t j*t k*t l*t m*t n + t i*a j*t k*t l*t m*t n +
  t i*t j*a k*t l*t m*t n + t i*t j*t k*a l*t m*t n +
  t i*t j*t k*t l*a m*t n + t i*t j*t k*t l*t m*a n

-- The coefficient of each of the six possible interior choices occurs five times.
theorem weighted_identity (t a : Nat → Nat) (i j k l m n : Nat) :
    W t a i j k l m n = 5 * G t a i j k l m n := by
  have h : 5 * G t a i j k l m n = G t a i j k l m n + G t a i j k l m n + G t a i j k l m n + G t a i j k l m n + G t a i j k l m n := by omega
  rw [h]
  simp only [W,F,G,Nat.mul_add,Nat.mul_comm,Nat.mul_left_comm]
  omega

theorem mod_mul_congr (x u v : Nat) (h : u%5=v%5) : (x*u)%5=(x*v)%5 := by
  rw [Nat.mul_mod, Nat.mul_mod x v, h]

theorem mod_add_congr (a b c d : Nat) (h1 : a%5=c%5) (h2 : b%5=d%5) : (a+b)%5=(c+d)%5 := by
  rw [Nat.add_mod, Nat.add_mod c d, h1,h2]

theorem six_zero (t a : Nat → Nat) (i j k l m n : Nat)
    (h1 : F t a j k l m n %5=3) (h2 : F t a i k l m n %5=3)
    (h3 : F t a i j l m n %5=3) (h4 : F t a i j k m n %5=3)
    (h5 : F t a i j k l n %5=3) (h6 : F t a i j k l m %5=3) :
    (t i+t j+t k+t l+t m+t n)%5=0 := by
  have hw : W t a i j k l m n %5=0 := by rw [weighted_identity]; omega
  have h : W t a i j k l m n %5 =
      (t i*3+t j*3+t k*3+t l*3+t m*3+t n*3)%5 := by
    unfold W
    apply mod_add_congr
    · apply mod_add_congr
      · apply mod_add_congr
        · apply mod_add_congr
          · apply mod_add_congr
            · exact mod_mul_congr _ _ _ (by simpa using h1)
            · exact mod_mul_congr _ _ _ (by simpa using h2)
          · exact mod_mul_congr _ _ _ (by simpa using h3)
        · exact mod_mul_congr _ _ _ (by simpa using h4)
      · exact mod_mul_congr _ _ _ (by simpa using h5)
    · exact mod_mul_congr _ _ _ (by simpa using h6)
  omega

-- Only the first seven positions are needed. There is no assumption on supports,
-- repeated labels, nonzero exterior coordinates, or their total.
theorem five_subset_impossible (t a : Nat → Nat)
    (h : ∀ i j k l m, i<j → j<k → k<l → l<m → m<7 → F t a i j k l m %5=3) : False := by
  have hz (i j k l m n : Nat) (hij : i<j) (hjk : j<k) (hkl : k<l)
      (hlm : l<m) (hmn : m<n) (hn : n<7) : (t i+t j+t k+t l+t m+t n)%5=0 := by
    apply six_zero t a
    all_goals apply h <;> omega
  have h0 := hz 1 2 3 4 5 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h1 := hz 0 2 3 4 5 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h2 := hz 0 1 3 4 5 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h3 := hz 0 1 2 4 5 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h4 := hz 0 1 2 3 5 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h5 := hz 0 1 2 3 4 6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have h6 := hz 0 1 2 3 4 5 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have z0 : t 0%5=0 := by omega
  have z1 : t 1%5=0 := by omega
  have z2 : t 2%5=0 := by omega
  have z3 : t 3%5=0 := by omega
  have z4 : t 4%5=0 := by omega
  have he := h 0 1 2 3 4 (by omega) (by omega) (by omega) (by omega) (by omega)
  have hm : F t a 0 1 2 3 4 %5=0 := by
    unfold F
    simp only [Nat.add_mod, Nat.mul_mod, z0,z1,z2,z3,z4, Nat.mul_zero,Nat.zero_mul,Nat.add_zero,Nat.zero_mod]
  omega

-- Literal deficit-coset table: index 0 is binary type 4.
def bits (m : Nat) : Nat := (List.range 12).foldl (fun s i => s + (m / 2^i)%2) 0
def rowword (f : Nat) : Nat := (List.range 12).foldl (fun s i =>
  s + (((List.range 4).foldl (fun t j => t + ((f/2^j)%2)*(((i+4)/2^j)%2)) 0)%2)*2^i) 0

def allowed (e w : Nat) : Bool := 2*bits (e &&& w) ≤ bits w + 2*(w%2)
def tied (e w : Nat) : Bool := 2*bits (e &&& w) == bits w + 2*(w%2)
def orbit (e : Nat) : List Nat := ((List.range 16).map rowword).filterMap (fun w =>
  if tied e w then some (e ^^^ w) else none)
def seed (xs : List Nat) : Nat := xs.foldl (fun s i => s+2^i) 0

def good (e : Nat) : Bool :=
  let is := (List.range 12).filter (fun i => (e/2^i)%2==1)
  is.length==3 && (is.all (fun i => i/4==is.head!/4) ||
    (((is.foldl (fun s i => s ^^^ (i+4)) 0)==0) &&
      ((is.map (fun i => i/4)).eraseDups.length==3)))

def checkOrbit (e : Nat) (reps : List (List Nat)) (cor : List Nat) : Bool :=
  let ws := (List.range 16).map rowword
  ws.all (allowed e) && (ws.filter (tied e)).all (fun w => w%2==0) &&
    (orbit e).length == reps.length && (orbit e).all (fun x => (reps.map seed).contains x) && (reps.map seed).all (fun x => (orbit e).contains x) &&
    (reps.zip cor).all (fun (xs,h) => xs.contains h && good (seed (xs.filter (· != h))))

theorem deficit_orbits :
    (checkOrbit (seed [4,5,6,7]) [[4,5,6,7],[8,9,10,11]] [4,8] &&
    checkOrbit (seed [1,2,3,4]) [[1,2,3,4],[1,5,8,9],[2,6,8,10],[3,7,8,11]] [4,9,10,11] &&
    checkOrbit (seed [1,2,3,9]) [[1,2,3,9],[1,4,5,8],[2,5,7,11],[3,5,6,10]] [9,4,7,6]) = true := by decide

#print axioms weighted_identity
#print axioms five_subset_impossible
#print axioms deficit_orbits
end Exterior104
