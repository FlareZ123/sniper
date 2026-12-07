import Std
namespace UniformMarkerRectangles4

abbrev Word := List Bool

def pref (u v : Word) : Prop := ∃ w, v = u ++ w
def comp (u v : Word) : Prop := pref u v ∨ pref v u

def enc : List Nat → Word
  | [] => []
  | g::gs => List.replicate g false ++ [true] ++ enc gs

def scan (n : Nat) : Word → List Nat × Nat
  | [] => ([],n)
  | false::xs => scan (n+1) xs
  | true::xs => let p := scan 0 xs; (n::p.1,p.2)

theorem rep_add (m n : Nat) (b : Bool) :
    List.replicate (m+n) b = List.replicate m b ++ List.replicate n b := by
  induction m with
  | zero => simp
  | succ m ih => rw [show m+1+n=m+n+1 by omega, List.replicate_succ, ih, List.replicate_succ]; simp

theorem scan_spec (w : Word) (n : Nat) :
    List.replicate n false ++ w =
      enc (scan n w).1 ++ List.replicate (scan n w).2 false := by
  induction w generalizing n with
  | nil => simp [scan,enc]
  | cons b w ih =>
    cases b
    · simp only [scan]
      rw [← ih (n+1), rep_add n 1 false]
      simp
    · simp only [scan, enc]
      have h0 := ih 0
      simp at h0
      simp only [List.append_assoc]
      rw [← h0]
      rfl

theorem scan_count (w : Word) (n : Nat) :
    (scan n w).1.length = w.count true := by
  induction w generalizing n with
  | nil => simp [scan]
  | cons b w ih =>
    cases b <;> simp [scan,ih]

theorem enc_length (g : List Nat) : (enc g).length = g.sum + g.length := by
  induction g with
  | nil => simp [enc]
  | cons a g ih => simp [enc,ih]; omega

theorem scan_budget (w : Word) (n : Nat) :
    (scan n w).1.sum + (scan n w).2 + (scan n w).1.length = n+w.length := by
  have h := congrArg List.length (scan_spec w n)
  simp [enc_length] at h
  omega

theorem runs_distinct {u v : Word} (h : ¬ comp u v) :
    (scan 0 u).1 ≠ (scan 0 v).1 := by
  intro he
  have hu := scan_spec u 0
  have hv := scan_spec v 0
  simp at hu hv
  rw [he] at hu
  by_cases hn : (scan 0 u).2 ≤ (scan 0 v).2
  · apply h
    left
    refine ⟨List.replicate ((scan 0 v).2-(scan 0 u).2) false, ?_⟩
    calc
      v = enc (scan 0 v).1 ++ List.replicate (scan 0 v).2 false := hv
      _ = enc (scan 0 v).1 ++ (List.replicate (scan 0 u).2 false ++
            List.replicate ((scan 0 v).2-(scan 0 u).2) false) := by
          rw [List.replicate_append_replicate]
          have heq : (scan 0 u).2+((scan 0 v).2-(scan 0 u).2)=(scan 0 v).2 := by omega
          rw [heq]
      _ = u ++ List.replicate ((scan 0 v).2-(scan 0 u).2) false := by rw [← List.append_assoc, ← hu]
  · apply h
    right
    refine ⟨List.replicate ((scan 0 u).2-(scan 0 v).2) false, ?_⟩
    calc
      u = enc (scan 0 v).1 ++ List.replicate (scan 0 u).2 false := hu
      _ = enc (scan 0 v).1 ++ (List.replicate (scan 0 v).2 false ++
            List.replicate ((scan 0 u).2-(scan 0 v).2) false) := by
          rw [List.replicate_append_replicate]
          have heq : (scan 0 v).2+((scan 0 u).2-(scan 0 v).2)=(scan 0 u).2 := by omega
          rw [heq]
      _ = v ++ List.replicate ((scan 0 u).2-(scan 0 v).2) false := by rw [← List.append_assoc, ← hv]

-- For a short skeleton, every exterior gap is at least t. Its excess encoding
-- consumes one delimiter per gap and only the excess in zero-symbols.
theorem enc_count (g : List Nat) : (enc g).count true = g.length := by
  induction g with
  | nil => simp [enc]
  | cons a g ih => simp [enc,ih,List.count_append,List.count_replicate]

