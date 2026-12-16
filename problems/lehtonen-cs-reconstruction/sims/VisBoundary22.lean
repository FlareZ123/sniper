import Std

namespace VisBoundary22

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Profile := List Nat
abbrev Step := Bool × Nat × Nat
abbrev Entry := Profile × List Step

def quota (b : Nat) (M : Profile) : Nat := (M.map (· / b)).sum

def noSingleton (M : Profile) : Bool := !(M.contains 1)
def safe (b : Nat) (M : Profile) : Bool := !(M.contains b)

def concentrated (b t : Nat) (M : Profile) : Bool :=
  M.contains (b*t) && M.all (fun a => a == b*t || a == b-1)

def move (b : Nat) (M : Profile) (i j : Nat) : Profile :=
  M.mapIdx fun x a => if x == i then a - (b-1) else if x == j then a + (b-1) else a

-- Exactly the grouped reserve inequality Q - (1 + [r_A=0] + [r_C<2]) ≥ t-1,
-- expressed without truncated subtraction. The donor stays repeated.
def allowed (b t : Nat) (M : Profile) (i j : Nat) : Bool :=
  let A := M[i]!
  let C := M[j]!
  i < M.length && j < M.length && i != j && b+1 <= A && 2 <= C &&
  t + (if A % b == 0 then 1 else 0) + (if C % b < 2 then 1 else 0) <= quota b M

def advance (b t : Nat) (M : Profile) (s : Step) : Option Profile :=
  let (f,i,j) := s
  if f then
    if allowed b t M i j then some (move b M i j) else none
  else
    let N := move b M j i
    if allowed b t N i j && move b N i j == M then some N else none

def runPath (b t : Nat) : Profile → List Step → Option Profile
  | M, [] => some M
  | M, s::ss => (advance b t M s).bind fun N => runPath b t N ss

inductive Linked (b t : Nat) : Profile → Profile → Prop where
  | refl (M) : Linked b t M M
  | step {M i j} (h : allowed b t M i j = true) : Linked b t M (move b M i j)
  | symm {M N} : Linked b t M N → Linked b t N M
  | trans {M N O} : Linked b t M N → Linked b t N O → Linked b t M O

theorem advance_sound {b t M s N} (h : advance b t M s = some N) : Linked b t M N := by
  rcases s with ⟨f,i,j⟩
  cases f
  · simp only [advance, Bool.false_eq_true, ite_false] at h
    split at h
    · rename_i htest
      have hh := Bool.and_eq_true_iff.mp htest
      have hN : move b M j i = N := Option.some.inj h
      have hM : move b (move b M j i) i j = M := beq_iff_eq.mp hh.2
      have H : Linked b t (move b M j i) (move b (move b M j i) i j) := Linked.step hh.1
      rw [hM,hN] at H
      exact Linked.symm H
    · contradiction
  · simp only [advance, ite_true] at h
    split at h
    · rename_i htest
      rw [← Option.some.inj h]
      exact Linked.step htest
    · contradiction

theorem runPath_sound {b t M N ss} (h : runPath b t M ss = some N) : Linked b t M N := by
  induction ss generalizing M with
  | nil => simp [runPath] at h; subst N; exact Linked.refl M
  | cons s ss ih =>
    simp only [runPath] at h
    cases ha : advance b t M s with
    | none => simp [ha] at h
    | some O =>
      have hn : runPath b t O ss = some N := by simpa [ha] using h
      exact Linked.trans (advance_sound ha) (ih hn)

-- Encode a coordinate by absent, singleton, or its positive residue and repeated status.
def code (b a : Nat) : Nat :=
  if a == 0 then 0 else if a == 1 then 1 else (a-1) % (b-1) + 2

def groupProfiles (b : Nat) (n : Nat) : List Nat → List Profile
  | [] => if n == 0 then [[]] else []
  | c::cs => ((List.range (n+1)).filter fun a => code b a == c).flatMap fun a =>
      (groupProfiles b (n-a) cs).map (a :: ·)

theorem groupProfiles_complete (b : Nat) (M : Profile) :
    M ∈ groupProfiles b M.sum (M.map (code b)) := by
  induction M with
  | nil => simp [groupProfiles]
  | cons a M ih =>
    simp only [List.sum_cons,List.map_cons,groupProfiles]
    apply List.mem_flatMap.mpr
    refine ⟨a,?_,?_⟩
    · simp [List.mem_filter,List.mem_range]; omega
    · apply List.mem_map.mpr
      exact ⟨M,by simpa using ih,rfl⟩

def validEntry (b t : Nat) (e : Entry) : Bool :=
  match runPath b t e.1 e.2 with
  | none => false
  | some N => safe b N

def background (b t : Nat) (P : List Entry) : List Entry :=
  P.filter fun e => noSingleton e.1 && !concentrated b t e.1

def commonEnd (b t : Nat) (P : List Entry) : Bool :=
  match background b t P with
  | [] => true
  | e::es => es.all fun h => runPath b t e.1 e.2 == runPath b t h.1 h.2

def certCheck (b t n : Nat) (key : List Nat) (P : List Entry) : Bool :=
  (groupProfiles b n key == P.map Prod.fst) && P.all (validEntry b t) && commonEnd b t P

theorem validEntry_sound {b t e} (h : validEntry b t e = true) :
    ∃ N, safe b N = true ∧ Linked b t e.1 N := by
  cases hr : runPath b t e.1 e.2 with
  | none => simp [validEntry,hr] at h
  | some N => exact ⟨N,by simpa [validEntry,hr] using h,runPath_sound hr⟩

