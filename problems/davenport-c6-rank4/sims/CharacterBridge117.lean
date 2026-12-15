import CenteredCoefficient117
open Lean.Grind
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
set_option linter.unusedSimpArgs false

/-! Fourier extraction from a genuinely arbitrary centered cubic on F5^4.
Use eight free bits for the twelve Family-B binary types.  All finite table
checks below are independent of the odd labels and are kernel-reduced. -/
namespace DavenportCharacter117
open DavenportCoefficient117 DavenportCentered117
abbrev C := BitVec 8

-- The three row types are the binary columns 4,...,15.  Free bits are
-- the columns with zero-based indices 3,5,6,7,8,9,10,11.
def codes : List C := [151,171,205,1,254,2,4,8,16,32,64,128]
def alpha (i : Fin 12) : C := codes[i.val]!
def axes : List C := [1,2,4,8,16,32,64,128]

def parityPrefix (n : Nat) (c : C) : Bool :=
  match n with
  | 0 => false
  | n+1 => c.getLsbD n ^^ parityPrefix n c

def parity8 (c : C) : Bool := parityPrefix 8 c

def chi (c u : C) : F := if parity8 (c &&& u) then -1 else 1

theorem xor_shuffle : ∀ a b c d : Bool, ((a^^b)^^(c^^d)) = ((a^^c)^^(b^^d)) := by decide

theorem parityPrefix_and_xor (n : Nat) (c d u : C) :
    parityPrefix n ((c ^^^ d) &&& u) = (parityPrefix n (c &&& u) ^^ parityPrefix n (d &&& u)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parityPrefix,BitVec.getLsbD_and,BitVec.getLsbD_xor,Bool.and_xor_distrib_right,ih]
    exact xor_shuffle _ _ _ _

theorem parity_and_xor (c d u : C) :
    parity8 ((c ^^^ d) &&& u) = (parity8 (c &&& u) ^^ parity8 (d &&& u)) := parityPrefix_and_xor 8 c d u

theorem chi_xor (c d u : C) : chi (c ^^^ d) u=chi c u*chi d u := by
  simp only [chi,parity_and_xor]
  cases parity8 (c &&& u) <;> cases parity8 (d &&& u) <;> decide

theorem chi_sym (c u : C) : chi c u=chi u c := by
  simp only [chi,BitVec.and_comm]

theorem chi_addmask (c u v : C) : chi c (u ^^^ v)=chi c u*chi c v := by
  rw [chi_sym c (u^^^v),chi_xor,chi_sym u c,chi_sym v c]

theorem chi_zero (c : C) : chi c 0=1 := by
  have h : c &&& (0:C) = 0 := by exact BitVec.and_zero
  rw [chi,h]; decide

def cubeSum (bs : List C) (f : C → F) : F :=
  match bs with
  | [] => f 0
  | b::bs => cubeSum bs f + cubeSum bs (fun u => f (u ^^^ b))

theorem cube_add (bs : List C) (f g : C → F) :
    cubeSum bs (fun u => f u+g u)=cubeSum bs f+cubeSum bs g := by
  induction bs generalizing f g with
  | nil => rfl
  | cons b bs ih => simp only [cubeSum,ih]; grind

theorem cube_mul (bs : List C) (a : F) (f : C → F) :
    cubeSum bs (fun u => a*f u)=a*cubeSum bs f := by
  induction bs generalizing f with
  | nil => rfl
  | cons b bs ih => simp only [cubeSum,ih]; grind

theorem cube_zero (bs : List C) : cubeSum bs (fun _ => 0)=0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [cubeSum,ih]

def cubeProd (bs : List C) (c : C) : F :=
  match bs with
  | [] => 1
  | b::bs => (1+chi c b)*cubeProd bs c

theorem cube_char (bs : List C) (c : C) : cubeSum bs (chi c)=cubeProd bs c := by
  induction bs with
  | nil => exact chi_zero c
  | cons b bs ih =>
    simp only [cubeSum,cubeProd,chi_addmask,ih]
    have he : (fun u => chi c u * chi c b) = (fun u => chi c b * chi c u) := by funext u; grind
    rw [he,cube_mul,ih]; grind

