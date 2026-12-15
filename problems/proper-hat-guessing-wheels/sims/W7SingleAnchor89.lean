import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic

open Std.Sat Std.Tactic.BVDecide
namespace W7DualTight89
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Lit := Nat × Bool
abbrev Color := Fin 6
abbrev Assignment := Nat → Bool

-- DIMACS adds one to these zero-based identifiers.
def r (y a : Color) : Nat := 6*y.val+a.val
def f (b x : Color) : Nat := 36+6*b.val+x.val
def g (x y : Color) : Nat := 72+6*x.val+y.val
def u (b y x : Color) : Nat := 108+36*b.val+6*y.val+x.val
def v (x a y : Color) : Nat := 324+36*x.val+6*a.val+y.val

def D : List Color := List.finRange 6
def row (y : Color) : List Nat := (D.filter (· != y)).map (r y)
def col (a : Color) : List Nat := (D.filter (· != a)).map (fun y => r y a)
def fGroup (b : Color) : List Nat := (D.filter (· != b)).map (f b)
def gGroup (x : Color) : List Nat := (D.filter (· != x)).map (g x)
def uGroup (b y : Color) : List Nat := (D.filter (fun x => x != b && x != y)).map (u b y)
def vGroup (x a : Color) : List Nat := (D.filter (fun y => y != x && y != a)).map (v x a)

def choose : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

theorem choose_spec {k : Nat} {xs ys : List α} (h : ys ∈ choose k xs) :
    ys.length = k ∧ List.Sublist ys xs := by
  induction xs generalizing k ys with
  | nil => cases k <;> simp [choose] at h <;> simp [h]
  | cons x xs ih =>
    cases k with
    | zero => simp [choose] at h; simp [h]
    | succ k =>
      simp only [choose, List.mem_append, List.mem_map] at h
      rcases h with ⟨zs, hz, rfl⟩ | h
      · obtain ⟨hl, hs⟩ := ih hz
        exact ⟨by simp [hl], hs.cons_cons x⟩
      · obtain ⟨hl, hs⟩ := ih h
        exact ⟨hl, hs.cons x⟩

def polar (b : Bool) (xs : List Nat) : List Lit := xs.map (·,b)
def exact3 (xs : List Nat) : List (List Lit) :=
  (choose 3 xs).map (polar true) ++ (choose 4 xs).map (polar false)
def one (xs : List Nat) : List (List Lit) :=
  polar true xs :: (choose 2 xs).map (polar false)

def clauseSat (s : Assignment) (ls : List Lit) : Prop := ∃ l ∈ ls, s l.1 = l.2

theorem polar_sat_of_count (s : Assignment) (b : Bool) (xs : List Nat)
    (h : xs.countP (fun n => s n == b) > 0) : clauseSat s (polar b xs) := by
  apply Classical.byContradiction
  intro hn
  have hz : xs.countP (fun n => s n == b) = 0 := by
    rw [List.countP_eq_zero]
    intro n hm he
    apply hn
    exact ⟨(n,b), List.mem_map.mpr ⟨n,hm,rfl⟩, by simpa using he⟩
  omega

theorem exact3_sound (s : Assignment) (xs : List Nat) (hl : xs.length = 5)
    (hc : xs.countP s = 3) (ls : List Lit) (hm : ls ∈ exact3 xs) : clauseSat s ls := by
  simp only [exact3,List.mem_append,List.mem_map] at hm
  rcases hm with ⟨ys,hy,rfl⟩ | ⟨ys,hy,rfl⟩
  · apply polar_sat_of_count
    obtain ⟨hylen,hsub⟩ := choose_spec hy
    have H := hsub.le_countP s
    have he : (fun n => s n == true) = s := by funext n; cases s n <;> rfl
    rw [he]
    omega
  · apply polar_sat_of_count
    obtain ⟨hylen,hsub⟩ := choose_spec hy
    have H := hsub.countP_le (p := s)
    have H2 := List.length_eq_countP_add_countP s (l := ys)
    have he : (fun a => s a == false) = (fun a => decide (¬s a)) := by
      funext a; cases s a <;> rfl
    rw [he]
    omega

theorem one_sound (s : Assignment) (xs : List Nat)
    (hc : xs.countP s = 1) (ls : List Lit) (hm : ls ∈ one xs) : clauseSat s ls := by
  simp only [one,List.mem_cons,List.mem_map] at hm
  rcases hm with rfl | ⟨ys,hy,rfl⟩
  · apply polar_sat_of_count
    simp [hc]
  · apply polar_sat_of_count
    obtain ⟨hylen,hsub⟩ := choose_spec hy
    have H := hsub.countP_le (p := s)
    have H2 := List.length_eq_countP_add_countP s (l := ys)
    have he : (fun a => s a == false) = (fun a => decide (¬s a)) := by
      funext a; cases s a <;> rfl
    rw [he]
    omega

