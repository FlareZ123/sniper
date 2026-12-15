import Std

/-! Uniform algebraic core for the exact-three circular coefficient layer.
The matrix statement is over a commutative ring with cancellation of
nonzero factors. The manuscript separately checks admissible natural
exponents, cyclic compression, and the sumset interpolation argument. -/
namespace OddLayer39
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure Mat (R : Type u) where
  a : R
  b : R
  c : R
  e : R

section Ring
variable {R : Type u} [CommRing R]

def mul (A B : Mat R) : Mat R :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.e,
   A.c*B.a+A.e*B.c, A.c*B.b+A.e*B.e⟩
def scalar (k : R) : Mat R := ⟨k,0,0,k⟩
def scale (k : R) (A : Mat R) : Mat R := ⟨k*A.a,k*A.b,k*A.c,k*A.e⟩
def det (A : Mat R) : R := A.a*A.e-A.b*A.c
def trace (A : Mat R) : R := A.a+A.e
def M (d : R) : Mat R := ⟨d,-1,d*(d-1),-d⟩
def N (s : R) : Mat R := ⟨1,0,s-1,-1⟩
def adj (A : Mat R) : Mat R := ⟨A.e,-A.b,-A.c,A.a⟩
def pairF (x y : R) (B : Mat R) : R := trace (mul (mul (M x) (M y)) B)
def tripleF (x y z : R) (B : Mat R) : R := trace (mul (mul (mul (M x) (M y)) (M z)) B)
def prodM : List R → Mat R
  | [] => scalar 1
  | x::xs => mul (M x) (prodM xs)
def blockF (xs : List R) (B : Mat R) : R := trace (mul (prodM xs) B)

def Cancel (R : Type u) [CommRing R] : Prop :=
  ∀ x y : R, x ≠ 0 → x*y=0 → y=0

theorem nzMul (hC : Cancel R) {x y : R} (hx : x≠0) (hy : y≠0) : x*y≠0 := by
  intro h
  exact hy (hC x y hx h)
theorem nzNeg {x : R} (hx : x≠0) : -x≠0 := by
  intro h
  apply hx
  grind
theorem nz4 (hC : Cancel R) (h2 : (2:R)≠0) : (4:R)≠0 := by
  intro h
  exact h2 (hC 2 2 h2 (by grind))
theorem nz8 (hC : Cancel R) (h2 : (2:R)≠0) : (8:R)≠0 := by
  intro h
  exact h2 (hC 4 2 (nz4 hC h2) (by grind))
theorem nz6 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0) : (6:R)≠0 := by
  intro h
  exact h3 (hC 2 3 h2 (by grind))
theorem nz12 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0) : (12:R)≠0 := by
  intro h
  exact h3 (hC 4 3 (nz4 hC h2) (by grind))
theorem nz18 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0) : (18:R)≠0 := by
  intro h
  exact h3 (hC 6 3 (nz6 hC h2 h3) (by grind))

theorem mul_assoc (A B C : Mat R) : mul (mul A B) C = mul A (mul B C) := by
  cases A; cases B; cases C
  simp [mul]
  congr <;> grind
theorem det_mul (A B : Mat R) : det (mul A B)=det A*det B := by
  cases A; cases B; simp [mul,det]; grind
theorem det_M (x : R) : det (M x)=-x := by
  simp [det,M]; grind
theorem square_M (x : R) : mul (M x) (M x)=scalar x := by
  simp [mul,M,scalar]; congr <;> grind
theorem mul_scalar (A : Mat R) (x : R) : mul A (scalar x)=scale x A := by
  cases A; simp [mul,scalar,scale]; congr <;> grind
theorem scale_mul_left (k : R) (A B : Mat R) :
    mul (scale k A) B=scale k (mul A B) := by
  cases A; cases B; simp [mul,scale]; congr <;> grind
