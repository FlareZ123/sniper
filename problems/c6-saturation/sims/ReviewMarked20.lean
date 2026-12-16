import Std
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ReviewMarked20

abbrev Graph (n : Nat) := Fin n → Fin n → Bool

/-- A vertex-simple path with exactly k edges, starting at x.
    The recursive cons clause imposes adjacency and prohibits repetition. -/
inductive SimpleFrom {n : Nat} (g : Graph n) : Nat → Fin n → List (Fin n) → Prop where
  | zero (x : Fin n) : SimpleFrom g 0 x [x]
  | step {k : Nat} {x y : Fin n} {q : List (Fin n)} :
      g x y = true → x ∉ q → SimpleFrom g k y q → SimpleFrom g (k+1) x (x :: q)

def paths {n : Nat} (g : Graph n) : Nat → Fin n → List (List (Fin n))
  | 0, x => [[x]]
  | k+1, x => (List.finRange n).flatMap fun y =>
      if g x y then ((paths g k y).filter (fun p => !p.contains x)).map (fun p => x :: p)
      else []

theorem paths_correct {n : Nat} (g : Graph n) (k : Nat) (x : Fin n) (p : List (Fin n)) :
    p ∈ paths g k x ↔ SimpleFrom g k x p := by
  induction k generalizing x p with
  | zero =>
    simp [paths]
    constructor
    · intro h; subst p; exact .zero x
    · intro h; cases h; rfl
  | succ k ih =>
    constructor
    · intro h
      simp only [paths, List.mem_flatMap] at h
      obtain ⟨y, _, hy⟩ := h
      split at hy
      next hxy =>
        simp only [List.mem_map, List.mem_filter, Bool.not_eq_true', List.contains_eq_mem] at hy
        obtain ⟨q, ⟨hq, hx⟩, rfl⟩ := hy
        apply SimpleFrom.step hxy _ ((ih y q).mp hq)
        simpa using hx
      next _ => simp at hy
    · intro h
      cases h with
      | step hxy hx htail =>
        rename_i y q
        simp only [paths, List.mem_flatMap]
        refine ⟨y, by simp, ?_⟩
        simp only [hxy, ite_true]
        simp only [List.mem_map, List.mem_filter]
        refine ⟨_, ⟨(ih _ _).mpr htail, ?_⟩, rfl⟩
        simpa using hx

/-- Length and distinctness are consequences of the literal path relation. -/
theorem path_length_nodup {n : Nat} {g : Graph n} {k : Nat} {x : Fin n} {p : List (Fin n)}
    (h : SimpleFrom g k x p) : p.length = k+1 ∧ p.Nodup ∧ p.head? = some x := by
  induction h with
  | zero x => simp
  | step hxy hx htail ih =>
    rcases ih with ⟨hlen, hnd, hhead⟩
    simp [List.nodup_cons, hx, hnd, hlen]

/-- A simple five-edge path with the two specified endpoints. -/
def FivePath {n : Nat} (g : Graph n) (x y : Fin n) : Prop :=
  ∃ p : List (Fin n), SimpleFrom g 5 x p ∧ p.getLast? = some y

def hasFive {n : Nat} (g : Graph n) (x y : Fin n) : Bool :=
  (paths g 5 x).any (fun p => p.getLast? == some y)

theorem hasFive_correct {n : Nat} (g : Graph n) (x y : Fin n) :
    hasFive g x y = true ↔ FivePath g x y := by
  simp only [hasFive, List.any_eq_true, beq_iff_eq, FivePath]
  exact exists_congr (fun p => and_congr_left' (paths_correct g 5 x p))

/-- Literal six-distinct-vertex expansion of the five-path relation. -/
theorem fivePath_tuple {n : Nat} (g : Graph n) (x y : Fin n) :
    FivePath g x y ↔ ∃ a b c d : Fin n,
      [x,a,b,c,d,y].Nodup ∧ g x a = true ∧ g a b = true ∧
      g b c = true ∧ g c d = true ∧ g d y = true := by
  constructor
  · rintro ⟨p, hp, hy⟩
    have hnd := (path_length_nodup hp).2.1
    cases hp with
    | step hxa hnx ha =>
      rename_i a pa
      cases ha with
      | step hab hna hb =>
        rename_i b pb
        cases hb with
        | step hbc hnb hc =>
          rename_i c pc
          cases hc with
          | step hcd hnc hd =>
            rename_i d pd
            cases hd with
            | step hde hnd' he =>
              rename_i e pe
              cases he
              simp at hy
              subst e
              exact ⟨a,b,c,d,hnd,hxa,hab,hbc,hcd,hde⟩
  · rintro ⟨a,b,c,d,hnd,hxa,hab,hbc,hcd,hdy⟩
    refine ⟨[x,a,b,c,d,y], ?_, by simp⟩
    have hn1 := List.nodup_cons.mp hnd
    have hn2 := List.nodup_cons.mp hn1.2
    have hn3 := List.nodup_cons.mp hn2.2
    have hn4 := List.nodup_cons.mp hn3.2
    have hn5 := List.nodup_cons.mp hn4.2
    exact .step hxa hn1.1 (.step hab hn2.1 (.step hbc hn3.1 (.step hcd hn4.1 (.step hdy hn5.1 (.zero y)))))

/-- A finite undirected simple graph is C6-saturated iff distinct adjacent
    pairs have no simple five-path, and distinct nonadjacent pairs have one.
    The former forbids C6; the latter creates C6 upon adding the missing edge. -/
def C6Saturated {n : Nat} (g : Graph n) : Prop :=
  (∀ x, g x x = false) ∧ (∀ x y, g x y = g y x) ∧
  (∀ x y, x ≠ y → ((g x y = false) ↔ FivePath g x y))

def checkSat {n : Nat} (g : Graph n) : Bool :=
  (List.finRange n).all fun x =>
    !g x x && (List.finRange n).all fun y =>
      (g x y == g y x) && (if x == y then true else (!g x y == hasFive g x y))

theorem checkSat_sound {n : Nat} (g : Graph n) (h : checkSat g = true) : C6Saturated g := by
  simp only [checkSat, List.all_eq_true, Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq, List.mem_finRange, forall_const] at h
  refine ⟨fun x => (h x).1, fun x y => ((h x).2 y).1, ?_⟩
  intro x y hxy
  have hh := ((h x).2 y).2
  simp [hxy] at hh
  rw [← hasFive_correct]
  cases he : g x y <;> cases hf : hasFive g x y <;> simp_all

-- The exact edge lists; all vertices are in Fin n.
def baseEdges : List (Nat × Nat) :=
  [(0,1),(1,2),(2,4),(0,3),(3,4),(3,5),(3,6),(5,6),(6,7),(4,7),(6,8),(4,8)]

def cliqueEdges (vs : List Nat) : List (Nat × Nat) :=
  vs.flatMap fun a => (vs.filter fun b => a < b).map (fun b => (a,b))

def smallEdges : List (Nat × Nat) :=
  baseEdges ++ cliqueEdges [3,9,10,11,12] ++ [(9,13),(10,14)]

def farEdges : List (Nat × Nat) :=
  smallEdges ++ cliqueEdges [11,15,16,17,18] ++ [(15,19)]

def graphFromEdges (n : Nat) (es : List (Nat × Nat)) : Graph n := fun x y =>
  es.contains (x.val,y.val) || es.contains (y.val,x.val)

def small : Graph 15 := graphFromEdges 15 smallEdges
def far : Graph 20 := graphFromEdges 20 farEdges

theorem small_saturated : C6Saturated small := checkSat_sound small (by decide)
theorem far_saturated : C6Saturated far := checkSat_sound far (by decide)

/-- The selected endpoints are adjacent marks at hub 3; both support leaves.
    No 3-path with two B vertices joins them, since neither has a B neighbor. -/
def bVertex {n : Nat} (g : Graph n) (x y v : Fin n) : Prop :=
  v ≠ x ∧ v ≠ y ∧ g v x = false ∧ g v y = false ∧
  (∃ a : Fin n, (g a x = true ∨ g a y = true) ∧ g a v = true) ∧
  (∃ u w : Fin n, u ≠ w ∧ g v u = true ∧ g v w = true)

/-- Literal mark predicate: adjacent to at least one hub, but not a hub. -/
def isMark {n : Nat} (g : Graph n) (x y v : Fin n) : Prop :=
  v ≠ x ∧ v ≠ y ∧ (g v x = true ∨ g v y = true)

/-- The actual leaf-pair saturation condition yields a three-edge simple
    path between the supports; it imposes no B-only requirement itself. -/
theorem leaf_pair_three_path {n : Nat} (g : Graph n) (hg : C6Saturated g)
    (a b la lb : Fin n) (hl : la ≠ lb) (halb : a ≠ lb)
    (hla : ∀ w, g la w = true ↔ w = a)
    (hlb : ∀ w, g lb w = true ↔ w = b) :
    ∃ u v : Fin n, [la,a,u,v,b,lb].Nodup ∧
      g a u = true ∧ g u v = true ∧ g v b = true := by
  have hn : g la lb = false := by
    cases he : g la lb with
    | false => rfl
    | true => exact (halb ((hla lb).mp he).symm).elim
  have hp := (hg.2.2 la lb hl).mp hn
  obtain ⟨a',u,v,b',hnd,hlaa,hau,huv,hvb,hbl⟩ := (fivePath_tuple g la lb).mp hp
  have ea : a' = a := (hla a').mp hlaa
  have eb : b' = b := (hlb b').mp (by rw [hg.2.1]; exact hbl)
  subst a'; subst b'
  exact ⟨u,v,hnd,hau,huv,hvb⟩

