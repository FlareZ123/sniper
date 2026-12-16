import Std
set_option maxRecDepth 10000
set_option maxSynthPendingDepth 100
set_option linter.unusedSimpArgs false

/-! Core certificate for a strict degree-11 Mahonian Q27 counterexample.
The literal marker graph and its local coefficients are checked below.
The abstract ladder theorem is for arbitrary size, not a finite search. -/
namespace MahonianLadder11

inductive Lane where
  | f | b
  deriving DecidableEq, Repr
abbrev Vertex := Nat × Lane

def F (j : Nat) : Vertex := (j, .f)
def B (j : Nat) : Vertex := (j, .b)

inductive Step (R C : Nat → Nat) (N : Nat) : Vertex → Vertex → Prop where
  | turnF (j : Nat) (hj : j < N) (hr : R j = 6) : Step R C N (F j) (B j)
  | turnB (j : Nat) (hj : j < N) (hr : R j = 0) : Step R C N (B j) (F j)
  | longF (j : Nat) (hj : j+1 < N) (hr : R j = C j) (hc : C j ≤ 5) :
      Step R C N (F j) (F (j+1))
  | longB (j : Nat) (hj : j+1 < N) (hr : R (j+1) = C j + 1) :
      Step R C N (B (j+1)) (B j)

inductive Path (R C : Nat → Nat) (N : Nat) : Vertex → Vertex → Prop where
  | nil (u) : Path R C N u u
  | cons {u v w} : Step R C N u v → Path R C N v w → Path R C N u w

variable {R C : Nat → Nat} {N : Nat}

theorem path_single {u v : Vertex} (h : Step R C N u v) : Path R C N u v :=
  .cons h (.nil v)

theorem path_trans {u v w : Vertex} (p : Path R C N u v) (q : Path R C N v w) :
    Path R C N u w := by
  induction p with
  | nil => exact q
  | cons h _ ih => exact .cons h (ih q)

theorem step_cross_up {u v : Vertex} (h : Step R C N u v) (k : Nat)
    (hu : u.1 ≤ k) (hv : k < v.1) :
    u = F k ∧ v = F (k+1) ∧ R k = C k ∧ C k ≤ 5 := by
  cases h with
  | turnF j hj hr => simp [F, B] at hu hv; omega
  | turnB j hj hr => simp [F, B] at hu hv; omega
  | longB j hj hr => simp [F, B] at hu hv; omega
  | longF j hj hr hc =>
    simp [F] at hu hv
    have e : j = k := by omega
    subst k
    exact ⟨rfl, rfl, hr, hc⟩

theorem step_cross_down {u v : Vertex} (h : Step R C N u v) (k : Nat)
    (hu : k < u.1) (hv : v.1 ≤ k) :
    u = B (k+1) ∧ v = B k ∧ R (k+1) = C k + 1 := by
  cases h with
  | turnF j hj hr => simp [F, B] at hu hv; omega
  | turnB j hj hr => simp [F, B] at hu hv; omega
  | longF j hj hr hc => simp [F, B] at hu hv; omega
  | longB j hj hr =>
    simp [B] at hu hv
    have e : j = k := by omega
    subst k
    exact ⟨rfl, rfl, hr⟩

theorem path_cross_up {u v : Vertex} (p : Path R C N u v) (k : Nat)
    (hu : u.1 ≤ k) (hv : k < v.1) :
    Path R C N u (F k) ∧ Step R C N (F k) (F (k+1)) ∧ Path R C N (F (k+1)) v := by
  induction p with
  | nil => omega
  | @cons a b c h p ih =>
    by_cases hb : b.1 ≤ k
    · obtain ⟨p1, e, p2⟩ := ih hb hv
      exact ⟨.cons h p1, e, p2⟩
    · have hbk : k < b.1 := by omega
      obtain ⟨ha, hb', _, _⟩ := step_cross_up h k hu hbk
      subst a; subst b
      exact ⟨.nil _, h, p⟩

theorem path_cross_down {u v : Vertex} (p : Path R C N u v) (k : Nat)
    (hu : k < u.1) (hv : v.1 ≤ k) :
    Path R C N u (B (k+1)) ∧ Step R C N (B (k+1)) (B k) ∧ Path R C N (B k) v := by
  induction p with
  | nil => omega
  | @cons a b c h p ih =>
    by_cases hb : k < b.1
    · obtain ⟨p1, e, p2⟩ := ih hb hv
      exact ⟨.cons h p1, e, p2⟩
    · have hbk : b.1 ≤ k := by omega
      obtain ⟨ha, hb', _⟩ := step_cross_down h k hu hbk
      subst a; subst b
      exact ⟨.nil _, h, p⟩