theorem triple_scale (x y z k : R) (B : Mat R) :
    tripleF x y z (scale k B)=k*tripleF x y z B := by
  cases B; simp [tripleF,mul,trace,M,scale]; grind
theorem trace_cyclic3 (A B C : Mat R) :
    trace (mul (mul A B) C)=trace (mul B (mul C A)) := by
  cases A; cases B; cases C; simp [trace,mul]; grind
theorem det_adj (B : Mat R) : det (adj B)=det B := by
  cases B; simp [det,adj]; grind
theorem adj_adj (B : Mat R) : adj (adj B)=B := by
  cases B; simp [adj]; congr <;> grind
theorem pair_reverse (x y : R) (B : Mat R) :
    pairF y x B=pairF x y (adj B) := by
  cases B; simp [pairF,mul,trace,M,adj]; grind
theorem triple_reverse (x y z : R) (B : Mat R) :
    tripleF z y x B= -tripleF x y z (adj B) := by
  cases B; simp [tripleF,mul,trace,M,adj]; grind
theorem pair_formula (x y : R) (B : Mat R) :
    pairF x y B=y*(x-y+1)*B.a-(x-y)*B.c+x*y*(x-y)*B.b+x*(1-x+y)*B.e := by
  cases B; simp [pairF,mul,trace,M]; grind
theorem pair_third_diff (x y : R) (B : Mat R) :
    pairF (x+3) (y-3) B-3*pairF (x+2) (y-2) B+3*pairF (x+1) (y-1) B-pairF x y B =
      -12*B.b := by
  simp only [pair_formula]
  grind
theorem pair_second_diff (x y : R) (B : Mat R) (hb : B.b=0) :
    pairF (x+2) (y-2) B-2*pairF (x+1) (y-1) B+pairF x y B =
      -4*(B.a+B.e) := by
  simp only [pair_formula,hb]
  grind
theorem pair_first_diff (x y : R) (B : Mat R) (hb : B.b=0) (he : B.e = -B.a) :
    pairF (x+1) (y-1) B-pairF x y B=2*((x+y-1)*B.a-B.c) := by
  simp only [pair_formula,hb,he]
  grind

def Form (s : R) (B : Mat R) : Prop :=
  B.b=0 ∧ B.e = -B.a ∧ B.c=(s-1)*B.a
theorem form_eq (s : R) (B : Mat R) (h : Form s B) :
    B=scale B.a (N s) := by
  rcases h with ⟨hb,he,hc⟩
  cases B
  simp_all [scale,N]
  grind
theorem form_first_nonzero (s : R) (B : Mat R) (h : Form s B) (hd : det B≠0) :
    B.a≠0 := by
  intro ha
  apply hd
  rcases h with ⟨hb,he,hc⟩
  simp [det,ha,hb]
theorem form_adj (s : R) (B : Mat R) (h : Form s (adj B)) : Form s B := by
  rcases h with ⟨hb,he,hc⟩
  simp [adj] at hb he hc
  unfold Form
  exact ⟨by grind,by grind,by grind⟩