theorem cubeProd_axes : ∀ c : C, cubeProd axes c=if c=0 then 1 else 0 := by decide

theorem char_orthogonality (c d : C) :
    cubeSum axes (fun u => chi c u*chi d u)=if c=d then 1 else 0 := by
  have he : (fun u => chi c u*chi d u)=chi (c^^^d) := by funext u; exact (chi_xor c d u).symm
  rw [he,cube_char,cubeProd_axes]
  have h : (c^^^d=0) ↔ c=d := BitVec.xor_eq_zero_iff
  by_cases hc : c=d
  · rw [ite_eq_left (h.mpr hc),ite_eq_left hc]
  · rw [ite_eq_right (fun he => hc (h.mp he)),ite_eq_right hc]

-- Concrete enumeration agrees with the cube recursion; this identity is
-- useful for the two exceptional evaluations at the empty and full masks.
def cubeList (bs : List C) : List C :=
  match bs with
  | [] => [0]
  | b::bs => cubeList bs ++ (cubeList bs).map (fun u => u^^^b)

theorem cube_sumList (bs : List C) (f : C → F) : cubeSum bs f=sumF ((cubeList bs).map f) := by
  induction bs generalizing f with
  | nil => simp [cubeSum,cubeList,sumF,Fin.add_zero]
  | cons b bs ih => simp only [cubeSum,cubeList,List.map_append,sumF_append,List.map_map,Function.comp_def,ih]

theorem cube_axes_nodup : (cubeList axes).Nodup := by decide

theorem cube_axes_contains : ∀ c : C, c ∈ cubeList axes := by decide

theorem sum_indicator (xs : List C) (h : xs.Nodup) (t : C) (v : F) :
    sumF (xs.map (fun u => if u=t then v else 0))=if t ∈ xs then v else 0 := by
  induction xs with
  | nil => simp [sumF]
  | cons a xs ih =>
    have hn := List.nodup_cons.mp h
    simp only [List.map_cons,sumF,ih hn.2,List.mem_cons]
    by_cases ht : a=t
    · subst a; simp [hn.1,Fin.add_zero]
    · have hne : t≠a := Ne.symm ht
      simp [ht,hne,Fin.zero_add]

def target (u : C) : F := if u=0 then 1 else if u=255 then -1 else 0

theorem target_mul (c : C) (u : C) :
    target u*chi c u = (if u=0 then 1 else 0)+(if u=255 then -(chi c 255) else 0) := by
  by_cases h0 : u=0
  · subst u; rw [chi_zero c]; rfl
  · by_cases hf : u=255
    · subst u; simp [target,Fin.zero_add]; grind
    · change (if u=0 then (1:F) else if u=255 then -1 else 0)*chi c u = (if u=0 then 1 else 0)+(if u=255 then -(chi c 255) else 0)
      rw [ite_eq_right h0,ite_eq_right hf,ite_eq_right h0,ite_eq_right hf]; grind

theorem target_walsh (c : C) : cubeSum axes (fun u => target u*chi c u)=1-chi c 255 := by
  have he : (fun u => target u*chi c u) = (fun u => (if u=0 then (1:F) else 0)+(if u=255 then -(chi c 255) else 0)) := funext (target_mul c)
  rw [he,cube_add,cube_sumList,cube_sumList,sum_indicator _ cube_axes_nodup,sum_indicator _ cube_axes_nodup]
  simp only [cube_axes_contains,ite_true]; grind


-- Summation over indexed occurrences.  This supports symbolically arbitrary
-- functions and is not an exhaustive test of choices of odd labels.
def sumOver {A : Type} (xs : List A) (f : A → F) : F := sumF (xs.map f)

theorem sumOver_add {A : Type} (xs : List A) (f g : A → F) :
    sumOver xs (fun x => f x+g x)=sumOver xs f+sumOver xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; grind

