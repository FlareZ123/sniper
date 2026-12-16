import Std

/-! Independent all-order arithmetic core for the He--Zhu maximum and second
maximum.  Graph-to-block-tree and effective-resistance bridges are proved in
prose.  Here the actual arbitrary finite block word is evaluated, not a
finite enumeration.  Scores are 3F, where R* = constant + 4F. -/
namespace CactusGap8
inductive Block where
  | B | T
  deriving DecidableEq, Repr
open Block

def mass : Block → Int
  | B => 1 | T => 3
def weight : Block → Int
  | B => 3 | T => 2

def bCount : List Block → Nat
  | [] => 0
  | B::xs => 1 + bCount xs
  | T::xs => bCount xs
def tCount : List Block → Nat
  | [] => 0
  | B::xs => tCount xs
  | T::xs => 1 + tCount xs

def totalMass : List Block → Int
  | [] => 0
  | x::xs => mass x + totalMass xs

def cubeMass : List Block → Int
  | [] => 0
  | x::xs => mass x ^ 3 + cubeMass xs

def score (m s : Int) : List Block → Int
  | [] => 0
  | x::xs => weight x * s * (m-s-mass x) + score m (s+mass x) xs

def massMom (m s : Int) : List Block → Int
  | [] => 0
  | x::xs => mass x * (2*s+mass x-m)^2 + massMom m (s+mass x) xs

def weightedMom (m s : Int) : List Block → Int
  | [] => 0
  | x::xs => weight x * (2*s+mass x-m)^2 + weightedMom m (s+mass x) xs

def bridgeMom (m s : Int) : List Block → Int
  | [] => 0
  | B::xs => (2*s+1-m)^2 + bridgeMom m (s+1) xs
  | T::xs => bridgeMom m (s+3) xs

def constTerm (m : Int) : List Block → Int
  | [] => 0
  | x::xs => weight x * (m-mass x)^2 + constTerm m xs

theorem totalMass_counts (w : List Block) : totalMass w = (bCount w : Int) + 3*(tCount w : Int) := by
  induction w with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [totalMass,bCount,tCount,mass,ih,Int.natCast_add] <;> omega

theorem cubeMass_counts (w : List Block) : cubeMass w = (bCount w : Int) + 27*(tCount w : Int) := by
  induction w with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [cubeMass,bCount,tCount,mass,ih,Int.natCast_add] <;> omega

theorem const_counts (m : Int) (w : List Block) : constTerm m w = 3*(bCount w : Int)*(m-1)^2+2*(tCount w : Int)*(m-3)^2 := by
  induction w with
  | nil => simp [constTerm,bCount,tCount]
  | cons x xs ih => cases x <;> simp [constTerm,bCount,tCount,mass,weight,ih,Int.natCast_add] <;> grind

theorem score_moment (m s : Int) (w : List Block) : 4*score m s w + weightedMom m s w = constTerm m w := by
  induction w generalizing s with
  | nil => simp [score,weightedMom,constTerm]
  | cons x xs ih => simp only [score,weightedMom,constTerm]; have h := ih (s+mass x); grind

theorem weighted_split (m s : Int) (w : List Block) : 3*weightedMom m s w = 2*massMom m s w+7*bridgeMom m s w := by
  induction w generalizing s with
  | nil => simp [weightedMom,massMom,bridgeMom]
  | cons x xs ih => cases x <;> simp only [weightedMom,massMom,bridgeMom,mass,weight] <;> first | have h := ih (s+1); grind | have h := ih (s+3); grind

theorem moment_telescopes (m s : Int) (w : List Block) :
    6*massMom m s w + 2*cubeMass w = (2*(s+totalMass w)-m)^3-(2*s-m)^3 := by
  induction w generalizing s with
  | nil => simp [massMom,cubeMass,totalMass]
  | cons x xs ih => simp only [massMom,cubeMass,totalMass]; have h := ih (s+mass x); grind

theorem score_diff (w v : List Block) (hb : bCount w = bCount v) (ht : tCount w = tCount v) (m : Int) :
    12*(score m 0 v-score m 0 w) = 7*(bridgeMom m 0 w-bridgeMom m 0 v) := by
  have hm : totalMass w = totalMass v := by rw [totalMass_counts,totalMass_counts,hb,ht]
  have hc : cubeMass w = cubeMass v := by rw [cubeMass_counts,cubeMass_counts,hb,ht]
  have hconst : constTerm m w = constTerm m v := by rw [const_counts,const_counts,hb,ht]
  have h1 := moment_telescopes m 0 w
  have h2 := moment_telescopes m 0 v
  have h3 := score_moment m 0 w
  have h4 := score_moment m 0 v
  have h5 := weighted_split m 0 w
  have h6 := weighted_split m 0 v
  rw [hm,hc] at h1
  rw [hconst] at h3
  omega