/-- Corrected graph-to-BB bridge. Sole marked-neighbor conditions are the
    additional premises satisfied by every zero-cost marked group. -/
theorem isolated_leafed_marked_edge_bb {n : Nat} (g : Graph n) (hg : C6Saturated g)
    (x y a b la lb : Fin n)
    (hax : g a x = true) (hbx : g b x = true)
    (hay : g a y = false) (hby : g b y = false)
    (hl : la ≠ lb) (halb : a ≠ lb)
    (hla : ∀ w, g la w = true ↔ w = a)
    (hlb : ∀ w, g lb w = true ↔ w = b)
    (honlyA : ∀ w, isMark g x y w → g a w = true → w = b)
    (honlyB : ∀ w, isMark g x y w → g b w = true → w = a) :
    ∃ u v : Fin n, u ≠ v ∧ bVertex g x y u ∧ bVertex g x y v ∧
      g a u = true ∧ g u v = true ∧ g v b = true := by
  obtain ⟨u,v,hnd,hau,huv,hvb⟩ := leaf_pair_three_path g hg a b la lb hl halb hla hlb
  have hav : a ≠ v := by intro e; subst v; simp at hnd
  have huv' : u ≠ v := by intro e; subst v; simp at hnd
  have hub : u ≠ b := by intro e; subst b; simp at hnd
  have hba : g b v = true := by rw [hg.2.1]; exact hvb
  have huy : u ≠ y := by intro e; subst u; rw [hay] at hau; contradiction
  have hvy : v ≠ y := by intro e; subst v; rw [hby] at hba; contradiction
  have hux : u ≠ x := by
    intro e; subst u
    have hmark : isMark g x y v := ⟨Ne.symm huv', hvy, Or.inl (by rw [hg.2.1]; exact huv)⟩
    exact hav (honlyB v hmark hba).symm
  have hvx : v ≠ x := by
    intro e; subst v
    have hmark : isMark g x y u := ⟨huv', huy, Or.inl huv⟩
    exact hub (honlyA u hmark hau)
  have huNo : ¬ (g u x = true ∨ g u y = true) := by
    intro he; exact hub (honlyA u ⟨hux,huy,he⟩ hau)
  have hvNo : ¬ (g v x = true ∨ g v y = true) := by
    intro he; exact hav (honlyB v ⟨hvx,hvy,he⟩ hba).symm
  have hufx : g u x = false := by cases e : g u x <;> simp_all
  have hufy : g u y = false := by cases e : g u y <;> simp_all
  have hvfx : g v x = false := by cases e : g v x <;> simp_all
  have hvfy : g v y = false := by cases e : g v y <;> simp_all
  have hua : g u a = true := by rw [hg.2.1]; exact hau
  have hvu : g v u = true := by rw [hg.2.1]; exact huv
  refine ⟨u,v,huv',?_,?_,hau,huv,hvb⟩
  · exact ⟨hux,huy,hufx,hufy,⟨a,Or.inl hax,hau⟩,⟨a,v,hav,hua,huv⟩⟩
  · exact ⟨hvx,hvy,hvfx,hvfy,⟨b,Or.inl hbx,hba⟩,⟨u,b,hub,hvu,hvb⟩⟩