theorem sumOver_mul {A : Type} (xs : List A) (c : F) (f : A → F) :
    sumOver xs (fun x => c*f x)=c*sumOver xs f := by
  induction xs with
  | nil => simp [sumOver,sumF,Fin.mul_zero]
  | cons a xs ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; grind

theorem sumOver_mulRight {A : Type} (xs : List A) (c : F) (f : A → F) :
    sumOver xs (fun x => f x*c)=sumOver xs f*c := by
  have h : (fun x => f x*c) = (fun x => c*f x) := by funext x; grind
  rw [h,sumOver_mul]; grind

theorem sumOver_zero {A : Type} (xs : List A) : sumOver xs (fun _ => 0)=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; rw [ih]; decide

theorem sumOver_allZero {A : Type} (xs : List A) (f : A → F) (h : ∀ x ∈ xs, f x=0) : sumOver xs f=0 := by
  apply sumF_zero
  intro a ha
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
  exact h x hx

theorem sumOver_congr {A : Type} (xs : List A) (f g : A → F) (h : ∀ x ∈ xs, f x=g x) : sumOver xs f=sumOver xs g := by
  unfold sumOver
  congr 1
  exact List.map_congr_left h

theorem sumOver_append {A : Type} (xs ys : List A) (f : A → F) : sumOver (xs++ys) f=sumOver xs f+sumOver ys f := by
  simp only [sumOver,List.map_append,sumF_append]

theorem sumOver_flatMap {A B : Type} (xs : List A) (ls : A → List B) (f : B → F) :
    sumOver (xs.flatMap ls) f=sumOver xs (fun x => sumOver (ls x) f) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.flatMap_cons,sumOver_append,ih]; rfl

theorem cube_sumOver {A : Type} (bs : List C) (xs : List A) (f : A → C → F) :
    cubeSum bs (fun u => sumOver xs (fun x => f x u))=sumOver xs (fun x => cubeSum bs (f x)) := by
  induction xs with
  | nil => exact cube_zero bs
  | cons a xs ih =>
    change cubeSum bs (fun u => f a u + sumOver xs (fun x => f x u)) = cubeSum bs (f a) + sumOver xs (fun x => cubeSum bs (f x))
    rw [cube_add,ih]

def idxs : List (Fin 12) := List.finRange 12

def signedVec (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) : V :=
  sumV (is.map (fun i => mulV (3*chi (alpha i) u) (ys i)))

theorem tri_zero1 (p : Poly) (y z : V) : tri p zeroV y z=0 := by
  have h := tri_mul1 p 0 zeroV y z
  have he : mulV 0 zeroV=zeroV := by funext k; rfl
  rw [he] at h; simpa [Fin.zero_mul] using h

theorem tri_zero2 (p : Poly) (x z : V) : tri p x zeroV z=0 := by
  rw [tri_swap12,tri_zero1]

theorem tri_zero3 (p : Poly) (x y : V) : tri p x y zeroV=0 := by
  rw [tri_swap23,tri_zero2]

theorem lin_zero (p : Poly) : lin p zeroV=0 := by
  have h := lin_mul p 0 zeroV
  have he : mulV 0 zeroV=zeroV := by funext k; rfl
  rw [he] at h; simpa [Fin.zero_mul] using h

theorem tri_signed1 (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) (y z : V) :
    tri p (signedVec ys is u) y z=sumOver is (fun i => (3*chi (alpha i) u)*tri p (ys i) y z) := by
  induction is with
  | nil => exact tri_zero1 p y z
  | cons i is ih =>
    change tri p (addV (mulV (3*chi (alpha i) u) (ys i)) (signedVec ys is u)) y z = (3*chi (alpha i) u)*tri p (ys i) y z+sumOver is (fun j => (3*chi (alpha j) u)*tri p (ys j) y z)
    rw [tri_add1,tri_mul1,ih]

