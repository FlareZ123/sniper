import TerminalBridge42
import Adapter96

/-!
Agent 7: connect the original CRT atom compression directly to the
proof-carrying quotient-profile terminal (A96). This is a source-level bridge,
not a claim that the 966 concrete row certificates have all been replayed.
-/

namespace DavenportExact42

/-- The extra forbidden pair sums, excluding zero and the full pair total. -/
def familyBPairBad (S : Vec 5) (ys : List CRTVec) (x : Vec 5) : Prop :=
  ∃ v : List CRTVec, v.Sublist ys ∧ v ≠ [] ∧ v ≠ ys ∧
    zeroSum (v.map Prod.fst) ∧
    (x = neg5 (oddSum v) ∨ x = add5 S (oddSum v))

/-- The coordinate tuple used by the independent quotient-profile checker. -/
def pairVecToQ (x : Vec 5) : Quotient96.V := (x 0, x 1, x 2, x 3)

def pairQToVec (x : Quotient96.V) : Vec 5 := fun k =>
  match k.val with
  | 0 => x.1
  | 1 => x.2.1
  | 2 => x.2.2.1
  | _ => x.2.2.2

theorem pairQToVec_pairVecToQ (x : Vec 5) :
    pairQToVec (pairVecToQ x) = x := by
  funext k
  have hk : k.val=0 ∨ k.val=1 ∨ k.val=2 ∨ k.val=3 := by omega
  rcases hk with h|h|h|h
  · have : k=0 := Fin.ext h
    subst k
    rfl
  · have : k=1 := Fin.ext h
    subst k
    rfl
  · have : k=2 := Fin.ext h
    subst k
    rfl
  · have : k=3 := Fin.ext h
    subst k
    rfl

theorem pairQToVec_zero :
    pairQToVec Quotient96.zero = (fun _ => 0) := by
  funext k
  have hk : k.val=0 ∨ k.val=1 ∨ k.val=2 ∨ k.val=3 := by omega
  rcases hk with h|h|h|h
  · have : k=0 := Fin.ext h
    subst k
    rfl
  · have : k=1 := Fin.ext h
    subst k
    rfl
  · have : k=2 := Fin.ext h
    subst k
    rfl
  · have : k=3 := Fin.ext h
    subst k
    rfl

theorem pairVecToQ_zero :
    pairVecToQ (fun _ => 0) = Quotient96.zero := rfl

theorem pairVecToQ_add5 (a b : Vec 5) :
    pairVecToQ (add5 a b) = Quotient96.add (pairVecToQ a) (pairVecToQ b) := by
  simp [pairVecToQ, add5, Quotient96.add]

theorem add5_cancel_left (a b : Vec 5) (h : add5 a b = a) :
    b = (fun _ => 0) := by
  funext k
  apply Fin.ext
  have hk := congrArg Fin.val (congrFun h k)
  simp [add5] at hk
  omega

theorem oddSum_cons (a : CRTVec) (xs : List CRTVec) :
    oddSum (a::xs) = add5 a.2 (oddSum xs) := by
  funext k
  apply Fin.ext
  simp [oddSum, blockSum, coordSum, List.map_cons, List.sum_cons, add5]
  omega

theorem pairVecToQ_oddSum (xs : List CRTVec) :
    Quotient96.total (xs.map (fun x => pairVecToQ x.2)) =
      pairVecToQ (oddSum xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, Quotient96.total, oddSum_cons,
      pairVecToQ_add5, ih]