-- The bridge-position vector, measured from the integer k at the left of the
-- balanced word.  Every word is encoded without loss by this list and tCount.
def offsets (b : Int) : List Block → List Int
  | [] => []
  | B::xs => b :: offsets b xs
  | T::xs => offsets (b+1) xs

theorem offsets_length (b : Int) (w : List Block) : (offsets b w).length = bCount w := by
  induction w generalizing b with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [offsets,bCount,ih,Nat.add_comm]

theorem offsets_ge (b : Int) (w : List Block) (x : Int) (h : x ∈ offsets b w) : b ≤ x := by
  induction w generalizing b with
  | nil => simp [offsets] at h
  | cons c cs ih =>
    cases c with
    | B => simp [offsets] at h; rcases h with rfl | h; exact Int.le_refl _; exact ih b h
    | T => simp [offsets] at h; have h' := ih (b+1) h; omega

theorem offsets_sorted (b : Int) (w : List Block) : List.Pairwise (· ≤ ·) (offsets b w) := by
  induction w generalizing b with
  | nil => simp [offsets]
  | cons c cs ih =>
    cases c with
    | B => simp only [offsets,List.pairwise_cons]; exact ⟨fun x hx => offsets_ge b cs x hx, ih b⟩
    | T => exact ih (b+1)

def seqMom (e eps j : Int) : List Int → Int
  | [] => 0
  | x::xs => (6*x+2*j-e-1-3*eps)^2 + seqMom e eps (j+1) xs

def zeroMom (e eps j : Int) : Nat → Int
  | 0 => 0
  | n+1 => (2*j-e-1-3*eps)^2 + zeroMom e eps (j+1) n

def quad (eps : Int) : List Int → Int
  | [] => 0
  | x::xs => x*(x-eps) + quad eps xs

def lin (e j : Int) : List Int → Int
  | [] => 0
  | x::xs => x*(2*j-e-1)+lin e (j+1) xs

def sumDiff (x : Int) : List Int → Int
  | [] => 0
  | y::ys => y-x+sumDiff x ys

def spread : List Int → Int
  | [] => 0
  | x::xs => sumDiff x xs + spread xs

theorem bridge_seq (m s b e eps j : Int) (w : List Block)
    (h : 2*s-m = 6*b+2*j-e-2-3*eps) : bridgeMom m s w = seqMom e eps j (offsets b w) := by
  induction w generalizing s b j with
  | nil => rfl
  | cons c cs ih =>
    cases c with
    | B => simp only [bridgeMom,offsets,seqMom]; have h' := ih (s+1) b (j+1) (by omega); grind
    | T => simp only [bridgeMom,offsets]; exact ih (s+3) (b+1) j (by omega)

theorem seq_diff (e eps j : Int) (xs : List Int) :
    seqMom e eps j xs-zeroMom e eps j xs.length = 36*quad eps xs+12*lin e j xs := by
  induction xs generalizing j with
  | nil => simp [seqMom,zeroMom,quad,lin]
  | cons x xs ih => simp only [seqMom,zeroMom,quad,lin,List.length_cons]; have h := ih (j+1); grind

theorem sumDiff_sum (x : Int) (xs : List Int) : sumDiff x xs = xs.sum - (xs.length : Int)*x := by
  induction xs with
  | nil => simp [sumDiff]
  | cons y ys ih => simp only [sumDiff,List.sum_cons,List.length_cons,Int.natCast_add,ih]; grind

theorem lin_shift (e j a : Int) (xs : List Int) : lin (e+a) j xs = lin e j xs - a*xs.sum := by
  induction xs generalizing j with
  | nil => simp [lin]
  | cons x xs ih => simp only [lin,List.sum_cons]; have h := ih (j+1); grind

theorem lin_jshift (e j a : Int) (xs : List Int) : lin e (j+a) xs = lin e j xs + 2*a*xs.sum := by
  induction xs generalizing j with
  | nil => simp [lin]
  | cons x xs ih => simp only [lin,List.sum_cons]; have h := ih (j+1); grind