-- Tight sources are the first p in the first half and the first q in the second.
def returns (p q : Nat) (a b : Color) : Bool :=
  if a.val < p then b.val < 3 else
  if 3 <= a.val && a.val < 3+q then 3 <= b.val else true

def proper (b x y a : Color) : Bool := b != x && x != y && y != a

def hitClause (b x y a : Color) : List Lit :=
  [(r y a,false),(f b x,true),(u b y x,true),(g x y,true),(v x a y,true)]

def coreClauses : List (List Lit) := D.flatMap fun i =>
  exact3 (row i) ++ exact3 (col i) ++ one (fGroup i) ++ one (gGroup i) ++
  D.flatMap (fun j => one (uGroup i j) ++ one (vGroup i j))

def hitClauses (p q : Nat) : List (List Lit) :=
  D.flatMap fun b => D.flatMap fun x => D.flatMap fun y => D.flatMap fun a =>
    if proper b x y a && returns p q a b then [hitClause b x y a] else []

def raw (p q : Nat) := coreClauses ++ hitClauses p q
def formula (p q : Nat) : CNF Nat := ⟨((raw p q).map CNF.Clause.ofLiterals).toArray⟩

-- Semantic local problem. Counts use only legal guesses and proper R arcs.
-- Illegal guesses can be replaced by any legal output, preserving every hit.
structure Local (p q : Nat) (s : Assignment) : Prop where
  row3 : ∀ i, (row i).countP s = 3
  col3 : ∀ i, (col i).countP s = 3
  fOne : ∀ i, (fGroup i).countP s = 1
  gOne : ∀ i, (gGroup i).countP s = 1
  uOne : ∀ i j, (uGroup i j).countP s = 1
  vOne : ∀ i j, (vGroup i j).countP s = 1
  separate : ∀ b x y a, proper b x y a = true → returns p q a b = true → s (r y a) = true →
    s (f b x) = true ∨ s (u b y x) = true ∨ s (g x y) = true ∨ s (v x a y) = true

theorem row_length : ∀ i : Color, (row i).length = 5 := by decide
theorem col_length : ∀ i : Color, (col i).length = 5 := by decide

theorem core_sound {p q : Nat} {s : Assignment} (h : Local p q s)
    (ls : List Lit) (hm : ls ∈ coreClauses) : clauseSat s ls := by
  simp only [coreClauses,List.mem_flatMap,List.mem_append] at hm
  obtain ⟨i,_,hm⟩ := hm
  rcases hm with ((((hr | hc) | hf) | hg) | ⟨j,_,hu | hv⟩)
  · exact exact3_sound s (row i) (row_length i) (h.row3 i) ls hr
  · exact exact3_sound s (col i) (col_length i) (h.col3 i) ls hc
  · exact one_sound s (fGroup i) (h.fOne i) ls hf
  · exact one_sound s (gGroup i) (h.gOne i) ls hg
  · exact one_sound s (uGroup i j) (h.uOne i j) ls hu
  · exact one_sound s (vGroup i j) (h.vOne i j) ls hv

theorem hit_sound {p q : Nat} {s : Assignment} (h : Local p q s)
    (ls : List Lit) (hm : ls ∈ hitClauses p q) : clauseSat s ls := by
  simp only [hitClauses,List.mem_flatMap] at hm
  obtain ⟨b,_,x,_,y,_,a,_,hm⟩ := hm
  split at hm
  next hh =>
    simp only [List.mem_singleton] at hm
    subst ls
    have ⟨hp,ht⟩ := Bool.and_eq_true_iff.mp hh
    cases e : s (r y a) with
    | false => exact ⟨(r y a,false),by simp [hitClause],e⟩
    | true =>
      rcases h.separate b x y a hp ht e with hf | hu | hg | hv
      · exact ⟨(f b x,true),by simp [hitClause],hf⟩
      · exact ⟨(u b y x,true),by simp [hitClause],hu⟩
      · exact ⟨(g x y,true),by simp [hitClause],hg⟩
      · exact ⟨(v x a y,true),by simp [hitClause],hv⟩
  next => simp at hm

theorem local_sound {p q : Nat} {s : Assignment} (h : Local p q s) : (formula p q).Sat s := by
  rw [CNF.sat_iff_all_mem_sat]
  intro c hc
  change c ∈ ((raw p q).map CNF.Clause.ofLiterals).toArray at hc
  simp only [List.mem_toArray,List.mem_map] at hc
  obtain ⟨ls,hm,rfl⟩ := hc
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  simp only [← CNF.Clause.mem_literals_iff, CNF.Clause.literals_ofLiterals]
  change clauseSat s ls
  rw [raw,List.mem_append] at hm
  exact hm.elim (core_sound h ls) (hit_sound h ls)

