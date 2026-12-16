import Std
namespace SagesGeometry69
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Literal labels 1..5, padding sentinel 0 (native labels 0..4, sentinel -1).
def words (alphabet : List Nat) (n : Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (words alphabet n).map (a::·)
def literalSeats : List (List Nat) := (words [1,2,3,4,5] 5).filter fun w => decide w.Nodup
def literalViews : List (List Nat) := (words [0,1,2,3,4,5] 3).filter fun w =>
  match w with
  | [a,b,c] => b != 0 && a != b && b != c && a != c
  | _ => false
def tripleViews (s : List Nat) : List (List Nat) :=
  (List.range 5).map fun i => (((0::s)++[0]).drop i).take 3
def literalIDs := literalSeats.map fun s => (tripleViews s).map fun v => literalViews.idxOf v

-- Tables printed by anchor69_data.py, checked against literal enumeration.
def nativeSeats : List (List Nat) := [
  [0,21,42,63,80],
  [0,21,43,67,96],
  [0,22,46,79,64],
  [0,22,47,83,92],
  [0,23,50,95,60],
  [0,23,51,99,76],
  [1,25,58,47,80],
  [1,25,59,51,96],
  [1,26,62,75,48],
  [1,26,63,82,88],
  [1,27,66,91,44],
  [1,27,67,98,72],
  [2,29,74,43,64],
  [2,29,75,50,92],
  [2,30,78,59,48],
  [2,30,79,66,88],
  [2,31,82,90,40],
  [2,31,83,94,56],
  [3,33,90,42,60],
  [3,33,91,46,76],
  [3,34,94,58,44],
  [3,34,95,62,72],
  [3,35,98,74,40],
  [3,35,99,78,56],
  [4,37,26,63,80],
  [4,37,27,67,96],
  [4,38,30,79,64],
  [4,38,31,83,92],
  [4,39,34,95,60],
  [4,39,35,99,76],
  [5,41,54,31,80],
  [5,41,55,35,96],
  [5,42,61,71,32],
  [5,42,63,81,84],
  [5,43,65,87,28],
  [5,43,67,97,68],
  [6,45,70,27,64],
  [6,45,71,34,92],
  [6,46,77,55,32],
  [6,46,79,65,84],
  [6,47,81,86,24],
  [6,47,83,93,52],
  [7,49,86,26,60],
  [7,49,87,30,76],
  [7,50,93,54,28],
  [7,50,95,61,68],
  [7,51,97,70,24],
  [7,51,99,77,52],
  [8,53,22,47,80],
  [8,53,23,51,96],
  [8,54,29,75,48],
  [8,54,31,82,88],
  [8,55,33,91,44],
  [8,55,35,98,72],
  [9,57,38,31,80],
  [9,57,39,35,96],
  [9,58,45,71,32],
  [9,58,47,81,84],
  [9,59,49,87,28],
  [9,59,51,97,68],
  [10,61,69,23,48],
  [10,61,71,33,88],
  [10,62,73,39,32],
  [10,62,75,49,84],
  [10,63,81,85,20],
  [10,63,82,89,36],
  [11,65,85,22,44],
  [11,65,87,29,72],
  [11,66,89,38,28],
  [11,66,91,45,68],
  [11,67,97,69,20],
  [11,67,98,73,36],
  [12,69,21,43,64],
  [12,69,23,50,92],
  [12,70,25,59,48],
  [12,70,27,66,88],
  [12,71,33,90,40],
  [12,71,34,94,56],
  [13,73,37,27,64],
  [13,73,39,34,92],
  [13,74,41,55,32],
  [13,74,43,65,84],
  [13,75,49,86,24],
  [13,75,50,93,52],
  [14,77,53,23,48],
  [14,77,55,33,88],
  [14,78,57,39,32],
  [14,78,59,49,84],
  [14,79,65,85,20],
  [14,79,66,89,36],
  [15,81,85,21,40],
  [15,81,86,25,56],
  [15,82,89,37,24],
  [15,82,90,41,52],
  [15,83,93,53,20],
  [15,83,94,57,36],
  [16,85,21,42,60],
  [16,85,22,46,76],
  [16,86,25,58,44],
  [16,86,26,62,72],
  [16,87,29,74,40],
  [16,87,30,78,56],
  [17,89,37,26,60],
  [17,89,38,30,76],
  [17,90,41,54,28],
  [17,90,42,61,68],
  [17,91,45,70,24],
  [17,91,46,77,52],
  [18,93,53,22,44],
  [18,93,54,29,72],
  [18,94,57,38,28],
  [18,94,58,45,68],
  [18,95,61,69,20],
  [18,95,62,73,36],
  [19,97,69,21,40],
  [19,97,70,25,56],
  [19,98,73,37,24],
  [19,98,74,41,52],
  [19,99,77,53,20],
  [19,99,78,57,36]
]
def nativeViewActions : List (List Nat) := [
  [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99],
  [1,0,2,3,8,9,10,11,4,5,6,7,12,14,13,15,16,18,17,19,24,25,26,27,20,21,22,23,28,30,29,31,32,34,33,35,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,68,70,69,71,76,77,78,79,72,73,74,75,80,81,83,82,84,86,85,87,92,93,94,95,88,89,90,91,96,97,99,98],
  [44,60,28,96,72,56,20,88,76,40,24,92,68,36,52,84,80,48,64,32,6,58,22,91,10,42,26,95,2,38,54,87,19,51,67,35,13,62,29,98,9,78,25,94,0,69,53,85,17,82,66,33,14,46,30,99,5,74,21,90,1,70,37,86,18,83,50,34,12,45,61,97,4,73,57,89,8,77,41,93,16,81,49,65,15,47,63,31,7,75,59,23,11,79,43,27,3,71,39,55],
  [60,44,28,96,76,40,24,92,72,56,20,88,68,52,36,84,80,64,48,32,10,42,26,95,6,58,22,91,2,54,38,87,19,67,51,35,14,46,30,99,5,74,21,90,1,70,37,86,18,83,50,34,13,62,29,98,9,78,25,94,0,69,53,85,17,82,66,33,12,61,45,97,8,77,41,93,4,73,57,89,16,81,65,49,15,63,47,31,11,79,43,27,7,75,59,23,3,71,55,39]
]
def nativeSeatActions : List (List Nat) := [
  [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119],
  [6,7,8,9,10,11,0,1,2,3,4,5,14,15,12,13,17,16,20,21,18,19,23,22,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,74,75,72,73,77,76,84,85,86,87,88,89,78,79,80,81,82,83,91,90,94,95,92,93,98,99,96,97,101,100,108,109,110,111,112,113,102,103,104,105,106,107,115,114,118,119,116,117],
  [98,20,108,66,10,52,96,18,102,42,4,28,110,68,104,44,58,34,7,49,1,25,55,31,99,21,109,67,11,53,101,23,115,91,17,77,112,70,118,94,64,88,9,51,15,75,61,85,97,19,103,43,5,29,100,22,114,90,16,76,106,46,116,92,40,82,3,27,13,73,37,79,111,69,105,45,59,35,113,71,119,95,65,89,107,47,117,93,41,83,57,33,63,87,39,81,6,48,0,24,54,30,8,50,14,74,60,84,2,26,12,72,36,78,56,32,62,86,38,80],
  [96,18,102,42,4,28,98,20,108,66,10,52,104,44,110,68,34,58,1,25,7,49,31,55,97,19,103,43,5,29,100,22,114,90,16,76,106,46,116,92,40,82,3,27,13,73,37,79,99,21,109,67,11,53,101,23,115,91,17,77,112,70,118,94,64,88,9,51,15,75,61,85,105,45,111,69,35,59,107,47,117,93,41,83,113,71,119,95,65,89,33,57,39,81,63,87,0,24,6,48,30,54,2,26,12,72,36,78,8,50,14,74,60,84,32,56,38,80,62,86]
]

theorem literal_seat_count : literalSeats.length = 120 := by decide
theorem literal_view_count : literalViews.length = 100 := by decide
theorem native_literal_geometry : nativeSeats = literalIDs := by decide

abbrev Seat := Fin 120
abbrev View := Fin 100
abbrev Color := Fin 3
abbrev Rule := View → Color
abbrev Hist := Color → Nat
abbrev G := Fin 4

def views (s : Seat) : List View := nativeSeats[s.val]!.map (fun n => Fin.ofNat 100 n)
def endpoints (s : Seat) : List View := (views s).take 1 ++ (views s).drop 4
def interiors (s : Seat) : List View := ((views s).drop 1).take 3
def gv (g : G) (v : View) : View := Fin.ofNat 100 nativeViewActions[g.val]![v.val]!
def gs (g : G) (s : Seat) : Seat := Fin.ofNat 120 nativeSeatActions[g.val]![s.val]!
def marked (v : View) : Bool := v.val == 22 || v.val == 26

theorem native_mark_ids : literalViews.idxOf [1,2,4] = 22 ∧ literalViews.idxOf [1,3,4] = 26 := by decide
theorem seat_action_inverse : ∀ (g : G) (s : Seat), gs g (gs g s) = s := by decide
theorem view_action_inverse : ∀ (g : G) (v : View), gv g (gv g v) = v := by decide
theorem full_action : ∀ (g : G) (s : Seat), (views (gs g s)).Perm ((views s).map (gv g)) := by decide
theorem endpoint_action : ∀ (g : G) (s : Seat), (endpoints (gs g s)).Perm ((endpoints s).map (gv g)) := by decide
theorem interior_action : ∀ (g : G) (s : Seat), (interiors (gs g s)).Perm ((interiors s).map (gv g)) := by decide
theorem mark_action : ∀ (g : G) (v : View), marked (gv g v) = marked v := by decide

def hist (f : Rule) (vs : List View) : Hist := fun c => (vs.map f).count c
def H (f : Rule) (s : Seat) : Hist := hist f (views s)
def Valid (f : Rule) : Prop := ∀ s t : Seat, s ≠ t → (∃ j, j ∈ views s ∧ j ∈ views t) → H f s ≠ H f t
def Constant (f : Rule) (j : View) : Prop := ∀ s t : Seat, j ∈ interiors s → j ∈ interiors t → hist f (endpoints s) = hist f (endpoints t)
def IsInterior (j : View) : Prop := ∃ s : Seat, j ∈ interiors s
def ExactMask18 (f : Rule) : Prop := ∀ j : View, IsInterior j → (Constant f j ↔ marked j = true)
def pull (g : G) (f : Rule) : Rule := f ∘ gv g

theorem hist_transport (f : Rule) (g : G) (a b : List View)
    (h : b.Perm (a.map (gv g))) : hist (pull g f) a = hist f b := by
  funext c
  have hc := (h.map f).count_eq c
  simpa [hist,pull,List.map_map] using hc.symm

theorem valid_transport (f : Rule) (g : G) (h : Valid f) : Valid (pull g f) := by
  intro s t hst hshare he
  have hn : gs g s ≠ gs g t := by
    intro eq
    apply hst
    have e := congrArg (gs g) eq
    simpa only [seat_action_inverse] using e
  obtain ⟨j,hs,ht⟩ := hshare
  have hs' : gv g j ∈ views (gs g s) := (full_action g s).mem_iff.mpr (List.mem_map.mpr ⟨j,hs,rfl⟩)
  have ht' : gv g j ∈ views (gs g t) := (full_action g t).mem_iff.mpr (List.mem_map.mpr ⟨j,ht,rfl⟩)
  apply h (gs g s) (gs g t) hn ⟨gv g j,hs',ht'⟩
  simpa only [H,hist_transport f g _ _ (full_action g s),hist_transport f g _ _ (full_action g t)] using he

theorem constant_transport_forward (f : Rule) (g : G) (j : View)
    (h : Constant f (gv g j)) : Constant (pull g f) j := by
  intro s t hs ht
  have hs' : gv g j ∈ interiors (gs g s) := (interior_action g s).mem_iff.mpr (List.mem_map.mpr ⟨j,hs,rfl⟩)
  have ht' : gv g j ∈ interiors (gs g t) := (interior_action g t).mem_iff.mpr (List.mem_map.mpr ⟨j,ht,rfl⟩)
  rw [hist_transport f g _ _ (endpoint_action g s),hist_transport f g _ _ (endpoint_action g t)]
  exact h _ _ hs' ht'

theorem pull_inverse (f : Rule) (g : G) : pull g (pull g f) = f := by
  funext v
  simp [pull,view_action_inverse]

theorem constant_transport (f : Rule) (g : G) (j : View) : Constant (pull g f) j ↔ Constant f (gv g j) := by
  constructor
  · intro h
    have h' : Constant (pull g f) (gv g (gv g j)) := by simpa only [view_action_inverse] using h
    have r := constant_transport_forward (pull g f) g (gv g j) h'
    simpa only [pull_inverse] using r
  · exact constant_transport_forward f g j

theorem exact_mask_transport (f : Rule) (g : G) (h : ExactMask18 f) : ExactMask18 (pull g f) := by
  intro j hj
  obtain ⟨s,hs⟩ := hj
  have hs' : gv g j ∈ interiors (gs g s) := (interior_action g s).mem_iff.mpr (List.mem_map.mpr ⟨j,hs,rfl⟩)
  rw [constant_transport]
  simpa only [mark_action] using h (gv g j) ⟨gs g s,hs'⟩

#print axioms native_literal_geometry
#print axioms full_action
#print axioms valid_transport
#print axioms exact_mask_transport
end SagesGeometry69