theorem pair_four (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (x y : R) (B : Mat R)
    (h0 : pairF x y B=0) (h1 : pairF (x+1) (y-1) B=0)
    (h_2 : pairF (x+2) (y-2) B=0) (h_3 : pairF (x+3) (y-3) B=0) :
    Form (x+y) B := by
  have t := pair_third_diff x y B
  rw [h0,h1,h_2,h_3] at t
  have hb : B.b=0 := hC 12 _ (nz12 hC h2 h3) (by grind)
  have t := pair_second_diff x y B hb
  rw [h0,h1,h_2] at t
  have hs : B.a+B.e=0 := hC 4 _ (nz4 hC h2) (by grind)
  have he : B.e = -B.a := by grind
  have t := pair_first_diff x y B hb he
  rw [h0,h1] at t
  have hw : (x+y-1)*B.a-B.c=0 := hC 2 _ h2 (by grind)
  exact ⟨hb,he,by grind⟩

theorem pair_three (hC : Cancel R) (h2 : (2:R)≠0)
    (s : R) (hs : s≠0) (hs1 : s-1≠0) (hs2 : s-2≠0) (B : Mat R)
    (h0 : pairF s 0 B=0) (h1 : pairF (s-1) 1 B=0)
    (h_2 : pairF (s-2) 2 B=0) : Form s B := by
  rw [pair_formula] at h0 h1 h_2
  have w0 : B.c+(s-1)*B.e=0 := hC s _ hs (by grind)
  have hw : B.c=-(s-1)*B.e := by grind
  have u0 : B.a+B.e+(s-2)*B.b=0 := hC (s-1) _ hs1 (by grind)
  have hu : B.a= -B.e-(s-2)*B.b := by grind
  have t : (2:R)*(s-2)*B.b=0 := by grind
  have hb : B.b=0 := hC _ _ (nzMul hC h2 hs2) t
  exact ⟨hb,by grind,by grind⟩

theorem pair_three_reversed (hC : Cancel R) (h2 : (2:R)≠0)
    (s : R) (hs : s≠0) (hs1 : s-1≠0) (hs2 : s-2≠0) (B : Mat R)
    (h0 : pairF 0 s B=0) (h1 : pairF 1 (s-1) B=0)
    (h_2 : pairF 2 (s-2) B=0) : Form s B := by
  apply form_adj s B
  apply pair_three hC h2 s hs hs1 hs2 (adj B)
  · rwa [← pair_reverse]
  · rwa [← pair_reverse]
  · rwa [← pair_reverse]

theorem right_scale (a s : R) (B : Mat R) (h : Form s (mul B (M a))) :
    scale a B=scale (mul B (M a)).a (mul (N s) (M a)) := by
  have hEq := form_eq s (mul B (M a)) h
  have t := congrArg (fun X => mul X (M a)) hEq
  rw [mul_assoc,square_M,mul_scalar,scale_mul_left] at t
  exact t

theorem right_transfer (hC : Cancel R) (a s x y z : R) (B : Mat R)
    (ha : a≠0) (hd : det B≠0) (h : Form s (mul B (M a)))
    (ht : tripleF x y z B=0) :
    tripleF x y z (mul (N s) (M a))=0 := by
  have hd' : det (mul B (M a))≠0 := by
    rw [det_mul,det_M]
    exact nzMul hC hd (nzNeg ha)
  have hq := form_first_nonzero s (mul B (M a)) h hd'
  have eq := right_scale a s B h
  have t := congrArg (tripleF x y z) eq
  rw [triple_scale,triple_scale,ht] at t
  exact hC _ _ hq (by grind)

theorem both_form_relation (hC : Cancel R) (a b c u q : R)
    (hu : u≠0)
    (h : mul (scale u (N (a+b-3))) (M a)=mul (M c) (scale q (N (b+c-3)))) :
    a=b-4 ∧ c=b-4 := by
  have htop := congrArg Mat.b h
  have hleft := congrArg Mat.a h
  have hright := congrArg Mat.e h
  simp [mul,scale,N,M] at htop hleft hright
  have hq : q= -u := by grind
  have ha0 : u*(a-b+4)=0 := by grind
  have hc0 : u*(c-b+4)=0 := by grind
  have ha := hC _ _ hu ha0
  have hc := hC _ _ hu hc0
  exact ⟨by grind,by grind⟩

theorem symmetric111 (a : R) : tripleF (a-1) (a+3) (a-1) (mul (N (2*a+1)) (M a))=2*(a+11) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem symmetric201 (a : R) : tripleF (a-2) (a+4) (a-1) (mul (N (2*a+1)) (M a))=4*(a+19) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end2_g0 (b c : R) : tripleF 1 b (c-2) (mul (N (b+c-3)) (M 2))=b^3-b^2*c-3*b^2+3*b*c+2*b-4*c+8 := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end2_g1 (b c : R) : tripleF 1 (b-1) (c-1) (mul (N (b+c-3)) (M 2))=b^3-b^2*c-7*b^2+5*b*c+16*b-8*c-6 := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end2_g2 (b c : R) : tripleF 1 (b-2) c (mul (N (b+c-3)) (M 2))=b^3-b^2*c-11*b^2+7*b*c+40*b-14*c-44 := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end2_h0 (b c : R) : tripleF 0 b (c-1) (mul (N (b+c-3)) (M 2))=2*b*(b^2-b*c-4*b+3*c+1) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end2_h1 (b c : R) : tripleF 0 (b-1) c (mul (N (b+c-3)) (M 2))=2*(b-1)*(b^2-b*c-7*b+4*c+10) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case32x (x : R) : tripleF 1 2 (x-1) (mul (N (x-1)) (M 3))=8 := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case22x (x : R) : tripleF 1 0 x (mul (N (x-1)) (M 2))=-4*x := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case2x2_g0 (x : R) : tripleF 1 x 0 (mul (N (x-1)) (M 2))=x*(x^2-5*x+8) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case2x2_h0 (x : R) : tripleF 0 x 1 (mul (N (x-1)) (M 2))=2*x*(x^2-6*x+7) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case2x2_g1 (x : R) : tripleF 1 (x-1) 1 (mul (N (x-1)) (M 2))=x^3-9*x^2+26*x-22 := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end1_g0 (b c : R) : tripleF 0 b (c-2) (mul (N (b+c-3)) (M 1))=b*(b-1)*(b-c) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem end1_g1 (b c : R) : tripleF 0 (b-1) (c-1) (mul (N (b+c-3)) (M 1))=(b-2)*(b-1)*(b-c-2) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case12x (x : R) : tripleF 0 2 (x-2) (mul (N (x-1)) (M 1))=-2*(x-2) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem case1x2 (x : R) : tripleF 0 x 0 (mul (N (x-1)) (M 1))=x*(x-2)*(x-1) := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem middle_one_form (x y : R) : tripleF x 1 y (N (x+y))=x*y := by
  simp [tripleF,mul,M,N,trace]
  grind

theorem good_both_pairs (hC : Cancel R) (h2 : (2:R)≠0)
    (a b c : R) (B : Mat R) (ha : a≠0) (hc : c≠0) (hd : det B≠0)
    (hL : Form (a+b-3) (mul (M c) B))
    (hR : Form (b+c-3) (mul B (M a)))
    (h111 : tripleF (a-1) (b-1) (c-1) B=0)
    (h201 : tripleF (a-2) b (c-1) B=0) : False := by
  have hdL : det (mul (M c) B)≠0 := by
    rw [det_mul,det_M]
    exact nzMul hC (nzNeg hc) hd
  let u := (mul (M c) B).a
  let q := (mul B (M a)).a
  have hu : u≠0 := form_first_nonzero _ _ hL hdL
  have hLe : mul (M c) B=scale u (N (a+b-3)) := form_eq _ _ hL
  have hRe : mul B (M a)=scale q (N (b+c-3)) := form_eq _ _ hR
  have hrel : mul (scale u (N (a+b-3))) (M a)=mul (M c) (scale q (N (b+c-3))) := by
    rw [← hLe,← hRe,mul_assoc]
  have hbc := both_form_relation hC a b c u q hu hrel
  have hb' : b=a+4 := by grind
  have hc' : c=a := by grind
  have t1 := right_transfer hC a (b+c-3) (a-1) (b-1) (c-1) B ha hd hR h111
  have t2 := right_transfer hC a (b+c-3) (a-2) b (c-1) B ha hd hR h201
  rw [hb',hc'] at t1 t2
  have eq1 : a+4+a-3=2*a+1 := by grind
  have eq2 : a+4-1=a+3 := by grind
  rw [eq1,eq2,symmetric111] at t1
  rw [eq1,symmetric201] at t2
  have h1 := hC 2 _ h2 t1
  have h2' := hC 4 _ (nz4 hC h2) t2
  exact nz8 hC h2 (by grind)

theorem good_end2 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (b c : R) (B : Mat R) (hb : b≠0) (hb1 : b-1≠0) (hd : det B≠0)
    (hR : Form (b+c-3) (mul B (M 2)))
    (g0 : tripleF 1 b (c-2) B=0)
    (g1 : tripleF 1 (b-1) (c-1) B=0)
    (g2 : tripleF 1 (b-2) c B=0)
    (h0 : tripleF 0 b (c-1) B=0)
    (h1 : tripleF 0 (b-1) c B=0) : False := by
  have g0' := right_transfer hC 2 (b+c-3) 1 b (c-2) B h2 hd hR g0
  have g1' := right_transfer hC 2 (b+c-3) 1 (b-1) (c-1) B h2 hd hR g1
  have g2' := right_transfer hC 2 (b+c-3) 1 (b-2) c B h2 hd hR g2
  have h0' := right_transfer hC 2 (b+c-3) 0 b (c-1) B h2 hd hR h0
  have h1' := right_transfer hC 2 (b+c-3) 0 (b-1) c B h2 hd hR h1
  rw [end2_g0] at g0'
  rw [end2_g1] at g1'
  rw [end2_g2] at g2'
  rw [end2_h0] at h0'
  rw [end2_h1] at h1'
  have hc0 : 5*b-c-12=0 := hC 2 _ h2 (by grind)
  have hcEq : c=5*b-12 := by grind
  have h0'' := hC (2*b) _ (nzMul hC h2 hb) h0'
  have h1'' := hC (2*(b-1)) _ (nzMul hC h2 hb1) h1'
  have hbEq : 2*b=3 := by grind
  have hc2 : 2*c= -9 := by grind
  have gscale : (8:R)*(b^3-b^2*c-7*b^2+5*b*c+16*b-8*c-6) =
      (2*b)^3-(2*b)^2*(2*c)-14*(2*b)^2+10*(2*b)*(2*c)+64*(2*b)-32*(2*c)-48 := by grind
  rw [g1',hbEq,hc2] at gscale
  have h144 : (144:R)=0 := by grind
  have h18 : (18:R)=0 := hC 8 18 (nz8 hC h2) (by grind)
  exact nz18 hC h2 h3 h18

theorem good32x (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (x : R) (B : Mat R) (hd : det B≠0)
    (hR : Form (x-1) (mul B (M 3)))
    (ht : tripleF 1 2 (x-1) B=0) : False := by
  have t := right_transfer hC 3 (x-1) 1 2 (x-1) B h3 hd hR ht
  rw [case32x] at t
  exact nz8 hC h2 t

theorem good22x (hC : Cancel R) (h2 : (2:R)≠0)
    (x : R) (B : Mat R) (hx : x≠0) (hd : det B≠0)
    (hR : Form (x-1) (mul B (M 2)))
    (ht : tripleF 1 0 x B=0) : False := by
  have t := right_transfer hC 2 (x-1) 1 0 x B h2 hd hR ht
  rw [case22x] at t
  exact hx (hC (-4) _ (nzNeg (nz4 hC h2)) t)

theorem good2x2 (hC : Cancel R) (h2 : (2:R)≠0)
    (x : R) (B : Mat R) (hx : x≠0) (hd : det B≠0)
    (hR : Form (x-1) (mul B (M 2)))
    (g0 : tripleF 1 x 0 B=0) (h0 : tripleF 0 x 1 B=0)
    (g1 : tripleF 1 (x-1) 1 B=0) : False := by
  have g0' := right_transfer hC 2 (x-1) 1 x 0 B h2 hd hR g0
  have h0' := right_transfer hC 2 (x-1) 0 x 1 B h2 hd hR h0
  have g1' := right_transfer hC 2 (x-1) 1 (x-1) 1 B h2 hd hR g1
  rw [case2x2_g0] at g0'
  rw [case2x2_h0] at h0'
  rw [case2x2_g1] at g1'
  have g0'' := hC x _ hx g0'
  have h0'' := hC (2*x) _ (nzMul hC h2 hx) h0'
  have hx' : x= -1 := by grind
  rw [hx'] at g0'' g1'
  exact h2 (by grind)

theorem good_end1 (hC : Cancel R) (h2 : (2:R)≠0) (hOne : (1:R)≠0)
    (b c : R) (B : Mat R) (hb : b≠0) (hb1 : b-1≠0) (hb2 : b-2≠0)
    (hd : det B≠0) (hR : Form (b+c-3) (mul B (M 1)))
    (g0 : tripleF 0 b (c-2) B=0) (g1 : tripleF 0 (b-1) (c-1) B=0) : False := by
  have g0' := right_transfer hC 1 (b+c-3) 0 b (c-2) B hOne hd hR g0
  have g1' := right_transfer hC 1 (b+c-3) 0 (b-1) (c-1) B hOne hd hR g1
  rw [end1_g0] at g0'
  rw [end1_g1] at g1'
  have q0 := hC (b*(b-1)) _ (nzMul hC hb hb1) g0'
  have q1 := hC ((b-2)*(b-1)) _ (nzMul hC hb2 hb1) g1'
  exact h2 (by grind)

theorem good12x (hC : Cancel R) (h2 : (2:R)≠0) (hOne : (1:R)≠0)
    (x : R) (B : Mat R) (hx2 : x-2≠0) (hd : det B≠0)
    (hR : Form (x-1) (mul B (M 1))) (ht : tripleF 0 2 (x-2) B=0) : False := by
  have t := right_transfer hC 1 (x-1) 0 2 (x-2) B hOne hd hR ht
  rw [case12x] at t
  exact hx2 (hC (-2) _ (nzNeg h2) t)

theorem good1x2 (hC : Cancel R) (hOne : (1:R)≠0)
    (x : R) (B : Mat R) (hx : x≠0) (hx1 : x-1≠0) (hx2 : x-2≠0)
    (hd : det B≠0) (hR : Form (x-1) (mul B (M 1))) (ht : tripleF 0 x 0 B=0) : False := by
  have t := right_transfer hC 1 (x-1) 0 x 0 B hOne hd hR ht
  rw [case1x2] at t
  exact hx1 (hC _ _ (nzMul hC hx hx2) t)

def midQ (x y : R) (B : Mat R) : R :=
  -(y-1)*B.a+B.c-(x-1)*(y-1)*B.b+(x-1)*B.e
theorem mid_zero_formula (x y : R) (B : Mat R) :
    tripleF x 0 y B=x*y*midQ x y B := by
  cases B; simp [tripleF,mul,M,trace,midQ]; grind
theorem mid_second (x y : R) (B : Mat R) :
    midQ (x+2) (y-2) B-2*midQ (x+1) (y-1) B+midQ x y B=2*B.b := by
  simp [midQ]; grind
theorem mid_first (x y : R) (B : Mat R) (hb : B.b=0) :
    midQ (x+1) (y-1) B-midQ x y B=B.a+B.e := by
  simp [midQ,hb]; grind
theorem mid_zero_form (hC : Cancel R) (h2 : (2:R)≠0) (x y : R) (B : Mat R)
    (hx : x≠0) (hy : y≠0) (hx1 : x+1≠0) (hy1 : y-1≠0)
    (hx2 : x+2≠0) (hy2 : y-2≠0)
    (h0 : tripleF x 0 y B=0)
    (h1 : tripleF (x+1) 0 (y-1) B=0)
    (h_2 : tripleF (x+2) 0 (y-2) B=0) : Form (x+y-1) B := by
  rw [mid_zero_formula] at h0 h1 h_2
  have q0 := hC _ _ (nzMul hC hx hy) h0
  have q1 := hC _ _ (nzMul hC hx1 hy1) h1
  have q2 := hC _ _ (nzMul hC hx2 hy2) h_2
  have t := mid_second x y B
  rw [q0,q1,q2] at t
  have hb : B.b=0 := hC 2 _ h2 (by grind)
  have t := mid_first x y B hb
  rw [q0,q1] at t
  have he : B.e = -B.a := by grind
  unfold midQ at q0
  exact ⟨hb,he,by grind⟩

theorem good_middle1 (hC : Cancel R) (x y : R) (B : Mat R)
    (hx : x≠0) (hy : y≠0) (hd : det B≠0)
    (hf : Form (x+y) B) (ht : tripleF x 1 y B=0) : False := by
  have hu := form_first_nonzero _ _ hf hd
  have heq := form_eq _ _ hf
  have t := congrArg (tripleF x 1 y) heq
  rw [ht,triple_scale,middle_one_form] at t
  exact (nzMul hC hu (nzMul hC hx hy)) (by grind)

theorem good21x (hC : Cancel R) (hOne : (1:R)≠0) (h2 : (2:R)≠0)
    (x : R) (B : Mat R) (hx1 : x-1≠0) (hx2 : x-2≠0)
    (hd : det B≠0) (h0 : tripleF 1 0 (x-1) B=0)
    (h1 : tripleF 2 0 (x-2) B=0) (ht : tripleF 1 1 (x-2) B=0) : False := by
  rw [mid_zero_formula] at h0 h1
  have q0 := hC _ _ (nzMul hC hOne hx1) h0
  have q1 := hC _ _ (nzMul hC h2 hx2) h1
  unfold midQ at q0 q1
  have hw : B.c=(x-2)*B.a := by grind
  have he : B.e = -B.a+(x-3)*B.b := by grind
  simp [tripleF,mul,M,trace] at ht
  have ha : B.a=0 := hC (x-2) _ hx2 (by grind)
  exact hd (by simp [det,ha,hw]; grind)

theorem good1x1 (hC : Cancel R) (x : R) (B : Mat R)
    (hx1 : x-1≠0) (hx2 : x-2≠0) (hx3 : x-3≠0)
    (hd : det B≠0) (h111 : tripleF 0 (x-1) 0 B=0)
    (h120 : tripleF 0 (x-2) 1 B=0) (h021 : tripleF 1 (x-2) 0 B=0) : False := by
  simp [tripleF,mul,M,trace] at h111 h120 h021
  have hw : B.c=0 := hC _ _ (nzMul hC hx1 hx2) (by grind)
  have ha : B.a=0 := hC _ _ (nzMul hC hx2 hx3) (by grind)
  have he : B.e=0 := hC _ _ (nzMul hC hx2 hx3) (by grind)
  exact hd (by simp [det,ha,hw,he])

theorem good222 (hC : Cancel R) (h2 : (2:R)≠0) 
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 1 2 0 B=0)
    (h1 : tripleF 2 1 0 B=0)
    (h2 : tripleF 0 2 1 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2
  have he : B.e=0 := hC 2 _ h2 (by grind)
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hw,he])

theorem good123 (hC : Cancel R) (h2 : (2:R)≠0) 
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 1 2 0 B=0)
    (h1 : tripleF 0 2 1 B=0)
    (h2 : tripleF 1 0 2 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2
  have he : B.e=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 2 _ h2 (by grind)
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hw,he])

