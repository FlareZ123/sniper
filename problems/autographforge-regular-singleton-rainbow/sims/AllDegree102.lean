import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace AllDegree102
abbrev V (n : Nat) := Fin n

def Mask (n : Nat) := V n → Nat

def adj {n : Nat} (s : Mask n) (u v : V n) : Bool :=
  u != v && (s u).testBit v.val

def vertices (n : Nat) := List.finRange n

def nbr {n : Nat} (s : Mask n) (u : V n) := (vertices n).filter (adj s u)

def closed {n : Nat} (s : Mask n) (u : V n) := u :: nbr s u

def HasNbr {n : Nat} (s : Mask n) (R : List (V n)) (v : V n) : Prop :=
  ∃ u : V n, u ∈ R ∧ adj s u v = true
instance {n : Nat} (s : Mask n) (R : List (V n)) (v : V n) : Decidable (HasNbr s R v) :=
  inferInstanceAs (Decidable (∃ u : V n, u ∈ R ∧ adj s u v = true))

def Dom {n : Nat} (s : Mask n) (R : List (V n)) : Prop :=
  ∀ v : V n, v ∈ R ∨ HasNbr s R v

def Roman {n : Nat} (s : Mask n) (A B : List (V n)) : Prop :=
  (∀ v : V n, v ∈ A → v ∉ B) ∧
  ∀ v : V n, v ∈ A ∨ v ∈ B ∨ HasNbr s A v

def Rainbow {n : Nat} (s : Mask n) (R B : List (V n)) : Prop :=
  (∀ v : V n, v ∈ R → v ∉ B) ∧
  ∀ v : V n, v ∈ R ∨ v ∈ B ∨ (HasNbr s R v ∧ HasNbr s B v)

instance {n : Nat} (s : Mask n) (R : List (V n)) : Decidable (Dom s R) :=
  inferInstanceAs (Decidable (∀ v : V n, v ∈ R ∨ HasNbr s R v))
instance {n : Nat} (s : Mask n) (A B : List (V n)) : Decidable (Roman s A B) :=
  inferInstanceAs (Decidable ((∀ v : V n, v ∈ A → v ∉ B) ∧ ∀ v : V n, v ∈ A ∨ v ∈ B ∨ HasNbr s A v))
instance {n : Nat} (s : Mask n) (R B : List (V n)) : Decidable (Rainbow s R B) :=
  inferInstanceAs (Decidable ((∀ v : V n, v ∈ R → v ∉ B) ∧ ∀ v : V n, v ∈ R ∨ v ∈ B ∨ (HasNbr s R v ∧ HasNbr s B v)))

theorem mem_nbr {n : Nat} {s : Mask n} {u v : V n} : v ∈ nbr s u ↔ adj s u v = true := by
  simp [nbr, vertices, List.mem_finRange]

theorem flat_len {n d : Nat} {s : Mask n} (deg : ∀ v : V n, (nbr s v).length = d)
    (R : List (V n)) : (R.flatMap (closed s)).length = (d+1)*R.length := by
  induction R with
  | nil => simp
  | cons a t ih =>
    rw [List.flatMap_cons, List.length_append, ih, List.length_cons, Nat.mul_succ]
    simp only [closed, List.length_cons, deg]
    omega

theorem dom_bound {n d : Nat} {s : Mask n} (deg : ∀ v : V n, (nbr s v).length = d)
    {R : List (V n)} (h : Dom s R) : n ≤ (d+1)*R.length := by
  have sub : vertices n ⊆ R.flatMap (closed s) := by
    intro v _
    rcases h v with hv | ⟨u,hu,huv⟩
    · exact List.mem_flatMap.mpr ⟨v,hv,by simp [closed]⟩
    · exact List.mem_flatMap.mpr ⟨u,hu,by simp [closed,mem_nbr,huv]⟩
  simpa [vertices,flat_len deg] using (List.nodup_finRange n).length_le_of_subset sub