theorem lin_spread (xs : List Int) : lin (xs.length : Int) 1 xs = spread xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [lin,spread,List.length_cons,Int.natCast_add,sumDiff_sum]
    have h1 := lin_shift (xs.length : Int) 2 1 xs
    have h2 := lin_jshift (xs.length : Int) 1 1 xs
    grind

theorem quad_nonneg (eps : Int) (h : eps = 0 ∨ eps = 1) (xs : List Int) : 0 ≤ quad eps xs := by
  have scalar (x : Int) : 0 ≤ x*(x-eps) := by
    rcases h with rfl | rfl <;> (by_cases hx : 0 ≤ x <;> first | exact Int.mul_nonneg (by omega) (by omega) | exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega) | by_cases hx' : x = 0 <;> first | simp [hx'] | exact Int.mul_nonneg (by omega) (by omega))
  induction xs with
  | nil => simp [quad]
  | cons x xs ih => simp only [quad]; have h := scalar x; omega

theorem sumDiff_nonneg (x : Int) (xs : List Int) (h : ∀ y ∈ xs, x ≤ y) : 0 ≤ sumDiff x xs := by
  induction xs with
  | nil => simp [sumDiff]
  | cons y ys ih => simp only [sumDiff]; have h1 := h y (by simp); have h2 := ih (fun z hz => h z (by simp [hz])); omega

theorem spread_nonneg (xs : List Int) (h : List.Pairwise (· ≤ ·) xs) : 0 ≤ spread xs := by
  induction xs with
  | nil => simp [spread]
  | cons x xs ih =>
    rw [List.pairwise_cons] at h
    simp only [spread]
    have h1 := sumDiff_nonneg x xs h.1
    have h2 := ih h.2
    omega


-- A nonconstant nondecreasing integer vector has at least length-1 total
-- pair spread. This checks an all-order lower bound, not a bounded census.
def Uniform (xs : List Int) : Prop := ∀ x ∈ xs, ∀ y ∈ xs, x=y

theorem sumDiff_uniform (x y : Int) (xs : List Int) (h : ∀ z ∈ xs, z=y) :
    sumDiff x xs = (xs.length:Int)*(y-x) := by
  induction xs with
  | nil => simp [sumDiff]
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [sumDiff,List.length_cons,Int.natCast_add,hz,ht]
    grind

theorem sumDiff_positive (x : Int) (xs : List Int) (h : ∀ y ∈ xs, x ≤ y)
    (hp : ∃ y ∈ xs, x < y) : 1 ≤ sumDiff x xs := by
  induction xs with
  | nil => simp at hp
  | cons y ys ih =>
    have h1 := h y (by simp)
    have ht : ∀ z ∈ ys, x ≤ z := fun z hz => h z (by simp [hz])
    obtain ⟨z,hz,hxz⟩ := hp
    simp only [List.mem_cons] at hz
    simp only [sumDiff]
    rcases hz with rfl | hz
    · have h2 := sumDiff_nonneg x ys ht; omega
    · have h2 := ih ht ⟨z,hz,hxz⟩; omega

theorem spread_uniform (xs : List Int) (h : Uniform xs) : spread xs=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have h1 : ∀ y ∈ xs, y=x := fun y hy => h y (by simp [hy]) x (by simp)
    have h2 : Uniform xs := fun y hy z hz => h y (by simp [hy]) z (by simp [hz])
    simp only [spread,sumDiff_uniform x x xs h1,ih h2]
    grind

theorem spread_nonuniform (xs : List Int) (hs : List.Pairwise (· ≤ ·) xs)
    (hu : ¬ Uniform xs) : (xs.length:Int)-1 ≤ spread xs := by
  induction xs with
  | nil => exact False.elim (hu (by simp [Uniform]))
  | cons x xs ih =>
    rw [List.pairwise_cons] at hs
    have hp : ∃ y ∈ xs, x < y := by
      apply Classical.byContradiction; intro hn
      have hall : ∀ y ∈ x::xs, y=x := by
        intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with h | h
        · exact h
        · have h1 := hs.1 y h
          apply Classical.byContradiction; intro hh
          exact hn ⟨y,h,by omega⟩
      exact hu (fun a ha b hb => (hall a ha).trans (hall b hb).symm)
    by_cases hU : Uniform xs
    · obtain ⟨y,hy,hxy⟩ := hp
      have hAll : ∀ z ∈ xs, z=y := fun z hz => hU z hz y hy
      have hD := sumDiff_uniform x y xs hAll
      have hS := spread_uniform xs hU
      have hN : 0 ≤ (xs.length:Int) := by omega
      have hM : 0 ≤ (xs.length:Int)*(y-x-1) := Int.mul_nonneg hN (by omega)
      simp only [spread,List.length_cons,Int.natCast_add,Int.natCast_one,hD,hS]
      grind
    · have h1 := ih hs.2 hU
      have h2 := sumDiff_positive x xs hs.1 hp
      simp only [spread,List.length_cons,Int.natCast_add,Int.natCast_one]
      omega