theorem certCheck_safe {b t n key P M} (h : certCheck b t n key P = true)
    (hm : M ∈ groupProfiles b n key) : ∃ N, safe b N = true ∧ Linked b t M N := by
  have hh := Bool.and_eq_true_iff.mp h
  have hh' := Bool.and_eq_true_iff.mp hh.1
  have heq : groupProfiles b n key = P.map Prod.fst := beq_iff_eq.mp hh'.1
  rw [heq] at hm
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hm
  exact validEntry_sound (List.all_eq_true.mp hh'.2 e he)

theorem commonEnd_eq {b t P e f} (h : commonEnd b t P = true)
    (he : e ∈ background b t P) (hf : f ∈ background b t P) :
    runPath b t e.1 e.2 = runPath b t f.1 f.2 := by
  unfold commonEnd at h
  split at h
  · rename_i heq; rw [heq] at he; contradiction
  · rename_i root rest heq
    have H (a : Entry) (ha : a ∈ background b t P) :
        runPath b t root.1 root.2 = runPath b t a.1 a.2 := by
      rw [heq] at ha
      rcases List.mem_cons.mp ha with rfl | ha
      · rfl
      · exact beq_iff_eq.mp (List.all_eq_true.mp h a ha)
    exact (H e he).symm.trans (H f hf)

theorem certCheck_connected {b t n key P M N} (h : certCheck b t n key P = true)
    (hm : M ∈ groupProfiles b n key) (hn : N ∈ groupProfiles b n key)
    (hm1 : noSingleton M = true) (hn1 : noSingleton N = true)
    (hmc : concentrated b t M = false) (hnc : concentrated b t N = false) : Linked b t M N := by
  have hh := Bool.and_eq_true_iff.mp h
  have hh' := Bool.and_eq_true_iff.mp hh.1
  have heq : groupProfiles b n key = P.map Prod.fst := beq_iff_eq.mp hh'.1
  rw [heq] at hm hn
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hm
  obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hn
  have heb : e ∈ background b t P := by simp [background,he,hm1,hmc]
  have hfb : f ∈ background b t P := by simp [background,hf,hn1,hnc]
  have hr := commonEnd_eq hh.2 heb hfb
  cases hhR : runPath b t e.1 e.2 with
  | none => have heV := List.all_eq_true.mp hh'.2 e he; simp [validEntry,hhR] at heV
  | some O => exact Linked.trans (runPath_sound hhR) (Linked.symm (runPath_sound (hr ▸ hhR)))

-- Enumerate nondecreasing code lists; every profile can be simultaneously
-- relabelled (coordinates permuted) to such a list.
def orderedKeys (b : Nat) : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, lower => ((List.range (b+1)).filter (lower <= ·)).flatMap fun c =>
      (orderedKeys b k c).map (c :: ·)

def nonemptyKeys (b n k : Nat) := (orderedKeys b k 0).filter fun key => !(groupProfiles b n key).isEmpty

theorem orderedKeys_complete {b lower : Nat} {key : List Nat}
    (hs : key.Pairwise (· ≤ ·))
    (hb : ∀ a ∈ key, lower ≤ a ∧ a ≤ b) :
    key ∈ orderedKeys b key.length lower := by
  induction key generalizing lower with
  | nil => simp [orderedKeys]
  | cons a key ih =>
    simp only [List.length_cons,orderedKeys]
    apply List.mem_flatMap.mpr
    have ha := hb a (by simp)
    refine ⟨a,?_,?_⟩
    · simp [List.mem_filter,List.mem_range]; omega
    · apply List.mem_map.mpr
      have hp := List.pairwise_cons.mp hs
      refine ⟨key,ih hp.2 ?_,rfl⟩
      intro x hx
      exact ⟨hp.1 x hx,(hb x (by simp [hx])).2⟩

theorem code_bound {b a : Nat} (hb : b ≥ 2) : code b a ≤ b := by
  unfold code
  split
  · omega
  · split
    · omega
    · have h := Nat.mod_lt (a-1) (show 0 < b-1 by omega)
      omega

theorem profile_key_covered {b n k : Nat} {M : Profile} (hb : b ≥ 2)
    (hm : M.sum = n) (hk : M.length = k) (hs : (M.map (code b)).Pairwise (· ≤ ·)) :
    M.map (code b) ∈ nonemptyKeys b n k := by
  apply List.mem_filter.mpr
  constructor
  · have H := orderedKeys_complete (b := b) (lower := 0) hs (by
      intro a ha
      obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha
      exact ⟨Nat.zero_le _,code_bound hb⟩)
    simpa [hk] using H
  · have H := groupProfiles_complete b M
    rw [hm] at H
    have he := List.isEmpty_eq_false_iff_exists_mem.mpr ⟨M,H⟩
    simp [he]

theorem linked_sound {b t : Nat} {D : Type} (F : Profile → D)
    (h : ∀ M i j, allowed b t M i j = true → F M = F (move b M i j))
    {M N} (hMN : Linked b t M N) : F M = F N := by
  induction hMN with
  | refl => rfl
  | step H => exact h _ _ _ H
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- Useful scalar implications for the analytic cases, stated without
-- suppressing small exceptional parameter sets.
theorem dense_mass (b k t : Nat) (hb : b ≥ 3) (hk : k ≥ 3)
    (ht : t ≥ (b-1)*(k-2)) (hsmall : b ≥ 4 ∨ k ≥ 4) :
    b*t + (b-1)*(k-1) > b*k + b + 1 := by
  have hbase : b*t ≥ b*((b-1)*(k-2)) := Nat.mul_le_mul_left b ht
  rcases hsmall with h4 | h4
  · have hA : b-1 ≥ 3 := by omega
    have hB : b*((b-1)*(k-2)) ≥ b*(3*(k-2)) := by
      exact Nat.mul_le_mul_left b (Nat.mul_le_mul_right (k-2) hA)
    have hC : 3*(k-2) ≥ k := by omega
    have hD : b*(3*(k-2)) ≥ b*k := Nat.mul_le_mul_left b hC
    have hE : (b-1)*(k-1) ≥ 2*(b-1) := by
      have H := Nat.mul_le_mul_left (b-1) (show 2 ≤ k-1 by omega)
      simpa [Nat.mul_comm] using H
    omega
  · have hA : b-1 ≥ 2 := by omega
    have hB : b*((b-1)*(k-2)) ≥ b*(2*(k-2)) := by
      exact Nat.mul_le_mul_left b (Nat.mul_le_mul_right (k-2) hA)
    have hC : 2*(k-2) ≥ k := by omega
    have hD : b*(2*(k-2)) ≥ b*k := Nat.mul_le_mul_left b hC
    have hE : (b-1)*(k-1) ≥ 3*(b-1) := by
      have H := Nat.mul_le_mul_left (b-1) (show 3 ≤ k-1 by omega)
      simpa [Nat.mul_comm] using H
    omega

theorem z2_stock (b k : Nat) (hb : b ≥ 3) (hk : k ≥ 3)
    (hsmall : b ≥ 4 ∨ k ≥ 4) :
    b*((b-1)*(k-1)-1)+(b-1)*(k-1) ≥ (2*b-1)*k := by
  by_cases hb3 : b = 3
  · subst b; omega
  by_cases hb4 : b = 4
  · subst b; omega
  have hb5 : b ≥ 5 := by omega
  have hm : (b-1)*(k-1) ≥ 4*(k-1) := Nat.mul_le_mul_right _ (by omega)
  have hm' : (b-1)*(k-1)-1 ≥ 2*k := by omega
  calc
    (2*b-1)*k ≤ (2*b)*k := Nat.mul_le_mul_right _ (by omega)
    _ = b*(2*k) := by simp [Nat.mul_comm,Nat.mul_left_comm]
    _ ≤ b*((b-1)*(k-1)-1) := Nat.mul_le_mul_left b hm'
    _ ≤ b*((b-1)*(k-1)-1)+(b-1)*(k-1) := Nat.le_add_right _ _

def cert3_0 : List Entry := [
  ([0,0,0,21],[])]
theorem cert3_0_ok : certCheck 3 5 21 [0,0,0,2] cert3_0 = true := by decide +kernel
def cert3_1 : List Entry := [
  ([0,0,1,20],[])]
theorem cert3_1_ok : certCheck 3 5 21 [0,0,1,3] cert3_1 = true := by decide +kernel
def cert3_2 : List Entry := [
  ([0,0,3,18],[(true,3,2)]),
  ([0,0,5,16],[]),
  ([0,0,7,14],[(false,3,2)]),
  ([0,0,9,12],[(false,3,2),(false,3,2)]),
  ([0,0,11,10],[(false,3,2),(false,3,2),(false,3,2)]),
  ([0,0,13,8],[(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,0,15,6],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,0,17,4],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,0,19,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)])]