theorem roman_bound {n d : Nat} {s : Mask n} (deg : ∀ v : V n, (nbr s v).length = d)
    {A B : List (V n)} (h : Roman s A B) : n ≤ (d+1)*A.length+B.length := by
  have sub : vertices n ⊆ A.flatMap (closed s) ++ B := by
    intro v _
    rcases h.2 v with ha|hb|⟨u,hu,huv⟩
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨v,ha,by simp [closed]⟩)
    · exact List.mem_append_right _ hb
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨u,hu,by simp [closed,mem_nbr,huv]⟩)
  simpa [vertices,flat_len deg] using (List.nodup_finRange n).length_le_of_subset sub

theorem rainbow_swap {n : Nat} {s : Mask n} {R B : List (V n)} (h : Rainbow s R B) : Rainbow s B R := by
  constructor
  · intro v hv hrv; exact h.1 v hrv hv
  · intro v; rcases h.2 v with hr|hb|⟨hr,hb⟩
    · exact Or.inr (Or.inl hr)
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨hb,hr⟩)

theorem red_at_least_two {n d : Nat} {s : Mask n}
    (deg : ∀ v : V n, (nbr s v).length = d) (big : d+4<n)
    {R B : List (V n)} (h : Rainbow s R B) (small : R.length+B.length ≤ 4) : 2 ≤ R.length := by
  by_cases ht : 2 ≤ R.length
  · exact ht
  · exfalso
    cases R with
    | nil =>
      have sub : vertices n ⊆ B := by
        intro v _; simpa [HasNbr] using h.2 v
      have cap := (List.nodup_finRange n).length_le_of_subset sub
      simp only [List.length_finRange] at cap
      simp at small
      omega
    | cons u t =>
      have htlen : t.length = 0 := by simp only [List.length_cons] at ht; omega
      have hnil := List.eq_nil_of_length_eq_zero htlen
      subst t
      have sub : vertices n ⊆ [u] ++ B ++ nbr s u := by
        intro v _
        rcases h.2 v with hr|hb|⟨⟨a,ha,hav⟩,_⟩
        · exact List.mem_append_left _ (List.mem_append_left _ hr)
        · exact List.mem_append_left _ (List.mem_append_right _ hb)
        · have ae : a=u := by simpa using ha
          subst a
          exact List.mem_append_right _ (mem_nbr.mpr hav)
      have cap := (List.nodup_finRange n).length_le_of_subset sub
      simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil,deg] at cap
      simp only [List.length_cons,List.length_nil] at small
      omega

-- Only pairs that leave at most two vertices uncovered can be one
-- color of a weight-four rainbow assignment.  Check that short list.
def miss {n : Nat} (s : Mask n) (a b : V n) : List (V n) :=
  (vertices n).filter (fun v => v != a && v != b && !adj s a v && !adj s b v)

def candidatePairs {n : Nat} (s : Mask n) : List (V n × V n) :=
  ((vertices n).flatMap (fun a => (vertices n).map (fun b => (a,b)))).filter
    (fun p => (miss s p.1 p.2).length <= 2)

def quadCheck {n : Nat} (s : Mask n) (p q : V n × V n) : Bool :=
  !(p.1==q.1 || p.1==q.2 || p.2==q.1 || p.2==q.2) &&
  (miss s p.1 p.2).all (fun v => v==q.1 || v==q.2) &&
  (miss s q.1 q.2).all (fun v => v==p.1 || v==p.2)

def certified {n : Nat} (s : Mask n) : Bool :=
  let ps := candidatePairs s
  ps.all (fun p => ps.all (fun q => !quadCheck s p q))

