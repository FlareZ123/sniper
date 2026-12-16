import Std

namespace SplitUnit24
abbrev Edge := Nat × Nat
abbrev Graph := List Edge
abbrev Matching := List Edge

-- All encodings use lexicographic unordered pairs, with smaller endpoint first.
def allEdges (n : Nat) : List Edge :=
  (List.range n).flatMap fun i => (List.range (n-i-1)).map fun j => (i,i+j+1)

def graphEdges (n g : Nat) : Graph :=
  (allEdges n).zipIdx.filterMap fun (e,i) => if g.testBit i then some e else none

def ordered (a b : Nat) : Edge := if a < b then (a,b) else (b,a)

def neighbors (n g v : Nat) : List Nat :=
  (List.range n).filter fun u => (graphEdges n g).contains (ordered u v)

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def splitEdges (n g v : Nat) (A B : List Nat) : Graph :=
  (graphEdges n g).filter (fun (i,j) => i != v && j != v) ++ [(v,n)] ++
  A.map (ordered v) ++ B.map (ordered n)

def minimalSplits (n g v : Nat) : List Graph :=
  let ns := neighbors n g v
  let ts := choose 3 ns
  ts.flatMap fun A => ts.filterMap fun B =>
    if ns.all (fun u => A.contains u || B.contains u) then some (splitEdges n g v A B) else none

-- A witness is a template graph mask and an explicit permutation from
-- its canonical labels to the split's labels. No graph-isomorphism oracle
-- is trusted by this checker.
abbrev CoverWitness := Nat × List Nat

def validPermutation (n : Nat) (p : List Nat) : Bool :=
  p.length == n && p.all (· < n) && decide p.Nodup

def embeds (n t : Nat) (g : Graph) (p : List Nat) : Bool :=
  validPermutation n p && (graphEdges n t).all fun (i,j) =>
    g.contains (ordered (p[i]?.getD n) (p[j]?.getD n))

def coverCase (n : Nat) (templates : List Nat) (g : Graph) (w : CoverWitness) : Bool :=
  templates.contains w.1 && embeds n w.1 g w.2

def coverCases (n : Nat) (templates : List Nat) (gs : List Graph) (ws : List CoverWitness) : Bool :=
  match gs,ws with
  | [],[] => true
  | g::gs,w::ws => coverCase n templates g w && coverCases n templates gs ws
  | _,_ => false

theorem coverCases_sound {n : Nat} {ts : List Nat} {gs : List Graph} {ws : List CoverWitness}
    (h : coverCases n ts gs ws = true) : ∀ g ∈ gs, ∃ w ∈ ws, coverCase n ts g w = true := by
  induction gs generalizing ws with
  | nil => simp
  | cons g gs ih =>
    cases ws with
    | nil => simp [coverCases] at h
    | cons w ws =>
      simp only [coverCases, Bool.and_eq_true] at h
      intro x hx
      rcases List.mem_cons.mp hx with hx | hx
      · exact ⟨w, by simp, hx ▸ h.1⟩
      · obtain ⟨w',hw',hcov⟩ := ih h.2 x hx
        exact ⟨w', List.mem_cons_of_mem _ hw', hcov⟩

-- A four-matching and a squarefree four-monomial column are checked against
-- their literal combinatorial definitions, not a precomputed rank oracle.
def validMatching (n g : Nat) (m : Matching) : Bool :=
  m.length == 4 && m.all ((graphEdges n g).contains ·) &&
    decide (m.flatMap fun (i,j) => [i,j]).Nodup

def validColumn (n s : Nat) : Bool :=
  s < 2^n && ((List.range n).filter (s.testBit ·)).length == 4

def coefficient (m : Matching) (s : Nat) : Int :=
  m.foldl (fun c (i,j) => c * ((if s.testBit i then 1 else 0) - (if s.testBit j then 1 else 0))) 1

def rowMatrix (ms : List Matching) (ss : List Nat) : List (List Int) :=
  ms.map fun m => ss.map (coefficient m)

-- Rows and columns are supplied in pivot order. Each step checks a unit
-- leading entry, subtracts its integral multiple from the remaining rows,
-- and recurses on the trailing square matrix. This certifies determinant ±1.
def unitElimAux : Nat → List (List Int) → Bool
  | 0, [] => true
  | 0, _::_ => false
  | _+1, [] => false
  | _+1, []::_ => false
  | fuel+1, (a::r)::rs =>
    if a == 1 || a == -1 then
      let rs' := rs.map fun s => match s with
        | [] => []
        | b::t => if b == 0 then t else List.zipWith (fun x y => x - (a*b)*y) t r
      unitElimAux fuel rs'
    else false

