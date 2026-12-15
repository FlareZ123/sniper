import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace TournamentParent116Agent33
/-- The quotient is the directed 3-cycle 0→1→2→0. Its first two
children are transitive 3-tournaments; the third has out-masks
(24,1,3,6,14), the anchorless five-vertex example. -/
def quotientOut (i : Nat) : Nat := ([2, 4, 1] : List Nat).getD i 0
def childOut (m v : Nat) : Nat :=
  if m == 2 then ([24, 1, 3, 6, 14] : List Nat).getD v 0
  else ([6, 4, 0] : List Nat).getD v 0

def moduleOf (v : Nat) : Nat := if v < 3 then 0 else if v < 6 then 1 else 2
def localOf (v : Nat) : Nat := if v < 3 then v else if v < 6 then v - 3 else v - 6

def arc (i j : Nat) : Bool :=
  if moduleOf i == moduleOf j then
    Nat.testBit (childOut (moduleOf i) (localOf i)) (localOf j)
  else Nat.testBit (quotientOut (moduleOf i)) (moduleOf j)

def outMask (i : Nat) : Nat :=
  (List.range 11).foldl (fun mask j => if arc i j then mask + 2^j else mask) 0

def expectedOutMasks : List Nat := [62, 60, 56, 2032, 2016, 1984, 1543, 71, 199, 391, 903]
def outMasks : List Nat := (List.range 11).map outMask

theorem exact_substitution_masks : outMasks = expectedOutMasks := by decide

def has (s i : Nat) : Bool := Nat.testBit s i

def size11 (s : Nat) : Nat :=
  (List.range 11).foldl (fun n i => n + if has s i then 1 else 0) 0

def cyclicOn (s i j k : Nat) : Bool :=
  has s i && has s j && has s k &&
    ((arc i j && arc j k && arc k i) || (arc i k && arc k j && arc j i))

def cyclicTripleMasks : List Nat := [73, 137, 265, 521, 1033, 81, 145, 273, 529, 1041, 97, 161, 289, 545, 1057, 74, 138, 266, 522, 1034, 82, 146, 274, 530, 1042, 98, 162, 290, 546, 1058, 76, 140, 268, 524, 1036, 84, 148, 276, 532, 1044, 100, 164, 292, 548, 1060, 704, 1216, 832, 1344]

def formsCycle (i j k : Nat) : Bool :=
  (arc i j && arc j k && arc k i) || (arc i k && arc k j && arc j i)

def allCyclicTripleMasks : List Nat :=
  (List.range 11).flatMap (fun i =>
    (List.range 11).flatMap (fun j =>
      (List.range 11).filterMap (fun k =>
        if i < j && j < k && formsCycle i j k then some (2^i + 2^j + 2^k) else none)))

theorem exact_cyclic_triples : cyclicTripleMasks = allCyclicTripleMasks := by decide


def acyclic (s : Nat) : Bool :=
  !(cyclicTripleMasks.any (fun m => Nat.land s m == m))

def isState (s : Nat) : Bool := size11 s == 3 && acyclic s

def states : List Nat := (List.range 2048).filter isState

def slide (s t : Nat) : Bool :=
  acyclic s && acyclic t &&
    (List.range 11).any (fun x =>
      (List.range 11).any (fun y =>
        has s x && !(has s y) && arc x y &&
          (t == s - 2^x + 2^y)))

def pathEdges : List Nat → Bool
  | [] => true
  | [_] => true
  | x :: y :: rest => slide x y && pathEdges (y :: rest)

def pathValidBool (a b : Nat) (xs : List Nat) : Bool :=
  (xs.head? == some a) && (xs.getLast? == some b) && pathEdges xs

inductive SlideReach : Nat → Nat → Prop where
  | refl (a : Nat) : SlideReach a a
  | step {a b c : Nat} : slide a b = true → SlideReach b c → SlideReach a c

theorem SlideReach.trans {a b c : Nat}
    (hab : SlideReach a b) (hbc : SlideReach b c) : SlideReach a c := by
  induction hab generalizing c with
  | refl => exact hbc
  | step h _ ih => exact .step h (ih hbc)
