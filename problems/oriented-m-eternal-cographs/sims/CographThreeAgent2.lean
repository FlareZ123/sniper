import Std

namespace CographThreeAgent2

-- Component 3 means the independent two-vertex side (the first two vertices).
-- For a B vertex, bit j of typ is its outgoing arc to A[j].
structure Vertex where
  comp : Nat
  typ : Nat
  anchor : Bool
  deriving Inhabited, BEq
abbrev Graph := List Vertex
abbrev State := List Nat

def component (c t mask : Nat) : Graph :=
  ⟨c,t,true⟩ :: ((List.range 4).filter (fun j => mask.testBit j)).map (fun j => ⟨c,j,false⟩)

def graph (a b c m n p : Nat) : Graph :=
  [⟨3,0,false⟩,⟨3,0,false⟩] ++ component 0 a m ++ component 1 b n ++ component 2 c p

def move (g : Graph) (i j : Nat) : Bool :=
  if i == j then true else
  let x := g[i]!
  let y := g[j]!
  if i < 2 then j >= 2 && !(y.typ.testBit i)
  else if j < 2 then x.typ.testBit j
  else x.comp == y.comp && !y.anchor

def legal (g : Graph) (s : State) : Bool :=
  let bs := s.filter (fun v => v >= 2)
  let cs := bs.map (fun v => (g[v]!).comp)
  cs.eraseDups.length == cs.length &&
  (bs.length != 3 || bs.all (fun v => (g[v]!).anchor)) &&
  (List.range g.length).all (fun j => s.any (fun i => move g i j))

def initial (g : Graph) : List State :=
  ((List.range g.length).flatMap fun i =>
    (List.range g.length).flatMap fun j =>
      (List.range g.length).filterMap fun k =>
        if i < j && j < k then some [i,j,k] else none).filter (legal g)

def matching (g : Graph) (s t : State) : Bool :=
  match s,t with
  | [a,b,c],[d,e,f] =>
    (move g a d && move g b e && move g c f) ||
    (move g a d && move g b f && move g c e) ||
    (move g a e && move g b d && move g c f) ||
    (move g a e && move g b f && move g c d) ||
    (move g a f && move g b d && move g c e) ||
    (move g a f && move g b e && move g c d)
  | _,_ => false

def defend (g : Graph) (ss : List State) (s : State) : Bool :=
  (List.range g.length).all fun v => s.contains v ||
    ss.any (fun t => t.contains v && matching g s t)

def shrink (g : Graph) (ss : List State) : List State := ss.filter (defend g ss)

def iterate (g : Graph) (ss : List State) : Nat → List State
  | 0 => ss
  | n+1 => shrink g (iterate g ss n)

-- The exact game notion on this finite overgraph. Every state is initially
-- admissible and every absent vertex can be hit by a simultaneous matching.
def Closed (g : Graph) (ss : List State) : Prop :=
  (∀ s ∈ ss, s ∈ initial g) ∧ (∀ s ∈ ss, defend g ss s = true)

theorem defend_mono (g : Graph) (F U : List State) (s : State)
    (hsub : ∀ t ∈ F, t ∈ U) (hf : defend g F s = true) : defend g U s = true := by
  simp only [defend, List.all_eq_true, Bool.or_eq_true, List.any_eq_true] at hf ⊢
  intro v hv
  rcases hf v hv with hs | ⟨t, ht, h⟩
  · exact Or.inl hs
  · exact Or.inr ⟨t,hsub t ht,h⟩

theorem closed_survives (g : Graph) (F : List State) (hc : Closed g F) (n : Nat) :
    ∀ s ∈ F, s ∈ iterate g (initial g) n := by
  induction n with
  | zero => exact hc.1
  | succ n ih =>
    intro s hs
    simp only [iterate, shrink, List.mem_filter]
    exact ⟨ih s hs, defend_mono g F _ s ih (hc.2 s hs)⟩

-- 45 one-nontrivial-component cases, 225 two-component cases.
def masks : List Nat := (List.range 16).drop 1

def cases1 : List Graph := (List.range 3).flatMap fun a => masks.map fun m => graph a 1 2 m 0 0

def cases2 (m : Nat) : List Graph := masks.map fun n => graph 1 1 2 m n 0

