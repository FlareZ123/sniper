import Std

/-! Independent symbolic certificates for the four affine graceful-prefix
families and exact finite short-tile certificates in Agent101's proof of
Binięda–Dębski–Gutowski–Milewski Conjecture 1.
The affine intervals are verified for every k >= 0 by a generic soundness
lemma, not by testing numerical values of k.  No Mathlib is required.
-/
namespace CorralAffine128

abbrev Aff := Int × Int
abbrev Band := Aff × Aff

def cn (b : Int) : Aff := (0,b)
def aa (a b : Aff) : Aff := (a.1+b.1, a.2+b.2)
def su (a b : Aff) : Aff := (a.1-b.1, a.2-b.2)
def sc (c : Int) (a : Aff) : Aff := (c*a.1,c*a.2)
def ev (k : Nat) (a : Aff) : Int := a.1 * (k : Int) + a.2
def leA (a b : Aff) : Bool := decide (a.1 ≤ b.1 ∧ a.2 ≤ b.2)

theorem ev_cn (k : Nat) (b : Int) : ev k (cn b) = b := by simp [ev,cn]
theorem ev_aa (k : Nat) (a b : Aff) : ev k (aa a b) = ev k a + ev k b := by
  simp [ev,aa,Int.add_mul]; omega
theorem ev_su (k : Nat) (a b : Aff) : ev k (su a b) = ev k a - ev k b := by
  simp [ev,su,Int.sub_mul]; omega
theorem ev_sc (k : Nat) (c : Int) (a : Aff) : ev k (sc c a) = c * ev k a := by
  simp [ev,sc,Int.mul_add,Int.mul_assoc]
theorem leA_sound {a b : Aff} (h : leA a b = true) (k : Nat) : ev k a ≤ ev k b := by
  simp [leA] at h
  have t := Int.mul_le_mul_of_nonneg_right h.1 (Int.natCast_nonneg k)
  unfold ev
  omega

def unit (a : Aff) : Band := (a,a)
def isInside (k : Nat) (x : Int) (b : Band) : Bool := decide (ev k b.1 ≤ x ∧ x ≤ ev k b.2)
def coverage (k : Nat) (x : Int) (bs : List Band) : Nat := bs.countP (isInside k x)

/-- Ordered, gapless, nonempty intervals from `lo` up to but excluding `hi`. -/
def chain (lo hi : Aff) : List Band → Bool
  | [] => lo == hi
  | (a,b)::bs => (lo == a) && leA a b && chain (aa b (cn 1)) hi bs

theorem chain_order (bs : List Band) (lo hi : Aff) (h : chain lo hi bs = true) (k : Nat) :
    ev k lo ≤ ev k hi := by
  induction bs generalizing lo with
  | nil =>
    simp [chain] at h
    subst hi
    exact Int.le_refl _
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [chain] at h
    obtain ⟨⟨he,hab⟩,ht⟩ := h
    subst lo
    have hb := leA_sound hab k
    have hh := ih (aa b (cn 1)) ht
    simp only [ev_aa, ev_cn] at hh
    omega

theorem chain_sound (bs : List Band) (lo hi : Aff) (h : chain lo hi bs = true) (k : Nat) (x : Int) :
    coverage k x bs = if ev k lo ≤ x ∧ x < ev k hi then 1 else 0 := by
  induction bs generalizing lo with
  | nil =>
    simp [chain] at h
    subst hi
    simp [coverage]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [chain] at h
    obtain ⟨⟨he,hab⟩,ht⟩ := h
    subst lo
    have hb := leA_sound hab k
    have hh := ih (aa b (cn 1)) ht
    have he := chain_order ps (aa b (cn 1)) hi ht k
    simp only [ev_aa, ev_cn] at hh he
    unfold coverage at *
    rw [List.countP_cons,hh]
    simp only [isInside, decide_eq_true_eq]
    by_cases h1 : ev k a ≤ x ∧ x ≤ ev k b <;>
      by_cases h2 : ev k b + 1 ≤ x ∧ x < ev k hi <;>
      by_cases h3 : ev k a ≤ x ∧ x < ev k hi <;>
      simp [h1,h2,h3] <;> omega

