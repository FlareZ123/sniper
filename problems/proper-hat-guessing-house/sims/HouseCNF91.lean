import HouseSemantic91
import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace House91
open Std.Sat Std.Tactic.BVDecide

-- A simple dense code for a vertex and three colors.  The roof is fixed
-- to color 0 in this formula.  The remaining unused codes are harmless.
def code (i : Fin 5) (x y z : C) : Nat := i.val*216+x.val*36+y.val*6+z.val

def decode (n : Nat) : Fin 5 × C × C × C :=
  (⟨n/216%5, Nat.mod_lt _ (by decide)⟩,
   ⟨n/36%6, Nat.mod_lt _ (by decide)⟩,
   ⟨n/6%6, Nat.mod_lt _ (by decide)⟩,
   ⟨n%6, Nat.mod_lt _ (by decide)⟩)

theorem decode_code : ∀ (i : Fin 5) (x y z : C), decode (code i x y z) = (i,x,y,z) := by decide

def truth (r : Rule 6) (i : Fin 5) (x y z : C) : Bool :=
  match i.val with
  | 0 => r.U x 0 y == z
  | 1 => r.T x 0 y == z
  | 2 => r.F x y == z
  | 3 => r.G x y == z
  | _ => r.R x y == 0

def assign (r : Rule 6) (n : Nat) : Bool :=
  let (i,x,y,z) := decode n
  truth r i x y z

theorem assign_code (r : Rule 6) (i : Fin 5) (x y z : C) :
    assign r (code i x y z) = truth r i x y z := by simp [assign,decode_code]

def Uc := code 0
def Tc := code 1
def Fc := code 2
def Gc := code 3
def Rc (u v : C) := code 4 u v 0

@[simp] theorem assign_Uc (r : Rule 6) (x y z : C) : assign r (Uc x y z) = (r.U x 0 y == z) := by
  rw [Uc, assign_code]; rfl
@[simp] theorem assign_Tc (r : Rule 6) (x y z : C) : assign r (Tc x y z) = (r.T x 0 y == z) := by
  rw [Tc, assign_code]; rfl
@[simp] theorem assign_Fc (r : Rule 6) (x y z : C) : assign r (Fc x y z) = (r.F x y == z) := by
  rw [Fc, assign_code]; rfl
@[simp] theorem assign_Gc (r : Rule 6) (x y z : C) : assign r (Gc x y z) = (r.G x y == z) := by
  rw [Gc, assign_code]; rfl
@[simp] theorem assign_Rc (r : Rule 6) (u v : C) : assign r (Rc u v) = (r.R u v == 0) := by
  rw [Rc, assign_code]; rfl

abbrev Row := List (Nat × Bool)

def pos (xs : List Nat) : Row := xs.map fun i => (i,true)
def neg (xs : List Nat) : Row := xs.map fun i => (i,false)

def RowSat (a : Nat → Bool) (row : Row) : Prop := ∃ l ∈ row, a l.1 = l.2

theorem pos_sat (a : Nat → Bool) (xs : List Nat) : RowSat a (pos xs) ↔ ∃ i ∈ xs, a i = true := by
  constructor
  · rintro ⟨⟨i,p⟩,hm,ha⟩
    obtain ⟨j,hj,e⟩ := List.mem_map.mp hm
    cases e
    exact ⟨i,hj,ha⟩
  · rintro ⟨i,hi,ha⟩
    exact ⟨(i,true),List.mem_map.mpr ⟨i,hi,rfl⟩,ha⟩
theorem neg_sat (a : Nat → Bool) (xs : List Nat) : RowSat a (neg xs) ↔ ∃ i ∈ xs, a i = false := by
  constructor
  · rintro ⟨⟨i,p⟩,hm,ha⟩
    obtain ⟨j,hj,e⟩ := List.mem_map.mp hm
    cases e
    exact ⟨i,hj,ha⟩
  · rintro ⟨i,hi,ha⟩
    exact ⟨(i,false),List.mem_map.mpr ⟨i,hi,rfl⟩,ha⟩

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

theorem choose_mem {α : Type} (xs : List α) (k : Nat) (ys : List α) (h : ys ∈ choose k xs) :
    ys.length = k ∧ List.Sublist ys xs := by
  induction xs generalizing k ys with
  | nil => cases k <;> simp [choose] at h <;> subst ys <;> simp
  | cons x xs ih =>
    cases k with
    | zero => simp [choose] at h; subst ys; simp
    | succ k =>
      simp only [choose,List.mem_append,List.mem_map] at h
      rcases h with ⟨zs,hz,rfl⟩ | h
      · have ⟨hl,hs⟩ := ih k zs hz
        exact ⟨by simp [hl], List.Sublist.cons_cons x hs⟩
      · have ⟨hl,hs⟩ := ih (k+1) ys h
        exact ⟨hl,List.Sublist.cons x hs⟩

