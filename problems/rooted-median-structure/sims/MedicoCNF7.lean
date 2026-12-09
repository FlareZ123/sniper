import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Dimacs

/- Exact eight-dimensional CNF reduction. Vertex variables are zero-based,
   and DIMACS serialization adds one. Boundary variables compress the zero
   bit of the vertex index. The formulas use only ordinary Boolean families. -/
namespace MedicoCNF7
open Std.Sat
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Lit := Literal Nat
abbrev Raw := List Lit
abbrev Family := Nat → Bool

def vertices : List Nat := List.range 256
def indices : List Nat := List.range 8
def dir (i : Nat) : Nat := 2^i
def dirs : List Nat := indices.map dir
def low (i x : Nat) : Bool := x &&& dir i == 0
def flips (x y : Nat) : List Nat := dirs.filter fun b => (x ^^^ y) &&& b != 0
def wt (x : Nat) : Nat := (dirs.filter fun b => x &&& b != 0).length
def boundary (F : Family) (i x : Nat) : Bool := F x && F (x ^^^ dir i)
def H (i x : Nat) : Nat := 256 + i*128 + ((x >>> (i+1)) <<< i) + (x &&& (dir i - 1))
def unpack (i y : Nat) : Nat := ((y >>> i) <<< (i+1)) + (y &&& (dir i - 1))
def decodeI (t : Nat) : Nat := (t-256)/128
def decodeX (t : Nat) : Nat := unpack (decodeI t) ((t-256)%128)
def assignment (F : Family) (t : Nat) : Bool := if t < 256 then F t else boundary F (decodeI t) (decodeX t)

def pos (x : Nat) : Lit := (x,true)
def neg (x : Nat) : Lit := (x,false)
def pairs : List (Nat × Nat) := indices.flatMap fun i => (indices.filter (fun j => i < j)).map fun j => (i,j)
def triples : List (Nat × Nat × Nat) := indices.flatMap fun i => (indices.filter (fun j => i < j)).flatMap fun j => (indices.filter (fun k => j < k)).map fun k => (i,j,k)
def free (a b c : Nat) : List Nat := [0,c,b,b+c,a,a+c,a+b,a+b+c]
def pairWitnesses (i j : Nat) : List Nat := vertices.filter fun x => x &&& (dir i + dir j) == 0

def zeroClauses : List Raw := [[neg 0]]
def pairClauses : List Raw := pairs.map fun (i,j) => (pairWitnesses i j).map pos
def edgeClauses : List Raw := indices.flatMap fun i => (vertices.filter (low i)).flatMap fun x =>
  [[neg (H i x),pos x],[neg (H i x),pos (x ^^^ dir i)],[pos (H i x),neg x,neg (x ^^^ dir i)]]
def firstClauses : List Raw := vertices.flatMap fun x => vertices.filterMap fun y =>
  if (flips x y).length < 2 then none else some ([neg x,neg y] ++ (flips x y).map (fun b => pos (x ^^^ b)))
def boundaryClauses : List Raw := indices.flatMap fun i => (vertices.filter (low i)).flatMap fun x =>
  (vertices.filter (low i)).filterMap fun y =>
    if (flips x y).length < 2 then none else some ([neg (H i x),neg (H i y)] ++ (flips x y).map (fun b => pos (H i (x ^^^ b))))
def punctureClauses : List Raw := triples.flatMap fun (i,j,k) =>
  let a := dir i; let b := dir j; let c := dir k
  (vertices.filter (fun x => x &&& (a+b+c) == 0)).flatMap fun x =>
    [0,a,b,c].map fun z => pos (x ||| z) :: ((free a b c).filter (· != z)).map (fun q => neg (x ||| q))
def rankClauses (k : Nat) : List Raw := [[pos (2^k-1)]] ++ (vertices.filter (fun x => wt x < k)).map (fun x => [neg x])
def raw (k : Nat) : List Raw := zeroClauses ++ pairClauses ++ edgeClauses ++ firstClauses ++ boundaryClauses ++ punctureClauses ++ rankClauses k
def cnf (k : Nat) : CNF Nat := ⟨((raw k).map CNF.Clause.ofLiterals).toArray⟩