/-- Sorting only supplies the certificate order; permutation preservation is
proved in Lean and the chain is checked on the actual sorted list. -/
def insertBand (b : Band) : List Band → List Band
  | [] => [b]
  | a::as => if b.1.2 ≤ a.1.2 then b::a::as else a::insertBand b as

def sortBands : List Band → List Band
  | [] => []
  | a::as => insertBand a (sortBands as)

theorem insert_perm (b : Band) (bs : List Band) : (insertBand b bs).Perm (b::bs) := by
  induction bs with
  | nil => rfl
  | cons a as ih =>
    simp only [insertBand]
    split
    · rfl
    · exact (ih.cons a).trans (List.Perm.swap b a as)

theorem sort_perm (bs : List Band) : (sortBands bs).Perm bs := by
  induction bs with
  | nil => rfl
  | cons a as ih =>
    exact (insert_perm a (sortBands as)).trans (ih.cons a)

theorem sorted_sound (bs : List Band) (lo hi : Aff)
    (h : chain lo hi (sortBands bs) = true) (k : Nat) (x : Int) :
    coverage k x bs = if ev k lo ≤ x ∧ x < ev k hi then 1 else 0 := by
  have he := (sort_perm bs).countP_eq (isInside k x)
  have hs := chain_sound (sortBands bs) lo hi h k x
  unfold coverage at *
  exact he.symm.trans hs

structure Piece where
  first : Aff
  last : Aff
  vertices : List Band
  diffs : List Band
  conditions : List Band

def single (v : Aff) : Piece := ⟨v,v,[unit v],[],[]⟩
def outer (q t : Aff) (j : Int) : Piece :=
  ⟨cn j, aa (su (sc 2 q) t) (cn j),
    [(cn 1,t),(aa (su (sc 2 q) t) (cn 1),sc 2 q)],
    [(aa (su (sc 2 q) (sc 2 t)) (cn 1),su (sc 2 q) (cn 1))],
    [(cn j,t),(t,q)]⟩
def zig (l u r : Aff) : Piece :=
  ⟨l, aa (su u r) (cn 1),
    [(l,su (aa l r) (cn 1)),(aa (su u r) (cn 1),u)],
    [(aa (su (su u l) (sc 2 r)) (cn 2),su u l)],
    [(cn 1,r),(su (sc 2 r) (cn 1),su u l)]⟩

/-- The order check certifies that a symbolic join has a fixed sign for every
nonnegative parameter, so its affine difference represents its absolute
integer difference without an unchecked branch. -/
def join (x y : Aff) : Aff := if leA x y then su y x else su x y
def joinOK (x y : Aff) : Bool := leA x y || leA y x

theorem join_sound (x y : Aff) (h : joinOK x y = true) (k : Nat) :
    ev k (join x y) = if ev k x ≤ ev k y then ev k y - ev k x else ev k x - ev k y := by
  simp [joinOK] at h
  unfold join
  split
  next hx =>
    have he := leA_sound hx k
    simp [ev_su,he]
  next hx =>
    have hy : leA y x = true := h.resolve_left hx
    have he := leA_sound hy k
    rw [ev_su]
    split <;> omega

def joinBands : List Piece → List Band
  | a::b::ps => unit (join a.last b.first) :: joinBands (b::ps)
  | _ => []
def joinsOK : List Piece → Bool
  | a::b::ps => joinOK a.last b.first && joinsOK (b::ps)
  | _ => true

def verts (ps : List Piece) : List Band := ps.flatMap Piece.vertices
def diffs (ps : List Piece) : List Band := ps.flatMap Piece.diffs ++ joinBands ps
def conditions (ps : List Piece) : List Band := ps.flatMap Piece.conditions

def prefixOK (q B : Aff) (ps : List Piece) : Bool :=
  match ps with
  | p₁::p₂::p₃::_ => (p₁.first == aa q B) && (p₂.first == B) && (p₃.first == aa q (cn 1)) &&
      leA (cn 2) B && leA (aa B (cn 1)) q
  | _ => false

def certify (q B : Aff) (ps : List Piece) : Bool :=
  (conditions ps).all (fun (a,b) => leA a b) && joinsOK ps &&
  prefixOK q B ps &&
  chain (cn 1) (aa (sc 2 q) (cn 1)) (sortBands (verts ps)) &&
  chain (cn 1) (sc 2 q) (sortBands (diffs ps))