def neqPairs (xs : List Nat) := (rect xs xs).filter fun (x,y) => x < y

def oneHot (xs : List Nat) : List Row := pos xs :: (neqPairs xs).map fun (x,y) => neg [x,y]

theorem oneHot_sat (a : Nat → Bool) (xs : List Nat)
    (hex : ∃ i ∈ xs, a i = true)
    (hun : ∀ i ∈ xs, ∀ j ∈ xs, i ≠ j → a i = true → a j = true → False) :
    ∀ c ∈ oneHot xs, RowSat a c := by
  intro c hc
  rcases List.mem_cons.mp hc with he | he
  · subst c; exact (pos_sat a xs).mpr hex
  · obtain ⟨⟨i,j⟩,hp,rfl⟩ := List.mem_map.mp he
    have ⟨hij,hl⟩ := List.mem_filter.mp hp
    have ⟨hi,hj⟩ := (rect_mem xs xs i j).mp hij
    have hn : i ≠ j := Nat.ne_of_lt (by simpa using hl)
    by_cases h : a i = true
    · have h' : a j = false := by
        cases e : a j
        · rfl
        · exact False.elim (hun i hi j hj hn h e)
      exact (neg_sat a [i,j]).mpr ⟨j,by simp,h'⟩
    · exact (neg_sat a [i,j]).mpr ⟨i,by simp,by cases e : a i <;> simp_all⟩

def topLegal (x y : C) := colors.filter fun z => z != x && z != 0 && z != y
def botLegal (x y : C) := colors.filter fun z => z != x && z != y

def sliceViews := (rect colors colors).filter fun (x,_) => x != 0

def slicePairs := pairs.filter fun (u,v) => u != 0 && v != 0

def sliceColorings : List (C × C × C × C) :=
  (slicePairs.flatMap fun (u,v) => (rect (allowed u) (allowed v)).map fun (a,b) => (u,v,a,b)).filter
    fun (_,_,a,b) => a != b

def winRow (u v a b : C) : Row := pos [Uc v a u,Tc u b v,Rc u v,Fc u b a,Gc v a b]

def winRows := sliceColorings.map fun (u,v,a,b) => winRow u v a b

def viewRows (x y : C) : List Row :=
  oneHot ((topLegal x y).map (Uc x y)) ++
  oneHot ((topLegal x y).map (Tc x y)) ++
  oneHot ((botLegal x y).map (Fc x y)) ++
  oneHot ((botLegal x y).map (Gc x y))

def hotRows := sliceViews.flatMap fun (x,y) => viewRows x y

def slots (u v : C) : List Nat :=
  ((allowed u).map fun a => Uc v a u) ++ ((allowed v).map fun b => Tc u b v)

def coverRows (u v : C) : List Row :=
  ((slots u v).map fun i => neg [Rc u v,i]) ++
  (choose 5 (slots u v)).map neg ++
  (choose 7 (slots u v)).map (fun xs => pos (Rc u v :: xs))

def coverAll := slicePairs.flatMap fun (u,v) => coverRows u v

def rows : List Row := winRows ++ hotRows ++ coverAll

def formula : CNF Nat := ⟨(rows.map CNF.Clause.ofLiterals).toArray⟩

-- All required local views/guesses are actual rule values; no guess
-- function is assumed to be symmetric or equivariant.
theorem topLegal_mem (x y z : C) : z ∈ topLegal x y ↔ z ≠ x ∧ z ≠ 0 ∧ z ≠ y := by
  simp [topLegal, colors, and_assoc]
theorem botLegal_mem (x y z : C) : z ∈ botLegal x y ↔ z ≠ x ∧ z ≠ y := by
  simp [botLegal, colors]
theorem sliceViews_mem (x y : C) : (x,y) ∈ sliceViews ↔ x ≠ 0 := by
  simp [sliceViews, rect_mem, colors]
theorem slicePairs_mem (u v : C) : (u,v) ∈ slicePairs ↔ u ≠ v ∧ u ≠ 0 ∧ v ≠ 0 := by
  simp [slicePairs, pairs_mem]