/-- Adapt a generated A96 theorem stated with finite membership lists
`D` and `Fbad` to the exact predicate interface used by the family-B
composition. The three equalities are the only representation obligations. -/
theorem familyB_row_exclusion_of_list
    (ys : List CRTVec)
    (domain : List (Vec 5))
    (D Fbad : List Quotient96.V)
    (S : Quotient96.V)
    (hD : D = domain.map pairVecToQ)
    (hS : S = pairVecToQ (neg5 (oddSum ys)))
    (hF : ∀ x, x ∈ Fbad →
      familyBPairBad (neg5 (oddSum ys)) ys (pairQToVec x))
    (hrow : ∀ l : List Quotient96.V, l.length = 13 →
      (∀ x ∈ l, x ∈ D) → Quotient96.total l = S →
      Quotient96.FullGood (fun x => x ∈ Fbad) l → False) :
    ∀ l : List Quotient96.V, l.length = 13 →
      (∀ x ∈ l, x ∈ domain.map pairVecToQ) →
      Quotient96.total l = pairVecToQ (neg5 (oddSum ys)) →
      Quotient96.FullGood
        (fun x => familyBPairBad (neg5 (oddSum ys)) ys (pairQToVec x)) l →
      False := by
  intro l hl hmem htotal hgood
  exact hrow l hl
    (by simpa [hD] using hmem)
    (by simpa [hS] using htotal)
    (by
      intro s hs hne hbad
      have h := hgood s hs hne
      rcases hbad with hz | hf
      · exact h (Or.inl hz)
      · exact h (Or.inr (hF _ hf)))