theorem miss_subset {n : Nat} {s : Mask n} (a b c d : V n)
    (h : Rainbow s [a,b] [c,d]) : miss s a b ⊆ [c,d] := by
  intro v hv
  have hm := (List.mem_filter.mp hv).2
  simp only [Bool.and_eq_true, bne_iff_ne] at hm
  rcases hm with ⟨⟨⟨ha,hb⟩,hva⟩,hvb⟩
  rcases h.2 v with hr | hb' | ⟨⟨u,hu,huv⟩,_⟩
  · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
    rcases hr with he|he
    · exact False.elim (ha he)
    · exact False.elim (hb he)
  · exact hb'
  · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hu
    rcases hu with he|he
    · subst u; simp [huv] at hva
    · subst u; simp [huv] at hvb

theorem candidate_mem {n : Nat} {s : Mask n} (a b c d : V n)
    (h : Rainbow s [a,b] [c,d]) : (a,b) ∈ candidatePairs s := by
  have nodup : (miss s a b).Nodup := (List.nodup_finRange n).sublist List.filter_sublist
  have cap := nodup.length_le_of_subset (miss_subset a b c d h)
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_flatMap.mpr
    exact ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩⟩
  · simpa using cap

theorem no_quad {n : Nat} {s : Mask n}
    (check : certified s = true) (a b c d : V n) : ¬ Rainbow s [a,b] [c,d] := by
  intro h
  have hac : a≠c := fun he => h.1 a (by simp) (by simp [he])
  have had : a≠d := fun he => h.1 a (by simp) (by simp [he])
  have hbc : b≠c := fun he => h.1 b (by simp) (by simp [he])
  have hbd : b≠d := fun he => h.1 b (by simp) (by simp [he])
  have ha := candidate_mem a b c d h
  have hb := candidate_mem c d a b (rainbow_swap h)
  have h1 : (miss s a b).all (fun v => v==c || v==d) = true := by
    apply List.all_eq_true.mpr
    intro v hv
    have := miss_subset a b c d h hv
    simpa using this
  have h2 : (miss s c d).all (fun v => v==a || v==b) = true := by
    apply List.all_eq_true.mpr
    intro v hv
    have := miss_subset c d a b (rainbow_swap h) hv
    simpa using this
  have hc : quadCheck s (a,b) (c,d) = true := by simp [quadCheck,hac,had,hbc,hbd,h1,h2]
  have hn := List.all_eq_true.mp (List.all_eq_true.mp check (a,b) ha) (c,d) hb
  simp [hc] at hn

theorem two_list {α : Type} {l : List α} (h : l.length = 2) : ∃ a b : α, l = [a,b] := by
  cases l with
  | nil => simp at h
  | cons a t =>
    cases t with
    | nil => simp at h
    | cons b s =>
      have hs : s.length = 0 := by simp only [List.length_cons] at h; omega
      have := List.eq_nil_of_length_eq_zero hs
      subst s
      exact ⟨a,b,rfl⟩

theorem rainbow_lower {n d : Nat} {s : Mask n}
    (deg : ∀ v : V n, (nbr s v).length = d) (big : d+4<n)
    (check : certified s = true)
    (R B : List (V n)) (h : Rainbow s R B) : 5 ≤ R.length+B.length := by
  by_cases ht : 5 ≤ R.length+B.length
  · exact ht
  · exfalso
    have small : R.length+B.length ≤ 4 := by omega
    have r := red_at_least_two deg big h small
    have b := red_at_least_two deg big (rainbow_swap h) (by omega)
    obtain ⟨a,bv,he⟩ := two_list (show R.length=2 by omega)
    obtain ⟨c,dv,hf⟩ := two_list (show B.length=2 by omega)
    subst R B
    exact no_quad check a bv c dv h

-- No loop even without the self-bit hypotheses.
theorem loopless {n : Nat} (s : Mask n) (u : V n) : adj s u u = false := by simp [adj]

def fromList (n : Nat) (masks : List Nat) : Mask n := fun u => masks.getD u.val 0

