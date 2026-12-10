import Std
open Lean.Grind

namespace QuadraticBinaryCliques49

abbrev Poly := List Bool

def eval {K : Type} [CommRing K] (x : K) : Poly → K
  | [] => 0
  | a::p => (if a then 1 else 0)+x*eval x p

def padd : Poly → Poly → Poly
  | [],q => q
  | p,[] => p
  | a::p,b::q => (xor a b)::padd p q

def pmul : Poly → Poly → Poly
  | [],_ => []
  | a::p,q => padd (if a then q else []) (false::pmul p q)

def trim : Poly → Poly
  | [] => []
  | a::p => match trim p with
    | [] => if a then [true] else []
    | b::q => a::b::q

def bits (n : Nat) : Poly := (List.range (n.log2+1)).map (fun i => n.testBit i)

def zeroP : Poly := []
def oneP : Poly := [true]
def X : Poly := [false,true]
def D0 : Poly := [true,true]

def psum (ps : List Poly) : Poly := ps.foldr padd []
def pprod (ps : List Poly) : Poly := ps.foldr pmul oneP

theorem eval_add {K : Type} [CommRing K] (h2 : (2:K)=0) (x : K) (p q : Poly) :
    eval x (padd p q)=eval x p+eval x q := by
  induction p generalizing q with
  | nil => simp [padd,eval] <;> grind
  | cons a p ih =>
    cases q with
    | nil => simp [padd,eval] <;> grind
    | cons b q =>
      cases a <;> cases b <;> simp only [padd,eval,Bool.xor,ite_true,ite_false,ih] <;> grind

theorem eval_mul {K : Type} [CommRing K] (h2 : (2:K)=0) (x : K) (p q : Poly) :
    eval x (pmul p q)=eval x p*eval x q := by
  induction p with
  | nil => simp [pmul,eval] <;> grind
  | cons a p ih =>
    have hn : eval x ([] : Poly)=0 := rfl
    cases a <;> simp only [pmul,ite_true,ite_false,eval_add h2,eval,ih,hn] <;> grind

theorem eval_trim {K : Type} [CommRing K] (x : K) (p : Poly) : eval x (trim p)=eval x p := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    unfold trim
    cases h : trim p with
    | nil =>
      rw [h] at ih
      simp only [eval] at ih
      cases a <;> simp [eval,← ih] <;> grind
    | cons b q =>
      rw [h] at ih
      change eval x (a::b::q)=eval x (a::p)
      simp only [eval]
      rw [← ih]
      rfl

theorem eval_of_eq {K : Type} [CommRing K] (x : K) (p q : Poly)
    (h : trim p=trim q) : eval x p=eval x q := by
  rw [← eval_trim x p, h, eval_trim]

theorem eval_sum_zero {K : Type} [CommRing K] (h2 : (2:K)=0) (x : K)
    (ps : List Poly) (h : ∀ p ∈ ps, eval x p=0) : eval x (psum ps)=0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    change eval x (padd p (psum ps))=0
    rw [eval_add h2, h p (by simp), ih (by intro q hq; exact h q (by simp [hq]))]
    grind

theorem eval_prod_nonzero {K : Type} [Field K] (h2 : (2:K)=0) (x : K)
    (ps : List Poly) (h : ∀ p ∈ ps, eval x p≠0) : eval x (pprod ps)≠0 := by
  induction ps with
  | nil => simp [pprod,oneP,eval] <;> grind
  | cons p ps ih =>
    change eval x (pmul p (pprod ps))≠0
    rw [eval_mul h2]
    have hp := h p (by simp)
    have hq := ih (by intro q hq; exact h q (by simp [hq]))
    grind