def loses (g : Graph) : Bool := (iterate g (initial g) 3).isEmpty

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem one_0_1 : loses (graph 0 1 2 1 0 0) = true := by decide
private theorem one_0_2 : loses (graph 0 1 2 2 0 0) = true := by decide
private theorem one_0_3 : loses (graph 0 1 2 3 0 0) = true := by decide
private theorem one_0_4 : loses (graph 0 1 2 4 0 0) = true := by decide
private theorem one_0_5 : loses (graph 0 1 2 5 0 0) = true := by decide
private theorem one_0_6 : loses (graph 0 1 2 6 0 0) = true := by decide
private theorem one_0_7 : loses (graph 0 1 2 7 0 0) = true := by decide
private theorem one_0_8 : loses (graph 0 1 2 8 0 0) = true := by decide
private theorem one_0_9 : loses (graph 0 1 2 9 0 0) = true := by decide
private theorem one_0_10 : loses (graph 0 1 2 10 0 0) = true := by decide
private theorem one_0_11 : loses (graph 0 1 2 11 0 0) = true := by decide
private theorem one_0_12 : loses (graph 0 1 2 12 0 0) = true := by decide
private theorem one_0_13 : loses (graph 0 1 2 13 0 0) = true := by decide
private theorem one_0_14 : loses (graph 0 1 2 14 0 0) = true := by decide
private theorem one_0_15 : loses (graph 0 1 2 15 0 0) = true := by decide
private theorem one_1_1 : loses (graph 1 1 2 1 0 0) = true := by decide
private theorem one_1_2 : loses (graph 1 1 2 2 0 0) = true := by decide
private theorem one_1_3 : loses (graph 1 1 2 3 0 0) = true := by decide
private theorem one_1_4 : loses (graph 1 1 2 4 0 0) = true := by decide
private theorem one_1_5 : loses (graph 1 1 2 5 0 0) = true := by decide
private theorem one_1_6 : loses (graph 1 1 2 6 0 0) = true := by decide
private theorem one_1_7 : loses (graph 1 1 2 7 0 0) = true := by decide
private theorem one_1_8 : loses (graph 1 1 2 8 0 0) = true := by decide
private theorem one_1_9 : loses (graph 1 1 2 9 0 0) = true := by decide
private theorem one_1_10 : loses (graph 1 1 2 10 0 0) = true := by decide
private theorem one_1_11 : loses (graph 1 1 2 11 0 0) = true := by decide
private theorem one_1_12 : loses (graph 1 1 2 12 0 0) = true := by decide
private theorem one_1_13 : loses (graph 1 1 2 13 0 0) = true := by decide
private theorem one_1_14 : loses (graph 1 1 2 14 0 0) = true := by decide
private theorem one_1_15 : loses (graph 1 1 2 15 0 0) = true := by decide
private theorem one_2_1 : loses (graph 2 1 2 1 0 0) = true := by decide
private theorem one_2_2 : loses (graph 2 1 2 2 0 0) = true := by decide
private theorem one_2_3 : loses (graph 2 1 2 3 0 0) = true := by decide
private theorem one_2_4 : loses (graph 2 1 2 4 0 0) = true := by decide
private theorem one_2_5 : loses (graph 2 1 2 5 0 0) = true := by decide
private theorem one_2_6 : loses (graph 2 1 2 6 0 0) = true := by decide
private theorem one_2_7 : loses (graph 2 1 2 7 0 0) = true := by decide
private theorem one_2_8 : loses (graph 2 1 2 8 0 0) = true := by decide
private theorem one_2_9 : loses (graph 2 1 2 9 0 0) = true := by decide
private theorem one_2_10 : loses (graph 2 1 2 10 0 0) = true := by decide
private theorem one_2_11 : loses (graph 2 1 2 11 0 0) = true := by decide
private theorem one_2_12 : loses (graph 2 1 2 12 0 0) = true := by decide
private theorem one_2_13 : loses (graph 2 1 2 13 0 0) = true := by decide
private theorem one_2_14 : loses (graph 2 1 2 14 0 0) = true := by decide
private theorem one_2_15 : loses (graph 2 1 2 15 0 0) = true := by decide

theorem one_cases : cases1.all loses = true := by
  simp [cases1, masks, List.range, List.range.loop, one_0_1, one_0_2, one_0_3, one_0_4, one_0_5, one_0_6, one_0_7, one_0_8, one_0_9, one_0_10, one_0_11, one_0_12, one_0_13, one_0_14, one_0_15, one_1_1, one_1_2, one_1_3, one_1_4, one_1_5, one_1_6, one_1_7, one_1_8, one_1_9, one_1_10, one_1_11, one_1_12, one_1_13, one_1_14, one_1_15, one_2_1, one_2_2, one_2_3, one_2_4, one_2_5, one_2_6, one_2_7, one_2_8, one_2_9, one_2_10, one_2_11, one_2_12, one_2_13, one_2_14, one_2_15]