theorem tri_signed2 (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) (x z : V) :
    tri p x (signedVec ys is u) z=sumOver is (fun i => (3*chi (alpha i) u)*tri p x (ys i) z) := by
  rw [tri_swap12,tri_signed1]
  apply sumOver_congr
  intro i hi; rw [tri_swap12 p (ys i) x z]

theorem tri_signed3 (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) (x y : V) :
    tri p x y (signedVec ys is u)=sumOver is (fun i => (3*chi (alpha i) u)*tri p x y (ys i)) := by
  rw [tri_swap23,tri_signed2]
  apply sumOver_congr
  intro i hi; rw [tri_swap23 p x (ys i) y]

theorem lin_signed (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) :
    lin p (signedVec ys is u)=sumOver is (fun i => (3*chi (alpha i) u)*lin p (ys i)) := by
  induction is with
  | nil => exact lin_zero p
  | cons i is ih =>
    change lin p (addV (mulV (3*chi (alpha i) u) (ys i)) (signedVec ys is u)) = (3*chi (alpha i) u)*lin p (ys i)+sumOver is (fun j => (3*chi (alpha j) u)*lin p (ys j))
    rw [lin_add,lin_mul,ih]

def tripleCode (i j k : Fin 12) : C := alpha i ^^^ alpha j ^^^ alpha k

theorem tri_signed_expand (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) :
    tri p (signedVec ys is u) (signedVec ys is u) (signedVec ys is u) =
      sumOver is (fun i => sumOver is (fun j => sumOver is (fun k => (2*tri p (ys i) (ys j) (ys k))*chi (tripleCode i j k) u))) := by
  rw [tri_signed1]
  apply sumOver_congr; intro i hi
  rw [tri_signed2,← sumOver_mul]
  apply sumOver_congr; intro j hj
  rw [tri_signed3,← sumOver_mul,← sumOver_mul]
  apply sumOver_congr; intro k hk
  simp only [tripleCode,chi_xor]
  grind

def walsh (f : C → F) (c : C) : F := cubeSum axes (fun u => f u*chi c u)

theorem walsh_add (f g : C → F) (c : C) : walsh (fun u => f u+g u) c=walsh f c+walsh g c := by
  unfold walsh
  have h : (fun u => (f u+g u)*chi c u)=(fun u => f u*chi c u+g u*chi c u) := by funext u; grind
  rw [h,cube_add]

theorem walsh_sumOver {A : Type} (xs : List A) (f : A → C → F) (c : C) :
    walsh (fun u => sumOver xs (fun i => f i u)) c=sumOver xs (fun i => walsh (f i) c) := by
  unfold walsh
  have h : (fun u => sumOver xs (fun i => f i u)*chi c u) = (fun u => sumOver xs (fun i => f i u*chi c u)) := by
    funext u; exact (sumOver_mulRight xs (chi c u) (fun i => f i u)).symm
  rw [h,cube_sumOver]

theorem walsh_char (a : F) (c d : C) : walsh (fun u => a*chi d u) c=if d=c then a else 0 := by
  unfold walsh
  have h : (fun u => a*chi d u*chi c u)=(fun u => a*(chi d u*chi c u)) := by funext u; grind
  rw [h,cube_mul,char_orthogonality]
  by_cases h : d=c <;> simp [h,Fin.mul_one,Fin.mul_zero]

