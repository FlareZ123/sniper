import Std

namespace WindmillAgent28

-- Lexicographic rank of an unordered pair of distinct elements in [0,n).
def pairRank (n a b : Nat) : Nat :=
  let u := min a b
  let v := max a b
  u * (2*n-u-1)/2 + (v-u-1)

def g8data : List (List Nat) := [
  [6,4,2,4,4,4,4,7,4,3,6,5,7,4,1,6,2,3,2,4,4],
  [7, 7, 7, 7, 7, 6, 7, 7, 7, 5, 6, 7, 7, 7, 6, 7, 7, 6, 1, 6, 5]]
def g8 (s : Fin 2) (x a b : Fin 8) : Fin 8 :=
  let u := (a.val+8-x.val)%8-1
  let v := (b.val+8-x.val)%8-1
  Fin.ofNat 8 (x.val + g8data[s.val]![pairRank 7 u v]!)

def data9 : List (List String) := [
 ["4557426751441621117516163135","3768357574003608200200443545","7536366063380145848731831374","8566812088227068678162822074","6571557586862170058810310555","4748143428833460411406012140","8112722757707073837027253314","3622346066600663106102253212","5471274523423416350456073032"],
 ["5586223418431822823852361116","8867384033034072023203342573","4131734763353867803331141410","5812224086455114412752222010","2558566363537577076855216325","4142726347337414667466127442","7455225777780157471745107045","8455816646434150566806605064","6667753705070001131025001462"],
 ["8888887734446622463557236376","8888887888787885878887727476","7814446860046888871557016176","8888787888587888878887707476","3378226068206183178727887176","8888387888087888678817887076","3523184020484531841185385875","8882886882886858868086086865","2111111000000000000000000000"]]

def removeRank (x a : Nat) := a - (if x < a then 1 else 0)
def g9 (s : Fin 3) (x a b : Fin 9) : Fin 9 :=
  let i := pairRank 8 (removeRank x.val a.val) (removeRank x.val b.val)
  Fin.ofNat 9 ((data9[s.val]![x.val]!.toList[i]!).toNat - '0'.toNat)

-- A92 s10 data, exact source blob 6dba7140c705dfd532391e7cbc9bdc08b960d15d.
def data10 : List (List String) := [
 ["699872621118996661228692122126271116","777996220009668660228692022026808020","868771660000676661091690119110818010","966459548645495844575878958477547945","968359538835395593573878657377953935","964949338734438634843894748677337934","344745125727077070035710721517231227","352562124564265601435061626016236006","915991933400924534931940519312193933","285181848830545134814820203385832845"],
 ["542722479335395785828922529323524244","646673746577946647966788334978457686","355834354070047795590899089034500300","511244654564554060545056620444250000","236623653005553503535151162333250000","241324663404334013644200210333443000","814913719898395184517519411173478157","989981126689828961961608082908928912","699977116679727961901607272927796912","778881626682780778811607862217707812"],
 ["356696479593594794991191719341397344","477455574747545094857789552978074424","388153588378858561164756358637843585","699298686098692680006606029660928282","717155577585500117517918572972071115","244771118229944477147110771177844104","399828289909338093033902083330320282","514245114282454484515111551955108414","367215226427322761747225163563244525","414631413574704050350670670137104000"],
 ["342326655663111241162112213212523333","463224466335000505062022200202523333","541333540343000515166010010611110333","789128489044424079040220924417241411","792122938239938879301001023317233033","611679667628800671978670717916127686","251589155989570518178580759257092527","639698385986938894958984456858964945","639697575976957794796697446757934945","638677865887547858737774656783844845"]]

def g10 (s : Fin 4) (x a b : Fin 10) : Fin 10 :=
  let i := pairRank 9 (removeRank x.val a.val) (removeRank x.val b.val)
  Fin.ofNat 10 ((data10[s.val]![x.val]!.toList[i]!).toNat - '0'.toNat)

abbrev Rule (q m : Nat) := Fin m → Fin q → Fin q → Fin q → Fin q

def safe {q m : Nat} (g : Rule q m) (s : Fin m) (x a b c : Fin q) : Prop :=
  x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
  g s x b c ≠ a ∧ g s x a c ≠ b ∧ g s x a b ≠ c