-- A normalized rank-k counterexample to the pair-viability / puncture claim.
-- The first-step conditions are equivalent to cube/boundary isometry by
-- iteration, and the puncture condition is exactly exclusion of missing
-- corners with at most one nonzero bit among the three free coordinates.
structure Counterexample (F : Family) (k : Nat) : Prop where
  nozero : F 0 = false
  pair : ∀ i j, i < j → j < 8 → ∃ x ∈ pairWitnesses i j, F x = true
  first : ∀ x y, x < 256 → y < 256 → x ≠ y → F x = true → F y = true → ∃ b ∈ flips x y, F (x ^^^ b) = true
  bound : ∀ i x y, i < 8 → x < 256 → y < 256 → low i x = true → low i y = true → x ≠ y → boundary F i x = true → boundary F i y = true → ∃ b ∈ flips x y, boundary F i (x ^^^ b) = true
  puncture : ∀ i j l x z, i < j → j < l → l < 8 → x < 256 → x &&& (dir i + dir j + dir l) = 0 → z ∈ [0,dir i,dir j,dir l] → (∀ q ∈ free (dir i) (dir j) (dir l), q ≠ z → F (x ||| q) = true) → F (x ||| z) = true
  rank : F (2^k-1) = true
  minimum : ∀ x, x < 256 → wt x < k → F x = false

-- The finite decoder check does not use native_decide.
theorem decode_finite : ∀ i : Fin 8, ∀ x : Fin 256,
    low i.val x.val = true → 256 ≤ H i.val x.val ∧ decodeI (H i.val x.val) = i.val ∧ decodeX (H i.val x.val) = x.val := by decide

theorem assign_v (F : Family) (x : Nat) (hx : x < 256) : assignment F x = F x := by simp [assignment,hx]
theorem assign_h (F : Family) (i x : Nat) (hi : i < 8) (hx : x < 256) (hl : low i x = true) : assignment F (H i x) = boundary F i x := by
  obtain ⟨ha,hb,hc⟩ := decode_finite ⟨i,hi⟩ ⟨x,hx⟩ hl
  change 256 ≤ H i x at ha
  change decodeI (H i x) = i at hb
  change decodeX (H i x) = x at hc
  simp [assignment, show ¬ H i x < 256 by omega,hb,hc]

theorem mem_vertices (x : Nat) : x ∈ vertices ↔ x < 256 := by simp [vertices]
theorem mem_indices (i : Nat) : i ∈ indices ↔ i < 8 := by simp [indices]
theorem dir_lt (i : Nat) (hi : i < 8) : dir i < 256 := by
  have h : ∀ i : Fin 8, dir i.val < 256 := by decide
  exact h ⟨i,hi⟩
theorem flip_lt (x b : Nat) (hx : x < 256) (hb : b ∈ dirs) : x ^^^ b < 256 := by
  have hb' : b < 256 := by
    simp only [dirs,List.mem_map] at hb
    obtain ⟨i,hi,rfl⟩ := hb
    exact dir_lt i ((mem_indices i).mp hi)
  exact Nat.xor_lt_two_pow (n:=8) hx hb'

theorem flip_low_finite : ∀ i j : Fin 8, ∀ x : Fin 256, i ≠ j → low i.val (x.val ^^^ dir j.val) = low i.val x.val := by decide

theorem low_flip (i x y b : Nat) (hi : i < 8) (hx : x < 256) (hxl : low i x = true) (hyl : low i y = true) (hb : b ∈ flips x y) : low i (x ^^^ b) = true := by
  simp only [flips,List.mem_filter,dirs,List.mem_map,ne_eq,bne_iff_ne] at hb
  obtain ⟨⟨j,hj,rfl⟩,hd⟩ := hb
  have hj' := (mem_indices j).mp hj
  have hne : i ≠ j := by
    intro h; subst j
    have hx0 : x &&& dir i = 0 := by simpa [low] using hxl
    have hy0 : y &&& dir i = 0 := by simpa [low] using hyl
    -- XOR distributes over AND.
    have he : (x ^^^ y) &&& dir i = 0 := by rw [Nat.and_xor_distrib_right,hx0,hy0]; decide
    exact hd he
  have h := flip_low_finite ⟨i,hi⟩ ⟨j,hj'⟩ ⟨x,hx⟩ (by intro h; exact hne (congrArg Fin.val h))
  exact h.trans hxl