private theorem two_1_1 : loses (graph 1 1 2 1 1 0) = true := by decide
private theorem two_1_2 : loses (graph 1 1 2 1 2 0) = true := by decide
private theorem two_1_3 : loses (graph 1 1 2 1 3 0) = true := by decide
private theorem two_1_4 : loses (graph 1 1 2 1 4 0) = true := by decide
private theorem two_1_5 : loses (graph 1 1 2 1 5 0) = true := by decide
private theorem two_1_6 : loses (graph 1 1 2 1 6 0) = true := by decide
private theorem two_1_7 : loses (graph 1 1 2 1 7 0) = true := by decide
private theorem two_1_8 : loses (graph 1 1 2 1 8 0) = true := by decide
private theorem two_1_9 : loses (graph 1 1 2 1 9 0) = true := by decide
private theorem two_1_10 : loses (graph 1 1 2 1 10 0) = true := by decide
private theorem two_1_11 : loses (graph 1 1 2 1 11 0) = true := by decide
private theorem two_1_12 : loses (graph 1 1 2 1 12 0) = true := by decide
private theorem two_1_13 : loses (graph 1 1 2 1 13 0) = true := by decide
private theorem two_1_14 : loses (graph 1 1 2 1 14 0) = true := by decide
private theorem two_1_15 : loses (graph 1 1 2 1 15 0) = true := by decide

theorem two_row_1 : (cases2 1).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_1_1, two_1_2, two_1_3, two_1_4, two_1_5, two_1_6, two_1_7, two_1_8, two_1_9, two_1_10, two_1_11, two_1_12, two_1_13, two_1_14, two_1_15]

private theorem two_2_1 : loses (graph 1 1 2 2 1 0) = true := by decide
private theorem two_2_2 : loses (graph 1 1 2 2 2 0) = true := by decide
private theorem two_2_3 : loses (graph 1 1 2 2 3 0) = true := by decide
private theorem two_2_4 : loses (graph 1 1 2 2 4 0) = true := by decide
private theorem two_2_5 : loses (graph 1 1 2 2 5 0) = true := by decide
private theorem two_2_6 : loses (graph 1 1 2 2 6 0) = true := by decide
private theorem two_2_7 : loses (graph 1 1 2 2 7 0) = true := by decide
private theorem two_2_8 : loses (graph 1 1 2 2 8 0) = true := by decide
private theorem two_2_9 : loses (graph 1 1 2 2 9 0) = true := by decide
private theorem two_2_10 : loses (graph 1 1 2 2 10 0) = true := by decide
private theorem two_2_11 : loses (graph 1 1 2 2 11 0) = true := by decide
private theorem two_2_12 : loses (graph 1 1 2 2 12 0) = true := by decide
private theorem two_2_13 : loses (graph 1 1 2 2 13 0) = true := by decide
private theorem two_2_14 : loses (graph 1 1 2 2 14 0) = true := by decide
private theorem two_2_15 : loses (graph 1 1 2 2 15 0) = true := by decide

theorem two_row_2 : (cases2 2).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_2_1, two_2_2, two_2_3, two_2_4, two_2_5, two_2_6, two_2_7, two_2_8, two_2_9, two_2_10, two_2_11, two_2_12, two_2_13, two_2_14, two_2_15]

private theorem two_3_1 : loses (graph 1 1 2 3 1 0) = true := by decide
private theorem two_3_2 : loses (graph 1 1 2 3 2 0) = true := by decide
private theorem two_3_3 : loses (graph 1 1 2 3 3 0) = true := by decide
private theorem two_3_4 : loses (graph 1 1 2 3 4 0) = true := by decide
private theorem two_3_5 : loses (graph 1 1 2 3 5 0) = true := by decide
private theorem two_3_6 : loses (graph 1 1 2 3 6 0) = true := by decide
private theorem two_3_7 : loses (graph 1 1 2 3 7 0) = true := by decide
private theorem two_3_8 : loses (graph 1 1 2 3 8 0) = true := by decide
private theorem two_3_9 : loses (graph 1 1 2 3 9 0) = true := by decide
private theorem two_3_10 : loses (graph 1 1 2 3 10 0) = true := by decide
private theorem two_3_11 : loses (graph 1 1 2 3 11 0) = true := by decide
private theorem two_3_12 : loses (graph 1 1 2 3 12 0) = true := by decide
private theorem two_3_13 : loses (graph 1 1 2 3 13 0) = true := by decide
private theorem two_3_14 : loses (graph 1 1 2 3 14 0) = true := by decide
private theorem two_3_15 : loses (graph 1 1 2 3 15 0) = true := by decide