theorem certificate_excludes_local (p q : Nat) (proof : Array LRAT.IntAction)
    (checked : LRAT.check proof (formula p q)) : ¬ ∃ s, Local p q s := by
  rintro ⟨s,h⟩
  exact CNF.unsat_iff_not_sat.mp (LRAT.check_sound proof (formula p q) checked) s (local_sound h)

#print axioms certificate_excludes_local

def dimacsLit (l : Lit) : String := (if l.2 then "" else "-") ++ toString (l.1+1)
def dimacs (p q : Nat) : String :=
  let cs := raw p q
  s!"p cnf 540 {cs.length}\n" ++ String.join (cs.map fun ls => String.intercalate " " (ls.map dimacsLit) ++ " 0\n")

-- Single-anchor relaxation: all three rows in B are the fixed triple B;
-- the other three rows may be arbitrary four-element subsets.
def t (a b : Color) : Nat := 540+6*(a.val-3)+b.val
def tGroup (a : Color) : List Nat := D.map (t a)
def exact4 (xs : List Nat) : List (List Lit) :=
  (choose 3 xs).map (polar true) ++ (choose 5 xs).map (polar false)
def anchorTClauses : List (List Lit) :=
  (D.filter (fun a => 3 <= a.val)).flatMap (fun a => exact4 (tGroup a))
def anchorHitClauses : List (List Lit) :=
  D.flatMap fun b => D.flatMap fun x => D.flatMap fun y => D.flatMap fun a =>
    if proper b x y a then
      if a.val < 3 then
        if b.val < 3 then [hitClause b x y a] else []
      else [(t a b,false) :: hitClause b x y a]
    else []
def anchorRaw : List (List Lit) := coreClauses ++ anchorTClauses ++ anchorHitClauses
def anchorFormula : CNF Nat := ⟨(anchorRaw.map CNF.Clause.ofLiterals).toArray⟩

structure SingleAnchor (s : Assignment) : Prop where
  row3 : ∀ i, (row i).countP s = 3
  col3 : ∀ i, (col i).countP s = 3
  fOne : ∀ i, (fGroup i).countP s = 1
  gOne : ∀ i, (gGroup i).countP s = 1
  uOne : ∀ i j, (uGroup i j).countP s = 1
  vOne : ∀ i j, (vGroup i j).countP s = 1
  tFour : ∀ a : Color, 3 <= a.val → (tGroup a).countP s = 4
  separate : ∀ b x y a, proper b x y a = true →
    (a.val < 3 ∧ b.val < 3 ∨ 3 <= a.val ∧ s (t a b) = true) → s (r y a) = true →
    s (f b x) = true ∨ s (u b y x) = true ∨ s (g x y) = true ∨ s (v x a y) = true

theorem exact4_sound (s : Assignment) (xs : List Nat) (hl : xs.length = 6)
    (hc : xs.countP s = 4) (ls : List Lit) (hm : ls ∈ exact4 xs) : clauseSat s ls := by
  simp only [exact4,List.mem_append,List.mem_map] at hm
  rcases hm with ⟨ys,hy,rfl⟩ | ⟨ys,hy,rfl⟩
  · apply polar_sat_of_count
    obtain ⟨hylen,hsub⟩ := choose_spec hy
    have H := hsub.le_countP s
    have he : (fun n => s n == true) = s := by funext n; cases s n <;> rfl
    rw [he]
    omega
  · apply polar_sat_of_count
    obtain ⟨hylen,hsub⟩ := choose_spec hy
    have H := hsub.countP_le (p := s)
    have H2 := List.length_eq_countP_add_countP s (l := ys)
    have he : (fun a => s a == false) = (fun a => decide (¬s a)) := by
      funext a; cases s a <;> rfl
    rw [he]
    omega

theorem anchor_core_sound {s : Assignment} (h : SingleAnchor s)
    (ls : List Lit) (hm : ls ∈ coreClauses) : clauseSat s ls := by
  simp only [coreClauses,List.mem_flatMap,List.mem_append] at hm
  obtain ⟨i,_,hm⟩ := hm
  rcases hm with ((((hr | hc) | hf) | hg) | ⟨j,_,hu | hv⟩)
  · exact exact3_sound s (row i) (row_length i) (h.row3 i) ls hr
  · exact exact3_sound s (col i) (col_length i) (h.col3 i) ls hc
  · exact one_sound s (fGroup i) (h.fOne i) ls hf
  · exact one_sound s (gGroup i) (h.gOne i) ls hg
  · exact one_sound s (uGroup i j) (h.uOne i j) ls hu
  · exact one_sound s (vGroup i j) (h.vOne i j) ls hv