def expectedStates : List Nat := [7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 67, 69, 70, 88, 104, 112, 131, 133, 134, 152, 168, 176, 193, 194, 196, 200, 208, 224, 259, 261, 262, 280, 296, 304, 321, 322, 324, 328, 336, 352, 385, 386, 388, 392, 400, 416, 448, 515, 517, 518, 536, 552, 560, 577, 578, 580, 584, 592, 608, 641, 642, 644, 648, 656, 672, 769, 770, 772, 776, 784, 800, 896, 1027, 1029, 1030, 1048, 1064, 1072, 1089, 1090, 1092, 1096, 1104, 1120, 1153, 1154, 1156, 1160, 1168, 1184, 1281, 1282, 1284, 1288, 1296, 1312, 1408, 1537, 1538, 1540, 1544, 1552, 1568, 1600, 1664, 1792]
theorem exact_state_enumeration : states = expectedStates := by decide
theorem exact_state_count : states.length = 116 := by rw [exact_state_enumeration]; rfl
def forwardPaths : List (Nat × List Nat) := [
  (7, [7]),
  (11, [7, 11]),
  (13, [7, 13]),
  (14, [7, 14]),
  (19, [7, 19]),
  (21, [7, 21]),
  (22, [7, 22]),
  (25, [7, 13, 25]),
  (26, [7, 14, 26]),
  (28, [7, 14, 28]),
  (35, [7, 35]),
  (37, [7, 37]),
  (38, [7, 38]),
  (41, [7, 13, 41]),
  (42, [7, 14, 42]),
  (44, [7, 14, 44]),
  (49, [7, 21, 49]),
  (50, [7, 22, 50]),
  (52, [7, 22, 52]),
  (56, [7, 14, 28, 56]),
  (67, [7, 11, 67]),
  (69, [7, 13, 69]),
  (70, [7, 14, 70]),
  (88, [7, 14, 28, 56, 88]),
  (104, [7, 14, 28, 56, 104]),
  (112, [7, 14, 28, 56, 112]),
  (131, [7, 11, 131]),
  (133, [7, 13, 133]),
  (134, [7, 14, 134]),
  (152, [7, 14, 28, 56, 152]),
  (168, [7, 14, 28, 56, 168]),
  (176, [7, 14, 28, 56, 176]),
  (193, [7, 14, 28, 56, 112, 224, 448, 193]),
  (194, [7, 14, 28, 56, 112, 224, 448, 194]),
  (196, [7, 14, 28, 56, 112, 224, 448, 196]),
  (200, [7, 14, 28, 56, 104, 200]),
  (208, [7, 14, 28, 56, 112, 208]),
  (224, [7, 14, 28, 56, 112, 224]),
  (259, [7, 11, 259]),
  (261, [7, 13, 261]),
  (262, [7, 14, 262]),
  (280, [7, 14, 28, 56, 280]),
  (296, [7, 14, 28, 56, 296]),
  (304, [7, 14, 28, 56, 304]),
  (321, [7, 14, 28, 56, 112, 224, 448, 321]),
  (322, [7, 14, 28, 56, 112, 224, 448, 322]),
  (324, [7, 14, 28, 56, 112, 224, 448, 324]),
  (328, [7, 14, 28, 56, 104, 328]),
  (336, [7, 14, 28, 56, 112, 336]),
  (352, [7, 14, 28, 56, 112, 352]),
  (385, [7, 14, 28, 56, 112, 224, 448, 385]),
  (386, [7, 14, 28, 56, 112, 224, 448, 386]),
  (388, [7, 14, 28, 56, 112, 224, 448, 388]),
  (392, [7, 14, 28, 56, 168, 392]),
  (400, [7, 14, 28, 56, 176, 400]),
  (416, [7, 14, 28, 56, 176, 416]),
  (448, [7, 14, 28, 56, 112, 224, 448]),
  (515, [7, 11, 515]),
  (517, [7, 13, 517]),
  (518, [7, 14, 518]),
  (536, [7, 14, 28, 56, 536]),
  (552, [7, 14, 28, 56, 552]),
  (560, [7, 14, 28, 56, 560]),
  (577, [7, 14, 28, 56, 112, 608, 1600, 577]),
  (578, [7, 14, 28, 56, 112, 608, 1600, 578]),
  (580, [7, 14, 28, 56, 112, 608, 1600, 580]),
  (584, [7, 14, 28, 56, 104, 584]),
  (592, [7, 14, 28, 56, 112, 592]),
  (608, [7, 14, 28, 56, 112, 608]),
  (641, [7, 14, 28, 56, 176, 416, 896, 641]),
  (642, [7, 14, 28, 56, 176, 416, 896, 642]),
  (644, [7, 14, 28, 56, 176, 416, 896, 644]),
  (648, [7, 14, 28, 56, 168, 648]),
  (656, [7, 14, 28, 56, 176, 656]),
  (672, [7, 14, 28, 56, 176, 672]),
  (769, [7, 14, 28, 56, 176, 416, 896, 769]),
  (770, [7, 14, 28, 56, 176, 416, 896, 770]),
  (772, [7, 14, 28, 56, 176, 416, 896, 772]),
  (776, [7, 14, 28, 56, 296, 776]),
  (784, [7, 14, 28, 56, 304, 784]),
  (800, [7, 14, 28, 56, 304, 800]),
  (896, [7, 14, 28, 56, 176, 416, 896]),
  (1027, [7, 11, 1027]),
  (1029, [7, 13, 1029]),
  (1030, [7, 14, 1030]),
  (1048, [7, 14, 28, 56, 1048]),
  (1064, [7, 14, 28, 56, 1064]),
  (1072, [7, 14, 28, 56, 1072]),
  (1089, [7, 14, 28, 56, 112, 608, 1600, 1089]),
  (1090, [7, 14, 28, 56, 112, 608, 1600, 1090]),
  (1092, [7, 14, 28, 56, 112, 608, 1600, 1092]),
  (1096, [7, 14, 28, 56, 104, 1096]),
  (1104, [7, 14, 28, 56, 112, 1104]),
  (1120, [7, 14, 28, 56, 112, 1120]),
  (1153, [7, 14, 28, 56, 176, 416, 1408, 1153]),
  (1154, [7, 14, 28, 56, 176, 416, 1408, 1154]),
  (1156, [7, 14, 28, 56, 176, 416, 1408, 1156]),
  (1160, [7, 14, 28, 56, 168, 1160]),
  (1168, [7, 14, 28, 56, 176, 1168]),
  (1184, [7, 14, 28, 56, 176, 1184]),
  (1281, [7, 14, 28, 56, 176, 416, 1408, 1281]),
  (1282, [7, 14, 28, 56, 176, 416, 1408, 1282]),
  (1284, [7, 14, 28, 56, 176, 416, 1408, 1284]),
  (1288, [7, 14, 28, 56, 296, 1288]),
  (1296, [7, 14, 28, 56, 304, 1296]),
  (1312, [7, 14, 28, 56, 304, 1312]),
  (1408, [7, 14, 28, 56, 176, 416, 1408]),
  (1537, [7, 14, 28, 56, 112, 608, 1600, 1537]),
  (1538, [7, 14, 28, 56, 112, 608, 1600, 1538]),
  (1540, [7, 14, 28, 56, 112, 608, 1600, 1540]),
  (1544, [7, 14, 28, 56, 552, 1544]),
  (1552, [7, 14, 28, 56, 560, 1552]),
  (1568, [7, 14, 28, 56, 560, 1568]),
  (1600, [7, 14, 28, 56, 112, 608, 1600]),
  (1664, [7, 14, 28, 56, 176, 672, 1664]),
  (1792, [7, 14, 28, 56, 304, 800, 1792])
]
def toRootPaths : List (Nat × List Nat) := [
  (7, [7]),
  (11, [11, 67, 7]),
  (13, [13, 69, 7]),
  (14, [14, 70, 7]),
  (19, [19, 67, 7]),
  (21, [21, 69, 7]),
  (22, [22, 70, 7]),
  (25, [25, 56, 88, 200, 448, 193, 67, 7]),
  (26, [26, 56, 88, 200, 448, 193, 67, 7]),
  (28, [28, 56, 88, 200, 448, 193, 67, 7]),
  (35, [35, 67, 7]),
  (37, [37, 69, 7]),
  (38, [38, 70, 7]),
  (41, [41, 56, 88, 200, 448, 193, 67, 7]),
  (42, [42, 56, 88, 200, 448, 193, 67, 7]),
  (44, [44, 56, 88, 200, 448, 193, 67, 7]),
  (49, [49, 56, 88, 200, 448, 193, 67, 7]),
  (50, [50, 56, 88, 200, 448, 193, 67, 7]),
  (52, [52, 56, 88, 200, 448, 193, 67, 7]),
  (56, [56, 88, 200, 448, 193, 67, 7]),
  (67, [67, 7]),
  (69, [69, 7]),
  (70, [70, 7]),
  (88, [88, 200, 448, 193, 67, 7]),
  (104, [104, 200, 448, 193, 67, 7]),
  (112, [112, 208, 448, 193, 67, 7]),
  (131, [131, 7]),
  (133, [133, 7]),
  (134, [134, 7]),
  (152, [152, 200, 448, 193, 67, 7]),
  (168, [168, 200, 448, 193, 67, 7]),
  (176, [176, 208, 448, 193, 67, 7]),
  (193, [193, 67, 7]),
  (194, [194, 67, 7]),
  (196, [196, 69, 7]),
  (200, [200, 448, 193, 67, 7]),
  (208, [208, 448, 193, 67, 7]),
  (224, [224, 448, 193, 67, 7]),
  (259, [259, 7]),
  (261, [261, 7]),
  (262, [262, 7]),
  (280, [280, 328, 448, 193, 67, 7]),
  (296, [296, 328, 448, 193, 67, 7]),
  (304, [304, 336, 448, 193, 67, 7]),
  (321, [321, 67, 7]),
  (322, [322, 67, 7]),
  (324, [324, 69, 7]),
  (328, [328, 448, 193, 67, 7]),
  (336, [336, 448, 193, 67, 7]),
  (352, [352, 448, 193, 67, 7]),
  (385, [385, 131, 7]),
  (386, [386, 131, 7]),
  (388, [388, 133, 7]),
  (392, [392, 448, 193, 67, 7]),
  (400, [400, 448, 193, 67, 7]),
  (416, [416, 448, 193, 67, 7]),
  (448, [448, 193, 67, 7]),
  (515, [515, 7]),
  (517, [517, 7]),
  (518, [518, 7]),
  (536, [536, 584, 1600, 577, 67, 7]),
  (552, [552, 584, 1600, 577, 67, 7]),
  (560, [560, 592, 1600, 577, 67, 7]),
  (577, [577, 67, 7]),
  (578, [578, 67, 7]),
  (580, [580, 69, 7]),
  (584, [584, 1600, 577, 67, 7]),
  (592, [592, 1600, 577, 67, 7]),
  (608, [608, 1600, 577, 67, 7]),
  (641, [641, 131, 7]),
  (642, [642, 131, 7]),
  (644, [644, 133, 7]),
  (648, [648, 896, 385, 131, 7]),
  (656, [656, 896, 385, 131, 7]),
  (672, [672, 896, 385, 131, 7]),
  (769, [769, 259, 7]),
  (770, [770, 259, 7]),
  (772, [772, 261, 7]),
  (776, [776, 896, 385, 131, 7]),
  (784, [784, 896, 385, 131, 7]),
  (800, [800, 896, 385, 131, 7]),
  (896, [896, 385, 131, 7]),
  (1027, [1027, 7]),
  (1029, [1029, 7]),
  (1030, [1030, 7]),
  (1048, [1048, 1096, 1600, 577, 67, 7]),
  (1064, [1064, 1096, 1600, 577, 67, 7]),
  (1072, [1072, 1104, 1600, 577, 67, 7]),
  (1089, [1089, 67, 7]),
  (1090, [1090, 67, 7]),
  (1092, [1092, 69, 7]),
  (1096, [1096, 1600, 577, 67, 7]),
  (1104, [1104, 1600, 577, 67, 7]),
  (1120, [1120, 1600, 577, 67, 7]),
  (1153, [1153, 131, 7]),
  (1154, [1154, 131, 7]),
  (1156, [1156, 133, 7]),
  (1160, [1160, 1408, 385, 131, 7]),
  (1168, [1168, 1408, 385, 131, 7]),
  (1184, [1184, 1408, 385, 131, 7]),
  (1281, [1281, 259, 7]),
  (1282, [1282, 259, 7]),
  (1284, [1284, 261, 7]),
  (1288, [1288, 1408, 385, 131, 7]),
  (1296, [1296, 1408, 385, 131, 7]),
  (1312, [1312, 1408, 385, 131, 7]),
  (1408, [1408, 385, 131, 7]),
  (1537, [1537, 515, 7]),
  (1538, [1538, 515, 7]),
  (1540, [1540, 517, 7]),
  (1544, [1544, 1600, 577, 67, 7]),
  (1552, [1552, 1600, 577, 67, 7]),
  (1568, [1568, 1600, 577, 67, 7]),
  (1600, [1600, 577, 67, 7]),
  (1664, [1664, 641, 131, 7]),
  (1792, [1792, 769, 259, 7])
]
def forwardWitness (s : Nat) : Bool :=
  forwardPaths.any (fun p => (p.1 == s) && pathValidBool 7 s p.2)

