import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Antiprism114
abbrev Adj (n : Nat) := Fin n -> Fin n -> Bool

def fromNeighbors {n : Nat} (N : Fin n -> List (Fin n)) : Adj n :=
  fun u v => (N u).contains v

def replace (xs : List Nat) (old new : Nat) : List Nat :=
  xs.map (fun x => if x = old then new else x)
def nbN (a : Nat) : List Nat :=
  if a < 64 then
    let ns := [(a+62)%64,(a+63)%64,(a+1)%64,(a+2)%64]
    if a = 0 then replace ns 1 64
    else if a = 1 then replace ns 0 66
    else if a = 32 then replace ns 33 70
    else if a = 33 then replace ns 32 72
    else ns
  else
    let base := if a < 70 then 64 else 70
    let ns := ((List.range 6).filter (fun i => i/2 != (a-base)/2)).map (fun i => i+base)
    if a = 64 then replace ns 66 0
    else if a = 66 then replace ns 64 1
    else if a = 70 then replace ns 72 32
    else if a = 72 then replace ns 70 33
    else ns

def N (u : Fin 76) : List (Fin 76) := (nbN u.val).map (Fin.ofNat 76)
def E : Adj 76 := fromNeighbors N

def label (u : Fin 76) : Nat :=
  if u.val < 64 then (min u.val (64-u.val)+1)/2
  else if u.val < 70 then 0 else 16

def seed : List (Fin 76) := [0,1,2,3,67,68,70,73,74]

def steps : List (Fin 76 × Fin 76) :=
  ((List.range 30).map (fun i => (Fin.ofNat 76 (i+2),Fin.ofNat 76 (i+4)))) ++
  [(70,75),(73,71),(71,72)] ++
  ((List.range 30).map (fun i => (Fin.ofNat 76 (i+32),Fin.ofNat 76 (i+34)))) ++
  [(0,64),(1,66),(64,69),(67,65)]

-- Semantic zero forcing; no graph search assumption.
inductive CanFinish {n : Nat} (E : Adj n) : List (Fin n) -> Prop
  | done {B} : (∀ x : Fin n, x ∈ B) -> CanFinish E B
  | step {B u v} : u ∈ B -> v ∉ B -> E u v = true ->
      (∀ w, E u w = true -> w ≠ v -> w ∈ B) ->
      CanFinish E (v::B) -> CanFinish E B

def traceOK {n : Nat} (N : Fin n -> List (Fin n)) (B : List (Fin n)) : List (Fin n × Fin n) -> Bool
  | [] => (List.finRange n).all B.contains
  | (u,v)::rest => B.contains u && !B.contains v && (N u).contains v &&
      (N u).all (fun w => w == v || B.contains w) &&
      traceOK N (v::B) rest