theorem walsh_tri (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (c : C) :
    walsh (fun u => tri p (signedVec ys is u) (signedVec ys is u) (signedVec ys is u)) c=
      sumOver is (fun i => sumOver is (fun j => sumOver is (fun k => if tripleCode i j k=c then 2*tri p (ys i) (ys j) (ys k) else 0))) := by
  have h := funext (tri_signed_expand p ys is)
  rw [h,walsh_sumOver]
  apply sumOver_congr; intro i hi
  rw [walsh_sumOver]
  apply sumOver_congr; intro j hj
  rw [walsh_sumOver]
  apply sumOver_congr; intro k hk
  exact walsh_char _ _ _

theorem walsh_lin (p : Poly) (ys : Fin 12 → V) (is : List (Fin 12)) (c : C) :
    walsh (fun u => lin p (signedVec ys is u)) c=sumOver is (fun i => if alpha i=c then 3*lin p (ys i) else 0) := by
  rw [funext (lin_signed p ys is),walsh_sumOver]
  apply sumOver_congr; intro i hi
  have h : (fun u => 3*chi (alpha i) u*lin p (ys i))=(fun u => (3*lin p (ys i))*chi (alpha i) u) := by funext u; grind
  rw [h,walsh_char]


-- Ordered expansion and the six permutations of a distinct unordered triple.
abbrev Tr := Fin 12 × Fin 12 × Fin 12

def tc (t : Tr) : C := tripleCode t.1 t.2.1 t.2.2

def contraction (p : Poly) (ys : Fin 12 → V) (t : Tr) : F := tri p (ys t.1) (ys t.2.1) (ys t.2.2)

def orderedTriples : List Tr := idxs.flatMap fun i => idxs.flatMap fun j => idxs.map fun k => (i,j,k)

def distinct (t : Tr) : Bool := t.1 != t.2.1 && t.1 != t.2.2 && t.2.1 != t.2.2

def sortedTriples : List Tr := orderedTriples.filter fun t => t.1 < t.2.1 && t.2.1 < t.2.2

def triplePerms (t : Tr) : List Tr :=
  let (i,j,k) := t
  [(i,j,k),(i,k,j),(j,i,k),(j,k,i),(k,i,j),(k,j,i)]

def trKey (t : Tr) : Nat := t.1.val*144+t.2.1.val*12+t.2.2.val

def trLE (t u : Tr) : Bool := trKey t <= trKey u

-- Prove the index permutation by a symbolic unique sorting of each
-- triple.  No large quadratic-time list-permutation decision is needed.
def sort3 (t : Tr) : Tr :=
  let (i,j,k) := t
  if i≤j then
    if j≤k then (i,j,k) else if i≤k then (i,k,j) else (k,i,j)
  else
    if i≤k then (j,i,k) else if j≤k then (j,k,i) else (k,j,i)

def sorted (t : Tr) : Prop := t.1<t.2.1 ∧ t.2.1<t.2.2

theorem ordered_mem (t : Tr) : t ∈ orderedTriples := by
  rcases t with ⟨i,j,k⟩
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange i,?_⟩
  apply List.mem_flatMap.mpr
  exact ⟨j,List.mem_finRange j,List.mem_map.mpr ⟨k,List.mem_finRange k,rfl⟩⟩

theorem sorted_mem (t : Tr) : t ∈ sortedTriples ↔ sorted t := by
  unfold sortedTriples sorted
  simp [List.mem_filter,ordered_mem]

theorem ordered_nodup : orderedTriples.Nodup := by
  change List.Pairwise (· ≠ ·) (idxs.flatMap fun i => idxs.flatMap fun j => idxs.map fun k => (i,j,k))
  rw [List.pairwise_flatMap]
  constructor
  · intro i hi
    rw [List.pairwise_flatMap]
    constructor
    · intro j hj
      rw [List.pairwise_map]
      exact (List.nodup_finRange 12).imp (fun h he => h (congrArg (fun t : Tr => t.2.2) he))
    · apply (List.nodup_finRange 12).imp
      intro j j' h t ht u hu he
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp ht
      obtain ⟨k',hk',rfl⟩ := List.mem_map.mp hu
      exact h (congrArg (fun t : Tr => t.2.1) he)
  · apply (List.nodup_finRange 12).imp
    intro i i' h t ht u hu he
    obtain ⟨j,hj,ht⟩ := List.mem_flatMap.mp ht
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp ht
    obtain ⟨j',hj',hu⟩ := List.mem_flatMap.mp hu
    obtain ⟨k',hk',rfl⟩ := List.mem_map.mp hu
    exact h (congrArg (fun t : Tr => t.1) he)

theorem sorted_nodup : sortedTriples.Nodup := ordered_nodup.filter _

theorem sort3_correct (t : Tr) (h : distinct t=true) : sorted (sort3 t) ∧ t ∈ triplePerms (sort3 t) := by
  rcases t with ⟨i,j,k⟩
  simp only [distinct,Bool.and_eq_true,beq_eq_false_iff_ne] at h
  have hi : i≠j := by simpa using h.1.1
  have hj : i≠k := by simpa using h.1.2
  have hk : j≠k := by simpa using h.2
  simp only [sort3]
  split <;> rename_i h1 <;> split <;> rename_i h2
  · simp [sorted,triplePerms]; omega
  · split <;> rename_i h3 <;> simp [sorted,triplePerms] <;> omega
  · simp [sorted,triplePerms]; omega
  · split <;> rename_i h3 <;> simp [sorted,triplePerms] <;> omega

theorem sorted_perms (t : Tr) (h : sorted t) : (triplePerms t).Nodup ∧ ∀ u ∈ triplePerms t, distinct u=true ∧ sort3 u=t := by
  rcases t with ⟨i,j,k⟩
  have hij : i<j := h.1
  have hjk : j<k := h.2
  have hik : i<k := by omega
  have hij' : i≠j := by omega
  have hik' : i≠k := by omega
  have hjk' : j≠k := by omega
  have hji' : j≠i := Ne.symm hij'
  have hki' : k≠i := Ne.symm hik'
  have hkj' : k≠j := Ne.symm hjk'
  have hijle : i≤j := by omega
  have hikle : i≤k := by omega
  have hjkle : j≤k := by omega
  have hji : ¬ j≤i := by omega
  have hki : ¬ k≤i := by omega
  have hkj : ¬ k≤j := by omega
  constructor
  · simp [triplePerms,List.nodup_cons,hij',hik',hjk',hji',hki',hkj']
  · intro u hu
    simp only [triplePerms,List.mem_cons,List.mem_nil_iff,or_false] at hu
    rcases hu with he|he|he|he|he|he <;> subst u <;>
      simp [distinct,sort3,hij',hik',hjk',hji',hki',hkj',hijle,hikle,hjkle,hji,hki,hkj]

theorem permuted_sorted_nodup : (sortedTriples.flatMap triplePerms).Nodup := by
  change List.Pairwise (· ≠ ·) (sortedTriples.flatMap triplePerms)
  rw [List.pairwise_flatMap]
  constructor
  · intro t ht; exact (sorted_perms t ((sorted_mem t).mp ht)).1
  · apply sorted_nodup.imp_of_mem
    intro t u ht hu hne x hx y hy he
    have hs := (sorted_perms t ((sorted_mem t).mp ht)).2 x hx
    have hs' := (sorted_perms u ((sorted_mem u).mp hu)).2 y hy
    rw [he,hs'.2] at hs
    exact hne hs.2.symm

theorem triple_perms_complete : (orderedTriples.filter distinct).Perm (sortedTriples.flatMap triplePerms) := by
  apply (List.perm_ext_iff_of_nodup (ordered_nodup.filter _) permuted_sorted_nodup).mpr
  intro t
  constructor
  · intro ht
    have hd := (List.mem_filter.mp ht).2
    have hs := sort3_correct t hd
    exact List.mem_flatMap.mpr ⟨sort3 t,(sorted_mem _).mpr hs.1,hs.2⟩
  · intro ht
    obtain ⟨u,hu,ht⟩ := List.mem_flatMap.mp ht
    have hd := (sorted_perms u ((sorted_mem u).mp hu)).2 t ht
    exact List.mem_filter.mpr ⟨ordered_mem t,hd.1⟩

theorem sumOver_perm {A : Type} {xs ys : List A} (h : xs.Perm ys) (f : A → F) : sumOver xs f=sumOver ys f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; rw [ih]
  | swap a b xs => simp only [sumOver,List.map_cons,sumF]; grind
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sumOver_filter_drop {A : Type} (xs : List A) (b : A → Bool) (f : A → F)
    (h : ∀ a ∈ xs, b a=false → f a=0) : sumOver xs f=sumOver (xs.filter b) f := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    by_cases hb : b a=true
    · simp only [List.filter_cons,hb,ite_true,sumOver,List.map_cons,sumF] at ht ⊢
      rw [ht]
    · have hbf : b a=false := by cases he : b a <;> simp_all
      have hz := h a List.mem_cons_self hbf
      simp only [List.filter_cons,hbf,ite_false,sumOver,List.map_cons,sumF,hz,Fin.zero_add] at ht ⊢
      exact ht

theorem sumOver_filter_ite {A : Type} (xs : List A) (b : A → Bool) (f : A → F) :
    sumOver xs (fun a => if b a then f a else 0)=sumOver (xs.filter b) f := by
  rw [sumOver_filter_drop xs b _ (fun a ha hb => by simp [hb])]
  apply sumOver_congr
  intro a ha
  have hb := (List.mem_filter.mp ha).2
  simp [hb]

theorem repeated_code (t : Tr) (h : distinct t=false) : ∃ i : Fin 12, tc t=alpha i := by
  rcases t with ⟨i,j,k⟩
  by_cases hij : i=j
  · subst j; exact ⟨k,by simp [tc,tripleCode]⟩
  · by_cases hik : i=k
    · subst k; refine ⟨j,?_⟩; simp only [tc,tripleCode]; rw [BitVec.xor_comm (alpha i) (alpha j),BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
    · by_cases hjk : j=k
      · subst k; refine ⟨i,?_⟩; simp [tc,tripleCode,BitVec.xor_assoc]
      · exfalso; simp [distinct,hij,hik,hjk] at h

theorem code_swap12 (i j k : Fin 12) : tripleCode i j k=tripleCode j i k := by
  simp only [tripleCode]; rw [BitVec.xor_comm (alpha i) (alpha j)]

theorem code_swap23 (i j k : Fin 12) : tripleCode i j k=tripleCode i k j := by
  simp only [tripleCode,BitVec.xor_assoc]; rw [BitVec.xor_comm (alpha j) (alpha k)]

def weighted (p : Poly) (ys : Fin 12 → V) (c : C) (t : Tr) : F :=
  if tc t=c then 2*contraction p ys t else 0

theorem weighted_swap12 (p : Poly) (ys : Fin 12 → V) (c : C) (i j k : Fin 12) :
    weighted p ys c (i,j,k)=weighted p ys c (j,i,k) := by
  change (if tripleCode i j k=c then 2*tri p (ys i) (ys j) (ys k) else 0) = (if tripleCode j i k=c then 2*tri p (ys j) (ys i) (ys k) else 0)
  rw [code_swap12 i j k,tri_swap12 p (ys i) (ys j) (ys k)]

theorem weighted_swap23 (p : Poly) (ys : Fin 12 → V) (c : C) (i j k : Fin 12) :
    weighted p ys c (i,j,k)=weighted p ys c (i,k,j) := by
  change (if tripleCode i j k=c then 2*tri p (ys i) (ys j) (ys k) else 0) = (if tripleCode i k j=c then 2*tri p (ys i) (ys k) (ys j) else 0)
  rw [code_swap23 i j k,tri_swap23 p (ys i) (ys j) (ys k)]

theorem sum_triplePerms (p : Poly) (ys : Fin 12 → V) (c : C) (t : Tr) :
    sumOver (triplePerms t) (weighted p ys c)=weighted p ys c t := by
  rcases t with ⟨i,j,k⟩
  have h1 := weighted_swap23 p ys c i j k
  have h2 := weighted_swap12 p ys c i j k
  have h3 := weighted_swap23 p ys c j i k
  have h4 := weighted_swap12 p ys c i k j
  have h5 := weighted_swap23 p ys c k i j
  simp only [sumOver,triplePerms,List.map_cons,List.map_nil,sumF]
  rw [← h5,← h4,← h3,← h2,← h1]
  grind

theorem ordered_walsh (p : Poly) (ys : Fin 12 → V) (c : C) :
    walsh (fun u => tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u)) c = sumOver orderedTriples (weighted p ys c) := by
  rw [walsh_tri]
  unfold orderedTriples
  rw [sumOver_flatMap]
  apply sumOver_congr; intro i hi
  rw [sumOver_flatMap]
  apply sumOver_congr; intro j hj
  simp only [sumOver,List.map_map,Function.comp_def,weighted,tc,contraction]
  rfl

theorem cubic_class_equation (p : Poly) (ys : Fin 12 → V)
    (h : ∀ u, tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u) + lin p (signedVec ys idxs u)=target u)
    (c : C) (hc : chi c 255 = -1) (hs : ∀ i : Fin 12, alpha i≠c) :
    sumOver (sortedTriples.filter (fun t => tc t==c)) (contraction p ys)=1 := by
  have he := congrArg (fun f => walsh f c) (funext h)
  change walsh (fun u => tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u)+lin p (signedVec ys idxs u)) c = walsh target c at he
  rw [walsh_add,ordered_walsh,walsh_lin] at he
  have hz : sumOver idxs (fun i => if alpha i=c then 3*lin p (ys i) else 0)=0 := by
    apply sumOver_allZero; intro i hi; exact ite_eq_right (hs i)
  rw [hz] at he
  have ht : walsh target c=2 := by unfold walsh; rw [target_walsh,hc]; decide
  rw [ht] at he
  have hd : sumOver orderedTriples (weighted p ys c)=sumOver (orderedTriples.filter distinct) (weighted p ys c) := by
    apply sumOver_filter_drop
    intro t ht hb
    obtain ⟨i,hi⟩ := repeated_code t hb
    simp [weighted,hi,hs i]
  rw [hd,sumOver_perm triple_perms_complete,sumOver_flatMap] at he
  have hperm : sumOver sortedTriples (fun t => sumOver (triplePerms t) (weighted p ys c))=sumOver sortedTriples (weighted p ys c) := by
    apply sumOver_congr; intro t ht; exact sum_triplePerms p ys c t
  rw [hperm] at he
  have hfactor : sumOver sortedTriples (weighted p ys c)=2*sumOver (sortedTriples.filter (fun t => tc t==c)) (contraction p ys) := by
    have h' : weighted p ys c = (fun t => if tc t==c then 2*contraction p ys t else 0) := by
      funext t; simp [weighted]
    rw [h',sumOver_filter_ite,sumOver_mul]
  rw [hfactor] at he
  grind

-- Every actual distinct triple has an odd character class disjoint from
-- all linear characters.  This verifies the hypotheses of the symbolic
-- extraction uniformly over the 220 triples (116 distinct classes).
theorem all_triple_chars_aux : ∀ a b c : Fin 12, distinct (a,b,c)=true → chi (tc (a,b,c)) 255 = -1 ∧ ∀ i : Fin 12, alpha i≠tc (a,b,c) := by decide

theorem all_triple_chars (t : Tr) (h : distinct t=true) : chi (tc t) 255 = -1 ∧ ∀ i : Fin 12, alpha i≠tc t := all_triple_chars_aux t.1 t.2.1 t.2.2 h

theorem all_cubic_class_equations (p : Poly) (ys : Fin 12 → V)
    (h : ∀ u, tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u) + lin p (signedVec ys idxs u)=target u)
    (t : Tr) (ht : distinct t=true) :
    sumOver (sortedTriples.filter (fun s => tc s==tc t)) (contraction p ys)=1 :=
  cubic_class_equation p ys h (tc t) (all_triple_chars t ht).1 (all_triple_chars t ht).2

#print axioms char_orthogonality
#print axioms target_walsh
#print axioms tri_signed_expand
#print axioms walsh_tri
#print axioms walsh_lin
#print axioms triple_perms_complete
#print axioms cubic_class_equation
#print axioms all_cubic_class_equations
end DavenportCharacter117
