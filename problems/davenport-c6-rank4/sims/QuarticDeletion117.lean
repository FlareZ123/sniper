import WalshLowDegree117
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

namespace DavenportQuartic117
open DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportLowWalsh117

-- The fully symmetric polarization of the degree-four homogeneous part.
-- triCore is the sum of the six assignments of its three inputs; 1/24=4
-- in F5, so the four choices of the first input give the correct scale.
def quadCore (i j k l : Fin 4) (a x y z : V) : F :=
  4*(a i*triCore j k l x y z+a j*triCore i k l x y z+
     a k*triCore i j l x y z+a l*triCore i j k x y z)

def quarticMon (m : Mon) (a x y z : V) : F :=
  match m with
  | (b,[i,j,k,l]) => b*quadCore i j k l a x y z
  | _ => 0

def quartic (p : Poly) (a x y z : V) : F :=
  match p with
  | [] => 0
  | m::p => quarticMon m a x y z+quartic p a x y z

theorem tri_append (p q : Poly) (x y z : V) : tri (p++q) x y z=tri p x y z+tri q x y z := by
  induction p with
  | nil => simp [tri,Fin.zero_add]
  | cons m p ih => simp only [List.cons_append,tri,ih]; grind

theorem tri_scale (b : F) (p : Poly) (x y z : V) : tri (scale b p) x y z=b*tri p x y z := by
  induction p with
  | nil => simp [scale,tri,Fin.mul_zero]
  | cons m p ih =>
    rcases m with ⟨a,is⟩
    have he : triMon (b*a,is) x y z=b*triMon (a,is) x y z := by
      cases is with
      | nil => simp [triMon,Fin.mul_zero]
      | cons i is => cases is with
        | nil => simp [triMon,Fin.mul_zero]
        | cons j is => cases is with
          | nil => simp [triMon,Fin.mul_zero]
          | cons k is => cases is <;> simp [triMon,Fin.mul_zero] <;> grind
    simp only [scale,List.map_cons,tri,he] at ih ⊢; grind

-- Top degree three is invariant under translation. This is purely a
-- symbolic monomial-length argument, not enumeration of label values.
theorem tri_shiftMon (a : V) (is : List (Fin 4)) (h : is.length≤3) (x y z : V) :
    tri (shiftMon a is) x y z=triMon (1,is) x y z := by
  cases is with
  | nil => simp [shiftMon,tri,triMon]
  | cons i is => cases is with
    | nil => simp [shiftMon,varMul,scale,tri,triMon,Fin.zero_add,Fin.add_zero]
    | cons j is => cases is with
      | nil => simp [shiftMon,varMul,scale,tri,triMon,Fin.zero_add,Fin.add_zero]
      | cons k is =>
        have hn : is=[] := by simpa using h
        subst is
        simp [shiftMon,varMul,scale,tri,triMon,Fin.zero_add,Fin.add_zero,Fin.one_mul]

theorem tri_shift (a : V) (p : Poly) (hd : degreeLE 3 p) (x y z : V) :
    tri (shift a p) x y z=tri p x y z := by
  induction p with
  | nil => rfl
  | cons m p ih =>
    rcases m with ⟨b,is⟩
    have hm : is.length≤3 := hd (b,is) List.mem_cons_self
    have ht := ih (fun m' hm' => hd m' (List.mem_cons_of_mem _ hm'))
    simp only [shift,List.flatMap_cons,tri_append,tri_scale,tri_shiftMon a is hm,tri] at ht ⊢
    rw [ht]
    have he : b*triMon (1,is) x y z=triMon (b,is) x y z := by
      cases is with
      | nil => simp [triMon,Fin.mul_zero]
      | cons i is => cases is with
        | nil => simp [triMon,Fin.mul_zero]
        | cons j is => cases is with
          | nil => simp [triMon,Fin.mul_zero]
          | cons k is => cases is <;> simp [triMon,Fin.mul_zero,Fin.one_mul]
    rw [he]

theorem tri_diffMon (a : V) (is : List (Fin 4)) (h : is.length≤4) (x y z : V) :
    tri (diffMon a is) x y z=4*quarticMon (1,is) a x y z := by
  cases is with
  | nil => simp [diffMon,tri,quarticMon,Fin.mul_zero]
  | cons i is => cases is with
    | nil => simp [diffMon,varMul,scale,tri,triMon,quarticMon,Fin.zero_add,Fin.add_zero,Fin.mul_zero]
    | cons j is => cases is with
      | nil => simp [diffMon,varMul,scale,tri,triMon,quarticMon,Fin.zero_add,Fin.add_zero,Fin.mul_zero]
      | cons k is => cases is with
        | nil => simp [diffMon,varMul,scale,tri,triMon,quarticMon,Fin.zero_add,Fin.add_zero,Fin.mul_zero]
        | cons l is =>
          have hn : is=[] := by simpa using h
          subst is
          simp [diffMon,varMul,scale,tri,triMon,quarticMon,quadCore,Fin.zero_add,Fin.add_zero,Fin.one_mul]
          grind