theorem eval_prod_zero {K : Type} [CommRing K] (h2 : (2:K)=0) (x : K)
    (ps : List Poly) (p : Poly) (hp : p∈ps) (h : eval x p=0) : eval x (pprod ps)=0 := by
  induction ps with
  | nil => simp at hp
  | cons q qs ih =>
    change eval x (pmul q (pprod qs))=0
    rw [eval_mul h2]
    rcases List.mem_cons.mp hp with he | hm
    · rw [← he,h]
      grind
    · rw [ih hm]
      grind

-- The exact common-denominator normal form, derived in the manuscript.
structure Coord where
  H : Poly
  sn : Poly
  ps : List Poly

def coords (i j : Nat) : Coord :=
  let A := bits i
  let B := padd A D0
  let P := padd (pmul (bits j) D0) A
  let H := pmul A B
  let sn := pmul P D0
  ⟨H,sn,[zeroP,H,pmul X H,pmul P A,pmul P B,pmul P (padd A (pmul X D0))]⟩

def W : List Poly := (List.range 8).map bits

def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,4),(3,5),(4,5)]

def quads : List (Nat × Nat × Nat × Nat) :=
  [(0,1,2,3),(0,2,1,3),(0,3,1,2),(0,1,2,4),(0,2,1,4),(0,4,1,2),(0,1,2,5),(0,2,1,5),(0,5,1,2),
   (0,1,3,4),(0,3,1,4),(0,4,1,3),(0,1,3,5),(0,3,1,5),(0,5,1,3),(0,1,4,5),(0,4,1,5),(0,5,1,4),
   (0,2,3,4),(0,3,2,4),(0,4,2,3),(0,2,3,5),(0,3,2,5),(0,5,2,3),(0,2,4,5),(0,4,2,5),(0,5,2,4),
   (0,3,4,5),(0,4,3,5),(0,5,3,4),(1,2,3,4),(1,3,2,4),(1,4,2,3),(1,2,3,5),(1,3,2,5),(1,5,2,3),
   (1,2,4,5),(1,4,2,5),(1,5,2,4),(1,3,4,5),(1,4,3,5),(1,5,3,4),(2,3,4,5),(2,4,3,5),(2,5,3,4)]

def diffP (c : Coord) (ij : Nat × Nat) : Poly := padd (c.ps[ij.1]?.getD []) (c.ps[ij.2]?.getD [])
def fpoly (c : Coord) (quad : Nat × Nat × Nat × Nat) : Poly :=
  let u := pmul (diffP c (quad.1,quad.2.1)) (diffP c (quad.2.2.1,quad.2.2.2))
  let den := pmul c.H c.sn
  pprod (W.map (fun w => padd u (pmul w den)))

def low : List Poly := [bits 2,bits 3,bits 7,bits 11,bits 13]
def known (c : Coord) : List Poly := low ++ [c.H,c.sn] ++ pairs.map (diffP c)
def fs (c : Coord) : List Poly := quads.map (fpoly c)

def getP (ps : List Poly) (i : Nat) : Poly := ps[i]?.getD []

inductive Cert where
  | zero
  | collision (i j : Nat)
  | bezout (g : Nat) (terms : List (Nat × Nat)) (ks : List Nat) (q : Nat)

def valid (c : Coord) : Cert → Prop
  | .zero => trim c.sn=[]
  | .collision i j => i<j ∧ j<6 ∧ trim (getP c.ps i)=trim (getP c.ps j)
  | .bezout g ts ks q =>
    (ts.all (fun t => t.1 < (fs c).length)=true) ∧
    (ks.all (fun t => t < (known c).length)=true) ∧
    trim (psum (ts.map (fun t => pmul (bits t.2) (getP (fs c) t.1))))=trim (bits g) ∧
    trim (pmul (bits g) (bits q))=trim (pprod (ks.map (getP (known c))))

instance (c : Coord) (t : Cert) : Decidable (valid c t) := by
  cases t <;> unfold valid <;> infer_instance

