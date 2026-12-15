import PunctureCenter132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! Eliminate every free coefficient simultaneously by fixed combinations
of the ten curvature rows. A checked affine center cover then leaves only
its (usually 1 or 5) candidate centers. No rank computation is trusted. -/
namespace DavenportUniversalCenter2
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132

def gap {n : Nat} (r : LinRow n) (x : Vec n) : F := dot r.coeff x - r.rhs

theorem satisfies_iff_gap {n : Nat} (r : LinRow n) (x : Vec n) :
    Satisfies r x ↔ gap r x=0 := by
  unfold Satisfies gap
  grind

theorem gap_zero {n : Nat} (x : Vec n) : gap (zeroLin n) x=0 := by
  simp [gap,zeroLin,dot_zero]

theorem gap_add {n : Nat} (r s : LinRow n) (x : Vec n) :
    gap (addLin r s) x=gap r x+gap s x := by
  simp only [gap,addLin,dot_add]
  grind

theorem gap_scale {n : Nat} (a : F) (r : LinRow n) (x : Vec n) :
    gap (scaleLin a r) x=a*gap r x := by
  simp only [gap,scaleLin,dot_scale]
  grind

def curvFunc (x v : V) : Coeff :=
  add (add (basisEval (add x v)) (basisEval (sub x v))) (scale (-2) (basisEval x))

theorem gap_curv (a : Coeff) (x v : V) :
    gap (curvRow a v) x=dot a (curvFunc x v) := by
  have h := poly_curvature a x v
  unfold polyAt at h
  simp only [gap,curvRow,curvFunc,dot_add_right,dot_scale_right]
  grind

def curvAt (x : V) (i : Nat) : Coeff := ((curvProbes[i]?).map (curvFunc x)).getD (zero 35)

theorem gap_curvAt (a : Coeff) (x : V) (i : Nat) :
    gap (linAt (centerRows a) i) x=dot a (curvAt x i) := by
  unfold linAt centerRows curvAt
  rw [List.getElem?_map]
  cases h : curvProbes[i]? with
  | none =>
    simp only [Option.map_none,Option.getD_none,gap_zero]
    rw [dot_comm,dot_zero]
  | some v => exact gap_curv a x v

def weightFunc (x : V) (es : List Entry) : Coeff :=
  match es with
  | [] => zero 35
  | (i,a)::es => add (scale a (curvAt x i)) (weightFunc x es)

theorem gap_weightedCurv (a : Coeff) (es : List Entry) (x : V) :
    gap (combineLin (centerRows a) es) x=dot a (weightFunc x es) := by
  induction es with
  | nil => simp only [combineLin,weightFunc,gap_zero]; rw [dot_comm,dot_zero]
  | cons e es ih =>
    rcases e with ⟨i,b⟩
    simp only [combineLin,weightFunc,gap_add,gap_scale,gap_curvAt,ih,dot_add_right,dot_scale_right]

def checkUniversal {k : Nat} (cert : AffineCert 35 k) (es : List Entry) : Bool :=
  (List.finRange k).all (fun j=>eqCheck (combineLin (centerRows (cert.dirs j)) es) (zeroLin 4))

def universalRows {k : Nat} (cert : AffineCert 35 k) (ws : List (List Entry)) : List (LinRow 4) :=
  ws.map (fun es=>combineLin (centerRows cert.offset) es)

theorem universal_row_sound {k : Nat} (cert : AffineCert 35 k) (es : List Entry)
    (t : Vec k) (x : V) (hcheck : checkUniversal cert es=true)
    (hr : ∀ r∈centerRows (affine cert t),Satisfies r x) :
    Satisfies (combineLin (centerRows cert.offset) es) x := by
  have hdir (j : Fin k) : dot (cert.dirs j) (weightFunc x es)=0 := by
    rw [←gap_weightedCurv,eqCheck_eq _ _ (List.all_eq_true.mp hcheck j (List.mem_finRange j)),gap_zero]
  have h := (satisfies_iff_gap _ _).mp (combineLin_holds _ es x hr)
  rw [gap_weightedCurv,affine,dot_add,dot_sumVecFin] at h
  simp only [dot_scale,hdir,Fin.mul_zero,sumFin_zero,Fin.add_zero] at h
  exact (satisfies_iff_gap _ _).mpr ((gap_weightedCurv _ _ _).trans h)