theorem tri_diff (a : V) (p : Poly) (hd : degreeLE 4 p) (x y z : V) :
    tri (diff a p) x y z=4*quartic p a x y z := by
  induction p with
  | nil => simp [diff,tri,quartic,Fin.mul_zero]
  | cons m p ih =>
    rcases m with ⟨b,is⟩
    have hm : is.length≤4 := hd (b,is) List.mem_cons_self
    have ht := ih (fun m' hm' => hd m' (List.mem_cons_of_mem _ hm'))
    simp only [diff,List.flatMap_cons,tri_append,tri_scale,tri_diffMon a is hm,quartic] at ht ⊢
    rw [ht]
    have he : b*quarticMon (1,is) a x y z=quarticMon (b,is) a x y z := by
      cases is with
      | nil => simp [quarticMon,Fin.mul_zero]
      | cons i is => cases is with
        | nil => simp [quarticMon,Fin.mul_zero]
        | cons j is => cases is with
          | nil => simp [quarticMon,Fin.mul_zero]
          | cons k is => cases is with
            | nil => simp [quarticMon,Fin.mul_zero]
            | cons l is => cases is <;> simp [quarticMon,Fin.mul_zero,Fin.one_mul]
    grind

theorem quarticMon_add (m : Mon) (a b x y z : V) :
    quarticMon m (addV a b) x y z=quarticMon m a x y z+quarticMon m b x y z := by
  rcases m with ⟨c,is⟩
  cases is with
  | nil => simp [quarticMon,Fin.add_zero]
  | cons i is => cases is with
    | nil => simp [quarticMon,Fin.add_zero]
    | cons j is => cases is with
      | nil => simp [quarticMon,Fin.add_zero]
      | cons k is => cases is with
        | nil => simp [quarticMon,Fin.add_zero]
        | cons l is => cases is <;> simp [quarticMon,quadCore,addV] <;> grind

theorem quartic_add (p : Poly) (a b x y z : V) : quartic p (addV a b) x y z=quartic p a x y z+quartic p b x y z := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [quartic,quarticMon_add,ih]; grind

theorem quarticMon_mul (m : Mon) (s : F) (a x y z : V) :
    quarticMon m (mulV s a) x y z=s*quarticMon m a x y z := by
  rcases m with ⟨c,is⟩
  cases is with
  | nil => simp [quarticMon,Fin.mul_zero]
  | cons i is => cases is with
    | nil => simp [quarticMon,Fin.mul_zero]
    | cons j is => cases is with
      | nil => simp [quarticMon,Fin.mul_zero]
      | cons k is => cases is with
        | nil => simp [quarticMon,Fin.mul_zero]
        | cons l is => cases is <;> simp [quarticMon,quadCore,mulV,Fin.mul_zero] <;> grind

theorem quartic_mul (p : Poly) (s : F) (a x y z : V) : quartic p (mulV s a) x y z=s*quartic p a x y z := by
  induction p with
  | nil => simp [quartic,Fin.mul_zero]
  | cons m p ih => simp only [quartic,quarticMon_mul,ih]; grind

theorem quarticMon_diag (m : Mon) (x : V) (h : m.2.length=4) : quarticMon m x x x x=m.1*product m.2 x := by
  rcases m with ⟨b,is⟩
  cases is with
  | nil => simp at h
  | cons i is => cases is with
    | nil => simp at h
    | cons j is => cases is with
      | nil => simp at h
      | cons k is => cases is with
        | nil => simp at h
        | cons l is =>
          have hn : is=[] := by simpa using h
          subst is
          simp only [quarticMon,quadCore,triCore_diag,product,Fin.mul_one]; grind

-- R_a(x)=P(x+d+a/2)-P(x+d-a/2). Its degree is <=3.
def shiftedDiff (p : Poly) (d a : V) : Poly := shift (addV d (halfV a)) (diff a p)

theorem eval_shiftedDiff (p : Poly) (d a x : V) :
    eval (shiftedDiff p d a) x=eval p (addV (addV d (halfV a)) x)-eval p (addV (subV d (halfV a)) x) := by
  unfold shiftedDiff
  rw [eval_shift,eval_diff]
  have he : subV (addV (addV d (halfV a)) x) a=addV (subV d (halfV a)) x := by
    funext k; simp only [subV,addV,halfV]; grind
  rw [he]

theorem degree_shiftedDiff (p : Poly) (d a : V) (hd : degreeLE 4 p) : degreeLE 3 (shiftedDiff p d a) :=
  degree_shift _ (degree_diff a hd)