def toRootWitness (s : Nat) : Bool :=
  toRootPaths.any (fun p => (p.1 == s) && pathValidBool s 7 p.2)

theorem forward_paths_complete :
    ∀ s ∈ states, forwardWitness s = true := by decide

theorem paths_to_root_complete :
    ∀ s ∈ states, toRootWitness s = true := by decide

theorem pathEdges_reach (xs : List Nat) (hxs : pathEdges xs = true) :
    ∀ a b, xs.head? = some a → xs.getLast? = some b → SlideReach a b := by
  intro a b
  induction xs generalizing a b with
  | nil => simp
  | cons x xt ih =>
    cases xt with
    | nil =>
      intro hhead hlast
      simp at hhead hlast
      cases hhead
      cases hlast
      exact .refl x
    | cons y rest =>
      have hp : slide x y = true ∧ pathEdges (y :: rest) = true := by
        simpa [pathEdges] using hxs
      intro hhead hlast
      have hxa : x = a := by simpa using hhead
      subst a
      have htail : SlideReach y b := ih hp.2 y b rfl (by simpa [List.getLast?_cons_cons] using hlast)
      exact .step hp.1 htail

theorem forward_reaches : ∀ s ∈ states, SlideReach 7 s := by
  intro s hs
  have hw := forward_paths_complete s hs
  unfold forwardWitness at hw
  have hex := List.any_eq_true.mp hw
  obtain ⟨p, hp, hv⟩ := hex
  cases p with
  | mk t path =>
    have hv' : t = s ∧ pathValidBool 7 s path = true := by simpa using hv
    rcases hv' with ⟨ht, hpath⟩
    subst t
    have hparts : (path.head? = some 7 ∧ path.getLast? = some s) ∧ pathEdges path = true := by
      simpa [pathValidBool] using hpath
    rcases hparts with ⟨⟨hhead, hlast⟩, hedges⟩
    exact pathEdges_reach path hedges 7 s hhead hlast

