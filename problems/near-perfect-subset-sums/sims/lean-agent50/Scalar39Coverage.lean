import Scalar39Bool

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The nondecreasing list of high-digit labels, with all labels below 11. -/
def ValidFrom : Nat → List Nat → Prop
  | _, [] => True
  | start, x::xs => start ≤ x ∧ x < 11 ∧ ValidFrom x xs

def sigSum (cols : Array Nat) (acc : Nat) (xs : List Nat) : Nat :=
  xs.foldl (fun u x => plus11 u cols[x]!) acc

theorem highCheck_sound (cols : Array Nat) (need : Nat) (a : List Nat)
    (xs : List Nat) (start acc : Nat) (hi : List Nat)
    (h : highCheck cols need a xs.length start acc hi = true)
    (hv : ValidFrom start xs) (hs : sigSum cols acc xs = need) :
    build a (xs.reverse ++ hi) = balanced ∨ build a (xs.reverse ++ hi) = exceptional := by
  induction xs generalizing start acc hi with
  | nil =>
    simp [sigSum] at hs
    subst acc
    simpa [highCheck] using h
  | cons x xs ih =>
    obtain ⟨hl,hu,ht⟩ := hv
    have hm : x-start ∈ List.range (11-start) := List.mem_range.mpr (by omega)
    have he : start + (x-start) = x := by omega
    have hh := (List.all_eq_true.mp (show
      (List.range (11-start)).all (fun i =>
        highCheck cols need a xs.length (start+i) (plus11 acc cols[start+i]!) ((start+i)::hi)) = true from h)) _ hm
    rw [he] at hh
    have hs' : sigSum cols (plus11 acc cols[x]!) xs = need := hs
    simpa [List.reverse_cons, List.append_assoc] using ih x (plus11 acc cols[x]!) (x::hi) hh ht hs'

theorem build_reverse (a hi : List Nat) : build a hi.reverse = build a hi := by
  simp [build, List.count_reverse]

theorem check_at (full : checkRange 0 14641 = true) (i : Nat) (hi : i < 14641) :
    check (decode i) = true := by
  apply List.all_eq_true.mp full
  exact List.mem_range'_1.mpr ⟨Nat.zero_le _, by simpa using hi⟩

/-- Precisely the finite arithmetic frontier: every canonical low-moment tuple
    and every admissible nonnegative high-digit assignment passing the five
    mod-121 equations gives one of these two literal count vectors. -/
theorem finiteFrontier (full : checkRange 0 14641 = true)
    (i : Nat) (hi : i < 14641)
    (hcanon : canon (decode i) = true)
    (hsize : (low (decode i)).sum ≤ 78)
    (hres : (low (decode i)).sum % 11 = 1)
    (need : Nat)
    (hneed : needed (lowRows (low (decode i))) ((78-(low (decode i)).sum)/11) = some need)
    (xs : List Nat) (hlen : xs.length = (78-(low (decode i)).sum)/11)
    (hv : ValidFrom 0 xs)
    (hs : sigSum (columns (lowRows (low (decode i))) ((78-(low (decode i)).sum)/11)) 0 xs = need) :
    build (low (decode i)) xs = balanced ∨ build (low (decode i)) xs = exceptional := by
  have hc := check_at full i hi
  unfold check at hc
  simp only [hcanon, Bool.not_true, Bool.false_eq_true, ite_false] at hc
  have hnot : ((low (decode i)).sum > 78 || (low (decode i)).sum % 11 != 1) = false := by
    simp [Nat.not_lt.mpr hsize, hres]
  simp only [hnot, Bool.false_eq_true, ite_false, hneed] at hc
  rw [← hlen] at hc
  rw [← hlen] at hs
  have out := highCheck_sound _ need (low (decode i)) xs 0 0 [] hc hv hs
  simpa [build_reverse] using out

def highLabels (start : Nat) : List Nat → List Nat
  | [] => []
  | n::ns => List.replicate n start ++ highLabels (start+1) ns

theorem highLabels_length (start : Nat) (hs : List Nat) : (highLabels start hs).length = hs.sum := by
  induction hs generalizing start with
  | nil => rfl
  | cons h hs ih => simp [highLabels, ih]

theorem valid_mono {s t : Nat} {xs : List Nat} (h : s ≤ t) (v : ValidFrom t xs) : ValidFrom s xs := by
  cases xs with
  | nil => trivial
  | cons x xs => exact ⟨Nat.le_trans h v.1, v.2⟩

theorem valid_repeat (x n : Nat) (xs : List Nat) (hx : x < 11)
    (hv : ValidFrom x xs) : ValidFrom x (List.replicate n x ++ xs) := by
  induction n with
  | zero => simpa using hv
  | succ n ih => exact ⟨Nat.le_refl _,hx,ih⟩

theorem highLabels_valid (start : Nat) (hs : List Nat) (h : start+hs.length ≤ 11) :
    ValidFrom start (highLabels start hs) := by
  induction hs generalizing start with
  | nil => trivial
  | cons n ns ih =>
    have hx : start < 11 := by simp at h; omega
    have hh : start+1+ns.length ≤ 11 := by simp at h; omega
    exact valid_repeat start n _ hx (valid_mono (Nat.le_succ _) (ih _ hh))

theorem highLabels_count (start x : Nat) (hs : List Nat) :
    (highLabels start hs).count x = if start ≤ x then hs.getD (x-start) 0 else 0 := by
  induction hs generalizing start with
  | nil => simp [highLabels]
  | cons n ns ih =>
    simp only [highLabels, List.count_append, List.count_replicate, ih]
    by_cases hlt : x < start
    · have hne : start ≠ x := by omega
      have hn : ¬start ≤ x := by omega
      have hn' : ¬start+1 ≤ x := by omega
      simp [hne, hn, hn']
    · by_cases he : x = start
      · subst x
        have hn : ¬start+1 ≤ start := by omega
        simp [hn]
      · have hle : start+1 ≤ x := by omega
        have hs : start ≤ x := by omega
        have hne : start ≠ x := by omega
        have hh : x-start = (x-(start+1))+1 := by omega
        simp [hle, hs, hne, hh]

/-- No high-digit vector can disappear from the search through order or
    repetition: expanding its multiplicities produces exactly the intended
    nondecreasing label list, and reconstructs every coordinate. -/
theorem build_highLabels (a hs : List Nat) :
    build a (highLabels 0 hs) = a.zipIdx.map (fun (c,x) => c+11*hs.getD x 0) := by
  simp [build, highLabels_count]

theorem decode_code (a b c d : Nat) (ha : a<11) (hb : b<11) (hc : c<11) (hd : d<11) :
    decode (code (a,b,c,d)) = (a,b,c,d) := by
  simp [decode,code]
  constructor <;> omega

#print axioms highCheck_sound
#print axioms finiteFrontier
#print axioms highLabels_valid
#print axioms build_highLabels
#print axioms decode_code
end Scalar39Agent50