def unitElim (rows : List (List Int)) : Bool := unitElimAux rows.length rows

def rankTarget (n : Nat) : Nat := if n == 9 then 42 else if n == 10 then 90 else 0

def unitMinor (n g : Nat) (ms : List Matching) (ss : List Nat) : Bool :=
  rankTarget n > 0 && ms.length == rankTarget n && ss.length == rankTarget n &&
  ms.all (validMatching n g) && ss.all (validColumn n) && decide ss.Nodup &&
  unitElim (rowMatrix ms ss)

def RankCertificate (n g : Nat) : Prop := ∃ ms ss, unitMinor n g ms ss = true

theorem rank_of_covered {n : Nat} {ts : List Nat} {g : Graph} {w : CoverWitness}
    (h : coverCase n ts g w = true) (ht : ∀ t ∈ ts, RankCertificate n t) :
    ∃ t p, RankCertificate n t ∧ embeds n t g p = true := by
  simp only [coverCase, Bool.and_eq_true] at h
  exact ⟨w.1,w.2,ht _ (List.contains_iff_mem.mp h.1),h.2⟩

#print axioms coverCases_sound
#print axioms rank_of_covered


-- Only the integer-module identities needed for the rank argument.
-- In particular the carrier may be the additive group of any field,
-- with integer scalars interpreted in that field, in any characteristic.
structure ZSpace (F : Type u) where
  zero : F
  add : F → F → F
  smul : Int → F → F
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  smul_zero : ∀ c, smul c zero = zero
  zero_smul : ∀ a, smul 0 a = zero
  one_smul : ∀ a, smul 1 a = a
  smul_add : ∀ c a b, smul c (add a b) = add (smul c a) (smul c b)
  add_smul : ∀ c d a, smul (c+d) a = add (smul c a) (smul d a)
  mul_smul : ∀ c d a, smul (c*d) a = smul c (smul d a)

variable {F : Type u} (M : ZSpace F)

theorem zero_add (a : F) : M.add M.zero a = a := by rw [M.add_comm, M.add_zero]

theorem add_four (a b c d : F) : M.add (M.add a b) (M.add c d) = M.add (M.add a c) (M.add b d) := by
  rw [M.add_assoc, ← M.add_assoc b c d, M.add_comm b c, M.add_assoc c b d, ← M.add_assoc]

def dot : List Int → List F → F
  | a::r,x::xs => M.add (M.smul a x) (dot r xs)
  | _,_ => M.zero

theorem dot_zip_sub (r s : List Int) (v : List F) (c : Int) (h : r.length = s.length) :
    dot M (List.zipWith (fun a b => a-c*b) r s) v = M.add (dot M r v) (M.smul (-c) (dot M s v)) := by
  induction r generalizing s v with
  | nil =>
    cases s with
    | nil => simp [dot, M.smul_zero, M.add_zero]
    | cons b s => simp at h
  | cons a r ih =>
    cases s with
    | nil => simp at h
    | cons b s =>
      have hr : r.length = s.length := by simpa using h
      cases v with
      | nil => simp [dot, M.smul_zero, M.add_zero]
      | cons x xs =>
        simp only [List.zipWith, dot]
        have hcoef : a-c*b = a+(-c)*b := by simp [Int.sub_eq_add_neg, Int.neg_mul]
        rw [hcoef, M.add_smul, M.mul_smul, ih s xs hr, M.smul_add]
        exact add_four M _ _ _ _

theorem dot_zero (r : List Int) (v : List F) (h : ∀ x ∈ v, x = M.zero) : dot M r v = M.zero := by
  induction r generalizing v with
  | nil => rfl
  | cons a r ih =>
    cases v with
    | nil => rfl
    | cons x xs =>
      have hx := h x (by simp)
      have ht : ∀ y ∈ xs, y = M.zero := fun y hy => h y (List.mem_cons_of_mem _ hy)
      simp [dot, hx, M.smul_zero, ih xs ht, M.add_zero]