theorem two_row_3 : (cases2 3).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_3_1, two_3_2, two_3_3, two_3_4, two_3_5, two_3_6, two_3_7, two_3_8, two_3_9, two_3_10, two_3_11, two_3_12, two_3_13, two_3_14, two_3_15]

private theorem two_4_1 : loses (graph 1 1 2 4 1 0) = true := by decide
private theorem two_4_2 : loses (graph 1 1 2 4 2 0) = true := by decide
private theorem two_4_3 : loses (graph 1 1 2 4 3 0) = true := by decide
private theorem two_4_4 : loses (graph 1 1 2 4 4 0) = true := by decide
private theorem two_4_5 : loses (graph 1 1 2 4 5 0) = true := by decide
private theorem two_4_6 : loses (graph 1 1 2 4 6 0) = true := by decide
private theorem two_4_7 : loses (graph 1 1 2 4 7 0) = true := by decide
private theorem two_4_8 : loses (graph 1 1 2 4 8 0) = true := by decide
private theorem two_4_9 : loses (graph 1 1 2 4 9 0) = true := by decide
private theorem two_4_10 : loses (graph 1 1 2 4 10 0) = true := by decide
private theorem two_4_11 : loses (graph 1 1 2 4 11 0) = true := by decide
private theorem two_4_12 : loses (graph 1 1 2 4 12 0) = true := by decide
private theorem two_4_13 : loses (graph 1 1 2 4 13 0) = true := by decide
private theorem two_4_14 : loses (graph 1 1 2 4 14 0) = true := by decide
private theorem two_4_15 : loses (graph 1 1 2 4 15 0) = true := by decide

theorem two_row_4 : (cases2 4).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_4_1, two_4_2, two_4_3, two_4_4, two_4_5, two_4_6, two_4_7, two_4_8, two_4_9, two_4_10, two_4_11, two_4_12, two_4_13, two_4_14, two_4_15]

private theorem two_5_1 : loses (graph 1 1 2 5 1 0) = true := by decide
private theorem two_5_2 : loses (graph 1 1 2 5 2 0) = true := by decide
private theorem two_5_3 : loses (graph 1 1 2 5 3 0) = true := by decide
private theorem two_5_4 : loses (graph 1 1 2 5 4 0) = true := by decide
private theorem two_5_5 : loses (graph 1 1 2 5 5 0) = true := by decide
private theorem two_5_6 : loses (graph 1 1 2 5 6 0) = true := by decide
private theorem two_5_7 : loses (graph 1 1 2 5 7 0) = true := by decide
private theorem two_5_8 : loses (graph 1 1 2 5 8 0) = true := by decide
private theorem two_5_9 : loses (graph 1 1 2 5 9 0) = true := by decide
private theorem two_5_10 : loses (graph 1 1 2 5 10 0) = true := by decide
private theorem two_5_11 : loses (graph 1 1 2 5 11 0) = true := by decide
private theorem two_5_12 : loses (graph 1 1 2 5 12 0) = true := by decide
private theorem two_5_13 : loses (graph 1 1 2 5 13 0) = true := by decide
private theorem two_5_14 : loses (graph 1 1 2 5 14 0) = true := by decide
private theorem two_5_15 : loses (graph 1 1 2 5 15 0) = true := by decide

theorem two_row_5 : (cases2 5).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_5_1, two_5_2, two_5_3, two_5_4, two_5_5, two_5_6, two_5_7, two_5_8, two_5_9, two_5_10, two_5_11, two_5_12, two_5_13, two_5_14, two_5_15]

