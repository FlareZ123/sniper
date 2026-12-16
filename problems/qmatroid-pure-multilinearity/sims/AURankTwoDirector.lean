import Std
namespace AURankTwoDirector
variable {F : Type} [Lean.Grind.CommRing F]

-- The normalized pair for n=5 has these determinant coefficient identities.
theorem five_top (c d c' d' : F) :
    (d*c' + (c+d)*d' - d'*c - (c'+d')*d = 0) := by grind

theorem five_e0 (c d c' d' : F) :
    (c+d)*c' - (c'+d')*c = d*c' - d'*c := by grind

-- n=6 normalized f=1, f'=0, d'=0, e'=1.
-- The p6 and p5 equations give h=d+1, g=d+u, c=h*e-g.
theorem six_remainders
    (a b c d e u w a' b' h g : F)
    (hh : h = d+1) (hg : g = d+u) (hc : c = h*e-g) :
    let p0 := a*h-a'*c
    let p1 := b*h-a'*d-b'*c
    let p2 := a+w*h-a'*e-b'*d
    let p3 := b+(c+g)*h-a'-b'*e-h*c
    let p4 := w+h*h-b'-h*d
    p0-h*p2+h*h*p4 = g*a'-h*(b'-h*h) ∧
    p1-h*p3 = a'+g*(b'-h*h) := by
  dsimp
  constructor <;> grind