theorem mem_flips_dirs (x y b : Nat) (h : b ∈ flips x y) : b ∈ dirs := (List.mem_filter.mp h).1
theorem flips_nonzero (x y : Nat) (h : (flips x y).length ≥ 2) : x ≠ y := by
  intro e; subst y
  have he : flips x x = [] := by
    unfold flips
    apply List.filter_eq_nil_iff.mpr
    simp
  simp [he] at h

theorem rank_lt (k : Nat) (hk : k ≤ 8) : 2^k-1 < 256 := by
  have h : ∀ k : Fin 9, 2^k.val-1 < 256 := by decide
  exact h ⟨k,by omega⟩

theorem or_lt (x y : Nat) (hx : x < 256) (hy : y < 256) : x ||| y < 256 := Nat.or_lt_two_pow (n:=8) hx hy

theorem free_lt_finite : ∀ i j l : Fin 8, i.val < j.val → j.val < l.val → (free (dir i.val) (dir j.val) (dir l.val)).all (fun q => q < 256) = true := by decide

theorem free_lt (i j l q : Nat) (hi : i < j) (hj : j < l) (hl : l < 8) (hq : q ∈ free (dir i) (dir j) (dir l)) : q < 256 := by
  have h := free_lt_finite ⟨i,by omega⟩ ⟨j,by omega⟩ ⟨l,hl⟩ hi hj
  have h' := (List.all_eq_true.mp h) q hq
  exact of_decide_eq_true h'

theorem small_free (a b c z : Nat) (h : z ∈ [0,a,b,c]) : z ∈ free a b c := by simp [free] at *; omega

-- A raw clause is satisfied exactly when one listed literal is true.
def satisfied (A : Nat → Bool) (C : Raw) : Prop := ∃ l ∈ C, A l.1 = l.2

theorem sat_raw (A : Nat → Bool) (C : Raw) : CNF.Clause.Sat A (CNF.Clause.ofLiterals C) ↔ satisfied A C := by
  simp [CNF.Clause.Sat,CNF.Clause.eval,satisfied,List.any_eq_true]

theorem sat_cnf (A : Nat → Bool) (k : Nat) : CNF.Sat A (cnf k) ↔ ∀ C ∈ raw k, satisfied A C := by
  simp [CNF.sat_iff_all_mem_sat,cnf,CNF.Internal.mem_iff,sat_raw]

theorem pos_sat (A : Nat → Bool) (C : Raw) (x : Nat) (h : pos x ∈ C) (hx : A x = true) : satisfied A C := ⟨pos x,h,hx⟩
theorem neg_sat (A : Nat → Bool) (C : Raw) (x : Nat) (h : neg x ∈ C) (hx : A x = false) : satisfied A C := ⟨neg x,h,hx⟩

theorem mem_pairs (i j : Nat) (h : (i,j) ∈ pairs) : i < j ∧ j < 8 := by
  simp only [pairs,List.mem_flatMap,List.mem_map,List.mem_filter,mem_indices,decide_eq_true_eq,Prod.mk.injEq] at h
  obtain ⟨a,ha,b,⟨hb,hlt⟩,hai,hbj⟩ := h
  omega

theorem mem_triples (i j l : Nat) (h : (i,j,l) ∈ triples) : i < j ∧ j < l ∧ l < 8 := by
  simp only [triples,List.mem_flatMap,List.mem_map,List.mem_filter,mem_indices,decide_eq_true_eq,Prod.mk.injEq] at h
  obtain ⟨a,ha,b,⟨hb,hab⟩,c,⟨hc,hbc⟩,hai,hbj,hcl⟩ := h
  omega

theorem sat_zero (F : Family) (k : Nat) (ce : Counterexample F k) : ∀ C ∈ zeroClauses, satisfied (assignment F) C := by
  intro C h; simp only [zeroClauses,List.mem_singleton] at h; subst C
  exact neg_sat _ _ 0 (by simp) (by rw [assign_v F 0 (by decide),ce.nozero])

theorem sat_pairs (F : Family) (k : Nat) (ce : Counterexample F k) : ∀ C ∈ pairClauses, satisfied (assignment F) C := by
  intro C h
  simp only [pairClauses,List.mem_map] at h
  obtain ⟨⟨i,j⟩,hp,rfl⟩ := h
  obtain ⟨hlt,hj⟩ := mem_pairs i j hp
  obtain ⟨x,hx,hFx⟩ := ce.pair i j hlt hj
  apply pos_sat _ _ x (List.mem_map.mpr ⟨x,hx,rfl⟩)
  have hv := (mem_vertices x).mp (List.mem_filter.mp hx).1
  rw [assign_v F x hv,hFx]

