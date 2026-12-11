import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PalisCarry92

abbrev Carry := Int × Int × Int

def zero : Carry := (0, 0, 0)
def sub (a b : Carry) : Carry := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
-- Horner multiplication by beta, using beta^3 = 3 beta^2 - 2 beta + 1.
def step (c : Carry) (d : Int) : Carry :=
  (d+c.2.2, c.1-2*c.2.2, c.2.1+3*c.2.2)

theorem step_sub (a b : Carry) (d e : Int) :
    step (sub a b) (d-e) = sub (step a d) (step b e) := by
  rcases a with ⟨a0,a1,a2⟩
  rcases b with ⟨b0,b1,b2⟩
  simp [step, sub]
  constructor <;> omega

def horner (c : Carry) (ds : List Int) : Carry := ds.foldl step c

theorem horner_diff (a b : Carry) (xs ys : List Int)
    (h : xs.length = ys.length) :
    horner (sub a b) (List.zipWith (·-·) xs ys) = sub (horner a xs) (horner b ys) := by
  induction xs generalizing ys a b with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      change horner (step (sub a b) (x-y)) (List.zipWith (·-·) xs ys) =
        sub (horner (step a x) xs) (horner (step b y) ys)
      rw [step_sub]
      exact ih (step a x) (step b y) ys h

-- A finite subset of carries suffices for a sound upper count. The companion
-- exact Python checker additionally proves these are all possible live carries.
def allowed (j : Nat) : List Carry :=
  if j = 0 then [(-2, 1, 0), (-2, 3, -1), (-1, -2, 1), (-1, 0, 0), (-1, 3, -1), (0, -2, 1), (0, 0, 0), (0, 2, -1), (1, -3, 1), (1, 0, 0), (1, 2, -1), (2, -3, 1), (2, -1, 0)] else [(-3, 1, 0), (-2, 1, 0), (-2, 3, -1), (-1, -2, 1), (-1, 3, -1), (0, -2, 1), (0, 0, 0), (0, 2, -1), (1, -3, 1), (1, 2, -1), (2, -3, 1), (2, -1, 0), (3, -1, 0)]

def cap (j : Nat) : Nat := if j = 0 then 1 else 2
abbrev St := Nat × List Carry

def states : List St := [
  (0, []),
  (1, []),
  (1, [(1, 0, 0)]),
  (0, [(-2, 1, 0)]),
  (1, [(-1, -2, 1), (0, -2, 1)]),
  (1, [(0, -2, 1), (1, 0, 0)]),
  (0, [(-1, -2, 1), (0, -2, 1), (1, -3, 1)]),
  (0, [(0, -2, 1), (1, -3, 1), (2, -3, 1)]),
  (0, [(1, -3, 1), (2, -3, 1)]),
  (0, [(-2, 1, 0), (-1, -2, 1), (0, -2, 1)]),
  (0, [(0, -2, 1)]),
  (1, [(0, -2, 1), (1, -3, 1)]),
  (1, [(1, -3, 1), (1, 0, 0), (2, -3, 1), (2, -1, 0)]),
  (1, [(1, 0, 0), (2, -1, 0)]),
  (1, [(-1, -2, 1), (0, -2, 1), (1, -3, 1)]),
  (1, [(0, -2, 1), (1, -3, 1), (1, 0, 0), (2, -3, 1)]),
  (1, [(0, -2, 1)]),
  (0, [(-1, -2, 1), (0, -2, 1)]),
  (0, [(0, -2, 1), (2, -1, 0)]),
  (0, [(2, -1, 0), (3, -1, 0)]),
  (0, [(0, 2, -1), (1, 2, -1), (2, -1, 0), (3, -1, 0)]),
  (0, [(-2, 1, 0), (0, 2, -1)]),
  (0, [(0, 2, -1), (1, 2, -1)]),
  (0, [(0, -2, 1), (1, -3, 1), (2, -3, 1), (2, -1, 0)]),
  (0, [(1, -3, 1), (2, -3, 1), (2, -1, 0), (3, -1, 0)]),
  (1, [(1, -3, 1), (1, 0, 0), (2, -3, 1)]),
  (1, [(0, -2, 1), (0, 2, -1)]),
  (1, [(0, 2, -1), (1, 0, 0), (1, 2, -1)]),
  (1, [(-1, 3, -1), (0, 2, -1)]),
  (1, [(-2, 3, -1), (-1, 3, -1), (0, 2, -1)]),
  (1, [(-1, 3, -1), (0, 2, -1), (1, 0, 0), (1, 2, -1)]),
  (1, [(0, -2, 1), (0, 2, -1), (1, 0, 0)]),
  (1, [(-2, 3, -1), (-1, 3, -1)]),
  (1, [(-1, 3, -1), (0, 2, -1), (1, 0, 0)]),
  (1, [(0, 2, -1), (1, 0, 0), (1, 2, -1), (2, -1, 0)]),
  (0, [(0, -2, 1), (0, 2, -1)]),
  (0, [(-2, 1, 0), (-2, 3, -1), (-1, 3, -1)]),
  (0, [(-2, 3, -1), (-1, 3, -1), (0, 2, -1)]),
  (0, [(-1, 3, -1), (0, 2, -1), (1, 2, -1)]),
  (0, [(-3, 1, 0), (-2, 1, 0)]),
  (0, [(-3, 1, 0), (-2, 1, 0), (-2, 3, -1), (-1, 3, -1)]),
  (0, [(-2, 1, 0), (-2, 3, -1), (-1, 3, -1), (0, 2, -1)]),
  (0, [(-2, 3, -1), (-1, 3, -1), (0, 2, -1), (1, 2, -1)]),
  (1, [(0, 2, -1), (1, 0, 0)]),
  (1, [(-2, 1, 0), (-1, -2, 1), (-1, 0, 0), (0, -2, 1)]),
  (1, [(-2, 1, 0), (-1, 0, 0)]),
  (1, [(-2, 1, 0), (-2, 3, -1), (-1, 3, -1)]),
  (1, [(0, -2, 1), (1, -3, 1), (1, 0, 0)]),
  (1, [(-2, 1, 0), (-2, 3, -1), (-1, 0, 0), (-1, 3, -1)]),
  (0, [(0, 2, -1)]),
  (0, [(-1, -2, 1), (0, -2, 1), (1, -3, 1), (2, -3, 1)]),
  (0, [(-3, 1, 0), (-2, 1, 0), (-1, -2, 1), (0, -2, 1)])
]

