import Std

namespace DetourMinimum17

abbrev Edge := Nat × Nat
abbrev Adj := Nat → Nat → Bool

-- All paths are actual arbitrary nonrepeating vertex lists, with a bound on
-- vertex labels. This definition does not presuppose the enumerator.
def chain (g : Adj) : List Nat → Bool
  | [] => true
  | [_] => true
  | u::v::t => g u v && chain g (v::t)

def Path (n : Nat) (g : Adj) (a b : Nat) (p : List Nat) : Prop :=
  p.head? = some a ∧ p.getLast? = some b ∧ p.Nodup ∧
  (∀ x ∈ p, x < n) ∧ chain g p = true

def Detour (n : Nat) (g : Adj) (a b : Nat) (p : List Nat) : Prop :=
  Path n g a b p ∧ ∀ q, Path n g a b q → q.length ≤ p.length

def Position (n : Nat) (g : Adj) (s : List Nat) : Prop :=
  ∀ a b c, a ∈ s → b ∈ s → c ∈ s → a ≠ b → a ≠ c → b ≠ c →
    ∀ p, Detour n g a b p → c ∉ p

-- Independent enumerator: draw the next vertex from a list of still-available
-- vertices, erase it, and recurse. No adjacency-list table is used.
def generate (g : Adj) : Nat → Nat → List Nat → List (List Nat)
  | 0, u, _ => [[u]]
  | k+1, u, r => [u] :: ((r.filter (g u)).flatMap fun v =>
      (generate g k v (r.erase v)).map (u :: ·))

theorem generate_complete (g : Adj) (t : List Nat) : ∀ k u r,
    t.length ≤ k → (u::t).Nodup → (∀ x ∈ t, x ∈ r) →
    chain g (u::t) = true → u::t ∈ generate g k u r := by
  induction t with
  | nil =>
    intro k u r _ _ _ _
    cases k <;> simp [generate]
  | cons v t ih =>
    intro k u r hl hn hs hc
    cases k with
    | zero => simp at hl
    | succ k =>
      have hn' := List.nodup_cons.mp hn
      have ht := List.nodup_cons.mp hn'.2
      have hcv : g u v = true ∧ chain g (v::t) = true := by
        simpa [chain] using hc
      have hv : v ∈ r := hs v (by simp)
      have ht' : ∀ x ∈ t, x ∈ r.erase v := by
        intro x hx
        apply (List.mem_erase_of_ne (by intro h; subst x; exact ht.1 hx)).mpr
        exact hs x (by simp [hx])
      have hm := ih k v (r.erase v) (by simpa using hl) hn'.2 ht' hcv.2
      simp only [generate, List.mem_cons, List.mem_flatMap, List.mem_map]
      right
      exact ⟨v, List.mem_filter.mpr ⟨hv, hcv.1⟩, v::t, hm, rfl⟩

-- Every generated list really is a simple path with its tail in the
-- still-available set. The invariant is stronger than needed for the witnesses.
theorem generate_sound (g : Adj) (k : Nat) : ∀ u r p,
    r.Nodup → u ∉ r → p ∈ generate g k u r →
    ∃ t, p = u::t ∧ t.length ≤ k ∧ p.Nodup ∧
      (∀ x ∈ t, x ∈ r) ∧ chain g p = true := by
  induction k with
  | zero =>
    intro u r p hr hu hp
    simp [generate] at hp
    subst p
    exact ⟨[], rfl, by simp, by simp, by simp, rfl⟩
  | succ k ih =>
    intro u r p hr hu hp
    simp only [generate, List.mem_cons, List.mem_flatMap, List.mem_map] at hp
    rcases hp with h|⟨v,hv,q,hq,heq⟩
    · subst p
      exact ⟨[], rfl, by simp, by simp, by simp, rfl⟩
    · obtain ⟨hvR,hvG⟩ := List.mem_filter.mp hv
      obtain ⟨t,ht,htlen,htnd,htsub,htchain⟩ :=
        ih v (r.erase v) q (hr.erase v) hr.not_mem_erase hq
      subst q
      subst p
      have hs : ∀ x ∈ v::t, x ∈ r := by
        intro x hx
        rcases List.mem_cons.mp hx with h|h
        · simpa [h] using hvR
        · exact List.mem_of_mem_erase (htsub x h)
      refine ⟨v::t, rfl, by simp [htlen], ?_, hs, ?_⟩
      · exact List.nodup_cons.mpr ⟨fun h => hu (hs u h), htnd⟩
      · simp [chain, hvG, htchain]