/-- Soundness of the symbolic coverage check, uniformly in the parameter. -/
theorem certify_sound (q B : Aff) (ps : List Piece) (h : certify q B ps = true) :
    (∀ k x, coverage k x (verts ps) = if 1 ≤ x ∧ x ≤ 2 * ev k q then 1 else 0) ∧
    (∀ k x, coverage k x (diffs ps) = if 1 ≤ x ∧ x < 2 * ev k q then 1 else 0) := by
  simp [certify] at h
  obtain ⟨⟨⟨⟨hc,hj⟩,hp⟩,hv⟩,hd⟩ := h
  constructor
  · intro k x
    have hs := sorted_sound (verts ps) (cn 1) (aa (sc 2 q) (cn 1)) hv k x
    simp only [ev_cn,ev_aa,ev_sc] at hs
    rw [hs]
    split <;> split <;> omega
  · intro k x
    simpa only [ev_cn,ev_sc] using sorted_sound (diffs ps) (cn 1) (sc 2 q) hd k x

/-- Explicit path descriptors. Every coefficient is transcribed from the
manuscript, but the sorted band endpoints and joins are recomputed. -/
def family9 : List Piece := [
  single (6,14), single (2,5), single (4,10), outer (4,9) (2,4) 2,
  zig (2,6) (6,13) (1,1), single (3,7), zig (3,8) (5,12) (1,2)]
def family10 : List Piece := [
  single (6,16), single (2,6), single (4,11), outer (4,10) (2,3) 2,
  single (2,5), single (6,17), single (2,4), single (6,15),
  zig (2,7) (6,14) (1,1), single (3,8), zig (3,9) (5,13) (1,2)]
def family12 : List Piece := [
  single (6,18), single (2,6), single (4,13), outer (4,12) (2,4) 3,
  single (2,7), single (6,20), single (2,5), single (6,19),
  zig (2,8) (6,17) (1,1), single (3,9), zig (3,10) (5,16) (1,3)]
def family15 : List Piece := [
  single (6,24), single (2,9), single (4,16), outer (4,15) (2,4) 3,
  single (2,7), single (6,23), zig (2,5) (6,26) (0,2), single (2,8), single (6,22),
  zig (2,10) (6,21) (1,2), single (3,12), zig (3,13) (5,19) (1,3)]

theorem cert9 : certify (4,9) (2,5) family9 = true := by decide
theorem cert10 : certify (4,10) (2,6) family10 = true := by decide
theorem cert12 : certify (4,12) (2,6) family12 = true := by decide
theorem cert15 : certify (4,15) (2,9) family15 = true := by decide

theorem family9_coverage :
    (∀ k x, coverage k x (verts family9) = if 1 ≤ x ∧ x ≤ 2 * ev k (4,9) then 1 else 0) ∧
    (∀ k x, coverage k x (diffs family9) = if 1 ≤ x ∧ x < 2 * ev k (4,9) then 1 else 0) := certify_sound (4,9) (2,5) family9 cert9
theorem family10_coverage :
    (∀ k x, coverage k x (verts family10) = if 1 ≤ x ∧ x ≤ 2 * ev k (4,10) then 1 else 0) ∧
    (∀ k x, coverage k x (diffs family10) = if 1 ≤ x ∧ x < 2 * ev k (4,10) then 1 else 0) := certify_sound (4,10) (2,6) family10 cert10
theorem family12_coverage :
    (∀ k x, coverage k x (verts family12) = if 1 ≤ x ∧ x ≤ 2 * ev k (4,12) then 1 else 0) ∧
    (∀ k x, coverage k x (diffs family12) = if 1 ≤ x ∧ x < 2 * ev k (4,12) then 1 else 0) := certify_sound (4,12) (2,6) family12 cert12
theorem family15_coverage :
    (∀ k x, coverage k x (verts family15) = if 1 ≤ x ∧ x ≤ 2 * ev k (4,15) then 1 else 0) ∧
    (∀ k x, coverage k x (diffs family15) = if 1 ≤ x ∧ x < 2 * ev k (4,15) then 1 else 0) := certify_sound (4,15) (2,9) family15 cert15

#print axioms family9_coverage
#print axioms family10_coverage
#print axioms family12_coverage
#print axioms family15_coverage
#print axioms join_sound