theorem unitElimAux_injective (fuel : Nat) (rows : List (List Int)) (v : List F)
    (hr : rows.length = fuel) (hs : ∀ r ∈ rows, r.length = fuel) (hv : v.length = fuel)
    (hc : unitElimAux fuel rows = true) (hn : ∀ r ∈ rows, dot M r v = M.zero) :
    ∀ x ∈ v, x = M.zero := by
  induction fuel generalizing rows v with
  | zero =>
    cases v with
    | nil => simp
    | cons x xs => simp at hv
  | succ fuel ih =>
    cases rows with
    | nil => simp at hr
    | cons first rows =>
      cases first with
      | nil => simp [unitElimAux] at hc
      | cons a r =>
        cases v with
        | nil => simp at hv
        | cons x xs =>
          have hrows : rows.length = fuel := by simpa using hr
          have hrl : r.length = fuel := by have h := hs (a::r) (by simp); simpa using h
          have hxsl : xs.length = fuel := by simpa using hv
          simp only [unitElimAux] at hc
          split at hc
          · rename_i ha'
            have ha : a = 1 ∨ a = -1 := by simpa using ha'
            let tailRows := rows.map fun s => match s with
              | [] => []
              | b::t => if b == 0 then t else List.zipWith (fun x y => x-(a*b)*y) t r
            change unitElimAux fuel tailRows = true at hc
            have htlen : tailRows.length = fuel := by simp [tailRows, hrows]
            have hshape : ∀ t ∈ tailRows, t.length = fuel := by
              intro t ht
              obtain ⟨s,hm,he⟩ := List.mem_map.mp ht
              subst t
              have hsl := hs s (List.mem_cons_of_mem _ hm)
              cases s with
              | nil => simp at hsl
              | cons b t =>
                have htl : t.length = fuel := by simpa using hsl
                change (if b == 0 then t else List.zipWith (fun x y => x-(a*b)*y) t r).length = fuel
                by_cases hb : b = 0 <;> simp [hb, htl, hrl]
            have hfirst := hn (a::r) (by simp)
            have htailZero : ∀ t ∈ tailRows, dot M t xs = M.zero := by
              intro t ht
              obtain ⟨s,hm,he⟩ := List.mem_map.mp ht
              subst t
              have hsl := hs s (List.mem_cons_of_mem _ hm)
              have hsz := hn s (List.mem_cons_of_mem _ hm)
              cases s with
              | nil => simp at hsl
              | cons b t =>
                change dot M (if b == 0 then t else List.zipWith (fun x y => x-(a*b)*y) t r) xs = M.zero
                by_cases hb : b = 0
                · subst b
                  simpa [dot, M.zero_smul, zero_add M] using hsz
                · have hlen : (b::t).length = (a::r).length := by simp [hsl, hrl]
                  have hh := dot_zip_sub M (b::t) (a::r) (x::xs) (a*b) hlen
                  rw [hsz, hfirst, M.smul_zero, M.add_zero] at hh
                  have hcoef : b-(a*b)*a = 0 := by rcases ha with rfl | rfl <;> simp
                  simpa [hb, List.zipWith, dot, hcoef, M.zero_smul, zero_add M] using hh
            have hall := ih tailRows xs htlen hshape hxsl hc htailZero
            have hdz := dot_zero M r xs hall
            have hax : M.smul a x = M.zero := by simpa [dot, hdz, M.add_zero] using hfirst
            have haa : a*a=1 := by rcases ha with rfl | rfl <;> decide
            have hx : x = M.zero := calc
              x = M.smul (a*a) x := by rw [haa, M.one_smul]
              _ = M.smul a (M.smul a x) := M.mul_smul _ _ _
              _ = M.zero := by rw [hax, M.smul_zero]
            intro y hy
            rcases List.mem_cons.mp hy with he | he
            · exact he ▸ hx
            · exact hall y he
          · contradiction

theorem unitElim_injective (rows : List (List Int)) (v : List F)
    (hs : ∀ r ∈ rows, r.length = rows.length) (hv : v.length = rows.length)
    (hc : unitElim rows = true) (hn : ∀ r ∈ rows, dot M r v = M.zero) :
    ∀ x ∈ v, x = M.zero := unitElimAux_injective M rows.length rows v rfl hs hv hc hn

-- This is the exact coefficient matrix tested by the certificate, not a
-- separate arithmetic example. The supplied vector has one coordinate for
-- each checked squarefree monomial column.
theorem unitMinor_injective {n g : Nat} {ms : List Matching} {ss : List Nat} (v : List F)
    (hc : unitMinor n g ms ss = true) (hv : v.length = rankTarget n)
    (hn : ∀ r ∈ rowMatrix ms ss, dot M r v = M.zero) : ∀ x ∈ v, x = M.zero := by
  have h : (rankTarget n > 0) ∧ ms.length = rankTarget n ∧ ss.length = rankTarget n ∧
      ms.all (validMatching n g) = true ∧ ss.all (validColumn n) = true ∧ ss.Nodup ∧
      unitElim (rowMatrix ms ss) = true := by
    simpa [unitMinor, Bool.and_eq_true, and_assoc] using hc
  have hrow : (rowMatrix ms ss).length = rankTarget n := by simp [rowMatrix, h.2.1]
  apply unitElim_injective M (rowMatrix ms ss) v _ (hv.trans hrow.symm) h.2.2.2.2.2.2 hn
  intro r hr
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hr
  simp [hrow, h.2.2.1]