theorem sat_edges (F : Family) (k : Nat) (_ce : Counterexample F k) : ∀ C ∈ edgeClauses, satisfied (assignment F) C := by
  intro C h
  simp only [edgeClauses,List.mem_flatMap,List.mem_filter] at h
  obtain ⟨i,hi,x,⟨hx,hl⟩,hC⟩ := h
  have hi' := (mem_indices i).mp hi
  have hx' := (mem_vertices x).mp hx
  have hd : dir i ∈ dirs := List.mem_map.mpr ⟨i,hi,rfl⟩
  have hf := flip_lt x (dir i) hx' hd
  have A := assign_v F x hx'
  have B := assign_v F (x ^^^ dir i) hf
  have J := assign_h F i x hi' hx' hl
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hC
  rcases hC with e|e|e <;> subst C
  all_goals
    cases h1 : F x <;> cases h2 : F (x ^^^ dir i) <;>
      simp [satisfied,pos,neg,A,B,J,boundary,h1,h2]

theorem sat_first (F : Family) (k : Nat) (ce : Counterexample F k) : ∀ C ∈ firstClauses, satisfied (assignment F) C := by
  intro C h
  simp only [firstClauses,List.mem_flatMap,List.mem_filterMap] at h
  obtain ⟨x,hx,y,hy,hC⟩ := h
  have hx' := (mem_vertices x).mp hx
  have hy' := (mem_vertices y).mp hy
  split at hC
  · contradiction
  · next hn =>
    injection hC with he; subst C
    cases h1 : F x
    · exact neg_sat _ _ x (by simp) (by rw [assign_v F x hx',h1])
    cases h2 : F y
    · exact neg_sat _ _ y (by simp) (by rw [assign_v F y hy',h2])
    obtain ⟨b,hb,hFb⟩ := ce.first x y hx' hy' (flips_nonzero x y (by omega)) h1 h2
    apply pos_sat _ _ (x ^^^ b)
    · apply List.mem_append_right
      exact List.mem_map.mpr ⟨b,hb,rfl⟩
    · rw [assign_v F _ (flip_lt x b hx' (mem_flips_dirs x y b hb)),hFb]

theorem sat_boundaries (F : Family) (k : Nat) (ce : Counterexample F k) : ∀ C ∈ boundaryClauses, satisfied (assignment F) C := by
  intro C h
  simp only [boundaryClauses,List.mem_flatMap,List.mem_filter,List.mem_filterMap] at h
  obtain ⟨i,hi,x,⟨hx,hxl⟩,y,⟨hy,hyl⟩,hC⟩ := h
  have hi' := (mem_indices i).mp hi
  have hx' := (mem_vertices x).mp hx
  have hy' := (mem_vertices y).mp hy
  split at hC
  · contradiction
  · next hn =>
    injection hC with he; subst C
    cases h1 : boundary F i x
    · exact neg_sat _ _ (H i x) (by simp) (by rw [assign_h F i x hi' hx' hxl,h1])
    cases h2 : boundary F i y
    · exact neg_sat _ _ (H i y) (by simp) (by rw [assign_h F i y hi' hy' hyl,h2])
    obtain ⟨b,hb,hFb⟩ := ce.bound i x y hi' hx' hy' hxl hyl (flips_nonzero x y (by omega)) h1 h2
    apply pos_sat _ _ (H i (x ^^^ b))
    · apply List.mem_append_right
      exact List.mem_map.mpr ⟨b,hb,rfl⟩
    · rw [assign_h F i _ hi' (flip_lt x b hx' (mem_flips_dirs x y b hb)) (low_flip i x y b hi' hx' hxl hyl hb),hFb]

theorem sat_punctures (F : Family) (k : Nat) (ce : Counterexample F k) : ∀ C ∈ punctureClauses, satisfied (assignment F) C := by
  intro C h
  simp only [punctureClauses,List.mem_flatMap,List.mem_filter,List.mem_map] at h
  obtain ⟨⟨i,j,l⟩,ht,x,⟨hx,hmask⟩,z,hz,rfl⟩ := h
  obtain ⟨hij,hjl,hl⟩ := mem_triples i j l ht
  have hx' := (mem_vertices x).mp hx
  have hmask' : x &&& (dir i + dir j + dir l) = 0 := by simpa using hmask
  classical
  by_cases h : ∀ q ∈ free (dir i) (dir j) (dir l), q ≠ z → F (x ||| q) = true
  · apply pos_sat _ _ (x ||| z) (by simp)
    rw [assign_v F _ (or_lt x z hx' (free_lt i j l z hij hjl hl (small_free _ _ _ _ hz)))]
    exact ce.puncture i j l x z hij hjl hl hx' hmask' hz h
  · have hh : ∃ q, q ∈ free (dir i) (dir j) (dir l) ∧ q ≠ z ∧ F (x ||| q) = false := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro q hq hqz
      cases e : F (x ||| q)
      · exact False.elim (hn ⟨q,hq,hqz,e⟩)
      · rfl
    obtain ⟨q,hq,hqz,hFq⟩ := hh
    apply neg_sat _ _ (x ||| q)
    · apply List.mem_cons_of_mem
      apply List.mem_map.mpr
      exact ⟨q,List.mem_filter.mpr ⟨hq,by simpa using hqz⟩,rfl⟩
    · rw [assign_v F _ (or_lt x q hx' (free_lt i j l q hij hjl hl hq))]
      simpa using hFq

theorem sat_rank (F : Family) (k : Nat) (hk : k ≤ 8) (ce : Counterexample F k) : ∀ C ∈ rankClauses k, satisfied (assignment F) C := by
  intro C h
  simp only [rankClauses,List.mem_append,List.mem_singleton,List.mem_map,List.mem_filter] at h
  rcases h with rfl|⟨x,⟨hx,hw⟩,rfl⟩
  · exact pos_sat _ _ (2^k-1) (by simp) (by rw [assign_v F _ (rank_lt k hk),ce.rank])
  · have hx' := (mem_vertices x).mp hx
    exact neg_sat _ _ x (by simp) (by rw [assign_v F x hx',ce.minimum x hx' (by simpa using hw)])

-- Every family satisfying the normalized mathematical counterexample
-- conditions induces an assignment satisfying the generated CNF.
theorem counterexample_sat (F : Family) (k : Nat) (hk : k ≤ 8) (ce : Counterexample F k) : CNF.Sat (assignment F) (cnf k) := by
  apply (sat_cnf _ _).mpr
  intro C h
  simp only [raw,List.mem_append] at h
  rcases h with ((((((h|h)|h)|h)|h)|h)|h)
  · exact sat_zero F k ce C h
  · exact sat_pairs F k ce C h
  · exact sat_edges F k ce C h
  · exact sat_first F k ce C h
  · exact sat_boundaries F k ce C h
  · exact sat_punctures F k ce C h
  · exact sat_rank F k hk ce C h

theorem no_counterexample_of_lrat (F : Family) (k : Nat) (hk : k ≤ 8)
    (proof : Array Std.Tactic.BVDecide.LRAT.IntAction)
    (checked : Std.Tactic.BVDecide.LRAT.check proof (cnf k) = true) : ¬Counterexample F k := by
  intro ce
  exact (CNF.unsat_iff_not_sat.mp (Std.Tactic.BVDecide.LRAT.check_sound proof (cnf k) checked)) _ (counterexample_sat F k hk ce)

#print axioms counterexample_sat
#print axioms no_counterexample_of_lrat
end MedicoCNF7

-- Serialize the exact kernel-checked reduction, or check an LRAT directly
-- against it (no DIMACS parser is needed on the verification path).
def main (args : List String) : IO UInt32 := do
  match args with
  | ["emit", rank, path] =>
    let some k := rank.toNat? | throw (IO.userError "bad rank")
    IO.FS.writeFile path (Std.Sat.CNF.dimacs (MedicoCNF7.cnf k))
    return 0
  | ["check", rank, path] =>
    let some k := rank.toNat? | throw (IO.userError "bad rank")
    let cnf := MedicoCNF7.cnf k
    let proof ← Std.Tactic.BVDecide.LRAT.loadLRATProof path
    IO.println s!"Rank {k}: {cnf.clauses.size} clauses, {proof.size} LRAT actions"
    if Std.Tactic.BVDecide.LRAT.check proof cnf then
      IO.println "VERIFIED: Lean Std LRAT.check = true"
      return 0
    else
      IO.println "REJECTED"
      return 1
  | _ => throw (IO.userError "usage: MedicoCNF7 emit|check RANK PATH")