private theorem two_6_1 : loses (graph 1 1 2 6 1 0) = true := by decide
private theorem two_6_2 : loses (graph 1 1 2 6 2 0) = true := by decide
private theorem two_6_3 : loses (graph 1 1 2 6 3 0) = true := by decide
private theorem two_6_4 : loses (graph 1 1 2 6 4 0) = true := by decide
private theorem two_6_5 : loses (graph 1 1 2 6 5 0) = true := by decide
private theorem two_6_6 : loses (graph 1 1 2 6 6 0) = true := by decide
private theorem two_6_7 : loses (graph 1 1 2 6 7 0) = true := by decide
private theorem two_6_8 : loses (graph 1 1 2 6 8 0) = true := by decide
private theorem two_6_9 : loses (graph 1 1 2 6 9 0) = true := by decide
private theorem two_6_10 : loses (graph 1 1 2 6 10 0) = true := by decide
private theorem two_6_11 : loses (graph 1 1 2 6 11 0) = true := by decide
private theorem two_6_12 : loses (graph 1 1 2 6 12 0) = true := by decide
private theorem two_6_13 : loses (graph 1 1 2 6 13 0) = true := by decide
private theorem two_6_14 : loses (graph 1 1 2 6 14 0) = true := by decide
private theorem two_6_15 : loses (graph 1 1 2 6 15 0) = true := by decide

theorem two_row_6 : (cases2 6).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_6_1, two_6_2, two_6_3, two_6_4, two_6_5, two_6_6, two_6_7, two_6_8, two_6_9, two_6_10, two_6_11, two_6_12, two_6_13, two_6_14, two_6_15]

private theorem two_7_1 : loses (graph 1 1 2 7 1 0) = true := by decide
private theorem two_7_2 : loses (graph 1 1 2 7 2 0) = true := by decide
private theorem two_7_3 : loses (graph 1 1 2 7 3 0) = true := by decide
private theorem two_7_4 : loses (graph 1 1 2 7 4 0) = true := by decide
private theorem two_7_5 : loses (graph 1 1 2 7 5 0) = true := by decide
private theorem two_7_6 : loses (graph 1 1 2 7 6 0) = true := by decide
private theorem two_7_7 : loses (graph 1 1 2 7 7 0) = true := by decide
private theorem two_7_8 : loses (graph 1 1 2 7 8 0) = true := by decide
private theorem two_7_9 : loses (graph 1 1 2 7 9 0) = true := by decide
private theorem two_7_10 : loses (graph 1 1 2 7 10 0) = true := by decide
private theorem two_7_11 : loses (graph 1 1 2 7 11 0) = true := by decide
private theorem two_7_12 : loses (graph 1 1 2 7 12 0) = true := by decide
private theorem two_7_13 : loses (graph 1 1 2 7 13 0) = true := by decide
private theorem two_7_14 : loses (graph 1 1 2 7 14 0) = true := by decide
private theorem two_7_15 : loses (graph 1 1 2 7 15 0) = true := by decide

theorem two_row_7 : (cases2 7).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_7_1, two_7_2, two_7_3, two_7_4, two_7_5, two_7_6, two_7_7, two_7_8, two_7_9, two_7_10, two_7_11, two_7_12, two_7_13, two_7_14, two_7_15]

private theorem two_8_1 : loses (graph 1 1 2 8 1 0) = true := by decide
private theorem two_8_2 : loses (graph 1 1 2 8 2 0) = true := by decide
private theorem two_8_3 : loses (graph 1 1 2 8 3 0) = true := by decide
private theorem two_8_4 : loses (graph 1 1 2 8 4 0) = true := by decide
private theorem two_8_5 : loses (graph 1 1 2 8 5 0) = true := by decide
private theorem two_8_6 : loses (graph 1 1 2 8 6 0) = true := by decide
private theorem two_8_7 : loses (graph 1 1 2 8 7 0) = true := by decide
private theorem two_8_8 : loses (graph 1 1 2 8 8 0) = true := by decide
private theorem two_8_9 : loses (graph 1 1 2 8 9 0) = true := by decide
private theorem two_8_10 : loses (graph 1 1 2 8 10 0) = true := by decide
private theorem two_8_11 : loses (graph 1 1 2 8 11 0) = true := by decide
private theorem two_8_12 : loses (graph 1 1 2 8 12 0) = true := by decide
private theorem two_8_13 : loses (graph 1 1 2 8 13 0) = true := by decide
private theorem two_8_14 : loses (graph 1 1 2 8 14 0) = true := by decide
private theorem two_8_15 : loses (graph 1 1 2 8 15 0) = true := by decide

theorem two_row_8 : (cases2 8).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_8_1, two_8_2, two_8_3, two_8_4, two_8_5, two_8_6, two_8_7, two_8_8, two_8_9, two_8_10, two_8_11, two_8_12, two_8_13, two_8_14, two_8_15]

