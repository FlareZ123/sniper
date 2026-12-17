import PunctureBridge132
import PunctureCenter132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! From the actual occurrence-preserving replacement bridge to the compressed
pencil certificate. The output is a genuine endpoint containment theorem. -/
namespace DavenportPuncturePencilBridge132
open DavenportExact42 DavenportCoefficient117 DavenportCentered117
open DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportPunctureBridge132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132

def baseRows (ys : Fin 12→V) (g : Fin 12) : List DavenportPunctureDual132.Row :=
  ((masks.filter (fun u=> !(selected u g))).map (fun u=>
    DavenportPunctureDual132.evalRow (negativeOddSum (selectedList ys u)) (if u=0 then 1 else 0)))

def baseMatrix (ys : Fin 12→V) (g : Fin 12) : List (LinRow 35) := (baseRows ys g).map ofRow

def outsideSum (ys : Fin 12→V) (g : Fin 12) : V := sumV (idxs.map (replace ys g zeroV))

theorem sumV_map_coord {α : Type} (ls : List α) (f : α→V) (i : Fin 4) :
    sumV (ls.map f) i=sumOn ls (fun j=>f j i) := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp only [List.map_cons,sumV,addV,sumOn,ih]

theorem replacement_sum (ys : Fin 12→V) (g : Fin 12) (z : V) :
    sumV (idxs.map (replace ys g z))=addV (outsideSum ys g) z := by
  funext k
  unfold outsideSum addV
  rw [sumV_map_coord,sumV_map_coord]
  have he : (fun i=>replace ys g z i k) = (fun i=>replace ys g zeroV i k+(if i=g then z k else 0)) := by
    funext i; by_cases h : i=g <;> simp [replace,h,zeroV,Fin.zero_add,Fin.add_zero]
  rw [he,sumOn_add]
  unfold idxs
  rw [sumOn_delta _ (List.nodup_finRange 12)]
  simp [List.mem_finRange]

theorem replacement_total (ys : Fin 12→V) (g : Fin 12) (z : V) :
    negativeOddSum (singletonList (replace ys g z))=subV zeroV (addV (outsideSum ys g) z) := by
  unfold negativeOddSum singletonList
  simp only [List.map_map,Function.comp_def]
  rw [replacement_sum]

theorem actual_label_center (ys : Fin 12→V) (g : Fin 12) (z : V) :
    labelOfCenter (outsideSum ys g) (halfV (negativeOddSum (singletonList (replace ys g z))))=z := by
  rw [replacement_total]
  funext k
  simp only [labelOfCenter,sub,neg,DavenportPunctureLinear132.scale,halfV,subV,zeroV,addV]
  grind

theorem reflect_center (S v : V) : subV S (addV (halfV S) v)=sub (halfV S) v := by
  funext k
  simp only [subV,addV,halfV,sub]
  grind

theorem probes_eq : probes=zeroV::curvProbes := rfl

theorem actual_base_holds (ys : Fin 12→V) (g : Fin 12) (z : V) (p : Poly) (a : Coeff)
    (he : ∀ x,DavenportPunctureDual132.eval p x=polyAt a x)
    (hp : ∀ r∈punctureRows ys g z,DavenportPunctureDual132.Holds r p) :
    ∀ r∈baseMatrix ys g,Satisfies r a := by
  intro r hr
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
  have hm : s∈punctureRows ys g z := List.mem_append_left _ hs
  exact ofRow_satisfies _ p a he (hp s hm)

theorem actual_reflection (ys : Fin 12→V) (g : Fin 12) (z : V) (p : Poly) (a : Coeff)
    (he : ∀ x,DavenportPunctureDual132.eval p x=polyAt a x)
    (hp : ∀ r∈punctureRows ys g z,DavenportPunctureDual132.Holds r p)
    (v : V) (hv : v∈probes) :
    let S := negativeOddSum (singletonList (replace ys g z));
    let c := halfV S;
    polyAt a (add c v)+polyAt a (sub c v)=0 := by
  let S := negativeOddSum (singletonList (replace ys g z))
  let c := halfV S
  have hm : reflRow S (addV c v)∈punctureRows ys g z := by
    unfold punctureRows
    apply List.mem_append_right
    exact List.mem_map.mpr ⟨v,hv,rfl⟩
  have h := hp _ hm
  change 1*DavenportPunctureDual132.eval p (addV c v) +
    (1*DavenportPunctureDual132.eval p (subV S (addV c v)) + 0)=0 at h
  simp only [Fin.one_mul,Fin.add_zero,he] at h
  have hrefl : subV S (addV c v)=sub c v := reflect_center S v
  rw [hrefl] at h
  exact h

theorem actual_center_zero (ys : Fin 12→V) (g : Fin 12) (z : V) (p : Poly) (a : Coeff)
    (he : ∀ x,DavenportPunctureDual132.eval p x=polyAt a x)
    (hp : ∀ r∈punctureRows ys g z,DavenportPunctureDual132.Holds r p) :
    polyAt a (halfV (negativeOddSum (singletonList (replace ys g z))))=0 := by
  have h := actual_reflection ys g z p a he hp zeroV (by rw [probes_eq]; exact List.mem_cons_self)
  let c := halfV (negativeOddSum (singletonList (replace ys g z)))
  change polyAt a (add c zeroV)+polyAt a (sub c zeroV)=0 at h
  have ha : add c zeroV=c := by funext i; simp [add,zeroV,Fin.add_zero]
  have hs : sub c zeroV=c := by funext i; simp only [sub,zeroV]; grind
  rw [ha,hs] at h
  grind

theorem actual_center_rows (ys : Fin 12→V) (g : Fin 12) (z : V) (p : Poly) (a : Coeff)
    (he : ∀ x,DavenportPunctureDual132.eval p x=polyAt a x)
    (hp : ∀ r∈punctureRows ys g z,DavenportPunctureDual132.Holds r p) :
    ∀ r∈centerRows a,Satisfies r (halfV (negativeOddSum (singletonList (replace ys g z)))) := by
  apply centerRows_holds _ _ (actual_center_zero ys g z p a he hp)
  intro v hv
  exact actual_reflection ys g z p a he hp v (by rw [probes_eq]; exact List.mem_cons_of_mem _ hv)

/-- A checked compressed pencil domain contains every actual endpoint in the
original normalized Family B atom. No rank condition is used on its pairs. -/
theorem canonical_endpoint_in_pencil {k : Nat} (xs : List CRTVec) (ys : B→V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (cert : AffineCert 35 k) (allowed : List V) (plans : DavenportPunctureLinear132.Vec k→CenterPlan)
    (hcheck : checkPencil (baseMatrix (fun i=>ys (key i)) g) cert (outsideSum (fun i=>ys (key i)) g) allowed plans=true) :
    z∈allowed := by
  let yy : Fin 12→V := fun i=>ys (key i)
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  obtain ⟨a,he⟩ := coefficient_rep p hd
  have hb := actual_base_holds yy g z p a he hrows
  have hzero := actual_center_zero yy g z p a he hrows
  have hr := actual_center_rows yy g z p a he hrows
  have h := checkPencil_sound _ cert _ _ allowed plans a hcheck hb hzero hr
  rwa [actual_label_center] at h

#print axioms replacement_sum
#print axioms actual_label_center
#print axioms actual_reflection
#print axioms canonical_endpoint_in_pencil
end DavenportPuncturePencilBridge132