/-! Exact local terrace patch: the four intermediate joints and the final
point for every two- and three-row tile.  These identities are parametric in
n,p,q; no modular or sign assumption is needed for the identities themselves. -/

def after : Int → List Int → List Int
  | _, [] => []
  | s, a::as => (s+a) :: after (s+a) as

theorem patch20 (n p q : Int) :
  after (-q) [n-p,n,q,n-2*q,n-q] =
  [-p-q+n,-p-q+2*n,-p+2*n,-p-2*q+3*n,-p-3*q+4*n] := by
  simp only [after,List.cons.injEq,and_true]
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

theorem patch21 (n p q : Int) :
  after (-q+n) [q,n,n-p,n-2*q,n-q] =
  [n,2*n,-p+3*n,-p-2*q+4*n,-p-3*q+5*n] := by
  simp only [after,List.cons.injEq,and_true]
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

theorem patch30 (n p q : Int) :
  after (-q) [n-p,n,n-q,q,n-2*q] =
  [-p-q+n,-p-q+2*n,-p-2*q+3*n,-p-q+3*n,-p-3*q+4*n] := by
  simp only [after,List.cons.injEq,and_true]
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

theorem patch31 (n p q : Int) :
  after (-q+n) [q,n-p,n,n-2*q,n-q] =
  [n,-p+2*n,-p+3*n,-p-2*q+4*n,-p-3*q+5*n] := by
  simp only [after,List.cons.injEq,and_true]
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

theorem patch32 (n p q : Int) :
  after (-q+2*n) [q,n,n-p,n-2*q,n-q] =
  [2*n,3*n,-p+4*n,-p-2*q+5*n,-p-3*q+6*n] := by
  simp only [after,List.cons.injEq,and_true]
  exact ⟨by omega,by omega,by omega,by omega,by omega⟩

/-- The order conditions certify that all five special residues are different
and lie strictly between -n and 0, and all four widths are different. -/
theorem special_order (p q : Int) (hp : 1 ≤ p) (hq : p < q) :
    -(4*q+1) < -p-3*q ∧ -p-3*q < -p-2*q ∧ -p-2*q < -p-q ∧
    -p-q < -q ∧ -q < -p ∧ -p < 0 ∧
    0 < q ∧ q < 2*q+1 ∧ 2*q+1 < 3*q+1 ∧
    3*q+1 < 4*q+1-p ∧ 4*q+1-p < 4*q+1 := by omega

#print axioms patch20
#print axioms patch21
#print axioms patch30
#print axioms patch31
#print axioms patch32
#print axioms special_order

/-! Finite exceptional certificates, reconstructed from the six atoms. -/

def oneTo (n : Nat) : List Nat := (List.range n).map (· + 1)
def delta (x y : Nat) : Nat := max x y - min x y
def steps : List Nat → List Nat
  | a::b::xs => delta a b :: steps (b::xs)
  | _ => []

def graceful (n : Nat) (p : List Nat) : Bool :=
  p.isPerm (oneTo n) && (steps p).isPerm (oneTo (n-1))
def bandAlternate (t : Nat) : List Nat → Bool
  | a::b::xs => (decide (a ≤ t) != decide (b ≤ t)) && bandAlternate t (b::xs)
  | _ => true
def baseOK (t j : Nat) (p : List Nat) : Bool :=
  graceful (2*t) p && bandAlternate t p && p.head? == some j && p.getLast? == some (t+j)

theorem base2_2 : baseOK 2 2 [2,3,1,4] = true := by decide
theorem base2_3 : baseOK 3 2 [2,6,1,4,3,5] = true := by decide
theorem base3_3 : baseOK 3 3 [3,4,2,5,1,6] = true := by decide
theorem base3_4 : baseOK 4 3 [3,6,4,5,1,8,2,7] = true := by decide
theorem base3_5 : baseOK 5 3 [3,7,1,10,2,9,4,6,5,8] = true := by decide

def atom : Nat → List Nat
  | 0 => [0]
  | 1 => [1,0]
  | 2 => [1,2,0]
  | 3 => [2,0,1]
  | 4 => [2,1,0]
  | 5 => [1,3,0,2]
  | _ => []
