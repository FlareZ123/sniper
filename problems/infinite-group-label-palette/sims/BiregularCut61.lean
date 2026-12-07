import Std

set_option maxHeartbeats 4000000
/-
The literal simple (8,2)-biregular graph has A vertices h,u_i,v_i
(i=0,1,2,3), and B vertices (i,j), j=0,...,8. The endpoints of
(i,0) are h,u_i, of (i,1) h,v_i, and of (i,2..8) u_i,v_i.
A Boolean coloring of the incidence edges is c i j false/true.
The two endpoint incidence lists below are exact for this graph.
-/
namespace BiregularCut61

abbrev Color := Nat -> Nat -> Bool -> Bool

def bit (c : Color) (i j : Nat) (side : Bool) : Nat :=
  if c i j side then 1 else 0

def bdeg (c : Color) (i j : Nat) : Nat :=
  bit c i j false + bit c i j true

def udeg (c : Color) (i : Nat) : Nat :=
  bit c i 0 true + bit c i 2 false + bit c i 3 false +
  bit c i 4 false + bit c i 5 false + bit c i 6 false +
  bit c i 7 false + bit c i 8 false

def vdeg (c : Color) (i : Nat) : Nat :=
  bit c i 1 true + bit c i 2 true + bit c i 3 true +
  bit c i 4 true + bit c i 5 true + bit c i 6 true +
  bit c i 7 true + bit c i 8 true

def hpart (c : Color) (i : Nat) : Nat := bit c i 0 false + bit c i 1 false

def hdeg (c : Color) : Nat := hpart c 0 + hpart c 1 + hpart c 2 + hpart c 3

def lobetotal (c : Color) (i : Nat) : Nat :=
  bdeg c i 0 + bdeg c i 1 + bdeg c i 2 + bdeg c i 3 +
  bdeg c i 4 + bdeg c i 5 + bdeg c i 6 + bdeg c i 7 + bdeg c i 8

def leftdeg (c : Color) (i j : Nat) : Nat :=
  if j < 2 then hdeg c else udeg c i

def rightdeg (c : Color) (i j : Nat) : Nat :=
  if j = 0 then udeg c i else vdeg c i

def sep (x y : Nat) : Prop := x % 2 != y % 2 /\ x % 3 != y % 3

def Good (c : Color) : Prop :=
  forall i : Nat, i < 4 -> forall j : Nat, j < 9 ->
    sep (leftdeg c i j) (bdeg c i j) /\ sep (rightdeg c i j) (bdeg c i j)

theorem bit_le (c : Color) (i j : Nat) (s : Bool) : bit c i j s <= 1 := by
  unfold bit; split <;> omega

theorem bdeg_le (c : Color) (i j : Nat) : bdeg c i j <= 2 := by
  have h0 := bit_le c i j false
  have h1 := bit_le c i j true
  unfold bdeg; omega

theorem hpart_le (c : Color) (i : Nat) : hpart c i <= 2 := by
  have h0 := bit_le c i 0 false
  have h1 := bit_le c i 1 false
  unfold hpart; omega

theorem lobe_handshake (c : Color) (i : Nat) :
    udeg c i + vdeg c i + hpart c i = lobetotal c i := by
  unfold udeg vdeg hpart lobetotal bdeg; omega

theorem same_shore_parity (c : Color) (h : Good c) (i : Nat) (hi : i < 4) :
    udeg c i % 2 = hdeg c % 2 /\ vdeg c i % 2 = hdeg c % 2 /\
    (forall j : Nat, j < 9 -> bdeg c i j % 2 + hdeg c % 2 = 1) := by
  have p0 := h i hi 0 (by decide)
  have p1 := h i hi 1 (by decide)
  simp [leftdeg, rightdeg, sep] at p0 p1
  have hu : udeg c i % 2 = hdeg c % 2 := by omega
  have hv : vdeg c i % 2 = hdeg c % 2 := by omega
  refine ⟨hu, hv, ?_⟩
  intro j hj
  have pj := h i hi j hj
  by_cases hsmall : j < 2
  · simp [leftdeg, hsmall, sep] at pj
    omega
  · simp [leftdeg, hsmall, sep] at pj
    omega

theorem lobe_parity (c : Color) (h : Good c) (i : Nat) (hi : i < 4) :
    hpart c i % 2 + hdeg c % 2 = 1 := by
  obtain ⟨hu, hv, hb⟩ := same_shore_parity c h i hi
  have b0 := hb 0 (by decide)
  have b1 := hb 1 (by decide)
  have b2 := hb 2 (by decide)
  have b3 := hb 3 (by decide)
  have b4 := hb 4 (by decide)
  have b5 := hb 5 (by decide)
  have b6 := hb 6 (by decide)
  have b7 := hb 7 (by decide)
  have b8 := hb 8 (by decide)
  have bal := lobe_handshake c i
  unfold lobetotal at bal
  omega