theorem quad_uniform (eps y : Int) (xs : List Int) (h : ∀ z ∈ xs, z=y) :
    quad eps xs=(xs.length:Int)*(y*(y-eps)) := by
  induction xs with
  | nil => simp [quad]
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [quad,List.length_cons,Int.natCast_add,hz,ht]
    grind

theorem quad_even_pos (xs : List Int) (h : ∃ x ∈ xs, x≠0) : 1 ≤ quad 0 xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    have hq := quad_nonneg 0 (Or.inl rfl) xs
    obtain ⟨y,hy,hy0⟩ := h
    simp only [List.mem_cons] at hy
    simp only [quad]
    rcases hy with rfl | hy
    · have h1 : 1 ≤ y*(y-0) := by
        by_cases h : 0 < y
        · have hh := Int.mul_pos h (by omega : 0 < y-0); omega
        · have hh := Int.mul_pos (by omega : 0 < -y) (by omega : 0 < -(y-0)); grind
      omega
    · have h1 := ih ⟨y,hy,hy0⟩
      have h2 := quad_nonneg 0 (Or.inl rfl) [x]
      simp [quad] at h2
      simp only [Int.sub_zero] at *
      omega

theorem odd_scalar_pos (x : Int) (h0 : x≠0) (h1 : x≠1) : 2 ≤ x*(x-1) := by
  by_cases hp : 2 ≤ x
  · have hh : 0 ≤ (x-2)*(x+1) := Int.mul_nonneg (by omega) (by omega); grind
  · have hh : 0 ≤ (-x-1)*(2-x) := Int.mul_nonneg (by omega) (by omega); grind

def gapUnit (eps : Int) (xs : List Int) : Int := 3*quad eps xs+spread xs

theorem even_second_lower (xs : List Int) (hs : List.Pairwise (· ≤ ·) xs)
    (h : 0 < gapUnit 0 xs) : (xs.length:Int)+2 ≤ gapUnit 0 xs := by
  cases xs with
  | nil => simp [gapUnit,quad,spread] at h
  | cons x xs =>
    by_cases hu : Uniform (x::xs)
    · have hAll : ∀ y ∈ x::xs, y=x := fun y hy => hu y hy x (by simp)
      have hQ := quad_uniform 0 x (x::xs) hAll
      have hS := spread_uniform (x::xs) hu
      have hx : x≠0 := by intro hx; unfold gapUnit at h; rw [hQ,hS,hx] at h; simp at h
      have hScalar := quad_even_pos [x] ⟨x,by simp,hx⟩
      simp [quad] at hScalar
      have hN : 1 ≤ ((x::xs).length:Int) := by simp; omega
      have hM := Int.mul_nonneg (by omega : 0 ≤ ((x::xs).length:Int)) (by omega : 0 ≤ x*x-1)
      simp only [gapUnit,hQ,hS,Int.sub_zero]
      grind
    · have hS := spread_nonuniform (x::xs) hs hu
      have hx : ∃ y ∈ x::xs, y≠0 := by
        apply Classical.byContradiction; intro hn
        have hAll : ∀ y ∈ x::xs, y=0 := by intro y hy; apply Classical.byContradiction; intro h; exact hn ⟨y,hy,h⟩
        exact hu (fun y hy z hz => (hAll y hy).trans (hAll z hz).symm)
      have hQ := quad_even_pos (x::xs) hx
      simp only [gapUnit]
      omega

