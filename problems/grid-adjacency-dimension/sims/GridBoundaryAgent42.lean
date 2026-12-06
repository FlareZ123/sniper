import Std

namespace GridBoundaryAgent42

/-- Integer shares use units 1/12. A nonisolated code with degree d,
    a code neighbors, at most one singleton neighbor s, and k potential
    high-share donors can absorb their charges without exceeding 40. -/
theorem receiver_slack (d a s k sh : Int)
    (hd : d ≤ 4) (ha : 1 ≤ a) (hs : s ≤ 1)
    (hk : k ≤ d - a - s)
    (hsh : sh ≤ 12 + 6 * (d - a + s)) : sh + 2*k ≤ 40 := by omega

theorem total_defect_bound (c n H K D : Int)
    (hcount : H ≤ K)
    (haccount : D = 40*c - 12*n + 2*H - 2*K) : D ≤ 40*c - 12*n := by omega

def walkCost {α : Type} (weight : α → α → Int) : α → List α → Int
  | _, [] => 0
  | x, y :: ys => weight x y + walkCost weight y ys

def walkEnd {α : Type} : α → List α → α
  | x, [] => x
  | _, y :: ys => walkEnd y ys

theorem potential_telescope {α : Type} (φ : α → Int) (weight : α → α → Int)
    (h : ∀ x y, φ y ≤ φ x + weight x y) (x : α) (ys : List α) :
    φ (walkEnd x ys) - φ x ≤ walkCost weight x ys := by
  induction ys generalizing x with
  | nil => simp [walkCost, walkEnd]
  | cons y ys ih =>
    simp only [walkCost, walkEnd]
    have hxy := h x y
    have htail := ih y
    omega

theorem strip_path_defect (D len phi0 phi1 : Int)
    (h0 : phi0 ≤ 0) (h1 : -6 ≤ phi1)
    (hpath : phi1 - phi0 ≤ D - 2*len) : 2*len - 6 ≤ D := by omega

theorem rectangle_strip_bound (N n c Dtop Dbot : Int)
    (ht : 2*n - 14 ≤ Dtop) (hb : 2*n - 14 ≤ Dbot)
    (hs : Dtop + Dbot ≤ 40*c - 12*N) : 3*N+n-7 ≤ 10*c := by omega

theorem rectangle_perimeter_bound (N w n c Dtop Dbot Dleft Dright : Int)
    (ht : 2*n-18 ≤ Dtop) (hb : 2*n-18 ≤ Dbot)
    (hl : 2*w-18 ≤ Dleft) (hr : 2*w-18 ≤ Dright)
    (hs : Dtop+Dbot+Dleft+Dright ≤ 40*c-12*N) :
    3*N+w+n-18 ≤ 10*c := by omega

theorem tight_family_cost (k : Int) : 5 * (4+6*k) = 6*(3+5*k)+2 := by omega

def rowMasks (k : Nat) : List Nat :=
  [5,0,10] ++ (List.range k).flatMap (fun i =>
    if i % 2 == 0 then [1,4,10,0,5] else [2,8,5,0,10])

abbrev Point := Int × Int

def neighbors (v : Point) : List Point :=
  [(v.1-1,v.2),(v.1+1,v.2),(v.1,v.2-1),(v.1,v.2+1)]

def distanceTwo (v : Point) : List Point :=
  [(v.1-2,v.2),(v.1+2,v.2),(v.1,v.2-2),(v.1,v.2+2),
   (v.1-1,v.2-1),(v.1-1,v.2+1),(v.1+1,v.2-1),(v.1+1,v.2+1)]

def realVertex (rows : List Nat) (v : Point) : Bool :=
  decide (0 ≤ v.2 ∧ v.2 < Int.ofNat rows.length)

def isCode (rows : List Nat) (v : Point) : Bool :=
  realVertex rows v && ((rows[v.2.toNat]?.getD 0).testBit (v.1 % 4).toNat)

def sig (rows : List Nat) (v : Point) : List Point :=
  (neighbors v).filter (isCode rows)

def sameSig (a b : List Point) : Bool :=
  a.all (fun x => b.contains x) && b.all (fun x => a.contains x)

def checkVertex (rows : List Nat) (v : Point) : Bool :=
  isCode rows v || (!(sig rows v).isEmpty &&
    (distanceTwo v).all (fun u => !realVertex rows u || isCode rows u ||
      !sameSig (sig rows v) (sig rows u)))

def checkPattern (k : Nat) : Bool :=
  let rows := rowMasks k
  (List.range rows.length).all (fun r => (List.range 4).all
    (fun x => checkVertex rows (Int.ofNat x,Int.ofNat r)))

theorem pattern_representatives :
    checkPattern 0 && checkPattern 1 && checkPattern 2 && checkPattern 3 = true := by decide

#print axioms receiver_slack
#print axioms total_defect_bound
#print axioms potential_telescope
#print axioms strip_path_defect
#print axioms rectangle_strip_bound
#print axioms rectangle_perimeter_bound
#print axioms tight_family_cost
#print axioms pattern_representatives

end GridBoundaryAgent42