theorem small_no_bb_support : ¬ ∃ u v : Fin 15,
    bVertex small 3 4 u ∧ bVertex small 3 4 v ∧
    small 9 u = true ∧ small u v = true ∧ small v 10 = true := by
  unfold bVertex
  decide

theorem far_no_bb_support : ¬ ∃ u v : Fin 20,
    bVertex far 3 4 u ∧ bVertex far 3 4 v ∧
    far 9 u = true ∧ far u v = true ∧ far v 10 = true := by
  unfold bVertex
  decide

/-- The adjacent pure four-ear and leafed marked edge in the actual graph. -/
def earAndMarked {n : Nat} (g : Graph n) (x y p q r a b la lb : Fin n) : Prop :=
  [x,y,p,q,r,a,b,la,lb].Nodup ∧ g x y = true ∧
  (∀ v, g p v = true ↔ v = x ∨ v = q) ∧
  (∀ v, g q v = true ↔ v = p ∨ v = r) ∧
  (∀ v, g r v = true ↔ v = q ∨ v = y) ∧
  g a x = true ∧ g b x = true ∧ g a y = false ∧ g b y = false ∧ g a b = true ∧
  (∀ v, g la v = true ↔ v = a) ∧ (∀ v, g lb v = true ↔ v = b)

theorem small_ear_and_marked : earAndMarked small 3 4 0 1 2 9 10 13 14 := by
  unfold earAndMarked
  decide
