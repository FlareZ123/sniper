import Std
namespace GohOverlap11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def M : Nat := 4096
def D : Nat := 8702746624000
def eps : Nat := D/2000
def shift : Nat := D/11+23*D/1000
def ms : List Nat := [1,2,11,13,17,19,22,23]
def ks : List Nat := [4,5,6,7,8,9,10]

def loss (A B C lo hi : Nat) : Nat :=
  if A < hi then 0 else
  let e := 2*A+C-D
  let base := min (3*lo*e-4*lo*lo) (3*hi*e-4*hi*hi)/3
  let G := min (lo*e-lo*lo) (hi*e-hi*hi)
  ms.foldl (fun best m =>
    let J := D/m
    if J <= lo then best else
    (List.range' 1 ((m+1)/2)).foldl (fun best r =>
      let R := r*J
      if 2*R+hi < 2*A || 2*R+lo > 2*B+J then best else
      let dl := A-R
      let rho := 2*(R-B)
      if hi <= 2*dl || J <= rho+lo then best else
      min best (max (G-(hi-2*dl)*(J-rho-lo)) (lo*((2*r-1)*J+C-D)))) best) base

def done (n d : Nat) (ys : List (Nat × Nat)) : Bool :=
  ys.any fun (yn,yd) => 10000*n*yn < 716*d*yd

def boxSafe (a b c d : Nat) : Bool :=
  let A := a*(D/M); let B := b*(D/M)
  let C := c*(D/M); let E := d*(D/M)
  if E <= A || 10*B <= D then true else
  let W := E-A; let U := D-C
  let (nO,dO) := if A >= eps then (W+eps,2*E) else if C>0 then (C-A+eps,2*C) else (1,1)
  let (nD,dD) := if A >= shift then (W+shift,3*E) else if C>0 then (C-A+shift,3*C) else (1,1)
  let L := max A (min (2*A-D/11) (D/2))
  let ys := [(B,D),(U,D)] ++ (if L>0 then [(U*L+B*B,2*D*L)] else [])
  let cap := 10000*W*W < 4*716*E*D
  let check := fun ys => (cap || done nO dO ys) && (done nD dD ys || done nO dO ys)
  if check ys then true else
  check (ys ++ ks.map (fun k => let hi := D*k/100; let lo := hi-eps; (B*B-loss A B C lo hi,B*D)))

def cover : Nat → Nat → Nat → Nat → Nat → Bool
| 0,a,b,c,d => boxSafe a b c d
| n+1,a,b,c,d =>
  if boxSafe a b c d then true else
  let x := (a+b)/2; let y := (c+d)/2
  cover n a x c y && cover n x b c y && cover n a x y d && cover n x b y d
private theorem cover_join (n a b c d : Nat)
    (h1 : cover n a ((a+b)/2) c ((c+d)/2) = true)
    (h2 : cover n ((a+b)/2) b c ((c+d)/2) = true)
    (h3 : cover n a ((a+b)/2) ((c+d)/2) d = true)
    (h4 : cover n ((a+b)/2) b ((c+d)/2) d = true) :
    cover (n+1) a b c d = true := by simp [cover,h1,h2,h3,h4]
private theorem cover_safe (n a b c d : Nat) (h : boxSafe a b c d = true) :
    cover n a b c d = true := by cases n <;> simp [cover,h]
private theorem cert_0_0 : cover 9 0 512 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_1 : cover 9 0 512 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_2 : cover 9 0 512 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_3 : cover 9 0 512 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_4 : cover 9 0 512 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_5 : cover 9 0 512 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_6 : cover 9 0 512 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_7 : cover 9 0 512 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_0 : cover 9 512 1024 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_1 : cover 9 512 1024 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_2 : cover 9 512 1024 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_3 : cover 9 512 1024 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_4 : cover 9 512 1024 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_5 : cover 9 512 1024 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_6 : cover 9 512 1024 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_7 : cover 9 512 1024 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_0 : cover 9 1024 1536 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_1 : cover 9 1024 1536 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_2 : cover 9 1024 1536 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_3 : cover 9 1024 1536 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_4 : cover 9 1024 1536 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_5 : cover 9 1024 1536 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_6 : cover 9 1024 1536 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_7 : cover 9 1024 1536 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_0 : cover 9 1536 2048 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_1 : cover 9 1536 2048 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_2 : cover 9 1536 2048 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_3 : cover 9 1536 2048 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_4 : cover 9 1536 2048 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_5 : cover 9 1536 2048 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_6 : cover 9 1536 2048 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_7 : cover 9 1536 2048 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_0 : cover 9 2048 2560 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_1 : cover 9 2048 2560 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_2 : cover 9 2048 2560 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_3 : cover 9 2048 2560 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_4 : cover 9 2048 2560 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_5 : cover 9 2048 2560 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_6 : cover 9 2048 2560 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_7 : cover 9 2048 2560 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_0 : cover 9 2560 3072 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_1 : cover 9 2560 3072 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_2 : cover 9 2560 3072 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_3 : cover 9 2560 3072 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_4 : cover 9 2560 3072 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_5 : cover 9 2560 3072 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_6 : cover 9 2560 3072 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_7 : cover 9 2560 3072 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_0 : cover 9 3072 3584 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_1 : cover 9 3072 3584 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_2 : cover 9 3072 3584 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_3 : cover 9 3072 3584 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_4 : cover 9 3072 3584 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_5 : cover 9 3072 3584 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_6 : cover 9 3072 3584 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_7 : cover 9 3072 3584 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_0 : cover 9 3584 4096 0 512 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_1 : cover 9 3584 4096 512 1024 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_2 : cover 9 3584 4096 1024 1536 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_3 : cover 9 3584 4096 1536 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_4 : cover 9 3584 4096 2048 2560 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_5 : cover 9 3584 4096 2560 3072 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_6 : cover 9 3584 4096 3072 3584 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_7 : cover 9 3584 4096 3584 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