namespace D4
def s : Mask 10 := fromList 10 [295,595,421,632,410,557,458,724,341,682]
theorem symmetric : ∀ u v : V 10, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 10, (nbr s v).length = 4 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 10)) := [[8,0],[8,0,1],[8,2],[8,4,3],[8,4],[8,0,5],[8,6],[8,2,7],[8],[8,0,1,9]]
def path (v : V 10) := paths.getD v.val []
def walk : List (V 10) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 10, (path v).head? = some 8 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [8,9] ∧ ∀ R : List (V 10), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [8,9] [] ∧ ∀ A B : List (V 10), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [8,9] [0,1,4] ∧ ∀ R B : List (V 10), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D4

namespace D5
def s : Mask 12 := fromList 12 [1641,2262,1334,2457,1118,2469,1619,2730,1836,3009,1365,2730]
theorem symmetric : ∀ u v : V 12, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 12, (nbr s v).length = 5 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 12)) := [[10,0],[10,2,1],[10,2],[10,0,3],[10,4],[10,0,5],[10,6],[10,0,3,7],[10,8],[10,0,9],[10],[10,0,3,11]]
def path (v : V 12) := paths.getD v.val []
def walk : List (V 12) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 12, (path v).head? = some 10 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [10,11] ∧ ∀ R : List (V 12), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [10,11] [] ∧ ∀ A B : List (V 12), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [10,11] [0,1,2] ∧ ∀ R B : List (V 12), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D5

namespace D6
def s : Mask 14 := fromList 14 [7239,10383,4383,8766,5244,10488,4593,9186,6084,12168,7953,11811,5461,10922]
theorem symmetric : ∀ u v : V 14, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 14, (nbr s v).length = 6 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 14)) := [[12,0],[12,0,1],[12,2],[12,2,3],[12,4],[12,4,5],[12,6],[12,6,7],[12,8],[12,8,9],[12,10],[12,0,11],[12],[12,0,1,13]]
def path (v : V 14) := paths.getD v.val []
def walk : List (V 14) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 14, (path v).head? = some 12 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [12,13] ∧ ∀ R : List (V 14), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [12,13] [] ∧ ∀ A B : List (V 14), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [12,13] [0,2,7] ∧ ∀ R B : List (V 14), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D6

namespace D7
def s : Mask 16 := fromList 16 [29223,42063,18591,37182,25212,34041,18930,37860,26568,36753,24354,48708,31881,47379,21845,43690]
theorem symmetric : ∀ u v : V 16, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 16, (nbr s v).length = 7 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 16)) := [[14,0],[14,0,1],[14,2],[14,2,3],[14,4],[14,0,5],[14,6],[14,2,7],[14,8],[14,0,9],[14,10],[14,2,11],[14,12],[14,0,13],[14],[14,0,1,15]]
def path (v : V 16) := paths.getD v.val []
def walk : List (V 16) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 16, (path v).head? = some 14 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [14,15] ∧ ∀ R : List (V 16), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [14,15] [] ∧ ∀ A B : List (V 16), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [14,15] [0,1,6] ∧ ∀ R B : List (V 16), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D7

namespace D8
def s : Mask 18 := fromList 18 [103315,141095,85582,171164,80185,160370,124132,182729,103315,141095,85582,171164,80185,160370,124132,182729,87381,174762]
theorem symmetric : ∀ u v : V 18, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 18, (nbr s v).length = 8 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 18)) := [[16,0],[16,0,1],[16,2],[16,2,3],[16,4],[16,4,5],[16,6],[16,0,7],[16,8],[16,0,9],[16,10],[16,2,11],[16,12],[16,4,13],[16,14],[16,0,15],[16],[16,0,1,17]]
def path (v : V 18) := paths.getD v.val []
def walk : List (V 18) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 18, (path v).head? = some 16 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [16,17] ∧ ∀ R : List (V 18), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [16,17] [] ∧ ∀ A B : List (V 18), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [16,17] [0,1,2] ∧ ∀ R B : List (V 18), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D8