theorem good132 (hC : Cancel R) (h2 : (2:R)≠0) 
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 1 2 0 B=0)
    (h1 : tripleF 0 2 1 B=0)
    (h2 : tripleF 1 0 2 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2
  have he : B.e=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 2 _ h2 (by grind)
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hw,he])

theorem good223 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 2 2 0 B=0)
    (h1 : tripleF 2 1 1 B=0)
    (h2 : tripleF 1 2 1 B=0)
    (h3 : tripleF 1 0 3 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2 h3
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 6 _ (nz6 hC h2 h3) (by grind)
  have hb : B.b=0 := hC 2 _ h2 (by grind)
  have he : B.e=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hb,hw,he])

theorem good232 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 2 2 0 B=0)
    (h1 : tripleF 2 1 1 B=0)
    (h2 : tripleF 1 3 0 B=0)
    (h3 : tripleF 1 2 1 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2 h3
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  have he : B.e=0 := hC 6 _ (nz6 hC h2 h3) (by grind)
  have hb : B.b=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hb,hw,he])

theorem good323 (hC : Cancel R) (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (B : Mat R) (hd : det B≠0)
    (h0 : tripleF 3 2 0 B=0)
    (h1 : tripleF 3 1 1 B=0)
    (h2 : tripleF 2 2 1 B=0)
    (h3 : tripleF 2 1 2 B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2 h3
  have ha' : B.a-B.c-B.e=0 := hC 2 _ h2 (by grind)
  have hb' : B.a+2*B.b-B.e=0 := hC 2 _ h2 (by grind)
  have hw : B.c=0 := by grind
  have hb : B.b=0 := hC 2 _ h2 (by grind)
  have he : B.e=0 := hC 6 _ (nz6 hC h2 h3) (by grind)
  have ha : B.a=0 := by grind
  exact hd (by simp [det,ha,hb,hw,he])

theorem good2212 (hC : Cancel R) (h2 : (2:R)≠0) 
    (B : Mat R) (hd : det B≠0)
    (h0 : blockF [2,1,1,0] B=0)
    (h1 : blockF [1,2,1,0] B=0)
    (h2 : blockF [1,1,0,2] B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2
  have he : B.e=0 := hC 2 _ h2 (by grind)
  have hw : B.c=0 := hC 2 _ h2 (by grind)
  have ha : B.a=0 := hC 2 _ h2 (by grind)
  exact hd (by simp [det,ha,hw,he])

theorem good21212 (hC : Cancel R) (h2 : (2:R)≠0) 
    (B : Mat R) (hd : det B≠0)
    (h0 : blockF [2,1,1,1,0] B=0)
    (h1 : blockF [1,1,1,1,1] B=0)
    (h2 : blockF [1,1,1,0,2] B=0) : False := by
  simp [tripleF,blockF,prodM,mul,M,trace,scalar] at h0 h1 h2
  have hwe : B.c+B.e=0 := hC 2 _ h2 (by grind)
  have haw : B.a-B.c=0 := hC 2 _ h2 (by grind)
  have he : B.e=0 := by grind
  have hw : B.c=0 := by grind
  have ha : B.a=0 := by grind
  exact hd (by simp [det,ha,hw,he])

end Ring
#print axioms mul_assoc
#print axioms det_mul
#print axioms det_M
#print axioms square_M
#print axioms pair_reverse
#print axioms triple_reverse
#print axioms pair_formula
#print axioms pair_four
#print axioms pair_three
#print axioms pair_three_reversed
#print axioms right_transfer
#print axioms both_form_relation
#print axioms good_both_pairs
#print axioms good_end2
#print axioms good32x
#print axioms good22x
#print axioms good2x2
#print axioms good_end1
#print axioms good12x
#print axioms good1x2
#print axioms mid_zero_form
#print axioms good_middle1
#print axioms good21x
#print axioms good1x1
#print axioms good222
#print axioms good123
#print axioms good132
#print axioms good223
#print axioms good232
#print axioms good323
#print axioms good2212
#print axioms good21212
end OddLayer39