theorem dyadic_certificate : cover 12 0 M 0 M = true := by
  unfold M
  apply cover_join <;> apply cover_join <;> apply cover_join
  · exact cert_0_0
  · exact cert_1_0
  · exact cert_0_1
  · exact cert_1_1
  · exact cert_2_0
  · exact cert_3_0
  · exact cert_2_1
  · exact cert_3_1
  · exact cert_0_2
  · exact cert_1_2
  · exact cert_0_3
  · exact cert_1_3
  · exact cert_2_2
  · exact cert_3_2
  · exact cert_2_3
  · exact cert_3_3
  · exact cert_4_0
  · exact cert_5_0
  · exact cert_4_1
  · exact cert_5_1
  · exact cert_6_0
  · exact cert_7_0
  · exact cert_6_1
  · exact cert_7_1
  · exact cert_4_2
  · exact cert_5_2
  · exact cert_4_3
  · exact cert_5_3
  · exact cert_6_2
  · exact cert_7_2
  · exact cert_6_3
  · exact cert_7_3
  · exact cert_0_4
  · exact cert_1_4
  · exact cert_0_5
  · exact cert_1_5
  · exact cert_2_4
  · exact cert_3_4
  · exact cert_2_5
  · exact cert_3_5
  · exact cert_0_6
  · exact cert_1_6
  · exact cert_0_7
  · exact cert_1_7
  · exact cert_2_6
  · exact cert_3_6
  · exact cert_2_7
  · exact cert_3_7
  · exact cert_4_4
  · exact cert_5_4
  · exact cert_4_5
  · exact cert_5_5
  · exact cert_6_4
  · exact cert_7_4
  · exact cert_6_5
  · exact cert_7_5
  · exact cert_4_6
  · exact cert_5_6
  · exact cert_4_7
  · exact cert_5_7
  · exact cert_6_6
  · exact cert_7_6
  · exact cert_6_7
  · exact cert_7_7

theorem overlap_count (b c s t : Nat) (h1 : t ≤ c)
    (h2 : 2*(b+c) ≤ s+b+(c-t)) : t+b+c ≤ s := by omega

theorem packing (r e f g k : Nat) (hk : g ≤ k)
    (he : e>0 → r+f ≤ g) (hf : f>0 → r+e ≤ g) :
    min (k+g) r + min k e + min k f ≤ k+g := by
  by_cases h : e=0 <;> by_cases i : f=0 <;> simp_all <;> omega

def pollardLoss (p a b u : Nat) : Nat :=
  (List.range' 1 (min a b)).foldl (fun best k => max best (k*(min p (a+b-k)-u))) 0
def parityCandidates (p c u t : Nat) : List (Nat × Nat) :=
  (List.range (c+1)).flatMap fun a =>
    (List.range (u+1)).filterMap fun v =>
      let b := c-a
      let w := u-v
      let cross := pollardLoss p a b w
      if v≤p && w≤p && pollardLoss p a a v+cross ≤ a*(c-t) && pollardLoss p b b v+cross ≤ b*(c-t) then some (a,v) else none
def cd (p a b : Nat) : Nat := if a=0 || b=0 then 0 else min p (a+b-1)
def sliceCandidates (p b c u t : Nat) : List (Nat × Nat × Nat) :=
  (parityCandidates p c u t).flatMap fun (a,v) =>
    (List.range (b+1)).filterMap fun d =>
      let e := b-d; let f := c-a
      if max (cd p (a+d) d) (cd p (f+e) e) ≤ p-v &&
         max (cd p (a+d) e) (cd p (f+e) d) ≤ p-(u-v)
      then some (a,v,d) else none

theorem even_exclusions :
  sliceCandidates 19 9 9 12 8 = [] ∧
  sliceCandidates 37 17 18 23 16 = [] ∧
  sliceCandidates 41 19 18 27 17 = [] ∧
  sliceCandidates 83 37 39 54 36 = [] ∧
  sliceCandidates 97 43 45 64 42 = [] := by decide
#print axioms dyadic_certificate
#print axioms overlap_count
#print axioms packing
#print axioms even_exclusions
end GohOverlap11