theorem anchor_t_sound {s : Assignment} (h : SingleAnchor s)
    (ls : List Lit) (hm : ls ∈ anchorTClauses) : clauseSat s ls := by
  simp only [anchorTClauses,List.mem_flatMap,List.mem_filter] at hm
  obtain ⟨a,⟨_,ha⟩,hm⟩ := hm
  exact exact4_sound s (tGroup a) (by simp [tGroup,D]) (h.tFour a (of_decide_eq_true ha)) ls hm

theorem hit_clause_sound {s : Assignment} (b x y a : Color)
    (h : s (r y a) = true → s (f b x) = true ∨ s (u b y x) = true ∨
      s (g x y) = true ∨ s (v x a y) = true) : clauseSat s (hitClause b x y a) := by
  cases e : s (r y a) with
  | false => exact ⟨(r y a,false),by simp [hitClause],e⟩
  | true =>
    rcases h e with hf | hu | hg | hv
    · exact ⟨(f b x,true),by simp [hitClause],hf⟩
    · exact ⟨(u b y x,true),by simp [hitClause],hu⟩
    · exact ⟨(g x y,true),by simp [hitClause],hg⟩
    · exact ⟨(v x a y,true),by simp [hitClause],hv⟩

theorem anchor_hit_sound {s : Assignment} (h : SingleAnchor s)
    (ls : List Lit) (hm : ls ∈ anchorHitClauses) : clauseSat s ls := by
  simp only [anchorHitClauses,List.mem_flatMap] at hm
  obtain ⟨b,_,x,_,y,_,a,_,hm⟩ := hm
  split at hm
  next hp =>
    split at hm
    next ha =>
      split at hm
      next hb =>
        simp only [List.mem_singleton] at hm
        subst ls
        exact hit_clause_sound b x y a (h.separate b x y a hp (Or.inl ⟨ha,hb⟩))
      next => simp at hm
    next ha =>
      simp only [List.mem_singleton] at hm
      subst ls
      cases e : s (t a b) with
      | false => exact ⟨(t a b,false),by simp,e⟩
      | true =>
        obtain ⟨l,hl,he⟩ := hit_clause_sound b x y a (h.separate b x y a hp (Or.inr ⟨by omega,e⟩))
        exact ⟨l,List.mem_cons_of_mem _ hl,he⟩
  next => simp at hm

theorem anchor_sound {s : Assignment} (h : SingleAnchor s) : anchorFormula.Sat s := by
  rw [CNF.sat_iff_all_mem_sat]
  intro c hc
  change c ∈ (anchorRaw.map CNF.Clause.ofLiterals).toArray at hc
  simp only [List.mem_toArray,List.mem_map] at hc
  obtain ⟨ls,hm,rfl⟩ := hc
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  simp only [← CNF.Clause.mem_literals_iff, CNF.Clause.literals_ofLiterals]
  change clauseSat s ls
  simp only [anchorRaw,List.mem_append] at hm
  rcases hm with (hc | ht) | hh
  · exact anchor_core_sound h ls hc
  · exact anchor_t_sound h ls ht
  · exact anchor_hit_sound h ls hh

theorem certificate_excludes_single_anchor (proof : Array LRAT.IntAction)
    (checked : LRAT.check proof anchorFormula) : ¬ ∃ s, SingleAnchor s := by
  rintro ⟨s,h⟩
  exact CNF.unsat_iff_not_sat.mp (LRAT.check_sound proof anchorFormula checked) s (anchor_sound h)

#print axioms certificate_excludes_single_anchor

def anchorDimacs : String :=
  s!"p cnf 558 {anchorRaw.length}\n" ++ String.join (anchorRaw.map fun ls => String.intercalate " " (ls.map dimacsLit) ++ " 0\n")

def main (args : List String) : IO Unit := do
  match args with
  | ["emit",p,q,path] =>
    let (some p,some q) := (p.toNat?,q.toNat?) | throw <| IO.userError "bad profile"
    IO.FS.writeFile path (dimacs p q)
  | ["check",p,q,path] =>
    let (some p,some q) := (p.toNat?,q.toNat?) | throw <| IO.userError "bad profile"
    let proof ← LRAT.loadLRATProof path
    unless LRAT.check proof (formula p q) do throw <| IO.userError "LRAT rejected"
    IO.println s!"VERIFIED profile ({p},{q}): {(raw p q).length} clauses, {proof.size} LRAT actions"
  | ["emit-anchor",path] => IO.FS.writeFile path anchorDimacs
  | ["check-anchor",path] =>
    let proof ← LRAT.loadLRATProof path
    unless LRAT.check proof anchorFormula do throw <| IO.userError "single-anchor LRAT rejected"
    IO.println s!"VERIFIED single-anchor: {anchorRaw.length} clauses, {proof.size} LRAT actions"
  | _ => throw <| IO.userError "emit/check p q file or emit-anchor/check-anchor file"
end W7DualTight89

def main := W7DualTight89.main