theorem sliceColorings_mem (u v a b : C) : (u,v,a,b) ∈ sliceColorings → Proper u v 0 a b := by
  intro h
  have ⟨h₁,h₂⟩ := List.mem_filter.mp h
  obtain ⟨⟨u',v'⟩,hp,hz⟩ := List.mem_flatMap.mp h₁
  obtain ⟨⟨a',b'⟩,hr,he⟩ := List.mem_map.mp hz
  have he' : u'=u ∧ v'=v ∧ a'=a ∧ b'=b := by simpa using he
  rcases he' with ⟨hu,hv,ha,hb⟩
  subst u'; subst v'; subst a'; subst b'
  have ⟨huv,hu0,hv0⟩ := (slicePairs_mem u v).mp hp
  have ⟨ha,hb⟩ := (rect_mem (allowed u) (allowed v) a b).mp hr
  exact ⟨huv,hu0,hv0,Ne.symm (by simpa [allowed,colors] using ha),by simpa using h₂,by simpa [allowed,colors] using hb⟩

theorem winRows_sat (r : Rule 6) (hw : Wins r) : ∀ c ∈ winRows, RowSat (assign r) c := by
  intro c hc
  obtain ⟨⟨u,v,a,b⟩,hp,rfl⟩ := List.mem_map.mp hc
  have h := hw u v 0 a b (sliceColorings_mem u v a b hp)
  apply (pos_sat (assign r) _).mpr
  rcases h with h | h | h | h | h
  · exact ⟨Uc v a u,by simp,by simp [h]⟩
  · exact ⟨Tc u b v,by simp,by simp [h]⟩
  · exact ⟨Rc u v,by simp,by simp [h]⟩
  · exact ⟨Fc u b a,by simp,by simp [h]⟩
  · exact ⟨Gc v a b,by simp,by simp [h]⟩

-- A general lemma for rows with one atom per possible output.
theorem legal_oneHot_sat (asgn : Nat → Bool) (l : List C) (enc : C → Nat) (g : C)
    (hg : g ∈ l) (he : ∀ z, asgn (enc z) = (g == z)) :
    ∀ c ∈ oneHot (l.map enc), RowSat asgn c := by
  apply oneHot_sat
  · exact ⟨enc g,List.mem_map.mpr ⟨g,hg,rfl⟩,by simp [he]⟩
  · intro i hi j hj hij h₁ h₂
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hi
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp hj
    have hx : g = x := by simpa [he] using h₁
    have hy : g = y := by simpa [he] using h₂
    exact hij (congrArg enc (hx.symm.trans hy))

theorem viewRows_sat (r : Rule 6) (hl : Legal r) (x y : C) (hx : x ≠ 0) :
    ∀ c ∈ viewRows x y, RowSat (assign r) c := by
  intro c hc
  simp only [viewRows,List.mem_append] at hc
  rcases hc with ((h|h)|h)|h
  · exact legal_oneHot_sat (assign r) (topLegal x y) (Uc x y) (r.U x 0 y)
      ((topLegal_mem x y _).mpr (hl.1 x 0 y hx)) (assign_Uc r x y) c h
  · exact legal_oneHot_sat (assign r) (topLegal x y) (Tc x y) (r.T x 0 y)
      ((topLegal_mem x y _).mpr (hl.2.1 x 0 y hx)) (assign_Tc r x y) c h
  · exact legal_oneHot_sat (assign r) (botLegal x y) (Fc x y) (r.F x y)
      ((botLegal_mem x y _).mpr (hl.2.2.2.1 x y)) (assign_Fc r x y) c h
  · exact legal_oneHot_sat (assign r) (botLegal x y) (Gc x y) (r.G x y)
      ((botLegal_mem x y _).mpr (hl.2.2.2.2 x y)) (assign_Gc r x y) c h

theorem hotRows_sat (r : Rule 6) (hl : Legal r) : ∀ c ∈ hotRows, RowSat (assign r) c := by
  intro c hc
  obtain ⟨⟨x,y⟩,hv,hc⟩ := List.mem_flatMap.mp hc
  exact viewRows_sat r hl x y ((sliceViews_mem x y).mp hv) c hc

theorem slots_len (u v : C) : (slots u v).length = 10 := by simp [slots, allowed_len]

theorem slots_count (r : Rule 6) (u v : C) : (slots u v).countP (assign r) = score r (u,v,0) := by
  simp only [slots, List.countP_append, List.countP_map, Function.comp_def, assign_Uc, assign_Tc]
  simp [score, hitU, hitT, List.countP_eq_length_filter]

theorem count_all_true {α : Type} (p : α → Bool) (xs : List α)
    (h : ∀ x ∈ xs, p x = true) : xs.countP p = xs.length := by
  rw [List.countP_eq_length_filter]
  exact List.length_filter_eq_length_iff.mpr h