theorem far_ear_and_marked : earAndMarked far 3 4 0 1 2 9 10 13 14 := by
  unfold earAndMarked
  decide

/-- Exact closure of the peripheral vertex set after deleting hubs 3,4. -/
theorem small_peripheral_cut : ∀ u v : Fin 15, 9 ≤ u.val → v.val < 9 →
    v ≠ 3 → v ≠ 4 → small u v = false := by decide

theorem far_peripheral_cut : ∀ u v : Fin 20, 9 ≤ u.val → v.val < 9 →
    v ≠ 3 → v ≠ 4 → far u v = false := by decide

def inducedPeripheral {n : Nat} (g : Graph n) : Graph n := fun u v =>
  decide (9 ≤ u.val) && decide (9 ≤ v.val) && g u v

def withinThree {n : Nat} (g : Graph n) (x y : Fin n) : Bool :=
  (List.range 4).any fun k => (paths g k x).any (fun p => p.getLast? == some y)

theorem withinThree_sound {n : Nat} (g : Graph n) (x y : Fin n)
    (h : withinThree g x y = true) :
    ∃ k : Nat, k ≤ 3 ∧ ∃ p, SimpleFrom g k x p ∧ p.getLast? = some y := by
  simp only [withinThree, List.any_eq_true, List.mem_range, beq_iff_eq] at h
  obtain ⟨k,hk,p,hp,hy⟩ := h
  exact ⟨k,by omega,p,(paths_correct g k x p).mp hp,hy⟩