private theorem two_9_1 : loses (graph 1 1 2 9 1 0) = true := by decide
private theorem two_9_2 : loses (graph 1 1 2 9 2 0) = true := by decide
private theorem two_9_3 : loses (graph 1 1 2 9 3 0) = true := by decide
private theorem two_9_4 : loses (graph 1 1 2 9 4 0) = true := by decide
private theorem two_9_5 : loses (graph 1 1 2 9 5 0) = true := by decide
private theorem two_9_6 : loses (graph 1 1 2 9 6 0) = true := by decide
private theorem two_9_7 : loses (graph 1 1 2 9 7 0) = true := by decide
private theorem two_9_8 : loses (graph 1 1 2 9 8 0) = true := by decide
private theorem two_9_9 : loses (graph 1 1 2 9 9 0) = true := by decide
private theorem two_9_10 : loses (graph 1 1 2 9 10 0) = true := by decide
private theorem two_9_11 : loses (graph 1 1 2 9 11 0) = true := by decide
private theorem two_9_12 : loses (graph 1 1 2 9 12 0) = true := by decide
private theorem two_9_13 : loses (graph 1 1 2 9 13 0) = true := by decide
private theorem two_9_14 : loses (graph 1 1 2 9 14 0) = true := by decide
private theorem two_9_15 : loses (graph 1 1 2 9 15 0) = true := by decide

theorem two_row_9 : (cases2 9).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_9_1, two_9_2, two_9_3, two_9_4, two_9_5, two_9_6, two_9_7, two_9_8, two_9_9, two_9_10, two_9_11, two_9_12, two_9_13, two_9_14, two_9_15]

private theorem two_10_1 : loses (graph 1 1 2 10 1 0) = true := by decide
private theorem two_10_2 : loses (graph 1 1 2 10 2 0) = true := by decide
private theorem two_10_3 : loses (graph 1 1 2 10 3 0) = true := by decide
private theorem two_10_4 : loses (graph 1 1 2 10 4 0) = true := by decide
private theorem two_10_5 : loses (graph 1 1 2 10 5 0) = true := by decide
private theorem two_10_6 : loses (graph 1 1 2 10 6 0) = true := by decide
private theorem two_10_7 : loses (graph 1 1 2 10 7 0) = true := by decide
private theorem two_10_8 : loses (graph 1 1 2 10 8 0) = true := by decide
private theorem two_10_9 : loses (graph 1 1 2 10 9 0) = true := by decide
private theorem two_10_10 : loses (graph 1 1 2 10 10 0) = true := by decide
private theorem two_10_11 : loses (graph 1 1 2 10 11 0) = true := by decide
private theorem two_10_12 : loses (graph 1 1 2 10 12 0) = true := by decide
private theorem two_10_13 : loses (graph 1 1 2 10 13 0) = true := by decide
private theorem two_10_14 : loses (graph 1 1 2 10 14 0) = true := by decide
private theorem two_10_15 : loses (graph 1 1 2 10 15 0) = true := by decide

theorem two_row_10 : (cases2 10).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_10_1, two_10_2, two_10_3, two_10_4, two_10_5, two_10_6, two_10_7, two_10_8, two_10_9, two_10_10, two_10_11, two_10_12, two_10_13, two_10_14, two_10_15]

private theorem two_11_1 : loses (graph 1 1 2 11 1 0) = true := by decide
private theorem two_11_2 : loses (graph 1 1 2 11 2 0) = true := by decide
private theorem two_11_3 : loses (graph 1 1 2 11 3 0) = true := by decide
private theorem two_11_4 : loses (graph 1 1 2 11 4 0) = true := by decide
private theorem two_11_5 : loses (graph 1 1 2 11 5 0) = true := by decide
private theorem two_11_6 : loses (graph 1 1 2 11 6 0) = true := by decide
private theorem two_11_7 : loses (graph 1 1 2 11 7 0) = true := by decide
private theorem two_11_8 : loses (graph 1 1 2 11 8 0) = true := by decide
private theorem two_11_9 : loses (graph 1 1 2 11 9 0) = true := by decide
private theorem two_11_10 : loses (graph 1 1 2 11 10 0) = true := by decide
private theorem two_11_11 : loses (graph 1 1 2 11 11 0) = true := by decide
private theorem two_11_12 : loses (graph 1 1 2 11 12 0) = true := by decide
private theorem two_11_13 : loses (graph 1 1 2 11 13 0) = true := by decide
private theorem two_11_14 : loses (graph 1 1 2 11 14 0) = true := by decide
private theorem two_11_15 : loses (graph 1 1 2 11 15 0) = true := by decide