def allPaths (n : Nat) (g : Adj) (a : Nat) : List (List Nat) :=
  generate g n a ((List.range n).erase a)

theorem path_bound {n g a b p} (h : Path n g a b p) : p.length ≤ n := by
  have sub : p ⊆ List.range n := fun x hx => List.mem_range.mpr (h.2.2.2.1 x hx)
  simpa using h.2.2.1.length_le_of_subset sub

theorem allPaths_complete {n g a b p} (h : Path n g a b p) : p ∈ allPaths n g a := by
  have hlen := path_bound h
  cases p with
  | nil => simp [Path] at h
  | cons u t =>
    have he : u = a := by simpa using h.1
    subst u
    unfold allPaths
    apply generate_complete g t n a ((List.range n).erase a)
    · simp at hlen; omega
    · exact h.2.2.1
    · intro x hx
      have hxne : x ≠ a := by
        intro he; subst x; exact (List.nodup_cons.mp h.2.2.1).1 hx
      apply (List.mem_erase_of_ne hxne).mpr
      exact List.mem_range.mpr (h.2.2.2.1 x (by simp [hx]))
    · exact h.2.2.2.2

theorem allPaths_sound {n g a b p} (ha : a < n)
    (hp : p ∈ allPaths n g a) (hb : p.getLast? = some b) : Path n g a b p := by
  obtain ⟨t,ht,_,hn,hs,hc⟩ := generate_sound g n a ((List.range n).erase a) p
    (List.nodup_range.erase a) List.nodup_range.not_mem_erase hp
  subst p
  refine ⟨rfl,hb,hn,?_,hc⟩
  intro x hx
  rcases List.mem_cons.mp hx with h|h
  · simpa [h] using ha
  · exact List.mem_range.mp (List.mem_of_mem_erase (hs x h))

-- Pair guard: one actual avoiding path attains L vertices, and every
-- candidate ending at b and containing c has fewer than L vertices. We do
-- not need to assume a particular avoiding path is the unique maximum.
def pairCheck (n : Nat) (g : Adj) (a b c L : Nat) : Bool :=
  let ps := allPaths n g a
  ps.any (fun p => p.getLast? == some b && !p.contains c && p.length == L) &&
  ps.all (fun p => if p.getLast? == some b && p.contains c then p.length < L else true)

theorem pairCheck_sound {n g a b c L} (ha : a < n)
    (h : pairCheck n g a b c L = true) {p : List Nat} (hp : Detour n g a b p) : c ∉ p := by
  have hh : (allPaths n g a).any (fun p => p.getLast? == some b && !p.contains c && p.length == L) = true ∧
    (allPaths n g a).all (fun p => if p.getLast? == some b && p.contains c then p.length < L else true) = true := by
      simpa [pairCheck] using h
  obtain ⟨q,hq,hqtest⟩ := List.any_eq_true.mp hh.1
  have hq' : q.getLast? = some b ∧ c ∉ q ∧ q.length = L := by
    simpa [Bool.and_eq_true, and_assoc] using hqtest
  have hqpath := allPaths_sound ha hq hq'.1
  have hlen := hp.2 q hqpath
  have hbad := List.all_eq_true.mp hh.2 p (allPaths_complete hp.1)
  intro hc
  simp [hp.1.2.1, hc] at hbad
  omega

-- Three distinct triples in a literal marked set; all six endpoint orders
-- are checked. Lengths are vertex counts, i.e. edge length + 1.
def tripleCheck (n : Nat) (g : Adj) (a b c l₁ l₂ l₃ : Nat) : Bool :=
  pairCheck n g a b c l₁ && pairCheck n g b a c l₁ &&
  pairCheck n g a c b l₂ && pairCheck n g c a b l₂ &&
  pairCheck n g b c a l₃ && pairCheck n g c b a l₃