theorem tri_shiftedDiff (p : Poly) (d a : V) (hd : degreeLE 4 p) (x y z : V) :
    tri (shiftedDiff p d a) x y z=4*quartic p a x y z := by
  unfold shiftedDiff; rw [tri_shift _ _ (degree_diff a hd),tri_diff _ _ hd]

def avgDiff (p : Poly) (d a b : V) : Poly :=
  scale 3 (shiftedDiff p d (addV a b)++shiftedDiff p d (addV a (negV b)))

def signDiff (p : Poly) (d a b : V) : Poly :=
  scale 3 (shiftedDiff p d (addV a b)++scale (-1) (shiftedDiff p d (addV a (negV b))))

theorem degree_avgDiff (p : Poly) (d a b : V) (hd : degreeLE 4 p) : degreeLE 3 (avgDiff p d a b) :=
  degree_scale (degree_append (degree_shiftedDiff p d _ hd) (degree_shiftedDiff p d _ hd)) 3

theorem degree_signDiff (p : Poly) (d a b : V) (hd : degreeLE 4 p) : degreeLE 3 (signDiff p d a b) :=
  degree_scale (degree_append (degree_shiftedDiff p d _ hd) (degree_scale (degree_shiftedDiff p d _ hd) (-1))) 3

theorem tri_avgDiff (p : Poly) (d a b : V) (hd : degreeLE 4 p) (x y z : V) :
    tri (avgDiff p d a b) x y z=4*quartic p a x y z := by
  simp only [avgDiff,tri_scale,tri_append,tri_shiftedDiff p d _ hd,quartic_add]
  have he : negV b=mulV (-1) b := by funext k; simp only [negV,mulV]; grind
  rw [he,quartic_mul]; grind

theorem chi_pm (c u : C) : chi c u=1 ∨ chi c u= -1 := by
  unfold chi; split <;> simp_all

theorem diff_split (p : Poly) (d a b x : V) (s : F) (hs : s=1 ∨ s= -1) :
    eval (shiftedDiff p d (addV a (mulV s b))) x=
      eval (avgDiff p d a b) x+s*eval (signDiff p d a b) x := by
  simp only [avgDiff,signDiff,eval_scale,eval_append]
  rcases hs with hs|hs
  · subst s
    have he : mulV 1 b=b := by funext k; simp [mulV,Fin.one_mul]
    rw [he]; grind
  · subst s
    have he : mulV (-1) b=negV b := by funext k; simp only [mulV,negV]; grind
    rw [he]; grind

-- The two endpoint choices have values delta0(u) and zero respectively.
-- Their difference isolates the original extra singleton, independent of
-- the unknown retained endpoint b and of the translation d.
theorem quartic_class_equation (p : Poly) (hd : degreeLE 4 p) (ys : Fin 12 → V) (d a b : V) (g : Fin 12)
    (h : ∀ u, eval (shiftedDiff p d (addV a (mulV (chi (alpha g) u) b))) (signedVec ys idxs u)=(if u=0 then 1 else 0))
    (c : C) (hc : chi c 255= -1) (hs : ∀ i : Fin 12, alpha i≠c) (ha : avoids g c) :
    sumOver (sortedTriples.filter (fun t => tc t==c)) (fun t => quartic p a (ys t.1) (ys t.2.1) (ys t.2.2))=2 := by
  have h' : (fun u => eval (avgDiff p d a b) (signedVec ys idxs u)+chi (alpha g) u*eval (signDiff p d a b) (signedVec ys idxs u))=(fun u : C => if u=0 then (1:F) else 0) := by
    funext u; rw [← diff_split p d a b _ _ (chi_pm _ _),h u]
  have he := congrArg (fun f => walsh f c) h'
  change walsh (fun u => eval (avgDiff p d a b) (signedVec ys idxs u)+chi (alpha g) u*eval (signDiff p d a b) (signedVec ys idxs u)) c = walsh (fun u => if u=0 then 1 else 0) c at he
  rw [walsh_add,walsh_delta,walsh_shifted_avoiding (signDiff p d a b) (degree_signDiff p d a b hd) ys g c hc hs ha,walsh_eval_oddclass (avgDiff p d a b) (degree_avgDiff p d a b hd) ys c hc hs] at he
  have hf : contraction (avgDiff p d a b) ys=(fun t => 4*quartic p a (ys t.1) (ys t.2.1) (ys t.2.2)) := by
    funext t; exact tri_avgDiff p d a b hd _ _ _
  rw [hf,sumOver_mul] at he
  grind

#print axioms tri_shift
#print axioms tri_diff
#print axioms quartic_add
#print axioms quartic_mul
#print axioms quarticMon_diag
#print axioms tri_avgDiff
#print axioms diff_split
#print axioms quartic_class_equation
end DavenportQuartic117