theorem two_row_11 : (cases2 11).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_11_1, two_11_2, two_11_3, two_11_4, two_11_5, two_11_6, two_11_7, two_11_8, two_11_9, two_11_10, two_11_11, two_11_12, two_11_13, two_11_14, two_11_15]

private theorem two_12_1 : loses (graph 1 1 2 12 1 0) = true := by decide
private theorem two_12_2 : loses (graph 1 1 2 12 2 0) = true := by decide
private theorem two_12_3 : loses (graph 1 1 2 12 3 0) = true := by decide
private theorem two_12_4 : loses (graph 1 1 2 12 4 0) = true := by decide
private theorem two_12_5 : loses (graph 1 1 2 12 5 0) = true := by decide
private theorem two_12_6 : loses (graph 1 1 2 12 6 0) = true := by decide
private theorem two_12_7 : loses (graph 1 1 2 12 7 0) = true := by decide
private theorem two_12_8 : loses (graph 1 1 2 12 8 0) = true := by decide
private theorem two_12_9 : loses (graph 1 1 2 12 9 0) = true := by decide
private theorem two_12_10 : loses (graph 1 1 2 12 10 0) = true := by decide
private theorem two_12_11 : loses (graph 1 1 2 12 11 0) = true := by decide
private theorem two_12_12 : loses (graph 1 1 2 12 12 0) = true := by decide
private theorem two_12_13 : loses (graph 1 1 2 12 13 0) = true := by decide
private theorem two_12_14 : loses (graph 1 1 2 12 14 0) = true := by decide
private theorem two_12_15 : loses (graph 1 1 2 12 15 0) = true := by decide

theorem two_row_12 : (cases2 12).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_12_1, two_12_2, two_12_3, two_12_4, two_12_5, two_12_6, two_12_7, two_12_8, two_12_9, two_12_10, two_12_11, two_12_12, two_12_13, two_12_14, two_12_15]

private theorem two_13_1 : loses (graph 1 1 2 13 1 0) = true := by decide
private theorem two_13_2 : loses (graph 1 1 2 13 2 0) = true := by decide
private theorem two_13_3 : loses (graph 1 1 2 13 3 0) = true := by decide
private theorem two_13_4 : loses (graph 1 1 2 13 4 0) = true := by decide
private theorem two_13_5 : loses (graph 1 1 2 13 5 0) = true := by decide
private theorem two_13_6 : loses (graph 1 1 2 13 6 0) = true := by decide
private theorem two_13_7 : loses (graph 1 1 2 13 7 0) = true := by decide
private theorem two_13_8 : loses (graph 1 1 2 13 8 0) = true := by decide
private theorem two_13_9 : loses (graph 1 1 2 13 9 0) = true := by decide
private theorem two_13_10 : loses (graph 1 1 2 13 10 0) = true := by decide
private theorem two_13_11 : loses (graph 1 1 2 13 11 0) = true := by decide
private theorem two_13_12 : loses (graph 1 1 2 13 12 0) = true := by decide
private theorem two_13_13 : loses (graph 1 1 2 13 13 0) = true := by decide
private theorem two_13_14 : loses (graph 1 1 2 13 14 0) = true := by decide
private theorem two_13_15 : loses (graph 1 1 2 13 15 0) = true := by decide

theorem two_row_13 : (cases2 13).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_13_1, two_13_2, two_13_3, two_13_4, two_13_5, two_13_6, two_13_7, two_13_8, two_13_9, two_13_10, two_13_11, two_13_12, two_13_13, two_13_14, two_13_15]