theorem forced_hub (c : Color) (h : Good c) : hdeg c = 4 := by
  have p0 := lobe_parity c h 0 (by decide)
  have p1 := lobe_parity c h 1 (by decide)
  have p2 := lobe_parity c h 2 (by decide)
  have p3 := lobe_parity c h 3 (by decide)
  have sum : hdeg c = hpart c 0 + hpart c 1 + hpart c 2 + hpart c 3 := rfl
  have even : hdeg c % 2 = 0 := by omega
  have b0 := hpart_le c 0
  have b1 := hpart_le c 1
  have b2 := hpart_le c 2
  have b3 := hpart_le c 3
  omega

theorem no_robust_binary (c : Color) : Not (Good c) := by
  intro h
  have hub := forced_hub c h
  have p := same_shore_parity c h 0 (by decide)
  have b := p.2.2 0 (by decide)
  have bd := bdeg_le c 0 0
  have bval : bdeg c 0 0 = 1 := by omega
  have bad := (h 0 (by decide) 0 (by decide)).1.2
  simp [leftdeg, hub, bval] at bad

-- Degree and simple-incidence correspondence, and explicit modular witnesses.
def aleft (i j : Nat) : Nat := if j < 2 then 0 else 2*i+1
def aright (i j : Nat) : Nat := if j = 0 then 2*i+1 else 2*i+2

def bedges : List (Nat × Nat) := (List.range 4).flatMap (fun i =>
  (List.range 9).flatMap (fun j => [(aleft i j, 9*i+j), (aright i j, 9*i+j)]))

theorem literal_graph_counts :
    bedges.length = 72 /\ bedges.Nodup /\
    (forall a : Fin 9, (bedges.filter (fun e => e.1 == a.val)).length = 8) /\
    (forall b : Fin 36, (bedges.filter (fun e => e.2 == b.val)).length = 2) := by decide

def p2color : Color := fun _ j side => if j = 0 then !side else side

def p3color : Color := fun i j side =>
  if j < 2 then (i == 0) && !side else
  if j = 2 || j = 3 then !side else
  if j = 4 || j = 5 then side else false

theorem p2_witness : forall (i : Fin 4) (j : Fin 9),
    leftdeg p2color i.val j.val % 2 != bdeg p2color i.val j.val % 2 /\
    rightdeg p2color i.val j.val % 2 != bdeg p2color i.val j.val % 2 := by decide

theorem p3_witness : forall (i : Fin 4) (j : Fin 9),
    leftdeg p3color i.val j.val % 3 != bdeg p3color i.val j.val % 3 /\
    rightdeg p3color i.val j.val % 3 != bdeg p3color i.val j.val % 3 := by decide

-- Red and blue are disjoint, and the two marker degrees are (1,1) on A
-- and one of (0,0),(1,0),(0,1) on B. Thus one difference is a unit.
def red : Color := fun i j side =>
  if j = 0 then (i == 0) && !side else if j = 2 then !side else if j = 4 then side else false

def blue : Color := fun i j side =>
  if j = 1 then (i == 0) && !side else if j = 3 then !side else if j = 5 then side else false

theorem marker_witness : forall (i : Fin 4) (j : Fin 9),
    (not (red i.val j.val false && blue i.val j.val false)) = true /\
    (not (red i.val j.val true && blue i.val j.val true)) = true /\
    leftdeg red i.val j.val = 1 /\ rightdeg red i.val j.val = 1 /\
    leftdeg blue i.val j.val = 1 /\ rightdeg blue i.val j.val = 1 /\
    bdeg red i.val j.val + bdeg blue i.val j.val <= 1 := by decide

-- All-size arithmetic obstruction and parity of cut branches.
theorem branch_odd_cut (r s a b : Nat) (u v : Nat)
    (balance : r*a + v = s*b + u)
    (hr : r % 2 = 0) (hs : s % 2 = 0)
    (cut : u+v=2) (same : u=0 \/ v=0) :
    (r/2*a + s/2*b) % 2 = 1 := by
  have er : r = 2*(r/2) := by omega
  have es : s = 2*(s/2) := by omega
  -- Avoid nonlinear division reasoning: expand products by rewriting.
  have eq : 2*(r/2*a) + v = 2*(s/2*b) + u := by
    calc
      2*(r/2*a) + v = r*a + v := by rw [← Nat.mul_assoc, ← er]
      _ = s*b + u := balance
      _ = 2*(s/2*b) + u := by rw [← Nat.mul_assoc, ← es]
  omega

theorem forced_core_half (d t z : Nat) (hd : d >= 2) (he : d%2=0)
    (hz : z<=2) (profile : t=(d-2)/2+z) (parity : t%2=(d/2)%2) : t=d/2 := by omega

#print axioms lobe_handshake
#print axioms same_shore_parity
#print axioms forced_hub
#print axioms no_robust_binary
#print axioms literal_graph_counts
#print axioms p2_witness
#print axioms p3_witness
#print axioms marker_witness
#print axioms branch_odd_cut
#print axioms forced_core_half
end BiregularCut61