def rows : List (List Int) := [
  [1, 2],
  [0, 0, 0],
  [3, 0, 0],
  [4, 5],
  [6, 7, 8],
  [9, 10, 0],
  [11, 12],
  [-1, 13],
  [-1, 13],
  [14, 15],
  [16, 2],
  [17, 18, 19],
  [-1, -1, 20],
  [21, 22, 22],
  [6, 23, 24],
  [-1, -1, 19],
  [17, 10, 0],
  [11, 25],
  [26, 27],
  [28, 27],
  [29, 30],
  [4, 31],
  [32, 33],
  [-1, 34],
  [-1, 34],
  [-1, -1, 19],
  [17, 35, 22],
  [36, 37, 38],
  [39, 21, 22],
  [39, -1, -1],
  [40, 41, 38],
  [9, 35, 22],
  [39, -1, -1],
  [39, 21, 22],
  [41, 42, 38],
  [16, 43],
  [44, -1],
  [45, -1],
  [46, 33],
  [4, 47],
  [44, -1],
  [44, -1],
  [48, -1],
  [3, 49, 22],
  [6, 50, 23],
  [17, 17, 18],
  [51, -1, -1],
  [9, 18, 19],
  [51, -1, -1],
  [1, 43],
  [-1, 12],
  [14, 15]
]

def weights : List Nat := [19366, 25057, 19842, 7272, 1597, 15257, 1347, 1174, 1174, 712, 15294, 2802, 312, 2712, 884, 758, 15614, 1539, 3200, 1748, 712, 3200, 1539, 347, 347, 758, 6171, 1241, 2802, 758, 884, 5814, 758, 2802, 794, 11222, 347, 1174, 1347, 1748, 347, 347, 139, 10399, 794, 2712, 312, 2445, 312, 15294, 139, 712]

def sameSet (a b : List Carry) : Bool :=
  a.all (fun c => b.contains c) && b.all (fun c => a.contains c)

def nextCarries (s : St) (d : Nat) : List Carry :=
  let (j, cs) := s
  let new := (List.range d).map (fun (e : Nat) => step zero ((d : Int)-(e : Int)))
  let old := cs.flatMap (fun c => (List.range (cap j+1)).map
    (fun (e : Nat) => step c ((d : Int)-(e : Int))))
  (new ++ old).filter (fun c => (allowed j).contains c)

-- Universal soundness of an individual carry-set transition, independently
-- of how the finite allowed-carry lists were chosen.
inductive Legal : List Nat → Prop where
  | nil : Legal []
  | snoc {xs : List Nat} {d : Nat} : Legal xs → d ≤ cap (xs.length % 2) → Legal (xs ++ [d])

def value (xs : List Nat) : Carry := horner zero (xs.map Int.ofNat)

def Smaller (ys xs : List Nat) : Prop :=
  ∃ (p : List Nat) (a b : Nat) (s t : List Nat),
    ys = p ++ a :: s ∧ xs = p ++ b :: t ∧ a < b