def word : List Nat → List Nat
  | [] => []
  | a::as => atom a ++ (word as).map (· + (atom a).length)
def shortMap (L : Nat) (as : List Nat) : List Nat :=
  (L+1) :: (word as).map (fun r => 2*r+3)
def starts (x : Nat) : Bool := (x == 1) || (x % 2 == 0)
def shortImage (L : Nat) : List Nat :=
  ((List.range L).filter (fun x => !starts x)) ++ ((List.range L).filter starts).map (· + L)
def shortDiffs (L : Nat) : List Nat := (oneTo (L+2)).filter (fun x => x != 3 && x != L)
def stepF (L : Nat) (f : List Nat) (x : Nat) : Nat := (f[x]?.getD 0) % L

def orbit (L : Nat) (f : List Nat) (x : Nat) : Nat → List Nat
  | 0 => []
  | n+1 => x :: orbit L f (stepF L f x) n

def iter (L : Nat) (f : List Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => iter L f (stepF L f x) n

def checkShort (L : Nat) (f : List Nat) : Bool :=
  (f.length == L) && f.isPerm (shortImage L) &&
  ((List.range L).all (fun x => decide (x < f[x]?.getD 0))) &&
  ((List.range L).map (fun x => f[x]?.getD 0 - x)).isPerm (shortDiffs L) &&
  (orbit L f 0 L).isPerm (List.range L) && (iter L f 0 L == 0)

/-- The checker entails the mathematical conditions in the short-tile lemma.
The generic assembly of copies into corrals is a separate hand proof. -/
theorem short_sound (L : Nat) (f : List Nat) (h : checkShort L f = true) :
  f.length = L ∧ f.Perm (shortImage L) ∧
  (∀ x < L, x < f[x]?.getD 0) ∧
  ((List.range L).map (fun x => f[x]?.getD 0 - x)).Perm (shortDiffs L) ∧
  (orbit L f 0 L).Perm (List.range L) ∧ iter L f 0 L = 0 := by
  simp [checkShort,List.isPerm_iff,List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨h1,h2⟩,h3⟩,h4⟩,h5⟩,h6⟩ := h
  exact ⟨h1,h2,by simpa using h3,h4,h5,h6⟩

theorem short5 : checkShort 7 [5,3,8,11,13,9,7] = true := by decide
theorem short7 : checkShort 11 (shortMap 11 [3,3,0,4]) = true := by decide
theorem short9 : checkShort 15 (shortMap 15 [3,0,4,0,2,4]) = true := by decide
theorem short11 : checkShort 19 (shortMap 19 [1,2,4,0,2,2,4]) = true := by decide
theorem short13 : checkShort 23 (shortMap 23 [0,4,3,0,2,4,0,4,0,4]) = true := by decide
theorem short15 : checkShort 27 (shortMap 27 [0,2,4,3,1,4,0,4,3,0,4]) = true := by decide
theorem short17 : checkShort 31 (shortMap 31 [1,4,0,4,0,4,1,4,0,5,0,2,4]) = true := by decide
theorem short23 : checkShort 43 (shortMap 43 [1,4,0,5,0,2,5,0,4,0,2,5,1,4,0,2,4]) = true := by decide

/-- Direct corral definition for finite rows: permutations of [1,n], with
all h*n starting joints distinct modulo the exact triangular circumference.
At the optimal order the joint list must be a permutation of all residues. -/
def rowJoints (W s : Nat) : List Nat → List Nat
  | [] => []
  | a::as => s % W :: rowJoints W (s+a) as

def checkOptimal (h n : Nat) (rows : List (Nat × List Nat)) : Bool :=
  rows.length == h && (rows.all (fun (_,r) => r.isPerm (oneTo n))) &&
  (rows.flatMap (fun (s,r) => rowJoints (n*(n+1)/2) s r)).isPerm (List.range (n*(n+1)/2))

theorem direct3 : checkOptimal 3 5 [(0,[1,2,3,4,5]),(8,[1,2,3,5,4]),(12,[1,4,3,2,5])] = true := by decide

#print axioms short_sound
#print axioms short5
#print axioms short7
#print axioms short9
#print axioms short11
#print axioms short13
#print axioms short15
#print axioms short17
#print axioms short23
#print axioms direct3

end CorralAffine128