theorem reaches_root : ∀ s ∈ states, SlideReach s 7 := by
  intro s hs
  have hw := paths_to_root_complete s hs
  unfold toRootWitness at hw
  have hex := List.any_eq_true.mp hw
  obtain ⟨p, hp, hv⟩ := hex
  cases p with
  | mk t path =>
    have hv' : t = s ∧ pathValidBool s 7 path = true := by simpa using hv
    rcases hv' with ⟨ht, hpath⟩
    subst t
    have hparts : (path.head? = some s ∧ path.getLast? = some 7) ∧ pathEdges path = true := by
      simpa [pathValidBool] using hpath
    rcases hparts with ⟨⟨hhead, hlast⟩, hedges⟩
    exact pathEdges_reach path hedges s 7 hhead hlast

/-- The literal fixed-size tournament-slide graph on the 116 states is strongly connected. -/
theorem parent_graph_strongly_connected :
    ∀ a ∈ states, ∀ b ∈ states, SlideReach a b := by
  intro a ha b hb
  exact (reaches_root a ha).trans (forward_reaches b hb)

#print axioms exact_substitution_masks
#print axioms exact_cyclic_triples
#print axioms exact_state_enumeration
#print axioms exact_state_count
#print axioms forward_paths_complete
#print axioms paths_to_root_complete
#print axioms SlideReach.trans
#print axioms pathEdges_reach
#print axioms forward_reaches
#print axioms reaches_root
#print axioms parent_graph_strongly_connected

end TournamentParent116Agent33
