import Std

/- Exact finite certificate for the ternary quadratic-residue convolution
   witnesses. All finite convolution rows are derived by kernel-checked orbit
   coverage and invariance. The field/CRT bridge remains analytic. -/
namespace QRFullCritic
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 3000

def primeCheck (n : Nat) : Bool :=
  1 < n && (List.range (n-2)).all (fun i => n % (i+2) != 0)

def orderCheck (n f : Nat) : Bool :=
  0 < f && (3^f % n == 1) &&
    (List.range (f-1)).all (fun i => 3^(i+1) % n != 1)

def word (m k : Nat) : Nat := if m.testBit k then 2 else 1

theorem word_full (m k : Nat) : word m k = 1 ∨ word m k = 2 := by
  unfold word
  split <;> simp

def qr (n : Nat) : List Nat :=
  (List.range ((n-1)/2)).map (fun i => ((i+1)*(i+1)) % n)

def convolutionRow (n m k : Nat) : Nat :=
  ((qr n).map (fun q => word m ((k+n-q)%n))).sum

theorem subIndex (n h k q : Nat) (hn : 0 < n) (hq : q < n) :
    ((h*k%n+n-(h*q%n))%n) = (h*((k+n-q)%n))%n := by
  have hq' := Nat.mod_lt (h*q) hn
  apply Int.ofNat_inj.mp
  push_cast [Int.natCast_sub (by omega : h*q%n ≤ h*k%n+n), Int.natCast_sub (by omega : q ≤ k+n)]
  -- eliminate modular reductions in the outer difference and product
  rw [Int.sub_emod_emod]
  have he : (↑h * ↑k % ↑n + ↑n - ↑h * ↑q : Int) = (↑h * ↑k % ↑n - ↑h * ↑q) + ↑n := by omega
  rw [he, Int.add_emod_right, Int.emod_sub_emod]
  have he' : (↑k + ↑n - ↑q : Int) = (↑k - ↑q) + ↑n := by omega
  rw [he', Int.add_emod_right]
  rw [Int.mul_emod, Int.emod_emod]
  rw [← Int.mul_emod, Int.mul_sub]

theorem qr_lt (n : Nat) (hn : 0 < n) : ∀ q ∈ qr n, q < n := by
  intro q hq
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hq
  exact Nat.mod_lt _ hn

theorem convolution_invariant (n h m : Nat) (hn : 0 < n)
    (hp : ((qr n).map (fun q => h*q%n)).Perm (qr n))
    (hw : ∀ k < n, word m ((h*k)%n) = word m k) (k : Nat) :
    convolutionRow n m ((h*k)%n) = convolutionRow n m k := by
  have H := (hp.map (fun q => word m (((h*k)%n+n-q)%n))).sum_nat
  rw [List.map_map] at H
  have hm : (qr n).map (fun q => word m (((h*k)%n+n-(h*q%n))%n)) =
      (qr n).map (fun q => word m ((k+n-q)%n)) := by
    apply List.map_congr_left
    intro q hq
    rw [subIndex n h k q hn (qr_lt n hn q hq), hw _ (Nat.mod_lt _ hn)]
  exact (show convolutionRow n m k = convolutionRow n m ((h*k)%n) from by
    unfold convolutionRow
    exact (congrArg List.sum hm).symm.trans H).symm

def rowCheck (n m k : Nat) : Bool :=
  (convolutionRow n m k + word m k) % 3 == 0

def orbit (n h : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | d+1, k => k :: orbit n h d ((h*k)%n)

def coverageCheck (n h d : Nat) (rs : List Nat) : Bool :=
  ((0 :: rs.flatMap (fun k => orbit n h d k)).foldl (fun b k => b ||| (1 <<< k)) 0) == 2^n-1

theorem foldBits (xs : List Nat) (a k : Nat) :
    ((xs.foldl (fun b j => b ||| (1 <<< j)) a).testBit k = true) ↔
    a.testBit k = true ∨ k ∈ xs := by
  induction xs generalizing a with
  | nil => simp
  | cons j xs ih =>
    rw [List.foldl_cons, ih, Nat.testBit_or, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow]
    simp only [Bool.or_eq_true, decide_eq_true_eq, List.mem_cons]; rw [show j = k ↔ k = j from eq_comm, or_assoc]

def uniqueBits : List Nat → Nat → Bool
  | [], _ => true
  | j::js, a => !(a.testBit j) && uniqueBits js (a ||| (1 <<< j))

theorem uniqueBits_sound (xs : List Nat) (a : Nat)
    (h : uniqueBits xs a = true) : xs.Nodup ∧ ∀ k ∈ xs, a.testBit k = false := by
  induction xs generalizing a with
  | nil => simp
  | cons j js ih =>
    simp only [uniqueBits, Bool.and_eq_true] at h
    have H := ih _ h.2
    constructor
    · apply List.nodup_cons.mpr
      refine ⟨?_, H.1⟩
      intro hj
      have hh := H.2 j hj
      rw [Nat.testBit_or, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow] at hh
      simp at hh
    · intro k hk
      rcases List.mem_cons.mp hk with rfl | hk
      · simpa using h.1
      · have hh := H.2 k hk
        rw [Nat.testBit_or, Bool.or_eq_false_iff] at hh
        exact hh.1

def listBits (xs : List Nat) : Nat := xs.foldl (fun b j => b ||| (1 <<< j)) 0

def permCheck (xs ys : List Nat) : Bool :=
  uniqueBits xs 0 && uniqueBits ys 0 && (listBits xs == listBits ys)

theorem permCheck_sound (xs ys : List Nat) (hc : permCheck xs ys = true) : xs.Perm ys := by
  simp only [permCheck, Bool.and_eq_true] at hc
  have hxs := (uniqueBits_sound xs 0 hc.1.1).1
  have hys := (uniqueBits_sound ys 0 hc.1.2).1
  have heq : listBits xs = listBits ys := beq_iff_eq.mp hc.2
  apply (List.perm_ext_iff_of_nodup hxs hys).mpr
  intro k
  have hx : (listBits xs).testBit k = true ↔ k ∈ xs := by
    simpa [listBits] using foldBits xs 0 k
  have hy : (listBits ys).testBit k = true ↔ k ∈ ys := by
    simpa [listBits] using foldBits ys 0 k
  rw [heq] at hx
  exact hx.symm.trans hy

theorem coverage_sound (n h d : Nat) (rs : List Nat)
    (hc : coverageCheck n h d rs = true) : ∀ k < n,
    k = 0 ∨ ∃ r ∈ rs, k ∈ orbit n h d r := by
  have heq : ((0 :: rs.flatMap (fun k => orbit n h d k)).foldl (fun b k => b ||| (1 <<< k)) 0) = 2^n-1 := beq_iff_eq.mp hc
  intro k hk
  have hb : ((0 :: rs.flatMap (fun k => orbit n h d k)).foldl (fun b k => b ||| (1 <<< k)) 0).testBit k = true := by
    rw [heq, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hk
  have hm := (foldBits _ 0 k).mp hb
  simpa [List.mem_cons, List.mem_flatMap] using hm

theorem orbit_preserves {α : Type} (n h : Nat) (F : Nat → α)
    (hn : 0 < n) (hinv : ∀ k < n, F ((h*k)%n) = F k)
    (d k : Nat) (hk : k < n) : ∀ t ∈ orbit n h d k, F t = F k := by
  induction d generalizing k with
  | zero => simp [orbit]
  | succ d ih =>
    intro t ht
    simp only [orbit, List.mem_cons] at ht
    rcases ht with rfl | ht
    · rfl
    · exact (ih ((h*k)%n) (Nat.mod_lt _ hn) t ht).trans (hinv k hk)


def invariantCheck (n h m : Nat) : Bool :=
  (List.range n).all (fun k => word m k == word m ((h*k)%n))

theorem invariant_sound (n h m : Nat) (hc : invariantCheck n h m = true) :
    ∀ k < n, word m ((h*k)%n) = word m k := by
  intro k hk
  exact (beq_iff_eq.mp (List.all_eq_true.mp hc k (List.mem_range.mpr hk))).symm

def repsCheck (n m : Nat) (rs : List Nat) : Bool :=
  (0::rs).all (rowCheck n m)

theorem rep_rows (n m : Nat) (rs : List Nat)
    (h : repsCheck n m rs = true) : ∀ k ∈ (0::rs),
    (convolutionRow n m k + word m k) % 3 = 0 := by
  intro k hk
  have t := (List.all_eq_true.mp h) k hk
  exact beq_iff_eq.mp t

theorem all_rows (n h d m : Nat) (rs : List Nat) (hn : 0 < n)
    (hcov : coverageCheck n h d rs = true)
    (hinv : invariantCheck n h m = true)
    (hp : ((qr n).map (fun q => h*q%n)).Perm (qr n))
    (hrange : rs.all (fun r => r < n) = true)
    (hr : repsCheck n m rs = true) : ∀ k < n,
    (convolutionRow n m k + word m k) % 3 = 0 := by
  have hw := invariant_sound n h m hinv
  let F : Nat → Nat := fun k => (convolutionRow n m k + word m k) % 3
  have hf : ∀ k < n, F ((h*k)%n) = F k := by
    intro k hk
    simp only [F, convolution_invariant n h m hn hp hw, hw k hk]
  intro k hk
  rcases coverage_sound n h d rs hcov k hk with rfl | ⟨r, hrmem, hkorb⟩
  · exact rep_rows n m rs hr 0 (by simp)
  · have hlt : r < n := of_decide_eq_true (List.all_eq_true.mp hrange r hrmem)
    have he := orbit_preserves n h F hn hf d r hlt k hkorb
    exact he.trans (rep_rows n m rs hr r (by simp [hrmem]))

def arith (n f h d : Nat) : Bool :=
  primeCheck n && orderCheck n f && (n == 4*f+1) && (f%2 == 1) &&
    (n%12 == 1) && (h^d % n == 1) && (h % n != 0)

def mask181 : Nat := 1208392814478046258920738941866769722534074568231279922
def reps181 : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 17, 18, 19, 20, 21, 23, 24, 25, 30, 33, 36, 38, 41, 46, 49, 50, 60, 63, 72, 73, 76, 107]
theorem arithmetic181 : arith 181 45 59 5 = true := by decide
theorem coverage181 : coverageCheck 181 59 5 reps181 = true := by decide
theorem invariant181 : invariantCheck 181 59 mask181 = true := by decide
theorem rows181 : repsCheck 181 mask181 reps181 = true := by decide
theorem actual_rows181 : ∀ k ∈ (0::reps181), (convolutionRow 181 mask181 k + word mask181 k) % 3 = 0 := rep_rows _ _ _ rows181
theorem permutation181 : ((qr 181).map (fun q => 59*q%181)).Perm (qr 181) :=
  permCheck_sound _ _ (by decide)
theorem full_rows181 : ∀ k < 181, (convolutionRow 181 mask181 k + word mask181 k) % 3 = 0 :=
  all_rows 181 59 5 mask181 reps181 (by decide) coverage181 invariant181 permutation181 (by decide) rows181

def mask229 : Nat := 268921473692528946866062732455679567872341230303721134824389244381156
def reps229 : List Nat := [1, 2, 3, 5, 6, 7]
theorem arithmetic229 : arith 229 57 169 38 = true := by decide
theorem coverage229 : coverageCheck 229 169 38 reps229 = true := by decide
theorem invariant229 : invariantCheck 229 169 mask229 = true := by decide
theorem rows229 : repsCheck 229 mask229 reps229 = true := by decide
theorem actual_rows229 : ∀ k ∈ (0::reps229), (convolutionRow 229 mask229 k + word mask229 k) % 3 = 0 := rep_rows _ _ _ rows229
theorem permutation229 : ((qr 229).map (fun q => 169*q%229)).Perm (qr 229) :=
  permCheck_sound _ _ (by decide)
theorem full_rows229 : ∀ k < 229, (convolutionRow 229 mask229 k + word mask229 k) % 3 = 0 :=
  all_rows 229 169 38 mask229 reps229 (by decide) coverage229 invariant229 permutation229 (by decide) rows229

def mask277 : Nat := 106205775925929723996376565407500546579493980790770000290219967249371134765915627500
def reps277 : List Nat := [1, 2, 3, 5, 6, 7]
theorem arithmetic277 : arith 277 69 113 46 = true := by decide
theorem coverage277 : coverageCheck 277 113 46 reps277 = true := by decide
theorem invariant277 : invariantCheck 277 113 mask277 = true := by decide
theorem rows277 : repsCheck 277 mask277 reps277 = true := by decide
theorem actual_rows277 : ∀ k ∈ (0::reps277), (convolutionRow 277 mask277 k + word mask277 k) % 3 = 0 := rep_rows _ _ _ rows277
theorem permutation277 : ((qr 277).map (fun q => 113*q%277)).Perm (qr 277) :=
  permCheck_sound _ _ (by decide)
theorem full_rows277 : ∀ k < 277, (convolutionRow 277 mask277 k + word mask277 k) % 3 = 0 :=
  all_rows 277 113 46 mask277 reps277 (by decide) coverage277 invariant277 permutation277 (by decide) rows277

def mask421 : Nat := 382471577557478156697182199059811842331252976945005693358748144193779096845060505744622186090015598130418596224168645039902864
def reps421 : List Nat := [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 16, 17, 18, 21, 22, 23, 24, 26, 27, 28, 32, 33, 34, 36, 37, 41, 42, 43, 46, 49, 52, 54, 61, 64, 73, 79, 84, 91, 99, 111]
theorem arithmetic421 : arith 421 105 67 10 = true := by decide
theorem coverage421 : coverageCheck 421 67 10 reps421 = true := by decide
theorem invariant421 : invariantCheck 421 67 mask421 = true := by decide
theorem rows421 : repsCheck 421 mask421 reps421 = true := by decide
theorem actual_rows421 : ∀ k ∈ (0::reps421), (convolutionRow 421 mask421 k + word mask421 k) % 3 = 0 := rep_rows _ _ _ rows421
theorem permutation421 : ((qr 421).map (fun q => 67*q%421)).Perm (qr 421) :=
  permCheck_sound _ _ (by decide)
theorem full_rows421 : ∀ k < 421, (convolutionRow 421 mask421 k + word mask421 k) % 3 = 0 :=
  all_rows 421 67 10 mask421 reps421 (by decide) coverage421 invariant421 permutation421 (by decide) rows421

def mask541 : Nat := 906685364301189792806425515816876300742666820129132629283298409444759567805121449905273442786908554399991758297051099627732330675773206363464634330175317304866824
def reps541 : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 20, 21, 22, 24, 25, 28, 29, 30, 32, 33, 36, 37, 40, 41, 42, 43, 44, 47, 49, 51, 53, 55, 59, 60, 63, 72, 75, 82, 84, 86, 94, 98, 99, 106, 110, 129, 141]
theorem arithmetic541 : arith 541 135 313 10 = true := by decide
theorem coverage541 : coverageCheck 541 313 10 reps541 = true := by decide
theorem invariant541 : invariantCheck 541 313 mask541 = true := by decide
theorem rows541 : repsCheck 541 mask541 reps541 = true := by decide
theorem actual_rows541 : ∀ k ∈ (0::reps541), (convolutionRow 541 mask541 k + word mask541 k) % 3 = 0 := rep_rows _ _ _ rows541
theorem permutation541 : ((qr 541).map (fun q => 313*q%541)).Perm (qr 541) :=
  permCheck_sound _ _ (by decide)
theorem full_rows541 : ∀ k < 541, (convolutionRow 541 mask541 k + word mask541 k) % 3 = 0 :=
  all_rows 541 313 10 mask541 reps541 (by decide) coverage541 invariant541 permutation541 (by decide) rows541

def mask733 : Nat := 14061022578123106203772471420269131743611594045742499877296206842442234227354223733133849892458704386607435519831516355322418567674975931644825210830599767106651811640732539928162626106131523468291315888354654541850127332
def reps733 : List Nat := [1, 2, 3, 6, 9, 13]
theorem arithmetic733 : arith 733 183 477 122 = true := by decide
theorem coverage733 : coverageCheck 733 477 122 reps733 = true := by decide
theorem invariant733 : invariantCheck 733 477 mask733 = true := by decide
theorem rows733 : repsCheck 733 mask733 reps733 = true := by decide
theorem actual_rows733 : ∀ k ∈ (0::reps733), (convolutionRow 733 mask733 k + word mask733 k) % 3 = 0 := rep_rows _ _ _ rows733
theorem permutation733 : ((qr 733).map (fun q => 477*q%733)).Perm (qr 733) :=
  permCheck_sound _ _ (by decide)
theorem full_rows733 : ∀ k < 733, (convolutionRow 733 mask733 k + word mask733 k) % 3 = 0 :=
  all_rows 733 477 122 mask733 reps733 (by decide) coverage733 invariant733 permutation733 (by decide) rows733

def mask829 : Nat := 2177954866337438988525302197821771246478363113676673473298623017724656280083368797167816234124659081990977359316253748042359521950783315972818697816017276930646501432708160171032544086734446422110325394261537764621395238008062614832708119957819989566
def reps829 : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 17, 19, 20, 21, 24, 26, 27, 28, 29, 32, 34, 39, 40, 41, 42, 49, 51, 61, 63, 83, 87, 102]
theorem arithmetic829 : arith 829 207 69 23 = true := by decide
theorem coverage829 : coverageCheck 829 69 23 reps829 = true := by decide
theorem invariant829 : invariantCheck 829 69 mask829 = true := by decide
theorem rows829 : repsCheck 829 mask829 reps829 = true := by decide
theorem actual_rows829 : ∀ k ∈ (0::reps829), (convolutionRow 829 mask829 k + word mask829 k) % 3 = 0 := rep_rows _ _ _ rows829
theorem permutation829 : ((qr 829).map (fun q => 69*q%829)).Perm (qr 829) :=
  permCheck_sound _ _ (by decide)