theorem excess_budget (p q i j : Nat) :
    (i-p)+(j-q) ≤ i+j := by omega

theorem recover_gap_budget (g : List Nat) (t : Nat) :
    (g.map (fun x => t+x)).sum = t*g.length+g.sum := by
  induction g with
  | nil => simp
  | cons a g ih => simp [ih, Nat.mul_succ]; omega

theorem mapped_scan_inj (t : Nat) {g h : List Nat}
    (he : g.map (fun x => t+x) = h.map (fun x => t+x)) : g=h := by
  induction g generalizing h with
  | nil => cases h <;> simp at he ⊢
  | cons a g ih =>
    cases h with
    | nil => simp at he
    | cons b h =>
      simp only [List.map_cons, List.cons.injEq] at he
      have ha : a=b := by omega
      simp [ha,ih he.2]

theorem packed_gap_distinct (t : Nat) {u v : Word} (h : ¬ comp u v) :
    (scan 0 u).1.map (fun x => t+x) ≠ (scan 0 v).1.map (fun x => t+x) := by
  intro he
  exact runs_distinct h (mapped_scan_inj t he)

-- Each mapped gap is >= t, hence cannot merge with a short skeleton endpoint.
theorem mapped_long (t : Nat) (g : List Nat) :
    ∀ x ∈ g.map (fun y => t+y), t ≤ x := by
  intro x hx
  obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
  omega

-- Concatenation of literal marker factors reaches any prescribed sufficiently
-- long inter-marker gap and any boundary gap meeting its exact threshold.
def aWord (p : Nat) (g : List Nat) (q : Nat) : Word :=
  List.replicate p false ++ [true] ++ enc g ++ List.replicate q false

theorem join_word (i j k l s : Nat) (g h : List Nat) :
    aWord i g j ++ List.replicate s false ++ aWord k h l =
      aWord i (g++[j+s+k]++h) l := by
  have happ (g h : List Nat) : enc (g++h) = enc g++enc h := by
    induction g with
    | nil => simp [enc]
    | cons a g ih => simp [enc,ih,List.append_assoc]
  simp only [aWord,happ,enc,List.append_assoc]
  have hrep : List.replicate j false ++ List.replicate s false ++ List.replicate k false =
      List.replicate (j+s+k) false := by simp
  rw [← hrep]
  simp only [List.append_assoc,List.nil_append]

theorem join_threshold (i j k l G : Nat) (g h : List Nat)
    (ht : j+k ≤ G) :
    aWord i g j ++ List.replicate (G-j-k) false ++ aWord k h l =
      aWord i (g++[G]++h) l := by
  rw [join_word]
  have hG : j+(G-j-k)+k=G := by omega
  rw [hG]

-- In the antichain construction the two unavoidable common prefixes contain
-- exactly q and p zero symbols; deleting them loses no rectangle separation.
theorem comp_append_common (s u v : Word) :
    comp (s++u) (s++v) ↔ comp u v := by
  have h (u v : Word) : pref (s++u) (s++v) ↔ pref u v := by
    constructor
    · rintro ⟨w,hw⟩
      refine ⟨w,?_⟩
      rw [List.append_assoc] at hw
      exact List.append_cancel_left hw
    · rintro ⟨w,hw⟩
      exact ⟨w,by simp [hw,List.append_assoc]⟩
  unfold comp
  rw [h,h]

theorem delete_common_rectangles (q p : Nat) (L R U V : Word)
    (h : ¬ (comp (List.replicate q false++L) (List.replicate q false++U) ∧
             comp (List.replicate p false++R) (List.replicate p false++V))) :
    ¬ (comp L U ∧ comp R V) := by
  intro hc
  exact h ⟨(comp_append_common _ _ _).mpr hc.1,(comp_append_common _ _ _).mpr hc.2⟩

#print axioms scan_spec
#print axioms scan_count
#print axioms scan_budget
#print axioms packed_gap_distinct
#print axioms mapped_long
#print axioms recover_gap_budget
#print axioms join_threshold
#print axioms delete_common_rectangles
end UniformMarkerRectangles4