namespace D9
def s : Mask 20 := fromList 20 [492815,723487,398399,534655,282878,565756,345080,690160,331745,663490,278405,556810,327188,654376,522320,782497,516419,770695,349525,699050]
theorem symmetric : ∀ u v : V 20, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 20, (nbr s v).length = 9 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 20)) := [[18,0],[18,0,1],[18,2],[18,0,3],[18,4],[18,2,5],[18,6],[18,4,7],[18,8],[18,6,9],[18,10],[18,8,11],[18,12],[18,10,13],[18,14],[18,0,15],[18,16],[18,0,17],[18],[18,0,1,19]]
def path (v : V 20) := paths.getD v.val []
def walk : List (V 20) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 20, (path v).head? = some 18 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [18,19] ∧ ∀ R : List (V 20), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [18,19] [] ∧ ∀ A B : List (V 20), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [18,19] [0,4,10] ∧ ∀ R B : List (V 20), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D9

namespace D10
def s : Mask 22 := fromList 22 [1975439,2902303,1610303,2172031,1198334,2396668,1647608,2246641,1347554,2695108,1195913,2391826,1637924,2227273,1308818,2617636,2089544,3130513,2066723,3084871,1398101,2796202]
theorem symmetric : ∀ u v : V 22, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 22, (nbr s v).length = 10 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 22)) := [[20,0],[20,0,1],[20,2],[20,0,3],[20,4],[20,2,5],[20,6],[20,0,7],[20,8],[20,2,9],[20,10],[20,4,11],[20,12],[20,0,13],[20,14],[20,2,15],[20,16],[20,0,17],[20,18],[20,0,19],[20],[20,0,1,21]]
def path (v : V 22) := paths.getD v.val []
def walk : List (V 22) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 22, (path v).head? = some 20 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [20,21] ∧ ∀ R : List (V 22), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [20,21] [] ∧ ∀ A B : List (V 22), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [20,21] [0,6,12] ∧ ∀ R B : List (V 22), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D10

namespace D11
def s : Mask 24 := fromList 24 [8131615,12068927,7360639,10526975,4276735,8553470,4524028,9048056,5513200,11026400,5275585,10551170,4325125,8650250,4717588,9435176,6287440,12574880,8372545,12550787,8324359,12454415,5592405,11184810]
theorem symmetric : ∀ u v : V 24, adj s u v = adj s v u := by decide
theorem degree : ∀ v : V 24, (nbr s v).length = 11 := by decide
theorem certificate : certified s = true := by decide

def paths : List (List (V 24)) := [[22,0],[22,0,1],[22,2],[22,0,3],[22,4],[22,2,5],[22,6],[22,4,7],[22,8],[22,6,9],[22,10],[22,8,11],[22,12],[22,10,13],[22,14],[22,12,15],[22,16],[22,14,17],[22,18],[22,0,19],[22,20],[22,0,21],[22],[22,0,1,23]]
def path (v : V 24) := paths.getD v.val []
def walk : List (V 24) → Bool
  | u :: v :: t => adj s u v && walk (v :: t)
  | _ => true
theorem connected : ∀ v : V 24, (path v).head? = some 22 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem dominationExact : Dom s [22,23] ∧ ∀ R : List (V 24), Dom s R → 2 ≤ R.length := by
  constructor
  · decide
  · intro R h; have := dom_bound degree h; omega

theorem romanExact : Roman s [22,23] [] ∧ ∀ A B : List (V 24), Roman s A B → 4 ≤ 2*A.length+B.length := by
  constructor
  · decide
  · intro A B h; have := roman_bound degree h; omega

theorem rainbowExact : Rainbow s [22,23] [0,4,13] ∧ ∀ R B : List (V 24), Rainbow s R B → 5 ≤ R.length+B.length :=
  ⟨by decide, rainbow_lower degree (by decide) certificate⟩

#print axioms symmetric
#print axioms degree
#print axioms connected
#print axioms dominationExact
#print axioms romanExact
#print axioms rainbowExact
end D11

end AllDegree102