theorem count_zero_false {α : Type} (p : α → Bool) (xs : List α)
    (h : xs.countP p = 0) (x : α) (hx : x ∈ xs) : p x = false := by
  cases he : p x
  · rfl
  · have hh : 0 < xs.countP p := List.countP_pos_iff.mpr ⟨x,hx,he⟩
    omega

theorem count_compl {α : Type} (p : α → Bool) (xs : List α) :
    xs.countP p + xs.countP (fun x => !p x) = xs.length := by
  simpa only [List.countP_eq_length_filter] using count_split xs p

theorem coverRows_sat (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C)
    (huv : u≠v) (hu0 : u≠0) (hv0 : v≠0) : ∀ c ∈ coverRows u v, RowSat (assign r) c := by
  have hs : (slots u v).countP (assign r) = if r.R u v = 0 then 0 else 4 := by
    rw [slots_count,global_saturation r hl hw u v 0 huv hu0 hv0]
  have hsle : (slots u v).countP (assign r) ≤ 4 := by split at hs <;> omega
  intro c hc
  simp only [coverRows,List.mem_append] at hc
  rcases hc with (h|h)|h
  · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp h
    apply (neg_sat (assign r) _).mpr
    by_cases hR : r.R u v = 0
    · have hzero : (slots u v).countP (assign r) = 0 := by simpa [hR] using hs
      exact ⟨i,by simp,count_zero_false _ _ hzero i hi⟩
    · exact ⟨Rc u v,by simp,by simp [hR]⟩
  · obtain ⟨ys,hy,rfl⟩ := List.mem_map.mp h
    have ⟨hlen,hsub⟩ := choose_mem (slots u v) 5 ys hy
    apply (neg_sat (assign r) _).mpr
    by_cases he : ∃ i ∈ ys, assign r i = false
    · exact he
    · have hall : ∀ i ∈ ys, assign r i = true := by
        intro i hi
        cases h : assign r i
        · exact False.elim (he ⟨i,hi,h⟩)
        · rfl
      have hc := count_all_true (assign r) ys hall
      have hle : ys.countP (assign r) ≤ (slots u v).countP (assign r) := hsub.countP_le
      omega
  · obtain ⟨ys,hy,rfl⟩ := List.mem_map.mp h
    have ⟨hlen,hsub⟩ := choose_mem (slots u v) 7 ys hy
    apply (pos_sat (assign r) _).mpr
    by_cases hR : r.R u v = 0
    · exact ⟨Rc u v,by simp,by simp [hR]⟩
    · have hfour : (slots u v).countP (assign r) = 4 := by simpa [hR] using hs
      by_cases he : ∃ i ∈ ys, assign r i = true
      · obtain ⟨i,hi,ht⟩ := he
        exact ⟨i,by simp [hi],ht⟩
      · have hall : ∀ i ∈ ys, !(assign r i) = true := by
          intro i hi
          cases h : assign r i
          · rfl
          · exact False.elim (he ⟨i,hi,h⟩)
        have hc := count_all_true (fun i => !(assign r i)) ys hall
        have hle : ys.countP (fun i => !(assign r i)) ≤ (slots u v).countP (fun i => !(assign r i)) := hsub.countP_le
        have hcomp := count_compl (assign r) (slots u v)
        rw [slots_len] at hcomp
        omega

theorem coverAll_sat (r : Rule 6) (hl : Legal r) (hw : Wins r) : ∀ c ∈ coverAll, RowSat (assign r) c := by
  intro c hc
  obtain ⟨⟨u,v⟩,hp,hc⟩ := List.mem_flatMap.mp hc
  have ⟨huv,hu0,hv0⟩ := (slicePairs_mem u v).mp hp
  exact coverRows_sat r hl hw u v huv hu0 hv0 c hc

theorem rows_sat (r : Rule 6) (hl : Legal r) (hw : Wins r) : ∀ c ∈ rows, RowSat (assign r) c := by
  intro c hc
  simp only [rows,List.mem_append] at hc
  rcases hc with (h|h)|h
  · exact winRows_sat r hw c h
  · exact hotRows_sat r hl c h
  · exact coverAll_sat r hl hw c h

theorem formula_sat (r : Rule 6) (hl : Legal r) (hw : Wins r) : formula.Sat (assign r) := by
  apply CNF.sat_iff_all_mem_sat.mpr
  intro c hc
  have hm : c ∈ (rows.map CNF.Clause.ofLiterals).toArray := hc
  obtain ⟨row,hrow,rfl⟩ := List.mem_map.mp (by simpa using hm)
  have ⟨lit,hlit,htrue⟩ := rows_sat r hl hw row hrow
  exact CNF.Clause.sat_of_mem_of_eq (by change lit ∈ (CNF.Clause.ofLiterals row).literals; simpa using hlit) htrue