theorem odd_second_lower (xs : List Int) (hs : List.Pairwise (· ≤ ·) xs)
    (h : 0 < gapUnit 1 xs) : (xs.length:Int)-1 ≤ gapUnit 1 xs := by
  cases xs with
  | nil => simp [gapUnit,quad,spread] at h
  | cons x xs =>
    by_cases hu : Uniform (x::xs)
    · have hAll : ∀ y ∈ x::xs, y=x := fun y hy => hu y hy x (by simp)
      have hQ := quad_uniform 1 x (x::xs) hAll
      have hS := spread_uniform (x::xs) hu
      have h0 : x≠0 := by intro hx; unfold gapUnit at h; rw [hQ,hS,hx] at h; simp at h
      have h1 : x≠1 := by intro hx; unfold gapUnit at h; rw [hQ,hS,hx] at h; simp at h
      have hScalar := odd_scalar_pos x h0 h1
      have hM := Int.mul_nonneg (by omega : 0 ≤ ((x::xs).length:Int)) (by omega : 0 ≤ x*(x-1)-2)
      simp only [gapUnit,hQ,hS]
      grind
    · have hS := spread_nonuniform (x::xs) hs hu
      have hQ := quad_nonneg 1 (Or.inr rfl) (x::xs)
      simp only [gapUnit]
      omega

theorem odd_single_lower (x : Int) (h : 0 < gapUnit 1 [x]) : 6 ≤ gapUnit 1 [x] := by
  have h0 : x≠0 := by intro hx; simp [gapUnit,quad,spread,sumDiff,hx] at h
  have h1 : x≠1 := by intro hx; simp [gapUnit,quad,spread,sumDiff,hx] at h
  have hS := odd_scalar_pos x h0 h1
  simp [gapUnit,quad,spread,sumDiff]
  omega

theorem sharp_offsets (n : Nat) :
    gapUnit 0 (List.replicate n 0 ++ [1])=(n:Int)+3 ∧
    gapUnit 1 (List.replicate n 0 ++ [1])=(n:Int) := by
  have hs : ∀ n : Nat, sumDiff 0 (List.replicate n 0 ++ [1])=1 := by
    intro n; induction n with
    | zero => decide
    | succ n ih => simp [List.replicate_succ,sumDiff,ih]
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [List.replicate_succ,List.cons_append,gapUnit,quad,spread,hs,Int.natCast_add,Int.natCast_one] at *
    grind

-- Counts and the exact bridge offsets of the balanced word.
theorem bCount_append (u v : List Block) : bCount (u++v) = bCount u+bCount v := by
  induction u with
  | nil => simp [bCount]
  | cons c cs ih => cases c <;> simp [bCount,ih,Nat.add_assoc]
theorem tCount_append (u v : List Block) : tCount (u++v) = tCount u+tCount v := by
  induction u with
  | nil => simp [tCount]
  | cons c cs ih => cases c <;> simp [tCount,ih,Nat.add_assoc]
theorem counts_replicate (n : Nat) :
    bCount (List.replicate n B)=n ∧ tCount (List.replicate n B)=0 ∧
    bCount (List.replicate n T)=0 ∧ tCount (List.replicate n T)=n := by
  induction n with
  | zero => decide
  | succ n ih => simp [List.replicate_succ,bCount,tCount,ih,Nat.add_comm]

def balanced (k e l : Nat) : List Block := List.replicate k T ++ List.replicate e B ++ List.replicate l T

theorem balanced_counts (k e l : Nat) : bCount (balanced k e l) = e ∧ tCount (balanced k e l)=k+l := by
  simp [balanced,bCount_append,tCount_append,counts_replicate]

theorem offsets_prefixT (b : Int) (k : Nat) (xs : List Block) : offsets b (List.replicate k T ++ xs)=offsets (b+(k:Int)) xs := by
  induction k generalizing b with
  | zero => simp
  | succ k ih => simp only [List.replicate_succ,List.cons_append,offsets,ih,Int.natCast_add,Int.natCast_one]; congr 1; omega

theorem offsets_prefixB (b : Int) (e : Nat) (xs : List Block) : offsets b (List.replicate e B ++ xs)=List.replicate e b++offsets b xs := by
  induction e with
  | zero => simp
  | succ e ih => simp [List.replicate_succ,offsets,ih]

theorem balanced_offsets (k e l : Nat) : offsets (-(k:Int)) (balanced k e l) = List.replicate e 0 := by
  unfold balanced
  rw [List.append_assoc,offsets_prefixT,show -(k:Int)+(k:Int)=0 by omega,offsets_prefixB]
  have h : offsets 0 (List.replicate l T) = [] := by
    have hl := offsets_length 0 (List.replicate l T)
    rw [(counts_replicate l).2.2.1] at hl
    exact List.length_eq_zero_iff.mp hl
  simp [h]

theorem seq_zero (e eps j : Int) (n : Nat) : seqMom e eps j (List.replicate n 0)=zeroMom e eps j n := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,seqMom,zeroMom,ih]