theorem full_rows829 : ∀ k < 829, (convolutionRow 829 mask829 k + word mask829 k) % 3 = 0 :=
  all_rows 829 69 23 mask829 reps829 (by decide) coverage829 invariant829 permutation829 (by decide) rows829

def mask2557 : Nat := 34261463120770198005449973373515932692876454260551689032165812477108237299355129030616843858448947226286500000785448071849026378101509141179979960083819450280031429165149752692501658580896292254498429619179057070180433080111910460802999071940294440160548686928626764582957081462671186999356528480569295254649383765413859984323085068728137751667157737176143584637632177203499843436565100136725628308128728341602163694876671591375584832293763433665161812071011222953876794830813137877834861075509656875364505818934378947156780665840155556091770909829384199922237876877481486624420359770388448540931469643540175580915421135099922983544631713991176110942713070206914068084569580575035827506303772381917962655463862380701031605452205098810866101101253079458575381330748850424
def reps2557 : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 15, 17, 18, 20, 21, 24, 27, 28, 29, 35, 36, 40, 41, 49, 51, 53, 56, 58, 70, 103, 105, 140, 147, 280]
theorem arithmetic2557 : arith 2557 639 2013 71 = true := by decide
theorem coverage2557 : coverageCheck 2557 2013 71 reps2557 = true := by decide
theorem invariant2557 : invariantCheck 2557 2013 mask2557 = true := by decide
theorem rows2557 : repsCheck 2557 mask2557 reps2557 = true := by decide
theorem actual_rows2557 : ∀ k ∈ (0::reps2557), (convolutionRow 2557 mask2557 k + word mask2557 k) % 3 = 0 := rep_rows _ _ _ rows2557
theorem permutation2557 : ((qr 2557).map (fun q => 2013*q%2557)).Perm (qr 2557) :=
  permCheck_sound _ _ (by decide)