theorem smaller_snoc {ys xs : List Nat} {d e : Nat} (h : Smaller ys xs) :
    Smaller (ys ++ [e]) (xs ++ [d]) := by
  obtain ⟨p,a,b,s,t,hy,hx,hab⟩ := h
  exact ⟨p,a,b,s ++ [e],t ++ [d],by simp [hy, List.append_assoc],by simp [hx, List.append_assoc],hab⟩

theorem value_snoc (xs : List Nat) (d : Nat) :
    value (xs ++ [d]) = step (value xs) (Int.ofNat d) := by
  simp [value, horner, List.foldl_append]

theorem sub_self_zero (a : Carry) : sub a a = zero := by
  rcases a with ⟨a,b,c⟩
  simp [sub, zero]

theorem sub_zero_eq (a b : Carry) (h : sub a b = zero) : a = b := by
  rcases a with ⟨a0,a1,a2⟩
  rcases b with ⟨b0,b1,b2⟩
  simp [sub, zero] at h
  have h0 : a0 = b0 := by omega
  have h1 : a1 = b1 := by omega
  have h2 : a2 = b2 := by omega
  simp [h0,h1,h2]

def Sound (xs : List Nat) (cs : List Carry) : Prop :=
  ∀ c ∈ cs, ∃ ys : List Nat, Legal ys ∧ ys.length = xs.length ∧
    Smaller ys xs ∧ c = sub (value xs) (value ys)

theorem sound_next (xs : List Nat) (j d : Nat) (cs : List Carry)
    (hx : Legal xs) (hj : j = xs.length % 2) (hd : d ≤ cap j) (hs : Sound xs cs) :
    Sound (xs ++ [d]) (nextCarries (j,cs) d) := by
  intro c hc
  simp only [nextCarries, List.mem_filter, List.mem_append, List.mem_map, List.mem_range,
    List.mem_flatMap] at hc
  rcases hc.1 with hnew | hold
  · obtain ⟨e,he,hec⟩ := hnew
    refine ⟨xs ++ [e], Legal.snoc hx (by rw [← hj]; omega), by simp, ?_, ?_⟩
    · exact ⟨xs,e,d,[],[],rfl,rfl,he⟩
    · rw [value_snoc, value_snoc, ← step_sub, sub_self_zero]
      exact hec.symm
  · obtain ⟨z,hz,e,he,hec⟩ := hold
    obtain ⟨ys,hy,hlen,hsmall,hval⟩ := hs z hz
    refine ⟨ys ++ [e], Legal.snoc hy (by rw [hlen, ← hj]; omega), by simp [hlen], smaller_snoc hsmall, ?_⟩
    rw [value_snoc, value_snoc, ← step_sub, ← hval]
    exact hec.symm

theorem zero_witness (xs : List Nat) (cs : List Carry) (h : Sound xs cs) (hz : zero ∈ cs) :
    ∃ ys, Legal ys ∧ ys.length = xs.length ∧ Smaller ys xs ∧ value ys = value xs := by
  obtain ⟨ys,hy,hl,hsmall,hval⟩ := h zero hz
  exact ⟨ys,hy,hl,hsmall,(sub_zero_eq _ _ hval.symm).symm⟩

def checkEdge (s : St) (d : Nat) (t : Int) : Bool :=
  let cs := nextCarries s d
  if cs.contains zero then t == -1 else
    t >= 0 && t.toNat < states.length &&
      let v := states[t.toNat]!
      v.1 == (1-s.1) && sameSet cs v.2

def checkTable : Bool :=
  states.length == rows.length && states[0]! == (0, []) &&
    (List.range states.length).all (fun i =>
      let s := states[i]!
      let row := rows[i]!
      s.1 <= 1 && row.length == cap s.1+1 &&
        (List.range row.length).all (fun d => checkEdge s d row[d]!))

theorem table_checked : checkTable = true := by decide

def weightSum (row : List Int) : Nat :=
  (row.filterMap (fun (t : Int) => if t < 0 then none else some weights[t.toNat]!)).sum

def checkWeights : Bool :=
  weights.length == states.length && weights.all (· > 0) &&
  (List.range rows.length).all (fun i =>
    1000 * weightSum rows[i]! <= 2319 * weights[i]!)

theorem weights_checked : checkWeights = true := by decide

-- Integer-denominator-cleared root bracket, and rational growth strictly below beta.
def polyScaled (n d : Int) : Int := n^3 - 3*n^2*d + 2*n*d^2 - d^3

theorem root_bracket : polyScaled 2324717957244746 1000000000000000 < 0 ∧
    0 < polyScaled 2324717957244747 1000000000000000 ∧
    2319 * 1000000000000000 < 1000 * (2324717957244746 : Int) := by decide

#print axioms step_sub
#print axioms horner_diff
#print axioms sound_next
#print axioms zero_witness
#print axioms table_checked
#print axioms weights_checked
#print axioms root_bracket
end PalisCarry92