theorem trace_sound {n : Nat} (N : Fin n -> List (Fin n)) (B : List (Fin n)) (T : List (Fin n × Fin n))
    (h : traceOK N B T = true) : CanFinish (fromNeighbors N) B := by
  induction T generalizing B with
  | nil =>
    apply CanFinish.done
    intro x
    simpa [traceOK] using List.all_eq_true.mp h x (List.mem_finRange x)
  | cons uv T ih =>
    rcases uv with ⟨u,v⟩
    simp only [traceOK, Bool.and_eq_true, Bool.not_eq_true', List.contains_iff_mem] at h
    rcases h with ⟨⟨⟨⟨hu,hv⟩,he⟩,hw⟩,ht⟩
    apply CanFinish.step hu (by simpa using hv) (by simpa [fromNeighbors] using he) _ (ih _ ht)
    intro w hE hne
    have hm : w ∈ N u := by simpa [fromNeighbors] using hE
    have hh := List.all_eq_true.mp hw w hm
    simpa [hne] using hh

theorem twins_hit {n : Nat} (E : Adj n) (B : List (Fin n)) (a b : Fin n)
    (hab : a ≠ b) (ht : ∀ u, u ≠ a -> u ≠ b -> E u a = E u b)
    (hf : CanFinish E B) : a ∈ B ∨ b ∈ B := by
  induction hf with
  | done h => exact Or.inl (h a)
  | @step B u v hu hv he hwhite hnext ih =>
    by_cases ha : a ∈ B
    · exact Or.inl ha
    by_cases hb : b ∈ B
    · exact Or.inr hb
    have hua : u ≠ a := fun e => ha (e ▸ hu)
    have hub : u ≠ b := fun e => hb (e ▸ hu)
    have hvab : a = v ∨ b = v := by simpa [ha,hb] using ih
    rcases hvab with hva | hvb
    · subst v
      have heb : E u b = true := (ht u hua hub).symm.trans he
      exact Or.inr (hwhite b heb (Ne.symm hab))
    · subst v
      have hea : E u a = true := (ht u hua hub).trans he
      exact Or.inl (hwhite a hea hab)

inductive Reach {n : Nat} (E : Adj n) (B : List (Fin n)) (x : Fin n) : Fin n -> Prop
  | root : x ∈ B -> Reach E B x x
  | step {u v} : Reach E B x u -> v ∈ B -> E u v = true -> Reach E B x v

def Connected {n : Nat} (E : Adj n) (B : List (Fin n)) : Prop :=
  ∀ x ∈ B, ∀ y ∈ B, Reach E B x y

theorem reach_labels {n : Nat} (E : Adj n) (B : List (Fin n)) (f : Fin n -> Nat)
    (hstep : ∀ u v, E u v = true -> f v ≤ f u + 1)
    {x y : Fin n} (hx : f x = 0) (h : Reach E B x y) :
    ∀ k ≤ f y, ∃ z ∈ B, f z = k := by
  induction h with
  | root hm =>
    intro k hk
    exact ⟨x,hm,by omega⟩
  | @step u v hr hv he ih =>
    intro k hk
    by_cases hku : k ≤ f u
    · exact ih k hku
    · have h := hstep u v he
      exact ⟨v,hv,by omega⟩

theorem long_connected {n : Nat} (E : Adj n) (B : List (Fin n)) (f : Fin n -> Nat)
    (hstep : ∀ u v, E u v = true -> f v ≤ f u + 1)
    (hc : Connected E B) (x y : Fin n) (hx : x ∈ B) (hy : y ∈ B)
    (h0 : f x = 0) : f y + 1 ≤ B.length := by
  have sub : List.range (f y+1) ⊆ B.map f := by
    intro k hk
    have hk' : k ≤ f y := by have := List.mem_range.mp hk; omega
    obtain ⟨z,hz,hfz⟩ := reach_labels E B f hstep h0 (hc x hx y hy) k hk'
    exact List.mem_map.mpr ⟨z,hz,hfz⟩
  simpa using (List.nodup_range).length_le_of_subset sub

-- Literal finite certificates. All reductions use the kernel, not native_decide.
theorem valid_trace : traceOK N seed steps = true := by decide

theorem seed_total : seed.all (fun u => seed.any (E u)) = true := by decide

theorem seed_size : seed.length = 9 := by decide

def twinCheck (a b : Fin 76) : Bool :=
  (List.finRange 76).all (fun u => u == a || u == b || E u a == E u b)

theorem pair1 : twinCheck 68 69 = true := by decide
theorem pair2 : twinCheck 74 75 = true := by decide

theorem twin_sound (a b : Fin 76) (h : twinCheck a b = true) :
    ∀ u, u ≠ a -> u ≠ b -> E u a = E u b := by
  intro u hua hub
  have hh := List.all_eq_true.mp h u (List.mem_finRange _)
  simpa [hua,hub] using hh

def stepCheck : Bool := (List.finRange 76).all (fun u =>
  (N u).all (fun v => label v ≤ label u+1))

theorem step_ok : stepCheck = true := by decide

theorem step_sound (u v : Fin 76) (h : E u v = true) : label v ≤ label u+1 := by
  have hu := List.all_eq_true.mp step_ok u (List.mem_finRange _)
  have hv := List.all_eq_true.mp hu v ((by simpa [E,fromNeighbors] using h))
  simpa using hv

theorem connected_forcing_lower (B : List (Fin 76)) (hf : CanFinish E B) (hc : Connected E B) :
    17 ≤ B.length := by
  have h1 := twins_hit E B 68 69 (by decide) (twin_sound _ _ pair1) hf
  have h2 := twins_hit E B 74 75 (by decide) (twin_sound _ _ pair2) hf
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact long_connected E B label step_sound hc 68 74 h1 h2 (by decide)
  · exact long_connected E B label step_sound hc 68 75 h1 h2 (by decide)
  · exact long_connected E B label step_sound hc 69 74 h1 h2 (by decide)
  · exact long_connected E B label step_sound hc 69 75 h1 h2 (by decide)

theorem total_forcing_witness : CanFinish E seed := trace_sound N seed steps valid_trace

theorem regular4 : (List.finRange 76).all (fun u => (N u).length == 4 && decide (N u).Nodup) = true := by decide

theorem loopless : (List.finRange 76).all (fun u => !E u u) = true := by decide

theorem symmetric : (List.finRange 76).all (fun u => (N u).all (fun v => E v u)) = true := by decide

def triangleFreeNbr (u : Fin 76) : Bool :=
  let ns := N u
  !(ns.any (fun v => ns.any (fun w => ns.any (fun t => E v w && E w t && E t v))))

theorem K4free : (List.finRange 76).all triangleFreeNbr = true := by decide

#print axioms trace_sound
#print axioms twins_hit
#print axioms reach_labels
#print axioms long_connected
#print axioms connected_forcing_lower
#print axioms total_forcing_witness
#print axioms regular4
#print axioms K4free
#print axioms seed_total
#print axioms seed_size
end Antiprism114
