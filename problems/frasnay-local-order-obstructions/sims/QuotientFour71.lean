import Std

namespace QuotientFour71

-- All injections of length n chosen without replacement from xs.
def words : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap (fun x => (words n (xs.erase x)).map (x :: ·))

theorem perm_mem_words {xs l : List Nat} (h : l.Perm xs) : l ∈ words l.length xs := by
  induction l generalizing xs with
  | nil => simp [words]
  | cons a t ih =>
    have ha : a ∈ xs := h.mem_iff.mp (by simp)
    have ht : t.Perm (xs.erase a) := by simpa using h.erase a
    simp only [List.length_cons, words, List.mem_flatMap, List.mem_map]
    exact ⟨a, ha, t, ih ht, rfl⟩

theorem words_mem_perm {n : Nat} {xs l : List Nat} (hl : xs.length = n)
    (hm : l ∈ words n xs) : l.Perm xs := by
  induction n generalizing xs l with
  | zero =>
    have he : xs = [] := List.length_eq_zero_iff.mp hl
    have hl' : l = [] := by simpa [words] using hm
    subst xs; subst l; exact List.Perm.refl []
  | succ n ih =>
    simp only [words, List.mem_flatMap, List.mem_map] at hm
    obtain ⟨a, ha, t, ht, he⟩ := hm
    have hn : (xs.erase a).length = n := by simp [List.length_erase_of_mem ha, hl]
    have hp := ih hn ht
    rw [← he]
    exact (List.Perm.cons a hp).trans (List.perm_cons_erase ha).symm

def ground : List Nat := [0,1,2,3,4]
def thetas : List (List Nat) := words 5 ground

def invCount : List Nat → Nat
  | [] => 0
  | a::t => (t.filter (· < a)).length + invCount t

def parity (l : List Nat) : Nat := invCount l % 2

def charts (i : Nat) : List (List Nat) :=
  (words 4 (ground.erase i)).filter (fun l => parity l == i % 2)

theorem theta_complete {t : List Nat} (h : t.Perm ground) : t ∈ thetas := by
  have he : t.length = 5 := by simpa [ground] using h.length_eq
  simpa [thetas, he] using perm_mem_words h

theorem theta_sound {t : List Nat} (h : t ∈ thetas) : t.Perm ground :=
  words_mem_perm (by decide) h

theorem chart_complete {i : Nat} {c : List Nat} (hi : i < 5)
    (h : c.Perm (ground.erase i)) (hp : parity c = i % 2) : c ∈ charts i := by
  have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
  have he : c.length = 4 := by
    rcases hi' with h0|h1|h2|h3|h4 <;> subst i <;> simpa [ground] using h.length_eq
  exact List.mem_filter.mpr ⟨by simpa [he] using perm_mem_words h, by simp [hp]⟩

-- q_i(position) is the rank in chart i of the label occupying that
-- position in theta with i deleted.
def q (c t : List Nat) (i : Nat) : List Nat := (t.erase i).map c.idxOf

def qs (cs : List (List Nat)) (t : List Nat) : List (List Nat) :=
  (List.range cs.length).map (fun i => q (cs.getD i []) t i)

def rankAt (row : List Nat) (k : Nat) : Nat := row.getD k 4

def fixedRank (rows : List (List Nat)) : Bool :=
  (List.range 4).any (fun k => rows.all (fun r => rankAt r k == rankAt (rows.headD []) k))

def color (a x : Nat) : Bool := x == 0 || x == a

def flip (a : Nat) (r s : List Nat) (k : Nat) : Bool :=
  color a (rankAt r k) != color a (rankAt s k)

def matching (rows : List (List Nat)) : Bool :=
  [1,2,3].any (fun a => rows.all (fun r =>
    (List.range 4).all (fun k => flip a r (rows.headD []) k == flip a r (rows.headD []) 0)))

def equalSigns (rows : List (List Nat)) : Bool :=
  rows.all (fun r => parity r == parity (rows.headD []))

def obstruction (cs : List (List Nat)) (t : List Nat) : Bool :=
  let rows := qs cs t
  fixedRank rows || matching rows || equalSigns rows

def normalized : List Nat := [1,2,3,4]