theorem universal_rows_sound {k : Nat} (cert : AffineCert 35 k) (ws : List (List Entry))
    (t : Vec k) (x : V) (hcheck : ws.all (checkUniversal cert)=true)
    (hr : ∀ r∈centerRows (affine cert t),Satisfies r x) :
    ∀ r∈universalRows cert ws,Satisfies r x := by
  intro r hm
  obtain ⟨es,he,rfl⟩ := List.mem_map.mp hm
  exact universal_row_sound cert es t x (List.all_eq_true.mp hcheck es he) hr

-- Only the few surviving centers ever need these direct residual equations.
def directRows {k : Nat} (cert : AffineCert 35 k) (x : V) : List (LinRow k) :=
  (zero 4::curvProbes).map (fun v=> project cert ⟨add (basisEval (add x v)) (basisEval (sub x v)),0⟩)

theorem directRows_sound {k : Nat} (cert : AffineCert 35 k) (t : Vec k) (x : V)
    (h : ∀ v∈zero 4::curvProbes,polyAt (affine cert t) (add x v)+polyAt (affine cert t) (sub x v)=0) :
    ∀ r∈directRows cert x,Satisfies r t := by
  intro r hr
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hr
  apply project_holds
  change dot (add (basisEval (add x v)) (basisEval (sub x v))) (affine cert t)=0
  rw [dot_add,dot_comm (basisEval (add x v)),dot_comm (basisEval (sub x v))]
  exact h v hv

def checkDomain {k j : Nat} (base : List (LinRow 35)) (cert : AffineCert 35 k)
    (ws : List (List Entry)) (center : AffineCert 4 j)
    (U : V) (allowed : List V) (duals : Vec j→List Entry) : Bool :=
  checkAffine base cert && ws.all (checkUniversal cert) && checkAffine (universalRows cert ws) center &&
  (allVecs j).all (fun v=>let x:=affine center v;
    containsVec allowed (labelOfCenter U x) || residualCheck (directRows cert x) (duals v))

theorem checkDomain_sound {k j : Nat} (base : List (LinRow 35)) (cert : AffineCert 35 k)
    (ws : List (List Entry)) (center : AffineCert 4 j) (U x : V) (allowed : List V)
    (duals : Vec j→List Entry) (a : Coeff) (h : checkDomain base cert ws center U allowed duals=true)
    (hb : ∀ r∈base,Satisfies r a) (hc : polyAt a x=0)
    (hr : ∀ v∈zero 4::curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0) : labelOfCenter U x∈allowed := by
  simp only [checkDomain,Bool.and_eq_true] at h
  let t : Vec k := fun i=>a (cert.free i)
  have he : a=affine cert t := affine_sound base cert a h.1.1.1 hb
  have hrows : ∀ r∈centerRows (affine cert t),Satisfies r x := by
    rw [←he]
    exact centerRows_holds a x hc (fun v hv=>hr v (List.mem_cons_of_mem _ hv))
  have hu := universal_rows_sound cert ws t x h.1.1.2 hrows
  let u : Vec j := fun i=>x (center.free i)
  have hx : x=affine center u := affine_sound _ center x h.1.2 hu
  have hh := List.all_eq_true.mp h.2 u (allVecs_contains j u)
  change (containsVec allowed (labelOfCenter U (affine center u)) || residualCheck (directRows cert (affine center u)) (duals u))=true at hh
  rw [←hx] at hh
  rcases Bool.or_eq_true_iff.mp hh with hmem|hdual
  · exact containsVec_mem _ _ hmem
  · exfalso
    apply residualCheck_sound _ _ t hdual
    apply directRows_sound
    rw [←he]
    exact hr

#print axioms gap_curv
#print axioms universal_row_sound
#print axioms directRows_sound
#print axioms checkDomain_sound
end DavenportUniversalCenter2