theorem actual_word_gap (w : List Block) (k e l : Nat)
    (hb : bCount w = e) (ht : tCount w = k+l) :
    let eps : Int := (l:Int)-(k:Int)
    let m : Int := (e:Int)+3*((k:Int)+(l:Int))
    let xs := offsets (-(k:Int)) w
    score m 0 (balanced k e l)-score m 0 w = 21*quad eps xs+7*spread xs := by
  dsimp
  let eps : Int := (l:Int)-(k:Int)
  let m : Int := (e:Int)+3*((k:Int)+(l:Int))
  let xs := offsets (-(k:Int)) w
  have hcounts := balanced_counts k e l
  have hd := score_diff w (balanced k e l) (hb.trans hcounts.1.symm) (ht.trans hcounts.2.symm) m
  have hseq := bridge_seq m 0 (-(k:Int)) (e:Int) eps 1 w (by dsimp [m,eps]; omega)
  have hbase := bridge_seq m 0 (-(k:Int)) (e:Int) eps 1 (balanced k e l) (by dsimp [m,eps]; omega)
  rw [balanced_offsets,seq_zero] at hbase
  have hlen : xs.length = e := by dsimp [xs]; rw [offsets_length,hb]
  have hq := seq_diff (e:Int) eps 1 xs
  have hs := lin_spread xs
  rw [hlen] at hq hs
  rw [hseq,hbase] at hd
  change 12*(score m 0 (balanced k e l)-score m 0 w) = 7*(seqMom (e:Int) eps 1 xs-zeroMom (e:Int) eps 1 e) at hd
  change score m 0 (balanced k e l)-score m 0 w = 21*quad eps xs+7*spread xs
  omega

theorem actual_word_max (w : List Block) (k e l : Nat)
    (hb : bCount w = e) (ht : tCount w = k+l) (hl : l=k ∨ l=k+1) :
    let m : Int := (e:Int)+3*((k:Int)+(l:Int))
    score m 0 w ≤ score m 0 (balanced k e l) := by
  dsimp
  have h := actual_word_gap w k e l hb ht
  dsimp at h
  have hp : (l:Int)-(k:Int)=0 ∨ (l:Int)-(k:Int)=1 := by rcases hl with h|h <;> simp [h,Int.natCast_add] <;> omega
  have hq := quad_nonneg ((l:Int)-(k:Int)) hp (offsets (-(k:Int)) w)
  have hs := spread_nonneg (offsets (-(k:Int)) w) (offsets_sorted (-(k:Int)) w)
  omega

-- Independent scalar proof obligations of the graph reductions. Length and
-- gain are scaled by 3. Each theorem has arbitrary integer parameters.
theorem branch_bound (a b c : Int) (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    24*(a+b+c-6) ≤ 8*c*(a+b-3) := by
  have h : 0 ≤ (c-3)*(a+b-6) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem branch_equality (a b c : Int) (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    (h : 3*(a+b+c-6)=c*(a+b-3)) : c=3 ∨ (a=3 ∧ b=3) := by
  have hz : (c-3)*(a+b-6)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h'|h' <;> omega

theorem long_p1 (e r : Int) (hr : e+2 ≤ r) : 28*(e+2) < 1+28*r := by omega

theorem long_p2 (e r : Int) (he : 2 ≤ e) (hr : e+1 ≤ r) : 28*(e+2) < 26+64*r := by omega

theorem long_pge3 (p : Int) (hp : 3 ≤ p) : 28*(p-1) < p*(p*p+9*p-9) := by
  have h0 : 0 ≤ (p-3)*(p*p+12*p-1) := Int.mul_nonneg (by omega) (by
    have hh : 0 ≤ p*p := Int.mul_nonneg (by omega) (by omega); omega)
  grind

#print axioms score_moment
#print axioms weighted_split
#print axioms moment_telescopes
#print axioms score_diff
#print axioms bridge_seq
#print axioms seq_diff
#print axioms lin_spread
#print axioms quad_nonneg
#print axioms spread_nonneg
#print axioms actual_word_gap
#print axioms actual_word_max
#print axioms spread_nonuniform
#print axioms even_second_lower
#print axioms odd_second_lower
#print axioms odd_single_lower
#print axioms sharp_offsets
#print axioms branch_bound
#print axioms branch_equality
#print axioms long_p1
#print axioms long_p2
#print axioms long_pge3
end CactusGap8