theorem closed_step_mutual_lanes {u v : Vertex} (h : Step R C N u v)
    (p : Path R C N v u) : ∃ f b, Path R C N (F f) (B b) ∧ Path R C N (B b) (F f) := by
  cases h with
  | turnF j hj hr => exact ⟨j, j, path_single (.turnF j hj hr), p⟩
  | turnB j hj hr => exact ⟨j, j, p, path_single (.turnB j hj hr)⟩
  | longF j hj hr hc =>
    obtain ⟨p1, e, p2⟩ := path_cross_down p j (by simp [F]) (by simp [F])
    exact ⟨j, j+1, .cons (.longF j hj hr hc) p1, .cons e p2⟩
  | longB j hj hr =>
    obtain ⟨p1, e, p2⟩ := path_cross_up p j (by simp [B]) (by simp [B])
    exact ⟨j, j+1, .cons e p2, .cons (.longB j hj hr) p1⟩

theorem lane_turnF {u v : Vertex} (p : Path R C N u v)
    (hu : u.2 = .f) (hv : v.2 = .b) :
    ∃ j, j < N ∧ R j = 6 ∧ Path R C N u (F j) ∧ Path R C N (B j) v := by
  induction p with
  | nil => rw [hu] at hv; contradiction
  | @cons a b c e p ih =>
    cases e with
    | turnF j hj hr => exact ⟨j, hj, hr, .nil _, p⟩
    | turnB j hj hr => simp [B] at hu
    | longB j hj hr => simp [B] at hu
    | longF j hj hr hc =>
      obtain ⟨k, hk, hrk, p1, p2⟩ := ih (by simp [F]) hv
      exact ⟨k, hk, hrk, .cons (.longF j hj hr hc) p1, p2⟩

theorem lane_turnB {u v : Vertex} (p : Path R C N u v)
    (hu : u.2 = .b) (hv : v.2 = .f) :
    ∃ j, j < N ∧ R j = 0 ∧ Path R C N u (B j) ∧ Path R C N (F j) v := by
  induction p with
  | nil => rw [hu] at hv; contradiction
  | @cons a b c e p ih =>
    cases e with
    | turnB j hj hr => exact ⟨j, hj, hr, .nil _, p⟩
    | turnF j hj hr => simp [F] at hu
    | longF j hj hr hc => simp [F] at hu
    | longB j hj hr =>
      obtain ⟨k, hk, hrk, p1, p2⟩ := ih (by simp [B]) hv
      exact ⟨k, hk, hrk, .cons (.longB j hj hr) p1, p2⟩

theorem mutual_turns {f b : Nat} (p : Path R C N (F f) (B b))
    (q : Path R C N (B b) (F f)) :
    ∃ a z, a < N ∧ z < N ∧ R a = 0 ∧ R z = 6 ∧
      Path R C N (B a) (F z) ∧ Path R C N (F z) (B a) := by
  obtain ⟨z, hz, rz, p1, p2⟩ := lane_turnF p (by simp [F]) (by simp [B])
  obtain ⟨a, ha, ra, q1, q2⟩ := lane_turnB q (by simp [B]) (by simp [F])
  refine ⟨a, z, ha, hz, ra, rz, ?_, ?_⟩
  · exact .cons (.turnB a ha ra) (path_trans q2 p1)
  · exact .cons (.turnF z hz rz) (path_trans p2 q1)

theorem mutual_increment {u v : Vertex} (p : Path R C N u v) (q : Path R C N v u)
    (k : Nat) (hu : u.1 ≤ k) (hv : k < v.1) : R (k+1) = R k + 1 := by
  obtain ⟨_, e, _⟩ := path_cross_up p k hu hv
  obtain ⟨_, d, _⟩ := path_cross_down q k hv hu
  obtain ⟨_, _, he, _⟩ := step_cross_up e k (by simp [F]) (by simp [F])
  obtain ⟨_, _, hd⟩ := step_cross_down d k (by simp [B]) (by simp [B])
  omega

