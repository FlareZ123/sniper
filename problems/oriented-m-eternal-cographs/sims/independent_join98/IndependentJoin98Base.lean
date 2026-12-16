import Std

namespace IndependentJoin98

/-- Vertices 0,1,2 form the edge 0->1 and isolated vertex 2.
    Vertices 3,...,8 encode the six nonconstant orientation types of A. -/
abbrev State := List Nat
abbrev Capacity := List Nat

def vertices : List Nat := List.range 9

def arc (u v : Nat) : Bool :=
  if u < 3 then
    if v < 3 then u == 0 && v == 1
    else !(v - 2).testBit u
  else if v < 3 then (u - 2).testBit v else false

def cap (c : Capacity) (v : Nat) : Nat := if v < 3 then 1 else c[v-3]?.getD 0

def occupied (s : State) (v : Nat) : Nat := s.count v

def attack (c : Capacity) (s : State) (v : Nat) : Bool := occupied s v < cap c v

def admissible (c : Capacity) (s : State) : Bool :=
  s.any (fun v => v < 3) && vertices.all (fun v =>
    occupied s v <= cap c v &&
    (!attack c s v || s.any (fun u => arc u v)))

def triples : List State := vertices.flatMap (fun x =>
  (vertices.filter (fun y => x <= y)).flatMap (fun y =>
    (vertices.filter (fun z => y <= z)).map (fun z => [x,y,z])))

def perms (s : State) : List State := match s with
  | [x,y,z] => [[x,y,z],[x,z,y],[y,x,z],[y,z,x],[z,x,y],[z,y,x]]
  | _ => []

def legal (u v : Nat) : Bool := u == v || arc u v

def realizes (s d : State) (v : Nat) : Bool :=
  (s.zip d).all (fun (u,w) => legal u w) &&
  (if v < 3 then d.contains v else (s.zip d).any (fun (u,w) => u < 3 && w == v))

def reply (s t : State) (v : Nat) : Bool := (perms t).any (fun d => realizes s d v)

def prune (c : Capacity) (states : List State) : List State := states.filter (fun s =>
  vertices.all (fun v => !attack c s v || states.any (fun t => reply s t v)))

def initial (c : Capacity) : List State := triples.filter (admissible c)

def after3 (c : Capacity) : List State := prune c (prune c (prune c (initial c)))

def relevant (c : Capacity) : Bool := 4 <= c.sum || c.contains 2

def excluded (c : Capacity) : Bool := !relevant c || (after3 c).isEmpty

def choices : List Nat := [0,1,2]

def chunk (a b : Nat) : List Capacity := choices.flatMap (fun c => choices.flatMap (fun d =>
  choices.flatMap (fun e => choices.map (fun f => [a,b,c,d,e,f]))))

-- Certificate: a closed subfamily stays inside the iteratively pruned list.
def Closed (c : Capacity) (W : State → Prop) : Prop :=
  ∀ s, W s → ∀ v ∈ vertices, attack c s v = true → ∃ t, W t ∧ reply s t v = true

theorem prune_contains (c : Capacity) (W : State → Prop) (h : Closed c W)
    (L : List State) (inc : ∀ s, W s → s ∈ L) :
    ∀ s, W s → s ∈ prune c L := by
  intro s hs
  simp only [prune, List.mem_filter]
  refine ⟨inc s hs, ?_⟩
  apply List.all_eq_true.mpr
  intro v hv
  cases ha : attack c s v with
  | false => simp
  | true =>
    obtain ⟨t, ht, hr⟩ := h s hs v hv ha
    simp only [Bool.not_true, Bool.false_or]
    exact List.any_eq_true.mpr ⟨t, inc t ht, hr⟩

theorem excluded_no_family (c : Capacity) (W : State → Prop) (h : Closed c W)
    (inc : ∀ s, W s → s ∈ initial c) (hc : relevant c = true)
    (he : excluded c = true) : ∀ s, ¬ W s := by
  intro s hs
  have h1 := prune_contains c W h (initial c) inc
  have h2 := prune_contains c W h _ h1
  have h3 := prune_contains c W h _ h2 s hs
  change s ∈ after3 c at h3
  simp [excluded, hc] at he
  simp [he] at h3


end IndependentJoin98