-- Exhaustive finite certificates, one witness index per lexicographically
-- enumerated triple of alternating-parity charts. No native_decide.
def decode (c : Char) : Nat :=
  if c == 'A' then 36 else if c.toNat ≤ '9'.toNat then c.toNat - '0'.toNat
  else c.toNat - 'a'.toNat + 10

def witnesses : List (List Nat) :=
  ([
    "0000b6600u000006222l6l22000e3334443306u0m66g0o60e2492334e4326246322l4l2362l6l2296l26034e4330e40c0340346u0u60b34e4334e43e02l6c2206l0602u0266u0u60",
    "0000j0001101000d4i44k4i40003m333om3o10j1j0031j011070e130o137ki484ii4k48k10404170k1i7o3mom33mom3o1041j00d1j01o348m33dom34k3434ii3k4ik10j1e00j1j01",
    "00000a10100100055A5n5nA50008c22c22281c010c5010c182c8c22c8a2816001k1n560552n5naAf22A552c8522c8c281c010cc010c11200121c66085An5nqAn5nA512010cc010c1",
    "0000111001005246522d6l24e2434333223e03u0565306601040413061371200121666061070l1202126534e4334e43e0640u64d0u6013001314640462l3l2236l2602u0s66u0260",
    "1c010cb010c15en5eAmn5nA582c8c22c8c281c010c6010c182c8c2266c285yn5be665ni55An5nAAn5nA582c8c22c8c281c010cc010c182c8b22c8c285An5nAAn5nA51c010cc010c1",
    "10j1j0091j01ki4k4ii4k4iko3kgh33gkm3h10j1e0061j01o3m9e3366m3ckh4e4e6464ihk9494ii4k4iko3mom33mom3o10j1h00c1j01o3mom33mom3okg4g4ci4k4ic10j1j00j1j01",
    "10j1b00f1a01ki4k4ii4k4iko3mom33mom3o10j1800j1601a3m8833foa3obi4848b4k4ikaf464a64k4ikm3mcc33mom3o10j1c00j1j01b3m6b33mo63oki4k4ii4k4ik10j1j00j1j01",
    "00000170100152452A4d5nA2824332234c23130108c010c1107021208122534534An4ns31070c17051v502c8c2208c081301044010c18248c22c8c2403n3ccA05n0512010cc010c1",
    "0680u66u0u6062l6l22l6l26e34e4334e43e06u0866u0u60e3484334e43e6286822l6l2662l6c22l6l26e34c4334e43e06k0c66u0u60e3484334e43e62l6l22l6l2606u0i66u0u60",
    "19010cc010815An5nAAn5nA582c8c22c8c281c01096010a182c892298a285A8599An5a8559n5nA6956A582c8c22c8c281c010cc010c18286c22c86285gn5ggAg5ii51c010cc010c1",
    "000010001601524k2i54k4i2o24o333m223310j1500j1a01o2m9233moa32130014144403k24k4ii422ik03mo5330im0c1041300j1j011300131m660i0c4g4gi0k40c10j1200j1201",
    "06u0u66f0a6062l6e22l6l26e34e4334e43e06u0966u0a60a3494334e43a62l6922l6a2662l6l22f6a26e34e4334e43e06u0u66c0u60e34e4334e43e62l6g22c6i2606u0e66u0i60"
  ] : List String).map (fun s => s.toList.map decode)

def check (i1 i2 i3 : Nat) : Bool :=
  let wi := (witnesses.getD i1 []).getD (12*i2+i3) 120
  let t := thetas.getD wi []
  wi < thetas.length && obstruction [normalized,(charts 1).getD i1 [],
    (charts 2).getD i2 [],(charts 3).getD i3 []] t

def checkBlock (i1 : Nat) : Bool :=
  (List.range 12).all (fun i2 => (List.range 12).all (check i1 i2))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem block_0 : checkBlock 0 = true := by decide
theorem block_1 : checkBlock 1 = true := by decide
theorem block_2 : checkBlock 2 = true := by decide
theorem block_3 : checkBlock 3 = true := by decide
theorem block_4 : checkBlock 4 = true := by decide
theorem block_5 : checkBlock 5 = true := by decide
theorem block_6 : checkBlock 6 = true := by decide
theorem block_7 : checkBlock 7 = true := by decide
theorem block_8 : checkBlock 8 = true := by decide
theorem block_9 : checkBlock 9 = true := by decide
theorem block_10 : checkBlock 10 = true := by decide
theorem block_11 : checkBlock 11 = true := by decide

