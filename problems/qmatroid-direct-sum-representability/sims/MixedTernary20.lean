import Std
namespace MixedTernary20

def digit (x i : Nat) := x / 3^i % 3
def addN : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, x, y => (x%3+y%3)%3 + 3*addN n (x/3) (y/3)
def scN : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, x, c => (x%3*c)%3 + 3*scN n (x/3) c
def xt (m red x : Nat) := addN m ((3*x) % 3^m) (scN m red (digit x (m-1)))
def mulLoop (m red : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, x, y => addN m (scN m x (y%3)) (mulLoop m red n (xt m red x) (y/3))
def mul (m red x y : Nat) := mulLoop m red m x y
def cube (m red x : Nat) := mul m red x (mul m red x x)
def frob (m red : Nat) : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => cube m red (frob m red n x)
def det (m red : Nat) (a b : Nat × Nat) := addN m (mul m red a.1 b.2) (scN m (mul m red a.2 b.1) 2)
def table (m red r : Nat) (g : List (Nat × Nat)) : List Nat :=
  (g.flatMap fun a => g.map fun b => det m red a b) ++
  (g.flatMap fun a => g.map fun b => mul m red r (det m red a b))
def G9 : List (Nat × Nat) := [(1,0),(0,1),(12648,9648),(4779,2569),(5469,759)]
def G11 : List (Nat × Nat) := [(1,0),(0,1),(164075,93001),(55486,96440),(63803,62139)]
def T9 : List Nat := [0, 1, 9648, 2569, 759, 2, 0, 16548, 2754, 4368, 19053, 12648, 0, 4309, 9622, 5057, 4779, 5450, 0, 17249, 1518, 5469, 19163, 12274, 0, 0, 13712, 7955, 6332, 1363, 6982, 0, 9628, 4219, 12765, 14926, 19166, 0, 15867, 4815, 3184, 5513, 11214, 0, 3295, 1916, 16755, 2826, 6509, 0]
def T11 : List Nat := [0, 1, 93001, 96440, 62139, 2, 0, 91924, 32240, 120961, 166076, 164075, 0, 107742, 92963, 166363, 55486, 155706, 0, 13231, 124035, 63803, 166159, 6779, 0, 0, 3, 101684, 112001, 9107, 6, 0, 98939, 96720, 8035, 144316, 138097, 0, 145916, 101354, 144943, 166458, 112486, 0, 39693, 18202, 13874, 143629, 20337, 0]
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem field9 : frob 9 47 9 3 = 3 ∧ frob 9 47 3 3 ≠ 3 := by decide +kernel
theorem field11 : frob 11 593 11 3 = 3 ∧ frob 11 593 1 3 ≠ 3 := by decide +kernel
theorem table9 : table 9 47 13712 G9 = T9 := by decide +kernel
theorem table11 : table 11 593 3 G11 = T11 := by decide +kernel

def dirs : List Nat := (List.range 243).filter fun u =>
  ((List.range 5).find? fun i => digit u i != 0).any fun i => digit u i == 1

def combine (m : Nat) (t : List Nat) (u j shift : Nat) : Nat :=
  (List.range 5).foldl (fun x i => addN m x (scN m t[shift+5*i+j]! (digit u i))) 0

def rows (m : Nat) (t : List Nat) (u : Nat) : List Nat :=
  let p := ((List.range 5).find? fun i => digit u i != 0).getD 5
  ((List.range 5).filter (· != p)).flatMap fun j => [combine m t u j 0, combine m t u j 25]

-- A pivot is stored with its first nonzero digit normalized to 1.
def insert (m : Nat) (piv : List Nat) (v : Nat) : List Nat := Id.run do
  let mut w := v
  let mut a := piv.toArray
  for i in [:m] do
    let c := digit w i
    if c != 0 then
      let p := a[i]!
      if p == 0 then
        a := a.set! i (scN m w c)
        return a.toList
      w := addN m w (scN m p ((3-c)%3))
  return a.toList

def rank (m : Nat) (xs : List Nat) : Nat :=
  ((xs.foldl (insert m) (List.replicate m 0)).filter (· != 0)).length

def check (m : Nat) (t : List Nat) (offset : Nat) : Bool :=
  ((dirs.drop offset).take 11).all fun u => rank m (rows m t u) == 8

theorem directionCount : dirs.length = 121 := by decide +kernel
theorem rank9_0 : check 9 T9 0 = true := by decide +kernel
theorem rank9_11 : check 9 T9 11 = true := by decide +kernel
theorem rank9_22 : check 9 T9 22 = true := by decide +kernel
theorem rank9_33 : check 9 T9 33 = true := by decide +kernel
theorem rank9_44 : check 9 T9 44 = true := by decide +kernel
theorem rank9_55 : check 9 T9 55 = true := by decide +kernel
theorem rank9_66 : check 9 T9 66 = true := by decide +kernel
theorem rank9_77 : check 9 T9 77 = true := by decide +kernel
theorem rank9_88 : check 9 T9 88 = true := by decide +kernel
theorem rank9_99 : check 9 T9 99 = true := by decide +kernel
theorem rank9_110 : check 9 T9 110 = true := by decide +kernel
theorem rank11_0 : check 11 T11 0 = true := by decide +kernel
theorem rank11_11 : check 11 T11 11 = true := by decide +kernel
theorem rank11_22 : check 11 T11 22 = true := by decide +kernel
theorem rank11_33 : check 11 T11 33 = true := by decide +kernel
theorem rank11_44 : check 11 T11 44 = true := by decide +kernel
theorem rank11_55 : check 11 T11 55 = true := by decide +kernel
theorem rank11_66 : check 11 T11 66 = true := by decide +kernel
theorem rank11_77 : check 11 T11 77 = true := by decide +kernel
theorem rank11_88 : check 11 T11 88 = true := by decide +kernel
theorem rank11_99 : check 11 T11 99 = true := by decide +kernel
theorem rank11_110 : check 11 T11 110 = true := by decide +kernel
#print axioms field9
#print axioms field11
#print axioms table9
#print axioms table11
#print axioms directionCount
#print axioms rank9_0
#print axioms rank9_110
#print axioms rank11_0
#print axioms rank11_110
def parts := (List.range 11).map fun i => (dirs.drop (11*i)).take 11
 theorem partition : dirs = parts.flatten := by decide +kernel
theorem all9 : dirs.all (fun u => rank 9 (rows 9 T9 u) == 8) = true := by
  rw [partition]
  change (((dirs.drop 0).take 11) ++ ((dirs.drop 11).take 11) ++ ((dirs.drop 22).take 11) ++ ((dirs.drop 33).take 11) ++ ((dirs.drop 44).take 11) ++ ((dirs.drop 55).take 11) ++ ((dirs.drop 66).take 11) ++ ((dirs.drop 77).take 11) ++ ((dirs.drop 88).take 11) ++ ((dirs.drop 99).take 11) ++ ((dirs.drop 110).take 11)).all (fun u => rank 9 (rows 9 T9 u) == 8) = true
  simp only [List.all_append]
  change check 9 T9 0 && check 9 T9 11 && check 9 T9 22 && check 9 T9 33 && check 9 T9 44 && check 9 T9 55 && check 9 T9 66 && check 9 T9 77 && check 9 T9 88 && check 9 T9 99 && check 9 T9 110 = true
  rw [rank9_0, rank9_11, rank9_22, rank9_33, rank9_44, rank9_55, rank9_66, rank9_77, rank9_88, rank9_99, rank9_110]
  rfl
#print axioms all9
theorem all11 : dirs.all (fun u => rank 11 (rows 11 T11 u) == 8) = true := by
  rw [partition]
  change (((dirs.drop 0).take 11) ++ ((dirs.drop 11).take 11) ++ ((dirs.drop 22).take 11) ++ ((dirs.drop 33).take 11) ++ ((dirs.drop 44).take 11) ++ ((dirs.drop 55).take 11) ++ ((dirs.drop 66).take 11) ++ ((dirs.drop 77).take 11) ++ ((dirs.drop 88).take 11) ++ ((dirs.drop 99).take 11) ++ ((dirs.drop 110).take 11)).all (fun u => rank 11 (rows 11 T11 u) == 8) = true
  simp only [List.all_append]
  change check 11 T11 0 && check 11 T11 11 && check 11 T11 22 && check 11 T11 33 && check 11 T11 44 && check 11 T11 55 && check 11 T11 66 && check 11 T11 77 && check 11 T11 88 && check 11 T11 99 && check 11 T11 110 = true
  rw [rank11_0, rank11_11, rank11_22, rank11_33, rank11_44, rank11_55, rank11_66, rank11_77, rank11_88, rank11_99, rank11_110]
  rfl
#print axioms all11
end MixedTernary20
