import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Codes48

abbrev Point := List Int

def prod (ms : List Nat) : Nat := ms.foldl (· * ·) 1

def digits (ms : List Nat) (x : Nat) : List Nat :=
  match ms with
  | [] => []
  | m::rest => ((x / prod rest) % m) :: digits rest (x % prod rest)

def encode (ms : List Nat) (ds : List Nat) : Nat :=
  match ms,ds with
  | _m::ms,d::ds => d * prod ms + encode ms ds
  | _,_ => 0

def radices (ps : List Nat) (tile : Bool) (h : Nat) : List Nat :=
  ps ++ (if tile then [3] else []) ++ [h]

def negDigits (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) (ds : List Nat) : List Nat :=
  List.zipWith (fun m d => (m-d)%m) ps ds ++
  (if tile then [(ds.drop ps.length).head!] else []) ++
  [if cyclic then (h-ds.getLast!)%h else h-1-ds.getLast!]

def negCode (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) (x : Nat) : Nat :=
  let ms := radices ps tile h
  encode ms (negDigits ps tile h cyclic (digits ms x))

def coordSum (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) (xs : List Nat) : Prop :=
  let ms := radices ps tile h
  let ds := xs.map (digits ms)
  (∀ j ∈ List.range ps.length, ((ds.map (fun d => d[j]!)).sum) % ps[j]! = 0) ∧
  (if tile then ((ds.map fun d => ((d[ps.length]!+1)/2)).sum)%2=0 ∧
    ((ds.map fun d => ((d[ps.length]!+1)%2)).sum)%2=0 else True) ∧
  (if cyclic then ((ds.map List.getLast!).sum)%h=0 else (ds.map List.getLast!).sum = xs.length*(h/2))

instance (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) (xs : List Nat) :
  Decidable (coordSum ps tile h cyclic xs) := by unfold coordSum; infer_instance

def target (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) : List Nat :=
  (List.range (prod (radices ps tile h))).filter (fun x => x != negCode ps tile h cyclic x)

def expand (neg : Nat → Nat) (ts : List (List Nat)) (rs : List Nat) : List Nat :=
  ts.flatMap (fun t => t ++ t.map neg) ++ rs.flatMap (fun x => [x,neg x])

/-- Signed expansions consist of distinct noninvolution labels and cover precisely
    the expected subset of the product.  Every triple is zero-sum coordinatewise.
    Tile=true means the additional C2^2 coordinate is restricted to its three
    nonzero rows.  cyclic=false means an exact integer interval [-h/2,h/2]. -/
def Valid (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool)
    (ts : List (List Nat)) (rs : List Nat) (leave : Nat) : Prop :=
  let n := prod (radices ps tile h)
  let ys := expand (negCode ps tile h cyclic) ts rs
  rs.length = leave ∧
  (∀ t ∈ ts, t.length = 3 ∧ (∀ x ∈ t, x < n) ∧ coordSum ps tile h cyclic t) ∧
  (∀ x ∈ rs, x < n) ∧ ys.Nodup ∧ ys.Perm (target ps tile h cyclic)

def insertN (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::insertN x ys

def sortN : List Nat → List Nat
  | [] => []
  | x::xs => insertN x (sortN xs)

theorem insert_perm (x : Nat) (xs : List Nat) : (insertN x xs).Perm (x::xs) := by
  induction xs with
  | nil => simp [insertN]
  | cons y ys ih =>
    unfold insertN
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons y ih).trans (List.Perm.swap x y ys)

theorem sort_perm (xs : List Nat) : (sortN xs).Perm xs := by
  induction xs with
  | nil => simp [sortN]
  | cons x xs ih => exact (insert_perm x (sortN xs)).trans (List.Perm.cons x ih)

/-- Equality of sorted labels gives actual permutation (not a probabilistic hash). -/
def Check (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool)
    (ts : List (List Nat)) (rs : List Nat) (leave : Nat) : Prop :=
  let n := prod (radices ps tile h)
  rs.length = leave ∧
  (∀ t ∈ ts, t.length = 3 ∧ (∀ x ∈ t, x < n) ∧ coordSum ps tile h cyclic t) ∧
  (∀ x ∈ rs, x < n) ∧
  sortN (expand (negCode ps tile h cyclic) ts rs) = target ps tile h cyclic

instance (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool)
    (ts : List (List Nat)) (rs : List Nat) (leave : Nat) : Decidable (Check ps tile h cyclic ts rs leave) := by unfold Check; infer_instance

 theorem target_nodup (ps : List Nat) (tile : Bool) (h : Nat) (cyclic : Bool) :
    (target ps tile h cyclic).Nodup := by
  unfold target List.Nodup
  exact List.Pairwise.filter _ List.nodup_range

theorem sound {ps tile h cyclic ts rs leave} (c : Check ps tile h cyclic ts rs leave) :
    Valid ps tile h cyclic ts rs leave := by
  unfold Check at c
  unfold Valid
  obtain ⟨hl,ht,hr,he⟩ := c
  have hp := (sort_perm (expand (negCode ps tile h cyclic) ts rs)).symm.trans (List.Perm.of_eq he)
  exact ⟨hl,ht,hr,hp.symm.nodup (target_nodup ps tile h cyclic),hp⟩

 theorem tripleLength (neg : Nat → Nat) (ts : List (List Nat))
    (h : ∀ t ∈ ts, t.length = 3) : (ts.flatMap (fun t => t ++ t.map neg)).length = 6 * ts.length := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.length = 3 := fun u hu => h u (by simp [hu])
    simp [ht, ih hs]
    omega