theorem full_rows2557 : ∀ k < 2557, (convolutionRow 2557 mask2557 k + word mask2557 k) % 3 = 0 :=
  all_rows 2557 2013 71 mask2557 reps2557 (by decide) coverage2557 invariant2557 permutation2557 (by decide) rows2557

#print axioms arithmetic181
#print axioms coverage181
#print axioms invariant181
#print axioms rows181
#print axioms actual_rows181
#print axioms permutation181
#print axioms full_rows181
#print axioms arithmetic229
#print axioms coverage229
#print axioms invariant229
#print axioms rows229
#print axioms actual_rows229
#print axioms permutation229
#print axioms full_rows229
#print axioms arithmetic277
#print axioms coverage277
#print axioms invariant277
#print axioms rows277
#print axioms actual_rows277
#print axioms permutation277
#print axioms full_rows277
#print axioms arithmetic421
#print axioms coverage421
#print axioms invariant421
#print axioms rows421
#print axioms actual_rows421
#print axioms permutation421
#print axioms full_rows421
#print axioms arithmetic541
#print axioms coverage541
#print axioms invariant541
#print axioms rows541
#print axioms actual_rows541
#print axioms permutation541
#print axioms full_rows541
#print axioms arithmetic733
#print axioms coverage733
#print axioms invariant733
#print axioms rows733
#print axioms actual_rows733
#print axioms permutation733
#print axioms full_rows733
#print axioms arithmetic829
#print axioms coverage829
#print axioms invariant829
#print axioms rows829
#print axioms actual_rows829
#print axioms permutation829
#print axioms full_rows829
#print axioms arithmetic2557
#print axioms coverage2557
#print axioms invariant2557
#print axioms rows2557
#print axioms actual_rows2557
#print axioms permutation2557
#print axioms full_rows2557
#print axioms subIndex
#print axioms convolution_invariant
#print axioms all_rows
#print axioms permCheck_sound
#print axioms uniqueBits_sound
#print axioms foldBits
#print axioms coverage_sound
#print axioms orbit_preserves
#print axioms invariant_sound
#print axioms word_full
#print axioms rep_rows
end QRFullCritic