theorem tripleCheck_sound {n g a b c l₁ l₂ l₃}
    (ha : a < n) (hb : b < n) (hc : c < n)
    (h : tripleCheck n g a b c l₁ l₂ l₃ = true) : Position n g [a,b,c] := by
  simp only [tripleCheck, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩,h₅⟩,h₆⟩ := h
  intro u v w hu hv hw huv huw hvw p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hu hv hw
  rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;> rcases hw with rfl|rfl|rfl <;>
    first
    | contradiction
    | exact pairCheck_sound ha h₁ hp
    | exact pairCheck_sound hb h₂ hp
    | exact pairCheck_sound ha h₃ hp
    | exact pairCheck_sound hc h₄ hp
    | exact pairCheck_sound hb h₅ hp
    | exact pairCheck_sound hc h₆ hp

-- Graph: all path edges and the listed undirected chords. Edges are bounded
-- and loop-free by construction, with no hidden geometric conditions.
def graph (n : Nat) (chords : List Edge) (u v : Nat) : Bool :=
  (u < n) && (v < n) && (u != v) &&
    ((u+1 == v) || (v+1 == u) || chords.contains (u,v) || chords.contains (v,u))

def original : Adj := graph 12 [(1,7),(3,11)]
def eleven : Adj := graph 11 [(1,6),(2,8),(4,10)]
def cycleTwelve : Adj := graph 12 [(0,11),(1,7),(3,9),(5,11)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem original_cert : tripleCheck 12 original 0 2 6 9 11 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem eleven_cert : tripleCheck 11 eleven 0 3 7 10 10 10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cycle_cert : tripleCheck 12 cycleTwelve 0 4 8 11 11 11 = true := by decide

theorem original_position : Position 12 original [0,2,6] :=
  tripleCheck_sound (by decide) (by decide) (by decide) original_cert

theorem eleven_position : Position 11 eleven [0,3,7] :=
  tripleCheck_sound (by decide) (by decide) (by decide) eleven_cert

theorem cycle_position : Position 12 cycleTwelve [0,4,8] :=
  tripleCheck_sound (by decide) (by decide) (by decide) cycle_cert

theorem original_hamilton : Path 12 original 0 11 (List.range 12) := by
  refine ⟨by decide, by decide, List.nodup_range, ?_, by decide⟩
  exact fun x hx => List.mem_range.mp hx

theorem eleven_hamilton : Path 11 eleven 0 10 (List.range 11) := by
  refine ⟨by decide, by decide, List.nodup_range, ?_, by decide⟩
  exact fun x hx => List.mem_range.mp hx

theorem cycle_hamilton : Path 12 cycleTwelve 0 11 (List.range 12) ∧ cycleTwelve 11 0 = true := by
  refine ⟨⟨by decide, by decide, List.nodup_range, ?_, by decide⟩, by decide⟩
  exact fun x hx => List.mem_range.mp hx

theorem eleven_counterexample : Position 11 eleven [0,3,7] ∧
    (∃ p, Path 11 eleven 0 10 p ∧ p.length = 11) ∧
    (∀ a b p, Path 11 eleven a b p → p.length ≤ 11) :=
  ⟨eleven_position, ⟨List.range 11, eleven_hamilton, rfl⟩, fun _ _ _ h => path_bound h⟩

theorem cycle_counterexample : Position 12 cycleTwelve [0,4,8] ∧
    (∃ p, Path 12 cycleTwelve 0 11 p ∧ p.length = 12 ∧ cycleTwelve 11 0 = true) ∧
    (∀ a b p, Path 12 cycleTwelve a b p → p.length ≤ 12) :=
  ⟨cycle_position, ⟨List.range 12, cycle_hamilton.1, rfl, cycle_hamilton.2⟩,
    fun _ _ _ h => path_bound h⟩

#print axioms generate_complete
#print axioms generate_sound
#print axioms allPaths_complete
#print axioms allPaths_sound
#print axioms pairCheck_sound
#print axioms original_position
#print axioms eleven_counterexample
#print axioms cycle_counterexample
end DetourMinimum17