#print axioms unitMinor_injective

#print axioms dot_zip_sub
#print axioms unitElimAux_injective
#print axioms unitElim_injective


-- All sets are represented by duplicate-free sublists of one ordered universe.
-- This is a genuine arbitrary-size-of-attachments lemma (not a finite search).
theorem common_of_large {N A B : List Nat} (hN : N.Nodup) (hA : A.Sublist N) (hB : B.Sublist N)
    (hlarge : N.length < A.length + B.length) : ∃ z, z ∈ A ∧ z ∈ B := by
  classical
  by_cases h : ∃ z, z ∈ A ∧ z ∈ B
  · exact h
  · exfalso
    have hn : (A++B).Nodup := List.nodup_append.mpr ⟨hA.nodup hN,hB.nodup hN,by
      intro a ha b hb he
      subst b
      exact h ⟨a,ha,hb⟩⟩
    have hs : (A++B) ⊆ N := by
      intro z hz
      rcases List.mem_append.mp hz with hz | hz
      · exact hA.subset hz
      · exact hB.subset hz
    have hl := hn.length_le_of_subset hs
    simp only [List.length_append] at hl
    omega

theorem shrink3_aux (N : List Nat) (hN : N.Nodup) (hsize : N.length ≤ 6)
    (total : Nat) (A B : List Nat) (ht : A.length+B.length = total)
    (hA : A.Sublist N) (hB : B.Sublist N) (ha : 3 ≤ A.length) (hb : 3 ≤ B.length)
    (hcover : ∀ z ∈ N, z ∈ A ∨ z ∈ B) :
    ∃ (A' B' : List Nat), A'.Sublist A ∧ B'.Sublist B ∧ A'.length=3 ∧ B'.length=3 ∧
      (∀ z ∈ N, z ∈ A' ∨ z ∈ B') := by
  induction total using Nat.strongRecOn generalizing A B with
  | ind total ih =>
    by_cases ha3 : A.length = 3
    · by_cases hb3 : B.length = 3
      · exact ⟨A,B,List.Sublist.refl _,List.Sublist.refl _,ha3,hb3,hcover⟩
      · obtain ⟨z,hza,hzb⟩ := common_of_large hN hA hB (by omega)
        have hsl : (B.erase z).Sublist B := List.erase_sublist
        have hl := List.length_erase_of_mem hzb
        have hcov : ∀ x ∈ N, x ∈ A ∨ x ∈ B.erase z := by
          intro x hx
          by_cases he : x=z
          · subst x; exact Or.inl hza
          · rcases hcover x hx with hx | hx
            · exact Or.inl hx
            · exact Or.inr ((List.mem_erase_of_ne he).mpr hx)
        obtain ⟨A',B',h1,h2,h3,h4,h5⟩ := ih (A.length+(B.erase z).length) (by omega)
          A (B.erase z) rfl hA (hsl.trans hB) ha (by omega) hcov
        exact ⟨A',B',h1,h2.trans hsl,h3,h4,h5⟩
    · obtain ⟨z,hza,hzb⟩ := common_of_large hN hA hB (by omega)
      have hsl : (A.erase z).Sublist A := List.erase_sublist
      have hl := List.length_erase_of_mem hza
      have hcov : ∀ x ∈ N, x ∈ A.erase z ∨ x ∈ B := by
        intro x hx
        by_cases he : x=z
        · subst x; exact Or.inr hzb
        · rcases hcover x hx with hx | hx
          · exact Or.inl ((List.mem_erase_of_ne he).mpr hx)
          · exact Or.inr hx
      obtain ⟨A',B',h1,h2,h3,h4,h5⟩ := ih ((A.erase z).length+B.length) (by omega)
        (A.erase z) B rfl (hsl.trans hA) hB (by omega) hb hcov
      exact ⟨A',B',h1.trans hsl,h2,h3,h4,h5⟩