theorem pairLength (neg : Nat → Nat) (rs : List Nat) :
    (rs.flatMap (fun x => [x,neg x])).length = 2 * rs.length := by
  induction rs with
  | nil => simp
  | cons r rs ih => simp [ih]; omega

theorem packing_count {ps tile h cyclic ts rs leave} (v : Valid ps tile h cyclic ts rs leave) :
    (target ps tile h cyclic).length = 6 * ts.length + 2 * leave := by
  have hp := v.2.2.2.2.length_eq
  have hl := v.1
  have ht := tripleLength (negCode ps tile h cyclic) ts (fun t ht => (v.2.1 t ht).1)
  have hr := pairLength (negCode ps tile h cyclic) rs
  simp [expand,ht,hr] at hp
  omega

theorem next_leave (f k l : Nat) (h : f = 3*k+l) (hn : l ≠ f%3) : l ≥ f%3+3 := by omega

theorem c4cube_leave4 : Valid [4, 4, 4] false 1 true
  [[44, 49, 55], [45, 58, 61], [13, 25, 62], [11, 21, 52], [38, 53, 57], [12, 41, 47], [14, 20, 50], [33, 48, 51]] [1, 5, 24, 30] 4 := sound (by decide)

theorem c4cube_three_row_tile : Valid [4, 4, 4] true 1 true
  [[109, 146, 180], [116, 165, 178], [43, 125, 135], [44, 94, 177], [99, 172, 176], [36, 106, 113], [45, 95, 175], [124, 183, 188], [41, 72, 190], [119, 153, 187], [110, 148, 189], [42, 62, 151], [47, 54, 166], [11, 70, 186], [107, 169, 171], [115, 162, 170], [39, 53, 163], [35, 132, 136], [34, 84, 185], [142, 147, 158], [123, 145, 179], [40, 56, 159], [33, 65, 157], [9, 16, 38], [37, 92, 174], [141, 173, 181], [138, 154, 167], [10, 48, 149]] [] 0 := sound (by decide)

theorem a2_c5_leave3 : Valid [4, 2] false 5 true
  [[4, 10, 31], [9, 13, 38], [3, 15, 37], [8, 11, 36], [28, 33, 39]] [21, 22, 26] 3 := sound (by decide)

theorem a2_c23_leave3 : Valid [4, 2] false 23 true
  [[11, 13, 22], [37, 68, 171], [130, 141, 166], [16, 58, 156], [15, 85, 176], [44, 73, 159], [35, 104, 137], [136, 145, 179], [128, 140, 169], [109, 138, 144], [43, 79, 154], [38, 56, 182], [45, 50, 181], [41, 69, 143], [36, 99, 118], [106, 148, 160], [124, 153, 183], [42, 100, 134], [21, 95, 114], [133, 152, 175], [17, 102, 111], [132, 158, 170], [110, 173, 177], [40, 90, 146], [122, 150, 165], [127, 155, 178], [39, 65, 172], [9, 18, 19], [20, 89, 167]] [60, 91, 94] 3 := sound (by decide)

theorem a2_c29_leave3 : Valid [4, 2] false 29 true
  [[165, 174, 212], [45, 126, 148], [52, 104, 192], [26, 79, 185], [124, 210, 217], [158, 188, 205], [51, 133, 164], [49, 83, 216], [163, 193, 224], [57, 84, 207], [153, 197, 230], [20, 60, 181], [130, 208, 213], [46, 143, 159], [169, 200, 211], [146, 187, 218], [44, 85, 219], [47, 120, 152], [123, 226, 231], [28, 32, 56], [48, 78, 222], [15, 77, 198], [50, 136, 162], [24, 115, 209], [53, 72, 223], [170, 196, 214], [151, 180, 220], [129, 191, 202], [121, 203, 227], [17, 134, 139], [18, 86, 186], [13, 22, 23], [54, 66, 228], [27, 119, 144], [25, 71, 194], [147, 179, 225], [21, 98, 229]] [10, 62, 113] 3 := sound (by decide)

theorem a2_i5_leave3 : Valid [4, 2] false 11 false
  [[62, 73, 78], [6, 30, 67], [20, 33, 72], [17, 44, 64], [8, 29, 66], [10, 23, 70], [9, 55, 61], [46, 83, 84], [51, 77, 85], [7, 11, 19], [57, 74, 82], [18, 27, 80], [53, 79, 81]] [22, 34, 48] 3 := sound (by decide)

theorem a2_i8_leave3 : Valid [4, 2] false 17 false
  [[73, 123, 134], [71, 108, 117], [12, 38, 110], [82, 119, 129], [86, 118, 126], [96, 103, 131], [80, 122, 128], [74, 121, 135], [28, 75, 91], [29, 54, 111], [97, 113, 120], [9, 46, 105], [15, 85, 94], [5, 6, 13], [32, 37, 125], [99, 107, 124], [14, 20, 24], [16, 19, 23], [98, 102, 130], [83, 104, 109], [68, 112, 116]] [17, 53, 59] 3 := sound (by decide)

#print axioms sound
#print axioms packing_count
#print axioms next_leave
#print axioms c4cube_leave4
#print axioms c4cube_three_row_tile
#print axioms a2_c5_leave3
#print axioms a2_c23_leave3
#print axioms a2_c29_leave3
#print axioms a2_i5_leave3
#print axioms a2_i8_leave3
end Codes48