theorem block_all {i : Nat} (hi : i < 12) : checkBlock i = true := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h <;> subst i
  · exact block_0
  · exact block_1
  · exact block_2
  · exact block_3
  · exact block_4
  · exact block_5
  · exact block_6
  · exact block_7
  · exact block_8
  · exact block_9
  · exact block_10
  · exact block_11

theorem chart_lens : (charts 1).length = 12 ∧ (charts 2).length = 12 ∧ (charts 3).length = 12 := by decide

theorem four_obstruction {c1 c2 c3 : List Nat}
    (h1 : c1.Perm (ground.erase 1)) (h2 : c2.Perm (ground.erase 2))
    (h3 : c3.Perm (ground.erase 3))
    (p1 : parity c1 = 1) (p2 : parity c2 = 0) (p3 : parity c3 = 1) :
    ∃ t ∈ thetas, obstruction [normalized,c1,c2,c3] t = true := by
  obtain ⟨i1, hi1, he1⟩ := List.getElem_of_mem (chart_complete (by decide) h1 p1)
  obtain ⟨i2, hi2, he2⟩ := List.getElem_of_mem (chart_complete (by decide) h2 p2)
  obtain ⟨i3, hi3, he3⟩ := List.getElem_of_mem (chart_complete (by decide) h3 p3)
  have i1b : i1 < 12 := by simpa [chart_lens.1] using hi1
  have i2b : i2 < 12 := by simpa [chart_lens.2.1] using hi2
  have i3b : i3 < 12 := by simpa [chart_lens.2.2] using hi3
  have hb := List.all_eq_true.mp (block_all i1b) i2 (List.mem_range.mpr i2b)
  have hc := List.all_eq_true.mp hb i3 (List.mem_range.mpr i3b)
  simp only [check, Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨hw, ho⟩ := hc
  let wi := (witnesses.getD i1 []).getD (12*i2+i3) 120
  have hm : thetas.getD wi [] ∈ thetas := by
    rw [← List.getElem_eq_getD (h := hw) []]
    exact List.getElem_mem hw
  refine ⟨thetas.getD wi [], hm, ?_⟩
  rw [← List.getElem_eq_getD (h := hi1) [], ← List.getElem_eq_getD (h := hi2) [],
    ← List.getElem_eq_getD (h := hi3) [], he1, he2, he3] at ho
  exact ho

theorem four_obstruction_literal {c1 c2 c3 : List Nat}
    (h1 : c1.Perm (ground.erase 1)) (h2 : c2.Perm (ground.erase 2))
    (h3 : c3.Perm (ground.erase 3))
    (p1 : parity c1 = 1) (p2 : parity c2 = 0) (p3 : parity c3 = 1) :
    ∃ t, t.Perm ground ∧ obstruction [normalized,c1,c2,c3] t = true := by
  obtain ⟨t, ht, hb⟩ := four_obstruction h1 h2 h3 p1 p2 p3
  exact ⟨t, theta_sound ht, hb⟩

-- A five-chart witness with one exceptional deletion parity.
def witness : List (List Nat) :=
  [[1,2,3,4],[0,2,4,3],[0,3,4,1],[0,4,2,1],[2,0,3,1]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_no_obstruction : thetas.all (fun t => !obstruction witness t) = true := by decide

theorem five_all_global_orders {t : List Nat} (h : t.Perm ground) : obstruction witness t = false := by
  have he := List.all_eq_true.mp five_no_obstruction t (theta_complete h)
  simpa using he

theorem witness_valid : ∀ i, i ∈ List.range 5 → (witness.getD i []).Perm (ground.erase i) := by
  intro i hi
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by
    have := List.mem_range.mp hi
    omega
  rcases h with h|h|h|h|h <;> subst i <;> decide

#print axioms words_mem_perm
#print axioms theta_sound
#print axioms four_obstruction_literal
#print axioms witness_valid
#print axioms perm_mem_words
#print axioms theta_complete
#print axioms chart_complete
#print axioms four_obstruction
#print axioms five_all_global_orders
end QuotientFour71