theorem shrink3 (N A B : List Nat) (hN : N.Nodup) (hsize : N.length ≤ 6)
    (hA : A.Sublist N) (hB : B.Sublist N) (ha : 3 ≤ A.length) (hb : 3 ≤ B.length)
    (hcover : ∀ z ∈ N, z ∈ A ∨ z ∈ B) :
    ∃ (A' B' : List Nat), A'.Sublist A ∧ B'.Sublist B ∧ A'.length=3 ∧ B'.length=3 ∧
      (∀ z ∈ N, z ∈ A' ∨ z ∈ B') :=
  shrink3_aux N hN hsize _ A B rfl hA hB ha hb hcover

theorem choose_complete {xs ys : List Nat} (h : ys.Sublist xs) : ys ∈ choose ys.length xs := by
  induction h with
  | slnil => simp [choose]
  | @cons l₁ l₂ a h ih =>
    cases l₁ with
    | nil => simp [choose]
    | cons x t =>
      simp only [List.length_cons, choose, List.mem_append]
      exact Or.inr ih
  | @cons_cons l₁ l₂ a h ih =>
    simp only [List.length_cons, choose, List.mem_append]
    exact Or.inl (List.mem_map.mpr ⟨l₁,ih,rfl⟩)

theorem minimalSplits_mem {n g v : Nat} {A B : List Nat}
    (hA : A.Sublist (neighbors n g v)) (hB : B.Sublist (neighbors n g v))
    (ha : A.length=3) (hb : B.length=3) (hc : ∀ z ∈ neighbors n g v, z ∈ A ∨ z ∈ B) :
    splitEdges n g v A B ∈ minimalSplits n g v := by
  have hma := choose_complete hA
  have hmb := choose_complete hB
  rw [ha] at hma
  rw [hb] at hmb
  unfold minimalSplits
  apply List.mem_flatMap.mpr
  refine ⟨A,hma,?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨B,hmb,?_⟩
  have htest : (neighbors n g v).all (fun u => A.contains u || B.contains u) = true := by
    apply List.all_eq_true.mpr
    intro z hz
    simpa using hc z hz
  rw [if_pos htest]

theorem splitEdges_mono {n g v : Nat} {A B A' B' : List Nat}
    (hA : A'.Sublist A) (hB : B'.Sublist B) :
    splitEdges n g v A' B' ⊆ splitEdges n g v A B := by
  intro e he
  simp only [splitEdges, List.mem_append, List.mem_map] at he ⊢
  rcases he with ((h|⟨a,ha,rfl⟩)|⟨b,hb,rfl⟩)
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr ⟨a,hA.subset ha,rfl⟩)
  · exact Or.inr ⟨b,hB.subset hb,rfl⟩

theorem embeds_mono {n t : Nat} {g h : Graph} {p : List Nat} (hsub : g ⊆ h)
    (he : embeds n t g p = true) : embeds n t h p = true := by
  simp only [embeds, Bool.and_eq_true] at he ⊢
  refine ⟨he.1,List.all_eq_true.mpr ?_⟩
  intro e hm
  exact List.contains_iff_mem.mpr (hsub (List.contains_iff_mem.mp ((List.all_eq_true.mp he.2) e hm)))

theorem neighbors_nodup (n g v : Nat) : (neighbors n g v).Nodup := by
  unfold neighbors
  exact List.filter_sublist.nodup List.nodup_range

-- From verified minimal-attachment coverage obtain the literal statement
-- for every split with at least three old neighbors at each endpoint,
-- as long as the original vertex has at most six neighbors.
theorem allSplits_covered {n b v : Nat} {A B : List Nat}
    (hsize : (neighbors n b v).length ≤ 6)
    (hA : A.Sublist (neighbors n b v)) (hB : B.Sublist (neighbors n b v))
    (ha : 3 ≤ A.length) (hb : 3 ≤ B.length)
    (hc : ∀ z ∈ neighbors n b v, z ∈ A ∨ z ∈ B)
    (hmin : ∀ g ∈ minimalSplits n b v, ∃ t p, RankCertificate (n+1) t ∧ embeds (n+1) t g p = true) :
    ∃ t p, RankCertificate (n+1) t ∧ embeds (n+1) t (splitEdges n b v A B) p = true := by
  obtain ⟨A',B',h1,h2,h3,h4,h5⟩ := shrink3 _ A B (neighbors_nodup n b v) hsize hA hB ha hb hc
  obtain ⟨t,p,ht,he⟩ := hmin _ (minimalSplits_mem (h1.trans hA) (h2.trans hB) h3 h4 h5)
  exact ⟨t,p,ht,embeds_mono (splitEdges_mono h1 h2) he⟩

#print axioms shrink3
#print axioms choose_complete
#print axioms allSplits_covered
end SplitUnit24