-- Generated certificate table (21 Bezout rows, 25 literal collision rows,
-- 2 zero-numerator rows). The full table is verified below by Lean reduction.
def cert : Nat → Nat → Cert
  | 1, 0 => .collision 1 4
  | 1, 1 => .collision 1 3
  | 1, 2 => .bezout 2818005 [(0,406519),(13,234565)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 1, 3 => .collision 2 3
  | 1, 4 => .bezout 237833773 [(0,21434630537),(13,662845)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,15] 3
  | 1, 5 => .bezout 23639139287040 [(0,488680),(13,13)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 1, 6 => .bezout 777072209 [(0,32129254848),(13,1034881)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,2,4,18] 3
  | 1, 7 => .bezout 614617621463040 [(0,1)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,4] 1
  | 2, 0 => .collision 1 4
  | 2, 1 => .collision 1 3
  | 2, 2 => .collision 2 4
  | 2, 3 => .bezout 92340387840 [(0,491493),(13,6)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 2, 4 => .bezout 23639139287040 [(0,488680),(16,13)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 2, 5 => .bezout 246956851200 [(0,131279054),(16,3433)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3] 1
  | 2, 6 => .bezout 614617621463040 [(0,1)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,4] 1
  | 2, 7 => .bezout 191123128320 [(0,107496007),(16,3464)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,4] 1
  | 4, 0 => .collision 1 4
  | 4, 1 => .collision 1 3
  | 4, 2 => .bezout 6051619657482240 [(0,6),(13,491493)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 4, 3 => .bezout 721409280 [(13,109476),(29,496709)] [0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 4, 4 => .collision 2 4
  | 4, 5 => .bezout 83884800 [(0,4),(13,63268129622198864078239944),(37,51728778211796755013510923)] [0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,4] 1
  | 4, 6 => .collision 1 5
  | 4, 7 => .bezout 117438720 [(0,13),(29,2593354695798740125644713),(34,9588885542942974963240514)] [0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3] 1
  | 5, 0 => .collision 1 4
  | 5, 1 => .collision 1 3
  | 5, 2 => .bezout 7090991007347 [(13,1),(29,2)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,4] 1
  | 5, 3 => .zero
  | 5, 4 => .bezout 545460846719 [(0,51),(29,94300868582227151),(37,267150836646715706)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 5, 5 => .collision 1 5
  | 5, 6 => .bezout 464722277648500339 [(0,1),(34,3)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,4] 1
  | 5, 7 => .collision 2 3
  | 6, 0 => .collision 0 5
  | 6, 1 => .collision 0 5
  | 6, 2 => .zero
  | 6, 3 => .collision 0 5
  | 6, 4 => .collision 0 5
  | 6, 5 => .collision 0 5
  | 6, 6 => .collision 0 5
  | 6, 7 => .collision 0 5
  | 7, 0 => .collision 1 4
  | 7, 1 => .collision 1 3
  | 7, 2 => .bezout 2818005 [(13,17186596),(29,238542065)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 7, 3 => .bezout 184680775680 [(13,109476),(29,409569)] [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,4] 1
  | 7, 4 => .bezout 851981 [(13,7791988046474253),(37,6145716866089690)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,4] 1
  | 7, 5 => .collision 2 3
  | 7, 6 => .bezout 6619035 [(16,394027254873040),(34,1109409131654043)] [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,18] 3
  | 7, 7 => .collision 2 4
  | _, _ => .zero

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_valid : ∀ i j : Fin 8, i.val≠0 → i.val≠3 → valid (coords i.val j.val) (cert i.val j.val) := by
  decide

-- Abstract correctness of each certificate. hF is precisely vanishing of the
-- eight-choice product for each disjoint pair, and hK says that the low-degree
-- factors, denominators, and all pair differences are nonzero.
theorem certificate_contradiction {K : Type} [Field K] (h2 : (2:K)=0)
    (a : K) (c : Coord) (t : Cert) (hc : valid c t)
    (hs : eval a c.sn≠0)
    (hD : ∀ i j, i<j → j<6 → eval a (getP c.ps i)≠eval a (getP c.ps j))
    (hF : ∀ i, i<(fs c).length → eval a (getP (fs c) i)=0)
    (hK : ∀ i, i<(known c).length → eval a (getP (known c) i)≠0) : False := by
  cases t with
  | zero =>
    have hz : eval a c.sn=eval a [] := eval_of_eq a _ _ hc
    exact hs hz
  | collision i j =>
    obtain ⟨hi,hj,he⟩ := hc
    exact hD i j hi hj (eval_of_eq a _ _ he)
  | bezout g ts ks q =>
    obtain ⟨ht,hk,h1,h2'⟩ := hc
    have hz : eval a (psum (ts.map (fun t => pmul (bits t.2) (getP (fs c) t.1))))=0 := by
      apply eval_sum_zero h2
      intro p hp
      obtain ⟨t,hm,he⟩ := List.mem_map.mp hp
      subst p
      have hh := List.all_eq_true.mp ht t hm
      have hlt : t.1 < (fs c).length := of_decide_eq_true hh
      rw [eval_mul h2,hF _ hlt]
      grind
    have hg : eval a (bits g)=0 := by
      rw [← eval_of_eq a _ _ h1]
      exact hz
    have hn : eval a (pprod (ks.map (getP (known c))))≠0 := by
      apply eval_prod_nonzero h2
      intro p hp
      obtain ⟨t,hm,he⟩ := List.mem_map.mp hp
      subst p
      have hh := List.all_eq_true.mp hk t hm
      exact hK _ (of_decide_eq_true hh)
    apply hn
    rw [← eval_of_eq a _ _ h2',eval_mul h2,hg]
    grind

theorem no_six_normal_form {K : Type} [Field K] (h2 : (2:K)=0) (a : K)
    (i j : Fin 8) (hi0 : i.val≠0) (hi3 : i.val≠3)
    (hs : eval a (coords i.val j.val).sn≠0)
    (hD : ∀ p q, p<q → q<6 → eval a (getP (coords i.val j.val).ps p)≠eval a (getP (coords i.val j.val).ps q))
    (hF : ∀ l, l<(fs (coords i.val j.val)).length → eval a (getP (fs (coords i.val j.val)) l)=0)
    (hK : ∀ l, l<(known (coords i.val j.val)).length → eval a (getP (known (coords i.val j.val)) l)≠0) : False :=
  certificate_contradiction h2 a _ _ (all_valid i j hi0 hi3) hs hD hF hK

-- Algebraic normal-form identities, independent of the finite certificate.
theorem normal_form_coordinates {K : Type} [Field K] (h2 : (2:K)=0)
    (a w0 w1 t s b : K) (ha : a+1≠0) (ht0 : t≠0) (ht1 : t+1≠0)
    (ht : t=w0/(1+a)) (hs : s=(w1+t)/(t*(t+1))) (hb : b=s*t) :
    let A := w0
    let B := w0+(1+a)
    let P := w1*(1+a)+w0
    let H := A*B
    let sn := P*(1+a)
    H≠0 ∧ H*s=sn ∧ H*b=P*A ∧ H*(b+s)=P*B ∧ H*(b+s*a)=P*(A+a*(1+a)) := by
  dsimp
  have ha' : 1+a≠0 := by grind
  have hw : w0≠0 := by intro h; rw [h] at ht; grind
  have hb' : w0+(1+a)≠0 := by
    intro h
    have he : t+1=0 := by grind
    exact ht1 he
  have hh : w0*(w0+(1+a))≠0 := by grind
  have hden : t*(t+1)≠0 := by grind
  have h1 : t*(1+a)=w0 := by grind
  have h3 : s*(t*(t+1))=w1+t := by grind
  have h4 : (t+1)*(1+a)=w0+(1+a) := by grind
  have he : s*(w0*(w0+(1+a)))=(w1*(1+a)+w0)*(1+a) := by
    calc
      _ = s*((t*(1+a))*((t+1)*(1+a))) := by rw [h1,h4]
      _ = (s*(t*(t+1)))*(1+a)*(1+a) := by grind
      _ = _ := by rw [h3]; grind
  have hf : (w0*(w0+(1+a)))*b=(w1*(1+a)+w0)*w0 := by
    rw [hb]
    calc
      _ = (s*(w0*(w0+(1+a))))*t := by grind
      _ = _ := by rw [he]; grind
  constructor
  · exact hh
  constructor
  · grind
  constructor
  · exact hf
  constructor
  · grind
  · grind

-- Bridge from disjoint-pair products in the field to the encoded polynomials.
theorem getP_mem (ps : List Poly) (i : Nat) (hi : i<ps.length) : getP ps i∈ps := by
  unfold getP
  rw [List.getElem?_eq_getElem hi]
  simp only [Option.getD_some]
  exact List.getElem_mem hi

theorem pairs_valid : pairs.all (fun p => p.1<p.2 && p.2<6)=true := by decide

def validQuad (q : Nat × Nat × Nat × Nat) : Bool :=
  q.1<6 && q.2.1<6 && q.2.2.1<6 && q.2.2.2<6 &&
  q.1 != q.2.1 && q.1 != q.2.2.1 && q.1 != q.2.2.2 &&
  q.2.1 != q.2.2.1 && q.2.1 != q.2.2.2 && q.2.2.1 != q.2.2.2

theorem quads_valid : quads.all validQuad=true := by decide

theorem known_nonzero {K : Type} [Field K] (h2 : (2:K)=0) (a : K) (c : Coord)
    (hlow : ∀ p∈low, eval a p≠0) (hH : eval a c.H≠0) (hs : eval a c.sn≠0)
    (hD : ∀ i j, i<j → j<6 → eval a (getP c.ps i)≠eval a (getP c.ps j)) :
    ∀ i, i<(known c).length → eval a (getP (known c) i)≠0 := by
  intro i hi
  have hm := getP_mem (known c) i hi
  unfold known at hm ⊢
  rcases List.mem_append.mp hm with hm|hm
  · rcases List.mem_append.mp hm with hm|hm
    · exact hlow _ hm
    · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hm
      rcases hm with he|he
      · rw [he]; exact hH
      · rw [he]; exact hs
  · obtain ⟨ij,hij,he⟩ := List.mem_map.mp hm
    rw [← he]
    have hp := List.all_eq_true.mp pairs_valid ij hij
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hp
    unfold diffP
    change eval a (padd (getP c.ps ij.1) (getP c.ps ij.2))≠0
    rw [eval_add h2]
    have hd := hD ij.1 ij.2 hp.1 hp.2
    intro hz
    have heq : eval a (getP c.ps ij.1)=eval a (getP c.ps ij.2) := by grind
    exact hd heq

theorem fpoly_zero_of_member {K : Type} [Field K] (h2 : (2:K)=0) (a : K) (c : Coord)
    (quad : Nat × Nat × Nat × Nat) (w : Poly) (hw : w∈W)
    (h : eval a (pmul (diffP c (quad.1,quad.2.1)) (diffP c (quad.2.2.1,quad.2.2.2)))=
         eval a (pmul w (pmul c.H c.sn))) : eval a (fpoly c quad)=0 := by
  unfold fpoly
  apply eval_prod_zero h2 _ _ _
  · exact List.mem_map.mpr ⟨w,hw,rfl⟩
  · rw [eval_add h2,h]
    grind

theorem no_six_evaluated {K : Type} [Field K] (h2 : (2:K)=0) (a s : K)
    (i j : Fin 8) (hi0 : i.val≠0) (hi3 : i.val≠3)
    (T : Nat → K)
    (hH : eval a (coords i.val j.val).H≠0) (hs : s≠0)
    (hSn : eval a (coords i.val j.val).sn=eval a (coords i.val j.val).H*s)
    (hCoord : ∀ k, k<6 → eval a (getP (coords i.val j.val).ps k)=eval a (coords i.val j.val).H*T k)
    (hD : ∀ p q, p<q → q<6 → T p≠T q)
    (hlow : ∀ p∈low, eval a p≠0)
    (hProd : ∀ quad∈quads, ∃ w∈W,
      (T quad.1+T quad.2.1)*(T quad.2.2.1+T quad.2.2.2)=s*eval a w) : False := by
  let c := coords i.val j.val
  have hsn0 : eval a c.sn≠0 := by
    change eval a (coords i.val j.val).sn≠0
    rw [hSn]
    grind
  have hDn : ∀ p q, p<q → q<6 → eval a (getP c.ps p)≠eval a (getP c.ps q) := by
    intro p q hp hq
    have hp6 : p<6 := by omega
    change eval a (getP (coords i.val j.val).ps p)≠eval a (getP (coords i.val j.val).ps q)
    rw [hCoord p hp6,hCoord q hq]
    have hd := hD p q hp hq
    grind
  have hFn : ∀ l, l<(fs c).length → eval a (getP (fs c) l)=0 := by
    intro l hl
    have hm := getP_mem (fs c) l hl
    unfold fs at hm ⊢
    obtain ⟨quad,hquad,he⟩ := List.mem_map.mp hm
    rw [← he]
    obtain ⟨w,hw,hpw⟩ := hProd quad hquad
    have hvalid := List.all_eq_true.mp quads_valid quad hquad
    simp only [validQuad,Bool.and_eq_true,decide_eq_true_eq] at hvalid
    rcases hvalid with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0,h1⟩,h2q⟩,h3⟩,_⟩,_⟩,_⟩,_⟩,_⟩,_⟩
    apply fpoly_zero_of_member h2 a c quad w hw
    unfold diffP
    rw [eval_mul h2,eval_mul h2,eval_mul h2,eval_add h2,eval_add h2]
    change (eval a (getP (coords i.val j.val).ps quad.1)+eval a (getP (coords i.val j.val).ps quad.2.1))*
      (eval a (getP (coords i.val j.val).ps quad.2.2.1)+eval a (getP (coords i.val j.val).ps quad.2.2.2))=
      eval a w*(eval a (coords i.val j.val).H*eval a (coords i.val j.val).sn)
    rw [hCoord _ h0,hCoord _ h1,hCoord _ h2q,hCoord _ h3,hSn]
    have heq : (eval a (coords i.val j.val).H*T quad.1+eval a (coords i.val j.val).H*T quad.2.1)*
      (eval a (coords i.val j.val).H*T quad.2.2.1+eval a (coords i.val j.val).H*T quad.2.2.2)=
      eval a (coords i.val j.val).H*eval a (coords i.val j.val).H*
      ((T quad.1+T quad.2.1)*(T quad.2.2.1+T quad.2.2.2)) := by grind
    rw [heq,hpw]
    grind
  exact no_six_normal_form h2 a i j hi0 hi3 hsn0 hDn hFn (known_nonzero h2 a c hlow hH hsn0 hDn)

def sixPoints {K : Type} [CommRing K] (a b s : K) : Nat → K
  | 0 => 0
  | 1 => 1
  | 2 => a
  | 3 => b
  | 4 => b+s
  | 5 => b+s*a
  | _ => 0

theorem eval_X {K : Type} [CommRing K] (a : K) : eval a X=a := by
  simp [X,eval]
  grind

theorem eval_D0 {K : Type} [CommRing K] (a : K) : eval a D0=1+a := by
  simp [D0,eval]
  grind

-- Final checked field-level obstruction for the literal normalized six points.
-- The analytic reduction from arbitrary cliques derives precisely these premises.
theorem no_six_parametrized {K : Type} [Field K] (h2 : (2:K)=0) (a t s b : K)
    (i j : Fin 8) (hi0 : i.val≠0) (hi3 : i.val≠3)
    (ha : a+1≠0) (ht0 : t≠0) (ht1 : t+1≠0) (hs : s≠0)
    (ht : t=eval a (bits i.val)/(1+a))
    (hs' : s=(eval a (bits j.val)+t)/(t*(t+1))) (hb : b=s*t)
    (hD : ∀ p q, p<q → q<6 → sixPoints a b s p≠sixPoints a b s q)
    (hlow : ∀ p∈low, eval a p≠0)
    (hProd : ∀ quad∈quads, ∃ w∈W,
      (sixPoints a b s quad.1+sixPoints a b s quad.2.1)*
      (sixPoints a b s quad.2.2.1+sixPoints a b s quad.2.2.2)=s*eval a w) : False := by
  let w0 := eval a (bits i.val)
  let w1 := eval a (bits j.val)
  have hnorm := normal_form_coordinates h2 a w0 w1 t s b ha ht0 ht1 ht hs' hb
  dsimp only at hnorm
  obtain ⟨hH,hsn,hb0,hb1,hb2⟩ := hnorm
  have hHe : eval a (coords i.val j.val).H=w0*(w0+(1+a)) := by
    simp only [coords,eval_mul h2,eval_add h2,eval_D0,w0]
  have hsne : eval a (coords i.val j.val).sn=(w1*(1+a)+w0)*(1+a) := by
    simp only [coords,eval_mul h2,eval_add h2,eval_D0,w0,w1]
  apply no_six_evaluated h2 a s i j hi0 hi3 (sixPoints a b s)
  · rw [hHe]; exact hH
  · exact hs
  · rw [hHe,hsne,hsn]
  · intro k hk
    have hc : k=0∨k=1∨k=2∨k=3∨k=4∨k=5 := by omega
    rcases hc with h|h|h|h|h|h <;> subst k
    · rw [hHe]
      change (0:K)=w0*(w0+(1+a))*0
      grind
    · rw [hHe]
      change eval a (coords i.val j.val).H=w0*(w0+(1+a))*1
      rw [hHe]
      grind
    · rw [hHe]
      change eval a (pmul X (coords i.val j.val).H)=w0*(w0+(1+a))*a
      rw [eval_mul h2,eval_X,hHe]
      grind
    · rw [hHe]
      change eval a (pmul (padd (pmul (bits j.val) D0) (bits i.val)) (bits i.val))=w0*(w0+(1+a))*b
      simp only [eval_mul h2,eval_add h2,eval_D0,w0,w1]
      exact hb0.symm
    · rw [hHe]
      change eval a (pmul (padd (pmul (bits j.val) D0) (bits i.val)) (padd (bits i.val) D0))=w0*(w0+(1+a))*(b+s)
      simp only [eval_mul h2,eval_add h2,eval_D0,w0,w1]
      exact hb1.symm
    · rw [hHe]
      change eval a (pmul (padd (pmul (bits j.val) D0) (bits i.val)) (padd (bits i.val) (pmul X D0)))=w0*(w0+(1+a))*(b+s*a)
      simp only [eval_mul h2,eval_add h2,eval_D0,eval_X,w0,w1]
      exact hb2.symm
  · exact hD
  · exact hlow
  · exact hProd

#print axioms eval_add
#print axioms eval_mul
#print axioms eval_trim
#print axioms eval_of_eq
#print axioms eval_sum_zero
#print axioms eval_prod_nonzero
#print axioms eval_prod_zero
#print axioms all_valid
#print axioms certificate_contradiction
#print axioms no_six_normal_form
#print axioms normal_form_coordinates
#print axioms getP_mem
#print axioms pairs_valid
#print axioms quads_valid
#print axioms known_nonzero
#print axioms fpoly_zero_of_member
#print axioms no_six_evaluated
#print axioms eval_X
#print axioms eval_D0
#print axioms no_six_parametrized
end QuadraticBinaryCliques49