theorem six_nonzero
    (a b c d e u w a' b' h g : F)
    (hh : h = d+1) (hg : g = d+u) (hc : c = h*e-g)
    (rootfree : g*g+h ≠ 0) (avoid : w ≠ d*d+d)
    (cancel : ∀ x y : F, x ≠ 0 → x*y = 0 → y = 0)
    (p0 : a*h-a'*c = 0)
    (p1 : b*h-a'*d-b'*c = 0)
    (p2 : a+w*h-a'*e-b'*d = 0)
    (p3 : b+(c+g)*h-a'-b'*e-h*c = 0)
    (p4 : w+h*h-b'-h*d = 0) : False := by
  have hr := six_remainders a b c d e u w a' b' h g hh hg hc
  dsimp at hr
  rw [p0,p1,p2,p3,p4] at hr
  have r1 : g*a' - h*(b'-h*h) = 0 := by
    have H := hr.1
    clear hh hg hc rootfree avoid cancel p0 p1 p2 p3 p4 hr
    grind
  have r2 : a'+g*(b'-h*h) = 0 := by
    have H := hr.2
    clear hh hg hc rootfree avoid cancel p0 p1 p2 p3 p4 hr r1
    grind
  have r3 : (g*g+h)*(b'-h*h)=0 := by
    clear hh hg hc rootfree avoid cancel p0 p1 p2 p3 p4 hr
    grind
  have r4 := cancel (g*g+h) (b'-h*h) rootfree r3
  apply avoid
  clear hg hc rootfree cancel p0 p1 p2 p3 hr r1 r2 r3
  grind

-- Universal product identities, with the precise coefficient vectors.
def coeff (xs ys : List F) (i : Nat) : F :=
  (List.range (i+1)).foldl (fun s j => s + xs[j]?.getD 0 * ys[i-j]?.getD 0) 0

def detCoeff (N D N' D' : List F) (i : Nat) : F :=
  coeff N D' i - coeff N' D i

theorem five_coeff4 (a b c d e a' b' c' d' e' : F) :
    detCoeff [a,b,0,c+d,d] [c,d,e] [a',b',0,c'+d',d'] [c',d',e'] 4 = 0 := by
  simp [detCoeff, coeff, List.range, List.range.loop]
  grind

theorem five_top_normalized (a b c d a' b' c' d' : F) :
    detCoeff [a,b,0,c+d,d] [c,d,1] [a',b',0,c'+d',d'] [c',d',0] 6 = -d' ∧
    detCoeff [a,b,0,c+d,d] [c,d,1] [a',b',0,c'+d',d'] [c',d',0] 5 = -(c'+d') := by
  constructor <;> simp [detCoeff, coeff, List.range, List.range.loop] <;> grind

theorem six_top_normalized (a b c d e u w a' b' c' d' e' : F) :
    detCoeff [a,b,w,c+d+u,d+1] [c,d,e,1] [a',b',0,c'+d',d'] [c',d',e',0] 7 = -d' := by
  simp [detCoeff, coeff, List.range, List.range.loop]
  grind

theorem six_next_normalized (a b c d e u w a' b' c' e' : F) :
    detCoeff [a,b,w,c+d+u,d+1] [c,d,e,1] [a',b',0,c',0] [c',0,e',0] 6 =
      (d+1)*e'-c' ∧
    detCoeff [a,b,w,c+d+u,d+1] [c,d,e,1] [a',b',0,c',0] [c',0,e',0] 5 =
      (c+d+u)*e'-c'*e := by
  constructor <;> simp [detCoeff, coeff, List.range, List.range.loop] <;> grind

-- Concrete base fields 2,3,4,5. F4 uses the basis 1,alpha, alpha^2=alpha+1.
def fa (q a b : Nat) : Nat := if q == 4 then a ^^^ b else (a+b)%q
def fs (q a b : Nat) : Nat := if q == 4 then a ^^^ b else (a+q-b)%q
def fm (q a b : Nat) : Nat :=
  if q == 4 then
    (#[#[0,0,0,0],#[0,1,2,3],#[0,2,3,1],#[0,3,1,2]])[a]![b]!
  else (a*b)%q

def monics (q d : Nat) : List (List Nat) :=
  match d with
  | 0 => [[1]]
  | d+1 => (List.range q).flatMap (fun x => (monics q d).map (fun xs => x::xs))

def divides (q : Nat) (f g : List Nat) : Bool := Id.run do
  let mut r := f.toArray
  for k in List.range (f.length-g.length+1) |>.reverse do
    let a := r[k+g.length-1]!
    for j in List.range g.length do
      r := r.set! (k+j) (fs q r[k+j]! (fm q a g[j]!))
  return r.toList.all (· == 0)

def irred (q : Nat) (p : List Nat) : Bool :=
  (List.range ((p.length-1)/2)).all fun d =>
    (monics q (d+1)).all fun g => !(divides q p g)

def goodUW (q u w : Nat) : Bool :=
  (List.range q).all fun d =>
    fa q (fm q (fa q d u) (fa q d u)) (fa q d 1) != 0 &&
    fa q (fm q d d) d != w

def hasCollision (q u w : Nat) (p : List Nat) : Bool :=
  (List.range q).any fun c =>
  (List.range q).any fun C =>
  (List.range q).any fun e =>
  (List.range q).any fun b =>
    let E := fs q (fa q (fa q e C) 1) p[6]!
    let B := fa q (fa q (fa q p[4]! C) u) (fm q w E)
    let A := fa q (fa q (fs q (fa q (fs q p[3]! c) (fm q u C)) (fm q B e)) w) (fm q b E)
    let a := fs q (fs q (fm q B c) (fm q b C)) p[1]!
    fs q (fs q (fm q (fa q C 1) e) (fm q (fa q c u) E)) 1 == p[5]! &&
    fs q (fs q (fs q (fm q A e) (fm q w C)) b) (fm q a E) == p[2]! &&
    fs q (fm q A c) (fm q a C) == p[0]!

def check5 (q : Nat) (p : List Nat) : Bool := p[4]! != 0 && irred q p
def check6 (q u w : Nat) (p : List Nat) : Bool := goodUW q u w && irred q p && !(hasCollision q u w p)

theorem cert5_q2 : check5 2 [1,1,1,0,1,0,1] = true := by decide +kernel
theorem cert5_q3 : check5 3 [1,0,2,0,1,0,1] = true := by decide +kernel
theorem cert5_q4 : check5 4 [2,1,0,0,1,0,1] = true := by decide +kernel
theorem cert5_q5 : check5 5 [2,0,0,0,1,0,1] = true := by decide +kernel
theorem cert6_q2 : check6 2 0 1 [1,0,0,0,0,0,1,1] = true := by decide +kernel
theorem cert6_q3 : check6 3 2 1 [1,2,1,0,0,0,0,1] = true := by decide +kernel
theorem cert6_q4 : check6 4 2 2 [3,2,0,3,0,0,0,1] = true := by decide +kernel
theorem cert6_q5 : check6 5 0 3 [2,0,2,3,4,0,0,1] = true := by decide +kernel

#print axioms five_coeff4
#print axioms five_top_normalized
#print axioms six_top_normalized
#print axioms six_next_normalized
#print axioms six_nonzero
#print axioms cert5_q2
#print axioms cert5_q3
#print axioms cert5_q4
#print axioms cert5_q5
#print axioms cert6_q2
#print axioms cert6_q3
#print axioms cert6_q4
#print axioms cert6_q5

end AURankTwoDirector