-- This theorem is fully kernel checked. The concrete certificate is
-- evaluated in main below; no assumption on a solver exit status is used.
theorem noSixOfCheck (proof : Array LRAT.IntAction) (h : LRAT.check proof formula) : ∀ r : Rule 6, ¬ Wins r := by
  intro r hw
  have hsat := formula_sat (legalize r) (legalized r) (legalize_wins r hw)
  exact (CNF.unsat_iff_not_sat.mp (LRAT.check_sound proof formula h)) _ hsat

-- Any larger palette can be restricted to the first six colors.
def emb (q : Nat) (hq : 6 ≤ q) (c : C) : Color q := ⟨c.val, Nat.lt_of_lt_of_le c.isLt hq⟩
def ret {q : Nat} (c : Color q) : C := ⟨c.val % 6, Nat.mod_lt _ (by decide)⟩

theorem ret_emb (q : Nat) (hq : 6 ≤ q) (c : C) : ret (emb q hq c) = c := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt c.isLt

theorem emb_ne (q : Nat) (hq : 6 ≤ q) (x y : C) (h : x ≠ y) : emb q hq x ≠ emb q hq y := by
  intro he
  exact h (Fin.ext (congrArg (fun c : Color q => c.val) he))

def restrict (q : Nat) (hq : 6 ≤ q) (r : Rule q) : Rule 6 where
  U v w a := ret (r.U (emb q hq v) (emb q hq w) (emb q hq a))
  T u w b := ret (r.T (emb q hq u) (emb q hq w) (emb q hq b))
  R u v := ret (r.R (emb q hq u) (emb q hq v))
  F u b := ret (r.F (emb q hq u) (emb q hq b))
  G v a := ret (r.G (emb q hq v) (emb q hq a))

theorem restrict_wins (q : Nat) (hq : 6 ≤ q) (r : Rule q) (hw : Wins r) : Wins (restrict q hq r) := by
  intro u v w a b hp
  rcases hp with ⟨huv,huw,hvw,hua,hab,hbv⟩
  let e := emb q hq
  have h := hw (e u) (e v) (e w) (e a) (e b)
    ⟨emb_ne q hq u v huv,emb_ne q hq u w huw,emb_ne q hq v w hvw,
      emb_ne q hq u a hua,emb_ne q hq a b hab,emb_ne q hq b v hbv⟩
  rcases h with h | h | h | h | h
  · left; simp [restrict,e] at *; rw [h,ret_emb]
  · right; left; simp [restrict,e] at *; rw [h,ret_emb]
  · right; right; left; simp [restrict,e] at *; rw [h,ret_emb]
  · right; right; right; left; simp [restrict,e] at *; rw [h,ret_emb]
  · right; right; right; right; simp [restrict,e] at *; rw [h,ret_emb]

theorem exactFiveOfCheck (proof : Array LRAT.IntAction) (h : LRAT.check proof formula) :
    (∃ r : Rule 5, Wins r) ∧ ∀ q : Nat, 6 ≤ q → ∀ r : Rule q, ¬ Wins r := by
  refine ⟨⟨fiveRule,fiveWins⟩, ?_⟩
  intro q hq r hw
  exact noSixOfCheck proof h (restrict q hq r) (restrict_wins q hq r hw)

-- Generate DIMACS from the literal Lean CNF rows. Nat code 0 becomes
-- DIMACS variable 1; the upper bound 1080 includes unused codes.
def dimacs : String :=
  s!"p cnf 1080 {rows.length}\n" ++ String.intercalate "" (rows.map fun row =>
    String.intercalate " " (row.map fun (i,p) => (if p then "" else "-") ++ toString (i+1)) ++ " 0\n")

#print axioms formula_sat
#print axioms noSixOfCheck
#print axioms restrict_wins
#print axioms exactFiveOfCheck
end House91

open Std.Tactic.BVDecide

def main (args : List String) : IO Unit := do
  match args with
  | ["generate", out] =>
    IO.FS.writeFile out House91.dimacs
    IO.println s!"Generated {House91.rows.length} clauses"
  | ["check", path] =>
    let p ← LRAT.loadLRATProof path
    unless LRAT.check p House91.formula do throw (IO.userError "LRAT rejected")
    IO.println s!"Lean-native formula LRAT accepted: {House91.formula.clauses.size} clauses; {p.size} actions"
  | _ => throw (IO.userError "Usage: generate CNF or check LRAT")