instance {q m : Nat} (g : Rule q m) (s : Fin m) (x a b c : Fin q) : Decidable (safe g s x a b c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

def separates {q m : Nat} (g : Rule q m) : Prop :=
  ∀ x y : Fin q, x ≠ y → ∃ s : Fin m, ∀ a b c : Fin q,
    ¬ (safe g s x a b c ∧ safe g s y a b c)

theorem unique {q m : Nat} {g : Rule q m} (h : separates g)
    (a b c : Fin m → Fin q) (x y : Fin q)
    (hx : ∀ s, safe g s x (a s) (b s) (c s))
    (hy : ∀ s, safe g s y (a s) (b s) (c s)) : x = y := by
  by_cases hn : x = y
  · exact hn
  · obtain ⟨s, hs⟩ := h x y hn
    exact False.elim (hs (a s) (b s) (c s) ⟨hx s, hy s⟩)

-- The center's function uses only the three visible colors on each blade.
noncomputable def center {q m : Nat} [NeZero q] (g : Rule q m)
    (a b c : Fin m → Fin q) : Fin q := by
  classical
  exact if h : ∃ x, ∀ s, safe g s x (a s) (b s) (c s) then Classical.choose h else 0

theorem strategyWins {q m : Nat} [NeZero q] {g : Rule q m} (h : separates g)
    (x : Fin q) (a b c : Fin m → Fin q)
    (proper : ∀ s, x ≠ a s ∧ x ≠ b s ∧ x ≠ c s ∧ a s ≠ b s ∧ a s ≠ c s ∧ b s ≠ c s) :
    center g a b c = x ∨ ∃ s, g s x (b s) (c s) = a s ∨ g s x (a s) (c s) = b s ∨ g s x (a s) (b s) = c s := by
  classical
  by_cases he : ∃ s, g s x (b s) (c s) = a s ∨ g s x (a s) (c s) = b s ∨ g s x (a s) (b s) = c s
  · exact Or.inr he
  · left
    have hx : ∀ s, safe g s x (a s) (b s) (c s) := by
      intro s
      obtain ⟨h1,h2,h3,h4,h5,h6⟩ := proper s
      exact ⟨h1,h2,h3,h4,h5,h6,fun z => he ⟨s,Or.inl z⟩,fun z => he ⟨s,Or.inr (Or.inl z)⟩,fun z => he ⟨s,Or.inr (Or.inr z)⟩⟩
    have ex : ∃ z, ∀ s, safe g s z (a s) (b s) (c s) := ⟨x,hx⟩
    unfold center
    rw [dite_eq_left ex]
    exact unique h a b c _ _ (Classical.choose_spec ex) hx

def others (q : Nat) (x y : Fin q) := (List.finRange q).filter fun z => z != x && z != y

def checkPair {q m : Nat} (g : Rule q m) (x y : Fin q) (s : Fin m) : Bool :=
  (others q x y).all fun a => (others q x y).all fun b => (others q x y).all fun c =>
    if a = b ∨ a = c ∨ b = c then true else
      !(decide (safe g s x a b c) && decide (safe g s y a b c))

def checkSep {q m : Nat} (g : Rule q m) : Bool :=
  (List.finRange q).all fun x => (List.finRange q).all fun y =>
    if x = y then true else (List.finRange m).any fun s => checkPair g x y s

theorem checkPair_sound {q m : Nat} {g : Rule q m} {x y : Fin q} {s : Fin m}
    (h : checkPair g x y s = true) (a b c : Fin q) :
    ¬ (safe g s x a b c ∧ safe g s y a b c) := by
  intro hc
  have ha : a ∈ others q x y := by
    simp [others, List.mem_finRange, Ne.symm hc.1.1, Ne.symm hc.2.1]
  have hb : b ∈ others q x y := by
    simp [others, List.mem_finRange, Ne.symm hc.1.2.1, Ne.symm hc.2.2.1]
  have hcc : c ∈ others q x y := by
    simp [others, List.mem_finRange, Ne.symm hc.1.2.2.1, Ne.symm hc.2.2.2.1]
  have hbad := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h a ha) b hb) c hcc
  simp [hc.1, hc.2, hc.1.2.2.2.1, hc.1.2.2.2.2.1, hc.1.2.2.2.2.2.1] at hbad

theorem checkSep_sound {q m : Nat} {g : Rule q m} (h : checkSep g = true) : separates g := by
  intro x y hxy
  unfold checkSep at h
  have hy := List.all_eq_true.mp (List.all_eq_true.mp h x (List.mem_finRange x)) y (List.mem_finRange y)
  simp only [ite_eq_right hxy] at hy
  obtain ⟨s, _, hs⟩ := List.any_eq_true.mp hy
  exact ⟨s, checkPair_sound hs⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separate8 : separates g8 := checkSep_sound (by decide)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separate9 : separates g9 := checkSep_sound (by decide)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separate10 : separates g10 := checkSep_sound (by decide)

theorem winning8 (x : Fin 8) (a b c : Fin 2 → Fin 8)
    (proper : ∀ s, x ≠ a s ∧ x ≠ b s ∧ x ≠ c s ∧ a s ≠ b s ∧ a s ≠ c s ∧ b s ≠ c s) :
    center g8 a b c = x ∨ ∃ s, g8 s x (b s) (c s) = a s ∨ g8 s x (a s) (c s) = b s ∨ g8 s x (a s) (b s) = c s :=
  strategyWins separate8 x a b c proper

theorem winning9 (x : Fin 9) (a b c : Fin 3 → Fin 9)
    (proper : ∀ s, x ≠ a s ∧ x ≠ b s ∧ x ≠ c s ∧ a s ≠ b s ∧ a s ≠ c s ∧ b s ≠ c s) :
    center g9 a b c = x ∨ ∃ s, g9 s x (b s) (c s) = a s ∨ g9 s x (a s) (c s) = b s ∨ g9 s x (a s) (b s) = c s :=
  strategyWins separate9 x a b c proper

theorem winning10 (x : Fin 10) (a b c : Fin 4 → Fin 10)
    (proper : ∀ s, x ≠ a s ∧ x ≠ b s ∧ x ≠ c s ∧ a s ≠ b s ∧ a s ≠ c s ∧ b s ≠ c s) :
    center g10 a b c = x ∨ ∃ s, g10 s x (b s) (c s) = a s ∨ g10 s x (a s) (c s) = b s ∨ g10 s x (a s) (b s) = c s :=
  strategyWins separate10 x a b c proper

-- Necessary scalar arithmetic for the 9-color two-blade equality obstruction.
theorem equality9 : 9 * (8*7*6 - 3*(8*7))^2 = (9*8*7)^2 := by decide
-- 10-color, 3-blade obstruction: at least two nonbipartite blades, each at most 11 edges.
theorem edgeGap10 : 2*11+20 < 10*9/2 := by decide

#print axioms separate8
#print axioms separate9
#print axioms separate10
#print axioms winning8
#print axioms winning9
#print axioms winning10
#print axioms unique
#print axioms strategyWins
#print axioms equality9
#print axioms edgeGap10
end WindmillAgent28
