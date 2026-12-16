import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def color (d : Nat) : Nat :=
  if [1,2,4,8,15].contains d then 0
  else if [3,5,7,10,11].contains d then 1
  else 2
def colorDeg (x : Fin 16) (c : Fin 3) : Nat :=
  ((List.range 16).filter fun z => z != x.val && color (x.val ^^^ z) == c.val).length
def common (x y : Fin 16) (c : Fin 3) : Nat :=
  ((List.range 16).filter fun z =>
    z != x.val && z != y.val &&
    color (x.val ^^^ z) == c.val && color (y.val ^^^ z) == c.val).length
theorem clebsch_degrees : ∀ x : Fin 16, ∀ c : Fin 3, colorDeg x c = 5 := by decide
theorem clebsch_common : ∀ x y : Fin 16, ∀ c : Fin 3,
    x ≠ y → color (x.val ^^^ y.val) ≠ c.val → common x y c = 2 := by decide
theorem clebsch_no_mono_triangle : ∀ x y : Fin 16, ∀ c : Fin 3,
    x ≠ y → color (x.val ^^^ y.val) = c.val → common x y c = 0 := by decide
#print axioms clebsch_degrees
#print axioms clebsch_common
#print axioms clebsch_no_mono_triangle
def cycColor (d : Nat) : Nat :=
  if [1,5,8,12].contains d then 0
  else if [2,3,10,11].contains d then 1
  else 2
def cycEdge (x y : Nat) : Nat := cycColor ((x + 13 - y) % 13)
def cycCommon (x y : Fin 13) (c : Fin 3) : Nat :=
  ((List.range 13).filter fun z =>
    z != x.val && z != y.val &&
    cycEdge x.val z == c.val && cycEdge y.val z == c.val).length
theorem cyc_symmetric : ∀ x y : Fin 13, cycEdge x.val y.val = cycEdge y.val x.val := by decide
theorem cyc_nonedge_common : ∀ x y : Fin 13, ∀ c : Fin 3,
    x ≠ y → cycEdge x.val y.val ≠ c.val → 1 ≤ cycCommon x y c := by decide
def clebschCheck : Bool :=
  (List.range 16).all fun x => (List.range 16).all fun y =>
    (List.range 3).all fun c =>
      if x == y || color (x ^^^ y) == c then true else
      ((List.range 16).filter fun z => z != x && z != y &&
         color (x ^^^ z) == c && color (y ^^^ z) == c).length == 2
theorem clebsch_check : clebschCheck = true := by decide
theorem two_high_impossible (n a d e : Nat) (hn : 2*a+1 < n)
    (hd : n-a-1 ≤ d) (he : n-a-1 ≤ e) (hde : d+e ≤ n-1) : False := by omega
theorem exceptional_color_unique (n a b h1 h2 : Nat)
    (hn : n < 2*(a+b+1)) (h1b : a+b+1 ≤ h1)
    (h2b : a+b+1 ≤ h2) (hdisj : h1+h2 ≤ n) : False := by omega
theorem scaled_high (k a d : Nat) (hk : 0 < k) (hd : d ≤ a) :
    k*d + (k-1) ≤ k*(a+1)-1 := by
  have hh : k*d ≤ k*a := Nat.mul_le_mul_left k hd
  simp [Nat.mul_add]
  omega
theorem scaled_codegree (k s m : Nat) (hk : 0 < k) (hm : s+1 ≤ m) :
    k*s < k*m := by
  exact Nat.mul_lt_mul_of_pos_left (by omega) hk
theorem clebsch_obstruction (q n leaves : Nat) (hq : 0 < q)
    (hn : n = 16*q) (hl : 14*q ≤ leaves+1) :
    n - 2 - 2*q < leaves := by omega
#print axioms cyc_symmetric
#print axioms cyc_nonedge_common
#print axioms clebsch_check
#print axioms two_high_impossible
#print axioms exceptional_color_unique
#print axioms scaled_high
#print axioms scaled_codegree
#print axioms clebsch_obstruction