private theorem two_14_1 : loses (graph 1 1 2 14 1 0) = true := by decide
private theorem two_14_2 : loses (graph 1 1 2 14 2 0) = true := by decide
private theorem two_14_3 : loses (graph 1 1 2 14 3 0) = true := by decide
private theorem two_14_4 : loses (graph 1 1 2 14 4 0) = true := by decide
private theorem two_14_5 : loses (graph 1 1 2 14 5 0) = true := by decide
private theorem two_14_6 : loses (graph 1 1 2 14 6 0) = true := by decide
private theorem two_14_7 : loses (graph 1 1 2 14 7 0) = true := by decide
private theorem two_14_8 : loses (graph 1 1 2 14 8 0) = true := by decide
private theorem two_14_9 : loses (graph 1 1 2 14 9 0) = true := by decide
private theorem two_14_10 : loses (graph 1 1 2 14 10 0) = true := by decide
private theorem two_14_11 : loses (graph 1 1 2 14 11 0) = true := by decide
private theorem two_14_12 : loses (graph 1 1 2 14 12 0) = true := by decide
private theorem two_14_13 : loses (graph 1 1 2 14 13 0) = true := by decide
private theorem two_14_14 : loses (graph 1 1 2 14 14 0) = true := by decide
private theorem two_14_15 : loses (graph 1 1 2 14 15 0) = true := by decide

theorem two_row_14 : (cases2 14).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_14_1, two_14_2, two_14_3, two_14_4, two_14_5, two_14_6, two_14_7, two_14_8, two_14_9, two_14_10, two_14_11, two_14_12, two_14_13, two_14_14, two_14_15]

private theorem two_15_1 : loses (graph 1 1 2 15 1 0) = true := by decide
private theorem two_15_2 : loses (graph 1 1 2 15 2 0) = true := by decide
private theorem two_15_3 : loses (graph 1 1 2 15 3 0) = true := by decide
private theorem two_15_4 : loses (graph 1 1 2 15 4 0) = true := by decide
private theorem two_15_5 : loses (graph 1 1 2 15 5 0) = true := by decide
private theorem two_15_6 : loses (graph 1 1 2 15 6 0) = true := by decide
private theorem two_15_7 : loses (graph 1 1 2 15 7 0) = true := by decide
private theorem two_15_8 : loses (graph 1 1 2 15 8 0) = true := by decide
private theorem two_15_9 : loses (graph 1 1 2 15 9 0) = true := by decide
private theorem two_15_10 : loses (graph 1 1 2 15 10 0) = true := by decide
private theorem two_15_11 : loses (graph 1 1 2 15 11 0) = true := by decide
private theorem two_15_12 : loses (graph 1 1 2 15 12 0) = true := by decide
private theorem two_15_13 : loses (graph 1 1 2 15 13 0) = true := by decide
private theorem two_15_14 : loses (graph 1 1 2 15 14 0) = true := by decide
private theorem two_15_15 : loses (graph 1 1 2 15 15 0) = true := by decide

theorem two_row_15 : (cases2 15).all loses = true := by
  simp [cases2, masks, List.range, List.range.loop, two_15_1, two_15_2, two_15_3, two_15_4, two_15_5, two_15_6, two_15_7, two_15_8, two_15_9, two_15_10, two_15_11, two_15_12, two_15_13, two_15_14, two_15_15]

theorem two_cases (m : Nat) (hm : m ∈ masks) : (cases2 m).all loses = true := by
  have h : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 ∨ m = 13 ∨ m = 14 ∨ m = 15 := by
    simpa [masks, List.range, List.range.loop] using hm
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact two_row_1
  · exact two_row_2
  · exact two_row_3
  · exact two_row_4
  · exact two_row_5
  · exact two_row_6
  · exact two_row_7
  · exact two_row_8
  · exact two_row_9
  · exact two_row_10
  · exact two_row_11
  · exact two_row_12
  · exact two_row_13
  · exact two_row_14
  · exact two_row_15


theorem loses_excludes (g : Graph) (h : loses g = true) (F : List State) (hc : Closed g F) : F = [] := by
  have hz : iterate g (initial g) 3 = [] := by simpa [loses, List.isEmpty_iff] using h
  apply List.eq_nil_iff_forall_not_mem.mpr
  intro s hs
  have hh := closed_survives g F hc 3 s hs
  rw [hz] at hh
  exact List.not_mem_nil hh

theorem all_one_excluded (g : Graph) (hg : g ∈ cases1) (F : List State) (hc : Closed g F) : F = [] :=
  loses_excludes g (List.all_eq_true.mp one_cases g hg) F hc

theorem all_two_excluded (m : Nat) (hm : m ∈ masks) (g : Graph) (hg : g ∈ cases2 m)
    (F : List State) (hc : Closed g F) : F = [] :=
  loses_excludes g (List.all_eq_true.mp (two_cases m hm) g hg) F hc

#print axioms one_cases
#print axioms all_one_excluded
#print axioms all_two_excluded
end CographThreeAgent2