theorem pair_sums_witness (l : List MeetPairs79.V) {x : MeetPairs79.V}
    (hx : x ∈ MeetPairs79.sums l) :
    ∃ u : List MeetPairs79.V, u.Sublist l ∧ MeetPairs79.total u = x := by
  induction l generalizing x with
  | nil =>
    have hz : x = MeetPairs79.zero := by simpa [MeetPairs79.sums] using hx
    exact ⟨[], List.Sublist.slnil, by simp [MeetPairs79.total, hz]⟩
  | cons a l ih =>
    simp only [MeetPairs79.sums, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨y, hy, he⟩
    · obtain ⟨u, hu, ht⟩ := ih hx
      exact ⟨u, hu.cons a, ht⟩
    · obtain ⟨u, hu, ht⟩ := ih hy
      exact ⟨a::u, hu.cons_cons a, by simp [MeetPairs79.total, ht, he]⟩

theorem pair_nonempty_sums_witness (l : List MeetPairs79.V)
    {x : MeetPairs79.V} (hx : x ∈ MeetPairs79.nonemptySums l) :
    ∃ u : List MeetPairs79.V, u.Sublist l ∧ u ≠ [] ∧
      MeetPairs79.total u = x := by
  induction l generalizing x with
  | nil => simp [MeetPairs79.nonemptySums] at hx
  | cons a l ih =>
    simp only [MeetPairs79.nonemptySums, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨y, hy, he⟩
    · obtain ⟨u, hu, hne, ht⟩ := ih hx
      exact ⟨u, hu.cons a, hne, ht⟩
    · obtain ⟨u, hu, ht⟩ := pair_sums_witness l hy
      exact ⟨a::u, hu.cons_cons a, by simp,
        by simp [MeetPairs79.total, ht, he]⟩

/-- The odd-coordinate pair sequence of a compressed atom is Good for exactly
the forbidden singleton targets used by the quotient-profile checker. The
full 13-term sum is allowed; every proper nonempty sublist avoids zero and
every extra forbidden target. -/
theorem familyB_pair_good (ps ys : List CRTVec) (S : Vec 5)
    (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1 = (fun _ => 0))
    (hy : ys ≠ [])
    (hlen : ps.length = 13)
    (hS : oddSum ps = S) :
    MeetPairs79.Good (ps.map (fun x => pairVecToQ x.2))
      (fun q => familyBPairBad S ys (pairQToVec q)) := by
  intro q hq
  obtain ⟨u, hu, hune, ht⟩ :=
    pair_nonempty_sums_witness (ps.map (fun x => pairVecToQ x.2)) hq
  obtain ⟨v, hv, rfl⟩ := List.sublist_map_iff.mp hu
  have htotal : Quotient96.total (v.map (fun x => pairVecToQ x.2)) = q :=
    (Adapter96.total_eq _).trans ht
  have hval : pairQToVec q = oddSum v := by
    have heq : q = pairVecToQ (oddSum v) :=
      htotal.symm.trans (pairVecToQ_oddSum v)
    rw [heq, pairQToVec_pairVecToQ]
  have hvne : v ≠ [] := by
    intro he
    subst v
    exact hune rfl
  have hvle : v.length ≤ ps.length := hv.length_le
  by_cases hlt : v.length < ps.length
  · have hnot := proper_pair_avoids_targets ps ys v ha hp hy hv hvne hlt
    constructor
    · intro hz
      have hzero : oddSum v = (fun _ => 0) := by
        have he := congrArg pairQToVec hz
        simpa [hval, pairQToVec_zero] using he
      exact hnot (Or.inl hzero)
    · intro hb
      have hb' : ∃ w : List CRTVec, w.Sublist ys ∧ w ≠ [] ∧ w ≠ ys ∧
          zeroSum (w.map Prod.fst) ∧
          (oddSum v = neg5 (oddSum w) ∨
            oddSum v = add5 (oddSum ps) (oddSum w)) := by
        obtain ⟨w, hw, hwne, hwneq, hwb, htarget⟩ := hb
        refine ⟨w, hw, hwne, hwneq, hwb, ?_⟩
        rcases htarget with h | h
        · exact Or.inl (by simpa [hval] using h)
        · exact Or.inr (by simpa [hval, ← hS] using h)
      exact hnot (Or.inr (Or.inr hb'))
  · have hvfull : v = ps := hv.eq_of_length (by omega)
    subst v
    have hpsne : ps ≠ [] := by
      intro he
      simp [he] at hlen
    have hpszero : oddSum ps ≠ (fun _ => 0) := by
      intro hz
      have hforbid := proper_pair_selection_forbidden ps ys ps []
        ha hp (List.Sublist.refl ps) (List.nil_sublist ys)
        (by simp [hpsne]) (Or.inr (Ne.symm hy))
      apply hforbid
      simpa only [List.append_nil, List.map_append] using
        (oddSum_eq_zero ps).mp hz
    have hpsbad : ¬ familyBPairBad S ys (oddSum ps) := by
      intro hb
      obtain ⟨w, hw, hwne, hwneq, hwb, htarget⟩ := hb
      rcases htarget with htarget | htarget
      · have hforbid := proper_pair_selection_forbidden ps ys ps w
          ha hp (List.Sublist.refl ps) hw hwb
          (by simp [hpsne]) (Or.inr hwneq)
        exact hforbid (oddSum_neg_zero ps w htarget)
      · have htarget' : oddSum ps = add5 (oddSum ps) (oddSum w) := by
          simpa [← hS] using htarget
        have hwzero : oddSum w = (fun _ => 0) :=
          add5_cancel_left (oddSum ps) (oddSum w) htarget'.symm
        have hforbid := proper_pair_selection_forbidden ps ys [] w
          ha hp (List.nil_sublist ps) hw hwb
          (by simpa using hwne) (Or.inl (by simp [hpsne]))
        exact hforbid ((oddSum_eq_zero w).mp hwzero)
    constructor
    · intro hz
      have he := congrArg pairQToVec hz
      have hzero : oddSum ps = (fun _ => 0) := by
        simpa [hval, pairQToVec_zero] using he
      exact hpszero hzero
    · intro hb
      have hb' : familyBPairBad S ys (oddSum ps) := by
        simpa [hval] using hb
      exact hpsbad hb'

/-- The A96 quotient-profile no-survivor theorem for a pair domain, when
instantiated with its exact domain, target, and forbidden singleton set,
excludes the original family-B length-38 atom. The row theorem is the only
finite-certificate premise; all occurrence and target translations are
kernel-checked here. -/
theorem familyB_quotient_no_atom
    (xs : List CRTVec)
    (fs : List (List CRTVec × CRTVec))
    (domain : List (Vec 5))
    (ha : atomCRT xs)
    (hlen : xs.length = 38)
    (hf12 : fs.length = 12)
    (hp : xs.Perm (fs.map Prod.fst).flatten)
    (hf : ∀ f ∈ fs, ValidFiber f)
    (hdomain : ∀ b : List CRTVec, b.length = 2 →
      (blockSumCRT b).2 ∈ domain)
    (hrow : ∀ l : List Quotient96.V, l.length = 13 →
      (∀ x ∈ l, x ∈ domain.map pairVecToQ) →
      Quotient96.total l = pairVecToQ (neg5 (oddSum (fs.map Prod.snd))) →
      Quotient96.FullGood
        (fun x => familyBPairBad (neg5 (oddSum (fs.map Prod.snd)))
          (fs.map Prod.snd) (pairQToVec x)) l → False) :
    False := by
  obtain ⟨blocks, hblockslen, _hperm, hpair, hcompressed⟩ :=
    familyB_compression xs fs ha hlen hf12 hp hf
  let ps := blocks.map blockSumCRT
  let ys := fs.map Prod.snd
  have hpslen : ps.length = 13 := by simp [ps, hblockslen]
  have hys : ys ≠ [] := by
    intro he
    have hz : fs.length = 0 := by
      simpa [ys] using congrArg List.length he
    omega
  have hbin : ∀ x ∈ ps, x.1 = (fun _ => 0) := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp (by simpa [ps] using hx)
    exact (hpair b hb).2
  have hdom : ∀ x ∈ ps, x.2 ∈ domain := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp (by simpa [ps] using hx)
    exact hdomain b (hpair b hb).1
  have hsingleton := singleton_total ps ys hcompressed hbin
  have hS : oddSum ps = neg5 (oddSum ys) := hsingleton.2
  let l := ps.map (fun x => pairVecToQ x.2)
  have hllen : l.length = 13 := by simp [l, hpslen]
  have hmem : ∀ x ∈ l, x ∈ domain.map pairVecToQ := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp (by simpa [l] using hx)
    exact List.mem_map.mpr ⟨y.2, hdom y hy, rfl⟩
  have htotalQ : Quotient96.total l = pairVecToQ (neg5 (oddSum ys)) := by
    simpa [l, hS] using pairVecToQ_oddSum ps
  have hgood := familyB_pair_good ps ys (neg5 (oddSum ys))
    hcompressed hbin hys hpslen hS
  exact Adapter96.transfer (domain.map pairVecToQ)
    (fun x => familyBPairBad (neg5 (oddSum ys)) ys (pairQToVec x))
    (pairVecToQ (neg5 (oddSum ys)))
    hrow l hllen hmem
    ((Adapter96.total_eq l).symm.trans htotalQ)
    hgood

/-- End-to-end family-B composition for one concrete generated A96 row.
The caller supplies the finite row theorem and checks that its D, S, and
Fbad data represent the pair domain and singleton-forbidden targets. -/
theorem familyB_quotient_no_atom_of_lists
    (xs : List CRTVec)
    (fs : List (List CRTVec × CRTVec))
    (domain : List (Vec 5))
    (D Fbad : List Quotient96.V)
    (S : Quotient96.V)
    (ha : atomCRT xs)
    (hlen : xs.length = 38)
    (hf12 : fs.length = 12)
    (hp : xs.Perm (fs.map Prod.fst).flatten)
    (hf : ∀ f ∈ fs, ValidFiber f)
    (hdomain : ∀ b : List CRTVec, b.length = 2 →
      (blockSumCRT b).2 ∈ domain)
    (hD : D = domain.map pairVecToQ)
    (hS : S = pairVecToQ (neg5 (oddSum (fs.map Prod.snd))))
    (hF : ∀ x, x ∈ Fbad →
      familyBPairBad (neg5 (oddSum (fs.map Prod.snd)))
        (fs.map Prod.snd) (pairQToVec x))
    (hrow : ∀ l : List Quotient96.V, l.length = 13 →
      (∀ x ∈ l, x ∈ D) → Quotient96.total l = S →
      Quotient96.FullGood (fun x => x ∈ Fbad) l → False) :
    False := by
  apply familyB_quotient_no_atom xs fs domain ha hlen hf12 hp hf hdomain
  exact familyB_row_exclusion_of_list (fs.map Prod.snd) domain D Fbad S
    hD hS hF hrow

#print axioms familyB_pair_good
#print axioms familyB_row_exclusion_of_list
#print axioms familyB_quotient_no_atom
#print axioms familyB_quotient_no_atom_of_lists

end DavenportExact42