theorem small_peripheral_connected : ∀ v : Fin 15, 9 ≤ v.val →
    withinThree (inducedPeripheral small) 9 v = true := by decide

theorem far_peripheral_connected : ∀ v : Fin 20, 9 ≤ v.val →
    withinThree (inducedPeripheral far) 9 v = true := by decide

theorem far_vertex_distance_three :
    far 19 3 = false ∧ far 19 4 = false ∧
    (∀ v : Fin 20, ¬ (far 19 v = true ∧ (far v 3 = true ∨ far v 4 = true))) ∧
    far 19 15 = true ∧ far 15 11 = true ∧ far 11 3 = true := by decide

/-- For the 15-vertex counterexample, after deleting the leaves the
    peripheral mark graph is K4 and there are no B vertices at all. -/
theorem small_marks_k4 : ∀ u v : Fin 15,
    9 ≤ u.val → u.val ≤ 12 → 9 ≤ v.val → v.val ≤ 12 →
    (small u v = true ↔ u ≠ v) := by decide

theorem small_peripheral_b_empty : ∀ v : Fin 15, 9 ≤ v.val →
    ¬ bVertex small 3 4 v := by
  unfold bVertex
  decide

-- The exact quotient cycle-rank contribution of a complete graph on n
-- vertices, with phi(0)=0. Its recurrence avoids any division/truncation.
def phi : Nat → Nat
  | 0 => 0
  | n+1 => phi n + (n-1)

theorem phi_margin_two (n : Nat) : n ≤ phi n + 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    by_cases h : 2 ≤ n
    · simp [phi]; omega
    · have hsmall : n=0 ∨ n=1 := by omega
      rcases hsmall with h0 | h1 <;> subst n <;> decide

/-- Two hue cliques use distinct BB edges even on the same pair of
    old components; their rank includes the overlap excess max(o-1,0).
    l counts old-component-internal BB edges. -/
theorem refined_charge_rank_payment (w p cx cy o l delta : Nat)
    (hloops : w+p ≤ l+cx+cy)
    (hquot : l+phi cx+phi cy+(o-1) ≤ delta) :
    w+p+(o-1) ≤ delta+4 := by
  have hx := phi_margin_two cx
  have hy := phi_margin_two cy
  omega

theorem one_hue_charge_rank_payment (w p cx l delta : Nat)
    (hloops : w+p ≤ l+cx)
    (hquot : l+phi cx ≤ delta) : w+p ≤ delta+2 := by
  have hx := phi_margin_two cx
  omega

/-- Exact Euler-rank bridge using the enlarged payment for two hues. -/
theorem charge_peripheral_defect_bound
    (R b N G w p o k mu m Q rho delta S W E t : Nat) (d : Int)
    (hQ : Q+b+m = k+mu+G)
    (hR : rho+N+m = R+k+mu+1)
    (hDelta : Q+delta ≤ rho)
    (hPay : w+p+(o-1) ≤ delta+4)
    (hW : W+p = 2*t)
    (hd : d = (R : Int)+W+S+Q+E-N-G) :
    d ≥ (S : Int)+2*t+Q+E+w+(o-1)-b-5 := by
  omega

#print axioms withinThree_sound
#print axioms small_peripheral_cut
#print axioms far_peripheral_cut
#print axioms small_peripheral_connected
#print axioms far_peripheral_connected
#print axioms far_vertex_distance_three
#print axioms small_marks_k4
#print axioms small_peripheral_b_empty
#print axioms phi_margin_two
#print axioms refined_charge_rank_payment
#print axioms one_hue_charge_rank_payment
#print axioms charge_peripheral_defect_bound
#print axioms fivePath_tuple
#print axioms leaf_pair_three_path
#print axioms isolated_leafed_marked_edge_bb
#print axioms paths_correct
#print axioms checkSat_sound
#print axioms small_saturated
#print axioms far_saturated
#print axioms small_no_bb_support
#print axioms far_no_bb_support
#print axioms small_ear_and_marked
#print axioms far_ear_and_marked
end ReviewMarked20