theorem sum_increments (R : Nat → Nat) (a l : Nat)
    (h : ∀ k, a ≤ k → k < a+l → R (k+1) = R k + 1) : R (a+l) = R a + l := by
  induction l with
  | zero => simp
  | succ l ih =>
    have hp : R (a+l) = R a+l := ih (by intro k hk hk'; exact h k hk (by omega))
    have hn := h (a+l) (by omega) (by omega)
    rw [show a+(l+1)=a+l+1 by omega, hn, hp]
    omega

theorem exact_turn_separation {a z : Nat} (ha : R a = 0) (hz : R z = 6)
    (p : Path R C N (B a) (F z)) (q : Path R C N (F z) (B a)) : z = a+6 := by
  by_cases h : a ≤ z
  · have hs := sum_increments R a (z-a) (by
      intro k hk hk'
      exact mutual_increment p q k (by simpa [B] using hk) (by simp [F]; omega))
    rw [show a+(z-a)=z by omega, ha, hz] at hs
    omega
  · have hs := sum_increments R z (a-z) (by
      intro k hk hk'
      exact mutual_increment q p k (by simpa [F] using hk) (by simp [B]; omega))
    rw [show z+(a-z)=a by omega, ha, hz] at hs
    omega

/-- Every nonempty closed ladder walk has turns six rungs apart.
In particular no nonempty cycle can exist with fewer than seven rungs. -/
theorem closed_ladder_span {u v : Vertex} (h : Step R C N u v)
    (p : Path R C N v u) : ∃ a z, a < N ∧ z < N ∧ R a = 0 ∧ R z = 6 ∧ z = a+6 := by
  obtain ⟨f, b, p1, p2⟩ := closed_step_mutual_lanes h p
  obtain ⟨a, z, ha, hz, ra, rz, q1, q2⟩ := mutual_turns p1 p2
  exact ⟨a, z, ha, hz, ra, rz, exact_turn_separation ra rz q1 q2⟩

theorem no_short_ladder_cycle {u v : Vertex} (hN : N < 7)
    (h : Step R C N u v) : ¬ Path R C N v u := by
  intro p
  obtain ⟨a, z, _, hz, _, _, hsep⟩ := closed_ladder_span h p
  omega

#print axioms closed_ladder_span
#print axioms no_short_ladder_cycle

end MahonianLadder11

namespace MahonianLadder11
abbrev Word := List Nat

def val (w : Word) (i : Nat) : Nat := w[i]?.getD 0
abbrev marker (w : Word) (i : Nat) : Prop :=
  0 < i ∧ i+2 < w.length ∧
  val w (i-1) < val w i ∧ val w (i-1) < val w (i+1) ∧
  val w (i+2) < val w i ∧ val w (i+2) < val w (i+1)
abbrev fwd (w : Word) (i : Nat) : Prop := val w (i+2) < val w (i-1)
abbrev bwd (w : Word) (i : Nat) : Prop := val w (i-1) < val w (i+2)

def countLess (a b x : Nat) : Nat := (if a<x then 1 else 0)+(if b<x then 1 else 0)
def symbol (w : Word) (i : Nat) : Nat :=
  let a := val w i; let b := val w (i+1)
  let c := val w (i+3); let d := val w (i+4)
  let r := countLess a b (min c d)
  let s := countLess a b (max c d)
  if r=0 then s else if r=1 then s+2 else 5

def rung (w : Word) (i : Nat) : Nat :=
  if val w (i-1) < min (val w (i+3)) (val w (i+4)) then symbol w i
  else if max (val w (i+3)) (val w (i+4)) < val w (i-1) then 6 else 7

abbrev pay (w : Word) (i j : Nat) : Prop := val w (j+2) < val w (i-1)
abbrev shortF (w : Word) (i : Nat) : Prop :=
  marker w i ∧ marker w (i+3) ∧ fwd w i ∧ bwd w (i+3) ∧ rung w i=6 ∧ pay w i (i+3)
abbrev shortB (w : Word) (i : Nat) : Prop :=
  marker w i ∧ marker w (i+3) ∧ fwd w i ∧ bwd w (i+3) ∧ rung w i=0 ∧ pay w i (i+3)
abbrev longF (w : Word) (i : Nat) : Prop :=
  marker w i ∧ marker w (i+3) ∧ marker w (i+6) ∧ fwd w i ∧ bwd w (i+3) ∧
  fwd w (i+6) ∧ rung w i=symbol w (i+3) ∧ pay w i (i+6)
abbrev longB (w : Word) (i : Nat) : Prop :=
  marker w i ∧ marker w (i+3) ∧ marker w (i+6) ∧ bwd w i ∧ fwd w (i+3) ∧
  bwd w (i+6) ∧ rung w (i+3)=symbol w i+1 ∧ pay w i (i+6)
abbrev edge (w : Word) (i j : Nat) : Prop :=
  (j=i+3 ∧ shortF w i) ∨ (i=j+3 ∧ shortB w j) ∨
  (j=i+6 ∧ longF w i) ∨ (i=j+6 ∧ longB w j)

instance markerDec (w : Word) (i : Nat) : Decidable (marker w i) := by unfold marker; infer_instance
instance shortFDec (w : Word) (i : Nat) : Decidable (shortF w i) := by unfold shortF; infer_instance
instance shortBDec (w : Word) (i : Nat) : Decidable (shortB w i) := by unfold shortB; infer_instance
instance longFDec (w : Word) (i : Nat) : Decidable (longF w i) := by unfold longF; infer_instance
instance longBDec (w : Word) (i : Nat) : Decidable (longB w i) := by unfold longB; infer_instance
instance edgeDec (w : Word) (i j : Nat) : Decidable (edge w i j) := by unfold edge; infer_instance

theorem countLess_bound (a b x : Nat) : countLess a b x ≤ 2 := by
  unfold countLess
  split <;> split <;> omega

theorem symbol_bound (w : Word) (i : Nat) : symbol w i ≤ 5 := by
  unfold symbol
  dsimp only
  have h := countLess_bound (val w i) (val w (i+1)) (max (val w (i+3)) (val w (i+4)))
  split <;> (try split) <;> omega

theorem marker_spacing (w : Word) (i j : Nat) (hi : marker w i) (hj : marker w j)
    (hij : i<j) : i+3 ≤ j := by
  by_cases h : i+3 ≤ j
  · exact h
  have e : j=i+1 ∨ j=i+2 := by omega
  rcases e with e|e
  · subst j
    have h1 := hi.2.2.2.2.1
    have h2 := hj.2.2.2.1
    rw [show i+1-1=i by omega, show i+1+1=i+2 by omega] at h2
    omega
  · subst j
    have h1 := hi.2.2.2.2.2
    have h2 := hj.2.2.1
    rw [show i+2-1=i+1 by omega] at h2
    omega

theorem edge_info {w : Word} {i j : Nat} (h : edge w i j) :
    (fwd w i ∧ ((j=i+3 ∧ bwd w j ∧ rung w i=6) ∨
                 (j=i+6 ∧ fwd w j ∧ rung w i≤5))) ∨
    (bwd w i ∧ ((i=j+3 ∧ fwd w j ∧ rung w (i-3)=0) ∨
                 (i=j+6 ∧ bwd w j ∧ 0<rung w (i-3)))) := by
  rcases h with ⟨e, h⟩|⟨e, h⟩|⟨e, h⟩|⟨e, h⟩
  · subst j
    exact Or.inl ⟨h.2.2.1, Or.inl ⟨rfl, h.2.2.2.1, h.2.2.2.2.1⟩⟩
  · subst i
    refine Or.inr ⟨h.2.2.2.1, Or.inl ⟨rfl, h.2.2.1, ?_⟩⟩
    simpa using h.2.2.2.2.1
  · subst j
    refine Or.inl ⟨h.2.2.2.1, Or.inr ⟨rfl, h.2.2.2.2.2.1, ?_⟩⟩
    rw [h.2.2.2.2.2.2.1]
    exact symbol_bound w (i+3)
  · subst i
    refine Or.inr ⟨h.2.2.2.2.2.1, Or.inr ⟨rfl, h.2.2.2.1, ?_⟩⟩
    rw [show j+6-3=j+3 by omega, h.2.2.2.2.2.2.1]
    omega

theorem unique_outgoing {w : Word} {i j k : Nat} (h : edge w i j) (g : edge w i k) : j=k := by
  rcases edge_info h with ⟨hf, h'⟩|⟨hb, h'⟩ <;>
    rcases edge_info g with ⟨gf, g'⟩|⟨gb, g'⟩
  · rcases h' with ⟨h1,_,h2⟩|⟨h1,_,h2⟩ <;> rcases g' with ⟨g1,_,g2⟩|⟨g1,_,g2⟩ <;> omega
  · omega
  · omega
  · rcases h' with ⟨h1,_,h2⟩|⟨h1,_,h2⟩ <;> rcases g' with ⟨g1,_,g2⟩|⟨g1,_,g2⟩ <;> omega

theorem no_reciprocal {w : Word} {i j : Nat} (h : edge w i j) (g : edge w j i) : False := by
  rcases edge_info h with ⟨hf, h'⟩|⟨hb, h'⟩ <;>
    rcases edge_info g with ⟨gf, g'⟩|⟨gb, g'⟩ <;>
    rcases h' with ⟨h1,h2,h3⟩|⟨h1,h2,h3⟩ <;>
    rcases g' with ⟨g1,g2,g3⟩|⟨g1,g2,g3⟩ <;> try omega

theorem edge_payment {w : Word} {i j : Nat} (h : edge w i j) :
    pay w (min i j) (max i j) := by
  rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
  · subst j; simpa [Nat.min_eq_left (show i≤i+3 by omega), Nat.max_eq_right (show i≤i+3 by omega)] using h.2.2.2.2.2
  · subst i; simpa [Nat.min_eq_right (show j≤j+3 by omega), Nat.max_eq_left (show j≤j+3 by omega)] using h.2.2.2.2.2
  · subst j; simpa [Nat.min_eq_left (show i≤i+6 by omega), Nat.max_eq_right (show i≤i+6 by omega)] using h.2.2.2.2.2.2.2
  · subst i; simpa [Nat.min_eq_right (show j≤j+6 by omega), Nat.max_eq_left (show j≤j+6 by omega)] using h.2.2.2.2.2.2.2

def bit (w : Word) (i : Nat) : Int := if val w (i+1) < val w i then 1 else 0

def corr (w : Word) (i j : Nat) : Int := (1-2*bit w i)*bit w j

theorem coefficient_range (w : Word) (i j : Nat) :
    0 ≤ 1+corr w i j ∧ 1+corr w i j ≤ 2 := by
  unfold corr bit
  split <;> split <;> decide

def witness : Word := [17,36,41,15,26,31,16,23,25,13,21,24,14,20,22,11,19,33,12,18,37,9,27,32,10,28,30,7,29,35,8,34,38,5,39,40,6,42,43,1,3,4,2]
def witnessEdges : List (Nat×Nat) := [(4,1),(1,7),(7,13),(13,19),(19,25),(25,31),(31,37),(37,40),(40,34),(34,28),(28,22),(22,16),(16,10),(10,4)]

theorem witness_is_permutation : witness.length=43 ∧ witness.Nodup ∧
    witness.all (fun x => decide (1≤x ∧ x≤43)) = true := by decide +kernel

theorem witness_cycle : witnessEdges.all (fun e => decide (edge witness e.1 e.2)) = true := by decide +kernel

theorem witness_markers : (List.range 43).filter (fun i => decide (marker witness i)) =
    [1,4,7,10,13,16,19,22,25,28,31,34,37,40] := by decide +kernel

#print axioms marker_spacing
#print axioms symbol_bound
#print axioms unique_outgoing
#print axioms no_reciprocal
#print axioms edge_payment
#print axioms coefficient_range
#print axioms witness_is_permutation
#print axioms witness_cycle
#print axioms witness_markers
end MahonianLadder11

namespace MahonianLadder11

abbrev fullRung (w : Word) (i : Nat) : Prop :=
  (fwd w i ∧ marker w i ∧ marker w (i+3) ∧ bwd w (i+3)) ∨
  (bwd w i ∧ 3<i ∧ marker w i ∧ marker w (i-3) ∧ fwd w (i-3))

theorem edge_source_full {w : Word} {i j : Nat} (h : edge w i j) : fullRung w i := by
  rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
  · subst j; exact Or.inl ⟨h.2.2.1,h.1,h.2.1,h.2.2.2.1⟩
  · subst i
    refine Or.inr ⟨h.2.2.2.1, by have := h.1.1; omega, h.2.1, ?_, ?_⟩
    · simpa using h.1
    · simpa using h.2.2.1
  · subst j; exact Or.inl ⟨h.2.2.2.1,h.1,h.2.1,h.2.2.2.2.1⟩
  · subst i
    refine Or.inr ⟨h.2.2.2.2.2.1, by omega, h.2.2.1, ?_, ?_⟩
    · rw [show j+6-3=j+3 by omega]; exact h.2.1
    · rw [show j+6-3=j+3 by omega]; exact h.2.2.2.2.1

def rstart (w : Word) (i : Nat) : Nat := if fwd w i then i else i-3
def base (w : Word) (i : Nat) : Nat := (rstart w i-1)%6+1
def vtx (w : Word) (i : Nat) : Vertex := ((rstart w i-1)/6, if fwd w i then .f else .b)
def ix (b : Nat) (u : Vertex) : Nat := b+6*u.1+(if u.2=.b then 3 else 0)
def laneOK (w : Word) (b : Nat) (u : Vertex) : Prop :=
  match u.2 with | .f => fwd w (ix b u) | .b => bwd w (ix b u)
def wordR (w : Word) (b j : Nat) : Nat := rung w (b+6*j)
def wordC (w : Word) (b j : Nat) : Nat := symbol w (b+6*j+3)

theorem full_rstart_positive {w : Word} {i : Nat} (h : fullRung w i) : 0<rstart w i := by
  rcases h with ⟨hf, hm, _, _⟩|⟨hb, hi, _, _, _⟩
  · simp [rstart, hf]; exact hm.1
  · have hn : ¬ fwd w i := by omega
    simp [rstart, hn]; omega

theorem full_rung_end {w : Word} {i : Nat} (h : fullRung w i) : rstart w i+5 < w.length := by
  rcases h with ⟨hf, _, hm, _⟩|⟨hb, hi, hm, _, _⟩
  · simp [rstart, hf]; have := hm.2.1; omega
  · have hn : ¬ fwd w i := by omega
    simp [rstart, hn]; have := hm.2.1; omega

theorem canonical_index {w : Word} {i : Nat} (h : fullRung w i) : ix (base w i) (vtx w i) = i := by
  have hp := full_rstart_positive h
  have hd := Nat.mod_add_div (rstart w i-1) 6
  by_cases hf : fwd w i
  · simp [ix,base,vtx,rstart,hf] at hd hp ⊢
    omega
  · simp [ix,base,vtx,rstart,hf] at hd hp ⊢
    omega

theorem canonical_lane {w : Word} {i : Nat} (h : fullRung w i) : laneOK w (base w i) (vtx w i) := by
  have hi := canonical_index h
  unfold laneOK
  by_cases hf : fwd w i
  · have ht : (vtx w i).2=.f := by simp [vtx,hf]
    rw [ht, hi]; exact hf
  · have ht : (vtx w i).2=.b := by simp [vtx,hf]
    rw [ht, hi]
    rcases h with ⟨h', _, _, _⟩|⟨h', _, _, _, _⟩
    · contradiction
    · exact h'

theorem canonical_bound {w : Word} {i : Nat} (h : fullRung w i) : (vtx w i).1 < (w.length-1)/6 := by
  have hp := full_rstart_positive h
  have he := full_rung_end h
  dsimp [vtx]
  omega

theorem edge_same_base {w : Word} {i j : Nat} (h : edge w i j) (hj : fullRung w j) : base w i=base w j := by
  rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
  · subst j
    have hf := h.2.2.1
    have hb : ¬ fwd w (i+3) := by have := h.2.2.2.1; omega
    simp only [base,rstart,if_pos hf,if_neg hb]
    omega
  · subst i
    have hf := h.2.2.1
    have hb : ¬ fwd w (j+3) := by have := h.2.2.2.1; omega
    simp only [base,rstart,if_pos hf,if_neg hb]
    omega
  · subst j
    have hf := h.2.2.2.1
    have hg := h.2.2.2.2.2.1
    have hi := h.1.1
    simp only [base,rstart,if_pos hf,if_pos hg]
    omega
  · subst i
    have hb : ¬ fwd w (j+6) := by have := h.2.2.2.2.2.1; omega
    have hg : ¬ fwd w j := by have := h.2.2.2.1; omega
    have hp := full_rstart_positive hj
    simp only [rstart,if_neg hg] at hp
    simp only [base,rstart,if_neg hb,if_neg hg]
    omega

theorem actual_edge_step (w : Word) (b N : Nat) (u v : Vertex)
    (hu : laneOK w b u) (hv : laneOK w b v) (bu : u.1<N) (bv : v.1<N)
    (h : edge w (ix b u) (ix b v)) : Step (wordR w b) (wordC w b) N u v := by
  rcases u with ⟨a,la⟩; rcases v with ⟨z,lz⟩
  cases la <;> cases lz
  · simp [ix,laneOK] at hu hv h bu bv
    rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
    · omega
    · omega
    · have ez : z=a+1 := by omega
      subst z
      have hr := h.2.2.2.2.2.2.1
      exact .longF a bv (by simpa [wordR,wordC] using hr) (symbol_bound w (b+6*a+3))
    · have hb := h.2.2.2.2.2.1
      rw [← e] at hb
      omega
  · simp [ix,laneOK] at hu hv h bu bv
    rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
    · have ez : z=a := by omega
      subst z
      exact .turnF a bu h.2.2.2.2.1
    · have hb := h.2.2.2.1
      rw [← e] at hb
      omega
    · omega
    · omega
  · simp [ix,laneOK] at hu hv h bu bv
    rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
    · have hf := h.2.2.1
      change val w (b+6*a+3+2)<val w (b+6*a+3-1) at hf
      rw [show b+6*a+3-1=b+6*a+2 by omega] at hf
      omega
    · have ez : a=z := by omega
      subst a
      exact .turnB z bv h.2.2.2.2.1
    · omega
    · omega
  · simp [ix,laneOK] at hu hv h bu bv
    rcases h with ⟨e,h⟩|⟨e,h⟩|⟨e,h⟩|⟨e,h⟩
    · omega
    · omega
    · have hf := h.2.2.2.1
      change val w (b+6*a+3+2)<val w (b+6*a+3-1) at hf
      rw [show b+6*a+3-1=b+6*a+2 by omega] at hf
      omega
    · have ez : a=z+1 := by omega
      subst a
      have hr := h.2.2.2.2.2.2.1
      have e1 : b+6*z+3+3=b+6*(z+1) := by omega
      rw [e1] at hr
      exact .longB z bu (by simpa [wordR,wordC] using hr)

theorem canonical_edge {w : Word} {i j : Nat} (h : edge w i j) (hj : fullRung w j) :
    Step (wordR w (base w i)) (wordC w (base w i)) ((w.length-1)/6) (vtx w i) (vtx w j) := by
  have hi := edge_source_full h
  have hb := edge_same_base h hj
  have li := canonical_lane hi
  have lj := canonical_lane hj
  rw [← hb] at lj
  refine actual_edge_step w (base w i) ((w.length-1)/6) (vtx w i) (vtx w j) li lj
    (canonical_bound hi) (canonical_bound hj) ?_
  rw [canonical_index hi, hb, canonical_index hj]
  exact h

inductive WordPath (w : Word) : Nat → Nat → Prop where
  | nil (i) : WordPath w i i
  | cons {i j k} : edge w i j → WordPath w j k → WordPath w i k

theorem word_path_embed {w : Word} {i j : Nat} (p : WordPath w i j) (hj : fullRung w j) :
    fullRung w i ∧ base w i=base w j ∧
    Path (wordR w (base w i)) (wordC w (base w i)) ((w.length-1)/6) (vtx w i) (vtx w j) := by
  induction p with
  | nil => exact ⟨hj,rfl,.nil _⟩
  | @cons a b c e p ih =>
    obtain ⟨hb,be,p'⟩ := ih hj
    have ha := edge_source_full e
    have ab := edge_same_base e hb
    have ee := canonical_edge e hb
    rw [← ab] at p'
    exact ⟨ha,ab.trans be,.cons ee p'⟩

/-- The actual literal marker graph on every word shorter than 43 has no directed cycle. -/
theorem no_literal_short_cycle {w : Word} {i j : Nat} (hn : w.length<43) (e : edge w i j) :
    ¬ WordPath w j i := by
  intro p
  have hi := edge_source_full e
  obtain ⟨hj,hb,pp⟩ := word_path_embed p hi
  have ee := canonical_edge e hj
  rw [hb] at pp
  exact no_short_ladder_cycle (N:=(w.length-1)/6) (by omega) ee pp

#print axioms edge_source_full
#print axioms canonical_index
#print axioms canonical_edge
#print axioms word_path_embed
#print axioms no_literal_short_cycle
end MahonianLadder11