theorem cert3_2_ok : certCheck 3 5 21 [0,0,2,3] cert3_2 = true := by decide +kernel
def cert3_3 : List Entry := [
  ([0,1,1,19],[])]
theorem cert3_3_ok : certCheck 3 5 21 [0,1,1,2] cert3_3 = true := by decide +kernel
def cert3_4 : List Entry := [
  ([0,1,3,17],[(true,3,2)]),
  ([0,1,5,15],[]),
  ([0,1,7,13],[(false,3,2)]),
  ([0,1,9,11],[(false,3,2),(false,3,2)]),
  ([0,1,11,9],[(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,13,7],[(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,15,5],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,17,3],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)])]
theorem cert3_4_ok : certCheck 3 5 21 [0,1,2,2] cert3_4 = true := by decide +kernel
def cert3_5 : List Entry := [
  ([0,1,2,18],[]),
  ([0,1,4,16],[(false,3,2)]),
  ([0,1,6,14],[(false,3,2),(false,3,2)]),
  ([0,1,8,12],[(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,10,10],[(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,12,8],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,14,6],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,16,4],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)]),
  ([0,1,18,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2)])]
theorem cert3_5_ok : certCheck 3 5 21 [0,1,3,3] cert3_5 = true := by decide +kernel
def cert3_6 : List Entry := [
  ([0,3,3,15],[(true,3,2),(true,3,1)]),
  ([0,3,5,13],[(true,3,1)]),
  ([0,3,7,11],[(true,2,1)]),
  ([0,3,9,9],[(false,3,2),(true,2,1)]),
  ([0,3,11,7],[(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,13,5],[(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,15,3],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,5,3,13],[(true,3,2)]),
  ([0,5,5,11],[]),
  ([0,5,7,9],[(false,3,2)]),
  ([0,5,9,7],[(false,3,1),(false,3,2),(true,2,1)]),
  ([0,5,11,5],[(false,3,2),(false,3,1),(false,3,2),(true,2,1)]),
  ([0,5,13,3],[(false,3,2),(false,3,2),(false,3,1),(false,3,2),(true,2,1)]),
  ([0,7,3,11],[(false,2,1)]),
  ([0,7,5,9],[(false,3,1)]),
  ([0,7,7,7],[(false,3,2),(false,3,1)]),
  ([0,7,9,5],[(false,3,2),(false,3,2),(false,3,1)]),
  ([0,7,11,3],[(false,3,2),(false,3,2),(false,3,2),(false,3,1)]),
  ([0,9,3,9],[(false,3,1),(false,2,1)]),
  ([0,9,5,7],[(false,3,2),(false,3,1),(false,2,1)]),
  ([0,9,7,5],[(false,3,1),(false,3,2),(false,3,1)]),
  ([0,9,9,3],[(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,11,3,7],[(false,3,1),(false,3,1),(false,2,1)]),
  ([0,11,5,5],[(false,3,2),(false,3,1),(false,3,1),(false,2,1)]),
  ([0,11,7,3],[(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,13,3,5],[(false,3,1),(false,3,1),(false,3,1),(false,2,1)]),
  ([0,13,5,3],[(false,3,2),(false,3,1),(false,3,1),(false,3,1),(false,2,1)]),
  ([0,15,3,3],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(false,2,1)])]
theorem cert3_6_ok : certCheck 3 5 21 [0,2,2,2] cert3_6 = true := by decide +kernel
def cert3_7 : List Entry := [
  ([0,3,2,16],[(true,3,1)]),
  ([0,3,4,14],[(true,2,1)]),
  ([0,3,6,12],[(false,3,2),(true,2,1)]),
  ([0,3,8,10],[(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,10,8],[(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,12,6],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,14,4],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,3,16,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,5,2,14],[]),
  ([0,5,4,12],[(false,3,2)]),
  ([0,5,6,10],[(false,3,1),(false,3,2),(true,2,1)]),
  ([0,5,8,8],[(false,3,2),(false,3,1),(false,3,2),(true,2,1)]),
  ([0,5,10,6],[(false,3,2),(false,3,2),(false,3,1),(false,3,2),(true,2,1)]),
  ([0,5,12,4],[(false,3,1),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,5,14,2],[(false,3,2),(false,3,1),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([0,7,2,12],[(false,3,1)]),
  ([0,7,4,10],[(false,3,2),(false,3,1)]),
  ([0,7,6,8],[(false,3,2),(false,3,2),(false,3,1)]),
  ([0,7,8,6],[(false,3,2),(false,3,2),(false,3,2),(false,3,1)]),
  ([0,7,10,4],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,1)]),
  ([0,7,12,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,1)]),
  ([0,9,2,10],[(false,2,1),(false,3,2),(false,3,1)]),
  ([0,9,4,8],[(false,3,1),(false,3,2),(false,3,1)]),
  ([0,9,6,6],[(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,9,8,4],[(false,3,2),(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,9,10,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,11,2,8],[(false,3,1),(false,2,1),(false,3,2),(false,3,1)]),
  ([0,11,4,6],[(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,11,6,4],[(false,3,1),(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,11,8,2],[(false,3,2),(false,3,1),(false,3,2),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,13,2,6],[(false,3,1),(false,3,1),(false,2,1),(false,3,2),(false,3,1)]),
  ([0,13,4,4],[(false,3,1),(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,13,6,2],[(false,3,2),(false,3,1),(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,15,2,4],[(false,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,15,4,2],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(false,3,2),(false,3,1)]),
  ([0,17,2,2],[(false,3,1),(false,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,2),(false,3,1)])]
theorem cert3_7_ok : certCheck 3 5 21 [0,2,3,3] cert3_7 = true := by decide +kernel
def cert3_8 : List Entry := [
  ([1,1,1,18],[])]
theorem cert3_8_ok : certCheck 3 5 21 [1,1,1,3] cert3_8 = true := by decide +kernel
def cert3_9 : List Entry := [
  ([1,1,3,16],[(true,3,2)]),
  ([1,1,5,14],[]),
  ([1,1,7,12],[(false,3,2)]),
  ([1,1,9,10],[]),
  ([1,1,11,8],[(false,3,2)]),
  ([1,1,13,6],[(false,3,2),(false,3,2)]),
  ([1,1,15,4],[]),
  ([1,1,17,2],[(false,3,2)])]
theorem cert3_9_ok : certCheck 3 5 21 [1,1,2,3] cert3_9 = true := by decide +kernel
def cert3_10 : List Entry := [
  ([1,3,3,14],[(true,3,2),(true,3,2),(true,2,1)]),
  ([1,3,5,12],[(true,3,2),(true,2,1)]),
  ([1,3,7,10],[(true,2,1)]),
  ([1,3,9,8],[(false,3,2),(true,2,1)]),
  ([1,3,11,6],[(false,3,2),(false,3,2),(true,2,1)]),
  ([1,3,13,4],[(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([1,3,15,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([1,5,3,12],[(true,3,1),(false,2,1)]),
  ([1,5,5,10],[]),
  ([1,5,7,8],[(false,3,2)]),
  ([1,5,9,6],[(false,3,1),(false,3,2),(true,2,1)]),
  ([1,5,11,4],[(true,2,1),(false,3,1),(false,3,1),(false,3,2),(true,2,1)]),
  ([1,5,13,2],[(false,3,1),(false,3,2),(false,3,2),(false,3,2),(true,2,1)]),
  ([1,7,3,10],[(false,2,1)]),
  ([1,7,5,8],[(false,3,1)]),
  ([1,7,7,6],[(false,3,2),(false,3,1)]),
  ([1,7,9,4],[(false,3,1),(false,3,1),(false,3,2),(true,2,1)]),
  ([1,7,11,2],[(false,3,2),(false,3,1),(false,3,1),(false,3,2),(true,2,1)]),
  ([1,9,3,8],[(false,3,1),(false,2,1)]),
  ([1,9,5,6],[(false,3,2),(false,3,1),(false,2,1)]),
  ([1,9,7,4],[(false,3,2),(false,3,2),(false,3,1),(false,2,1)]),
  ([1,9,9,2],[(false,3,1),(false,3,1),(false,3,1),(false,3,2),(true,2,1)]),
  ([1,11,3,6],[(false,3,1),(false,3,1),(false,2,1)]),
  ([1,11,5,4],[(true,2,1),(false,3,1),(false,3,1),(false,3,1),(false,2,1)]),
  ([1,11,7,2],[(false,3,1),(false,3,2),(false,3,2),(false,3,1),(false,2,1)]),
  ([1,13,3,4],[(false,3,1),(false,3,1),(false,3,1),(false,2,1)]),
  ([1,13,5,2],[(false,3,2),(false,3,1),(false,3,1),(false,3,1),(false,2,1)]),
  ([1,15,3,2],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(false,2,1)])]
theorem cert3_10_ok : certCheck 3 5 21 [1,2,2,3] cert3_10 = true := by decide +kernel
def cert3_11 : List Entry := [
  ([1,2,2,16],[]),
  ([1,2,4,14],[(false,3,2)]),
  ([1,2,6,12],[(true,2,1),(false,3,2),(false,3,1)]),
  ([1,2,8,10],[(true,2,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,2,10,8],[(false,3,2),(true,2,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,2,12,6],[(true,2,1),(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,2,14,4],[(true,2,1),(false,3,1),(true,2,1),(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,2,16,2],[(false,3,2),(true,2,1),(false,3,1),(true,2,1),(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,4,2,14],[(false,3,1)]),
  ([1,4,4,12],[(false,3,2),(false,3,1)]),
  ([1,4,6,10],[(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,4,8,8],[(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,4,10,6],[(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,4,12,4],[(false,3,1),(true,2,1),(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,4,14,2],[(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,2),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,6,2,12],[(false,2,1),(false,3,2),(false,3,1)]),
  ([1,6,4,10],[(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,6,6,8],[(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,6,8,6],[(false,3,2),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,6,10,4],[(false,3,2),(false,3,2),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,6,12,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,8,2,10],[(false,2,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,8,4,8],[(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,8,6,6],[(false,3,1),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,8,8,4],[(true,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,8,10,2],[(false,3,1),(false,3,2),(false,3,2),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,10,2,8],[(false,3,1),(false,2,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,10,4,6],[(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,10,6,4],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,10,8,2],[(false,3,2),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,12,2,6],[(false,2,1),(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,12,4,4],[(false,3,2),(false,2,1),(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,12,6,2],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,1),(false,3,2),(false,3,1)]),
  ([1,14,2,4],[(false,2,1),(false,3,2),(false,2,1),(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,14,4,2],[(false,3,1),(false,3,2),(false,2,1),(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)]),
  ([1,16,2,2],[(false,3,1),(false,2,1),(false,3,2),(false,2,1),(false,3,1),(false,3,1),(false,3,2),(false,2,1),(false,3,2),(false,3,1)])]
theorem cert3_11_ok : certCheck 3 5 21 [1,3,3,3] cert3_11 = true := by decide +kernel
def cert3_12 : List Entry := [
  ([3,3,3,12],[(true,3,2),(true,3,2),(true,3,1),(true,2,0)]),
  ([3,3,5,10],[(true,3,2),(true,3,1),(true,2,0)]),
  ([3,3,7,8],[(true,3,1),(true,2,0)]),
  ([3,3,9,6],[(true,2,1),(true,2,0)]),
  ([3,3,11,4],[(false,3,2),(true,2,1),(true,2,0)]),
  ([3,3,13,2],[(false,3,2),(false,3,2),(true,2,1),(true,2,0)]),
  ([3,5,3,10],[(true,3,2),(true,3,2),(true,2,0)]),
  ([3,5,5,8],[(true,3,2),(true,2,0)]),
  ([3,5,7,6],[(true,2,0)]),
  ([3,5,9,4],[(false,3,1),(true,2,1),(true,2,0)]),
  ([3,5,11,2],[(false,3,2),(false,3,1),(true,2,1),(true,2,0)]),
  ([3,7,3,8],[(true,3,2),(true,1,0)]),
  ([3,7,5,6],[(true,1,0)]),
  ([3,7,7,4],[(false,3,1),(true,2,0)]),
  ([3,7,9,2],[(false,3,2),(false,3,1),(true,2,0)]),
  ([3,9,3,6],[(false,2,1),(true,1,0)]),
  ([3,9,5,4],[(false,2,1),(false,3,1),(true,2,0)]),
  ([3,9,7,2],[(false,3,1),(false,3,1),(true,2,0)]),
  ([3,11,3,4],[(false,3,1),(false,2,1),(true,1,0)]),
  ([3,11,5,2],[(false,3,1),(false,2,1),(false,3,1),(true,2,0)]),
  ([3,13,3,2],[(false,3,1),(false,3,1),(false,2,1),(true,1,0)]),
  ([5,3,3,10],[(true,3,2),(true,3,2),(true,2,1)]),
  ([5,3,5,8],[(true,3,2),(true,2,1)]),
  ([5,3,7,6],[(true,2,1)]),
  ([5,3,9,4],[(false,3,0),(true,2,1),(true,2,0)]),
  ([5,3,11,2],[(false,3,2),(false,3,0),(true,2,1),(true,2,0)]),
  ([5,5,3,8],[(true,3,0),(false,2,0)]),
  ([5,5,5,6],[]),
  ([5,5,7,4],[(false,1,0),(false,3,1),(true,2,0)]),
  ([5,5,9,2],[(false,3,1),(false,3,0),(true,2,1),(true,2,0)]),
  ([5,7,3,6],[(false,2,1)]),
  ([5,7,5,4],[(false,2,0),(false,3,1),(true,2,0)]),
  ([5,7,7,2],[(false,3,0),(false,3,1),(true,2,0)]),
  ([5,9,3,4],[(false,3,0),(false,2,1),(true,1,0)]),
  ([5,9,5,2],[(false,3,0),(false,2,1),(false,3,1),(true,2,0)]),
  ([5,11,3,2],[(false,3,1),(false,3,0),(false,2,1),(true,1,0)]),
  ([7,3,3,8],[(true,3,2),(false,1,0)]),
  ([7,3,5,6],[(false,1,0)]),
  ([7,3,7,4],[(false,3,0),(true,2,1)]),
  ([7,3,9,2],[(false,3,2),(false,3,0),(true,2,1)]),
  ([7,5,3,6],[(false,2,0)]),
  ([7,5,5,4],[(false,2,1),(false,3,0),(true,2,1)]),
  ([7,5,7,2],[(false,3,1),(false,3,0),(true,2,1)]),
  ([7,7,3,4],[(false,3,1),(false,2,0)]),
  ([7,7,5,2],[(false,3,2),(false,3,1),(false,2,0)]),
  ([7,9,3,2],[(false,3,1),(false,3,1),(false,2,0)]),
  ([9,3,3,6],[(false,2,0),(false,1,0)]),
  ([9,3,5,4],[(false,2,0),(false,3,0),(true,2,1)]),
  ([9,3,7,2],[(false,3,0),(false,3,0),(true,2,1)]),
  ([9,5,3,4],[(false,3,1),(false,2,0),(false,1,0)]),
  ([9,5,5,2],[(false,3,1),(false,2,0),(false,3,0),(true,2,1)]),
  ([9,7,3,2],[(false,3,0),(false,3,1),(false,2,0)]),
  ([11,3,3,4],[(false,3,0),(false,2,0),(false,1,0)]),
  ([11,3,5,2],[(false,3,0),(false,2,0),(false,3,0),(true,2,1)]),
  ([11,5,3,2],[(false,3,1),(false,3,0),(false,2,0),(false,1,0)]),
  ([13,3,3,2],[(false,3,0),(false,3,0),(false,2,0),(false,1,0)])]
theorem cert3_12_ok : certCheck 3 5 21 [2,2,2,3] cert3_12 = true := by decide +kernel
def cert3_13 : List Entry := [
  ([3,2,2,14],[(true,3,2),(true,2,0)]),
  ([3,2,4,12],[(true,2,0)]),
  ([3,2,6,10],[(true,2,1),(false,3,1),(true,2,0)]),
  ([3,2,8,8],[(false,3,2),(true,2,1),(false,3,1),(true,2,0)]),
  ([3,2,10,6],[(false,3,2),(false,3,2),(true,2,1),(false,3,1),(true,2,0)]),
  ([3,2,12,4],[(true,2,1),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([3,2,14,2],[(false,3,2),(true,2,1),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([3,4,2,12],[(true,1,0)]),
  ([3,4,4,10],[(false,3,1),(true,2,0)]),
  ([3,4,6,8],[(false,3,2),(false,3,1),(true,2,0)]),
  ([3,4,8,6],[(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([3,4,10,4],[(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([3,4,12,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([3,6,2,10],[(false,2,1),(false,3,1),(true,2,0)]),
  ([3,6,4,8],[(false,3,1),(false,3,1),(true,2,0)]),
  ([3,6,6,6],[(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,6,8,4],[(false,3,2),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,6,10,2],[(false,3,2),(false,3,2),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,8,2,8],[(false,3,1),(false,2,1),(false,3,1),(true,2,0)]),
  ([3,8,4,6],[(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,8,6,4],[(false,3,1),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,8,8,2],[(false,3,2),(false,3,1),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,10,2,6],[(false,3,1),(false,3,1),(false,2,1),(false,3,1),(true,2,0)]),
  ([3,10,4,4],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,10,6,2],[(false,3,2),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,12,2,4],[(false,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,12,4,2],[(false,3,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([3,14,2,2],[(false,3,1),(false,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,2,2,12],[]),
  ([5,2,4,10],[(false,1,0),(false,3,1),(true,2,0)]),
  ([5,2,6,8],[(false,3,0),(true,2,1),(false,3,1),(true,2,0)]),
  ([5,2,8,6],[(true,2,1),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,2,10,4],[(false,1,0),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,2,12,2],[(false,3,0),(true,2,1),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,4,2,10],[(false,2,0),(false,3,1),(true,2,0)]),
  ([5,4,4,8],[(false,3,0),(false,3,1),(true,2,0)]),
  ([5,4,6,6],[(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,4,8,4],[(true,2,0),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,4,10,2],[(false,3,0),(false,3,2),(false,3,2),(false,3,2),(false,3,1),(true,2,0)]),
  ([5,6,2,8],[(false,3,0),(false,2,1),(false,3,1),(true,2,0)]),
  ([5,6,4,6],[(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,6,6,4],[(false,3,0),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,6,8,2],[(false,3,2),(false,3,0),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,8,2,6],[(false,2,1),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,8,4,4],[(true,1,0),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,8,6,2],[(false,3,1),(false,3,0),(false,3,2),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,10,2,4],[(false,2,0),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,10,4,2],[(false,3,0),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([5,12,2,2],[(false,3,0),(false,2,1),(false,3,1),(false,3,1),(false,3,1),(false,3,1),(true,2,0)]),
  ([7,2,2,10],[(false,2,0),(false,1,0),(false,3,1),(true,2,0)]),
  ([7,2,4,8],[(false,3,0),(false,1,0),(false,3,1),(true,2,0)]),
  ([7,2,6,6],[(false,3,0),(false,3,0),(true,2,1),(false,3,1),(true,2,0)]),
  ([7,2,8,4],[(true,2,1),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([7,2,10,2],[(false,3,2),(true,2,1),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([7,4,2,8],[(false,3,0),(false,2,0),(false,3,1),(true,2,0)]),
  ([7,4,4,6],[(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([7,4,6,4],[(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([7,4,8,2],[(false,3,2),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([7,6,2,6],[(false,3,0),(false,3,0),(false,2,1),(false,3,1),(true,2,0)]),
  ([7,6,4,4],[(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([7,6,6,2],[(false,3,2),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([7,8,2,4],[(false,2,1),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([7,8,4,2],[(false,3,1),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([7,10,2,2],[(false,3,1),(false,2,1),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([9,2,2,8],[(true,3,2),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([9,2,4,6],[(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([9,2,6,4],[(false,1,0),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([9,2,8,2],[(false,3,2),(false,1,0),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([9,4,2,6],[(false,2,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([9,4,4,4],[(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([9,4,6,2],[(false,3,0),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([9,6,2,4],[(false,2,0),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([9,6,4,2],[(false,3,0),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([9,8,2,2],[(false,3,1),(false,2,0),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([11,2,2,6],[(false,2,0),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([11,2,4,4],[(false,1,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([11,2,6,2],[(false,3,0),(false,1,0),(false,3,0),(false,3,0),(false,3,2),(false,3,1),(true,2,0)]),
  ([11,4,2,4],[(false,2,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([11,4,4,2],[(false,3,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([11,6,2,2],[(false,3,0),(false,2,0),(false,3,0),(false,3,0),(false,3,1),(false,3,1),(true,2,0)]),
  ([13,2,2,4],[(false,2,0),(false,1,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([13,2,4,2],[(false,3,0),(false,1,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([13,4,2,2],[(false,3,0),(false,2,0),(false,3,1),(false,1,0),(false,3,0),(false,3,0),(false,3,1),(true,2,0)]),
  ([15,2,2,2],[])]
theorem cert3_13_ok : certCheck 3 5 21 [2,3,3,3] cert3_13 = true := by decide +kernel
def certs3 : List (List Nat × List Entry) := [([0,0,0,2],cert3_0),([0,0,1,3],cert3_1),([0,0,2,3],cert3_2),([0,1,1,2],cert3_3),([0,1,2,2],cert3_4),([0,1,3,3],cert3_5),([0,2,2,2],cert3_6),([0,2,3,3],cert3_7),([1,1,1,3],cert3_8),([1,1,2,3],cert3_9),([1,2,2,3],cert3_10),([1,3,3,3],cert3_11),([2,2,2,3],cert3_12),([2,3,3,3],cert3_13)]
def cert4_0 : List Entry := [
  ([0,0,26],[])]
theorem cert4_0_ok : certCheck 4 5 26 [0,0,3] cert4_0 = true := by decide +kernel
def cert4_1 : List Entry := [
  ([0,1,25],[])]
theorem cert4_1_ok : certCheck 4 5 26 [0,1,2] cert4_1 = true := by decide +kernel
def cert4_2 : List Entry := [
  ([0,4,22],[(true,2,1)]),
  ([0,7,19],[]),
  ([0,10,16],[(false,2,1)]),
  ([0,13,13],[(false,2,1),(false,2,1)]),
  ([0,16,10],[(false,2,1),(false,2,1),(false,2,1)]),
  ([0,19,7],[(false,2,1),(false,2,1),(false,2,1),(false,2,1)]),
  ([0,22,4],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1)])]
theorem cert4_2_ok : certCheck 4 5 26 [0,2,2] cert4_2 = true := by decide +kernel
def cert4_3 : List Entry := [
  ([0,2,24],[]),
  ([0,5,21],[(false,2,1)]),
  ([0,8,18],[(false,2,1),(false,2,1)]),
  ([0,11,15],[(false,2,1),(false,2,1),(false,2,1)]),
  ([0,14,12],[(false,2,1),(false,2,1),(false,2,1),(false,2,1)]),
  ([0,17,9],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1)]),
  ([0,20,6],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1)]),
  ([0,23,3],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1)])]
theorem cert4_3_ok : certCheck 4 5 26 [0,3,4] cert4_3 = true := by decide +kernel
def cert4_4 : List Entry := [
  ([1,1,24],[])]
theorem cert4_4_ok : certCheck 4 5 26 [1,1,4] cert4_4 = true := by decide +kernel
def cert4_5 : List Entry := [
  ([1,4,21],[(true,2,1)]),
  ([1,7,18],[]),
  ([1,10,15],[(false,2,1)]),
  ([1,13,12],[(false,2,1),(false,2,1)]),
  ([1,16,9],[]),
  ([1,19,6],[(false,2,1)]),
  ([1,22,3],[(false,2,1),(false,2,1)])]
theorem cert4_5_ok : certCheck 4 5 26 [1,2,4] cert4_5 = true := by decide +kernel
def cert4_6 : List Entry := [
  ([1,2,23],[]),
  ([1,5,20],[(false,2,1)]),
  ([1,8,17],[]),
  ([1,11,14],[(false,2,1)]),
  ([1,14,11],[(false,2,1),(false,2,1)]),
  ([1,17,8],[(false,2,1),(false,2,1),(false,2,1)]),
  ([1,20,5],[]),
  ([1,23,2],[(false,2,1)])]
theorem cert4_6_ok : certCheck 4 5 26 [1,3,3] cert4_6 = true := by decide +kernel
def cert4_7 : List Entry := [
  ([4,4,18],[(true,2,1),(true,2,1),(true,1,0)]),
  ([4,7,15],[(true,2,1),(true,1,0)]),
  ([4,10,12],[(true,1,0)]),
  ([4,13,9],[(false,2,1),(true,1,0)]),
  ([4,16,6],[(false,2,1),(false,2,1),(true,1,0)]),
  ([4,19,3],[(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([7,4,15],[(true,2,0),(false,1,0)]),
  ([7,7,12],[]),
  ([7,10,9],[(false,1,0),(false,2,1),(true,1,0)]),
  ([7,13,6],[(false,2,0),(false,2,1),(true,1,0)]),
  ([7,16,3],[(false,2,0),(false,2,1),(false,2,1),(true,1,0)]),
  ([10,4,12],[(false,1,0)]),
  ([10,7,9],[(true,1,0),(false,2,0),(false,1,0)]),
  ([10,10,6],[(false,2,0),(false,1,0),(false,2,1),(true,1,0)]),
  ([10,13,3],[(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([13,4,9],[(false,2,0),(false,1,0)]),
  ([13,7,6],[(false,2,1),(false,2,0),(false,1,0)]),
  ([13,10,3],[(false,2,1),(false,2,1),(false,2,0),(false,1,0)]),
  ([16,4,6],[(false,2,0),(false,2,0),(false,1,0)]),
  ([16,7,3],[(false,2,1),(false,2,0),(false,2,0),(false,1,0)]),
  ([19,4,3],[(false,2,0),(false,2,0),(false,2,0),(false,1,0)])]
theorem cert4_7_ok : certCheck 4 5 26 [2,2,4] cert4_7 = true := by decide +kernel
def cert4_8 : List Entry := [
  ([4,2,20],[(true,2,1),(true,1,0)]),
  ([4,5,17],[(true,1,0)]),
  ([4,8,14],[(false,2,1),(true,1,0)]),
  ([4,11,11],[(false,2,1),(false,2,1),(true,1,0)]),
  ([4,14,8],[(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([4,17,5],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([4,20,2],[(false,2,1),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([7,2,17],[]),
  ([7,5,14],[(false,2,1)]),
  ([7,8,11],[(false,2,0),(false,2,1),(true,1,0)]),
  ([7,11,8],[(true,1,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([7,14,5],[(false,1,0),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([7,17,2],[(false,2,0),(false,2,1),(false,2,1),(false,2,1),(false,2,1),(true,1,0)]),
  ([10,2,14],[(false,2,0)]),
  ([10,5,11],[(false,2,1),(false,2,0)]),
  ([10,8,8],[(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([10,11,5],[(true,1,0),(false,2,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([10,14,2],[(false,2,1),(true,1,0),(false,2,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([13,2,11],[(false,2,0),(false,2,0)]),
  ([13,5,8],[(false,2,1),(false,2,0),(false,2,0)]),
  ([13,8,5],[(false,2,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([13,11,2],[(false,2,1),(false,2,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([16,2,8],[(false,1,0),(false,2,1),(false,2,0),(false,2,0)]),
  ([16,5,5],[(false,2,1),(false,1,0),(false,2,1),(false,2,0),(false,2,0)]),
  ([16,8,2],[(false,2,0),(false,2,0),(false,2,0),(false,2,0),(false,2,1),(true,1,0)]),
  ([19,2,5],[(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,0),(false,2,0)]),
  ([19,5,2],[(false,2,0),(false,2,1),(false,1,0),(false,2,1),(false,2,0),(false,2,0)]),
  ([22,2,2],[(false,2,0),(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,0),(false,2,0)])]
theorem cert4_8_ok : certCheck 4 5 26 [2,3,3] cert4_8 = true := by decide +kernel
def cert4_9 : List Entry := [
  ([2,3,21],[]),
  ([2,6,18],[(false,2,1)]),
  ([2,9,15],[(false,2,1),(false,2,1)]),
  ([2,12,12],[(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([2,15,9],[(true,1,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([2,18,6],[(false,2,1),(true,1,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([2,21,3],[(false,2,1),(false,2,1),(true,1,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([5,3,18],[(false,2,0)]),
  ([5,6,15],[(false,2,1),(false,2,0)]),
  ([5,9,12],[(false,2,1),(false,2,1),(false,2,0)]),
  ([5,12,9],[(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([5,15,6],[(false,2,1),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([5,18,3],[(false,2,1),(false,2,1),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([8,3,15],[(true,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([8,6,12],[(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([8,9,9],[(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([8,12,6],[(false,2,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([8,15,3],[(false,2,1),(false,2,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([11,3,12],[(false,1,0),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([11,6,9],[(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([11,9,6],[(false,2,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([11,12,3],[(false,2,0),(false,2,0),(false,2,0),(true,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([14,3,9],[(false,1,0),(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([14,6,6],[(false,2,0),(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([14,9,3],[(false,2,0),(false,2,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([17,3,6],[(false,2,0),(false,1,0),(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([17,6,3],[(false,2,0),(false,2,0),(false,1,0),(false,2,1),(false,1,0),(false,2,1),(false,2,1),(false,2,0)]),
  ([20,3,3],[])]
theorem cert4_9_ok : certCheck 4 5 26 [3,4,4] cert4_9 = true := by decide +kernel
def certs4 : List (List Nat × List Entry) := [([0,0,3],cert4_0),([0,1,2],cert4_1),([0,2,2],cert4_2),([0,3,4],cert4_3),([1,1,4],cert4_4),([1,2,4],cert4_5),([1,3,3],cert4_6),([2,2,4],cert4_7),([2,3,3],cert4_8),([3,4,4],cert4_9)]
theorem key_coverage3 : nonemptyKeys 3 21 4 = certs3.map Prod.fst := by decide +kernel
theorem certs3_ok (key : List Nat) (P : List Entry) (h : (key,P) ∈ certs3) :
    certCheck 3 5 21 key P = true := by
  simp only [certs3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> cases h
  all_goals first | exact cert3_0_ok | exact cert3_1_ok | exact cert3_2_ok | exact cert3_3_ok | exact cert3_4_ok | exact cert3_5_ok | exact cert3_6_ok | exact cert3_7_ok | exact cert3_8_ok | exact cert3_9_ok | exact cert3_10_ok | exact cert3_11_ok | exact cert3_12_ok | exact cert3_13_ok
theorem certificate_exists3 (M : Profile) (hm : M.sum = 21) (hk : M.length = 4)
    (hs : (M.map (code 3)).Pairwise (· ≤ ·)) :
    ∃ P, certCheck 3 5 21 (M.map (code 3)) P = true ∧
      M ∈ groupProfiles 3 21 (M.map (code 3)) := by
  have h := profile_key_covered (by decide : 3 ≥ 2) hm hk hs
  rw [key_coverage3] at h
  obtain ⟨⟨key,P⟩,hp,he⟩ := List.mem_map.mp h
  simp only [Prod.fst] at he
  subst key
  exact ⟨P,certs3_ok _ _ hp,hm ▸ groupProfiles_complete 3 M⟩

theorem finite_safe3 (M : Profile) (hm : M.sum = 21) (hk : M.length = 4)
    (hs : (M.map (code 3)).Pairwise (· ≤ ·)) : ∃ N, safe 3 N = true ∧ Linked 3 5 M N := by
  obtain ⟨P,hP,hM⟩ := certificate_exists3 M hm hk hs
  exact certCheck_safe hP hM

theorem finite_connected3 (M N : Profile) (hm : M.sum = 21) (hk : M.length = 4)
    (hs : (M.map (code 3)).Pairwise (· ≤ ·)) (hn : N.sum = 21)
    (he : N.map (code 3) = M.map (code 3))
    (hm1 : noSingleton M = true) (hn1 : noSingleton N = true)
    (hmc : concentrated 3 5 M = false) (hnc : concentrated 3 5 N = false) : Linked 3 5 M N := by
  obtain ⟨P,hP,hM⟩ := certificate_exists3 M hm hk hs
  have hN := groupProfiles_complete 3 N
  rw [hn,he] at hN
  exact certCheck_connected hP hM hN hm1 hn1 hmc hnc

theorem key_coverage4 : nonemptyKeys 4 26 3 = certs4.map Prod.fst := by decide +kernel
theorem certs4_ok (key : List Nat) (P : List Entry) (h : (key,P) ∈ certs4) :
    certCheck 4 5 26 key P = true := by
  simp only [certs4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h | h | h | h | h | h | h <;> cases h
  all_goals first | exact cert4_0_ok | exact cert4_1_ok | exact cert4_2_ok | exact cert4_3_ok | exact cert4_4_ok | exact cert4_5_ok | exact cert4_6_ok | exact cert4_7_ok | exact cert4_8_ok | exact cert4_9_ok
theorem certificate_exists4 (M : Profile) (hm : M.sum = 26) (hk : M.length = 3)
    (hs : (M.map (code 4)).Pairwise (· ≤ ·)) :
    ∃ P, certCheck 4 5 26 (M.map (code 4)) P = true ∧
      M ∈ groupProfiles 4 26 (M.map (code 4)) := by
  have h := profile_key_covered (by decide : 4 ≥ 2) hm hk hs
  rw [key_coverage4] at h
  obtain ⟨⟨key,P⟩,hp,he⟩ := List.mem_map.mp h
  simp only [Prod.fst] at he
  subst key
  exact ⟨P,certs4_ok _ _ hp,hm ▸ groupProfiles_complete 4 M⟩

theorem finite_safe4 (M : Profile) (hm : M.sum = 26) (hk : M.length = 3)
    (hs : (M.map (code 4)).Pairwise (· ≤ ·)) : ∃ N, safe 4 N = true ∧ Linked 4 5 M N := by
  obtain ⟨P,hP,hM⟩ := certificate_exists4 M hm hk hs
  exact certCheck_safe hP hM

theorem finite_connected4 (M N : Profile) (hm : M.sum = 26) (hk : M.length = 3)
    (hs : (M.map (code 4)).Pairwise (· ≤ ·)) (hn : N.sum = 26)
    (he : N.map (code 4) = M.map (code 4))
    (hm1 : noSingleton M = true) (hn1 : noSingleton N = true)
    (hmc : concentrated 4 5 M = false) (hnc : concentrated 4 5 N = false) : Linked 4 5 M N := by
  obtain ⟨P,hP,hM⟩ := certificate_exists4 M hm hk hs
  have hN := groupProfiles_complete 4 N
  rw [hn,he] at hN
  exact certCheck_connected hP hM hN hm1 hn1 hmc hnc

#print axioms finite_safe3
#print axioms finite_safe4
#print axioms finite_connected3
#print axioms finite_connected4
#print axioms key_coverage3
#print axioms key_coverage4
#print axioms linked_sound
#print axioms dense_mass
#print axioms z2_stock
end VisBoundary22
