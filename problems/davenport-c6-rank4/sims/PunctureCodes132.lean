import PuncturePencilBridge132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! Concrete base-five point codes are a cache, not a trusted matrix. This
bridge verifies the actual singleton-mask sums once, then lets the affine
checker reuse the small literal coefficient matrix. -/
namespace DavenportPunctureCodes132
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132
open DavenportPunctureBridge132 DavenportPuncturePencilBridge132
open DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19

def decodeV (a : Nat) : V := fun i=>⟨(a/5^i.val)%5,by omega⟩
def encodeV (v : V) : Nat := (v 0).val+5*(v 1).val+25*(v 2).val+125*(v 3).val

theorem decode_encodeV (v : V) : decodeV (encodeV v)=v := by
  funext i
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  have h0 := (v 0).isLt
  have h1 := (v 1).isLt
  have h2 := (v 2).isLt
  have h3 := (v 3).isLt
  rcases hi with rfl|rfl|rfl|rfl <;> apply Fin.ext
  · change encodeV v / 1 % 5 = (v 0).val; unfold encodeV; omega
  · change encodeV v / 5 % 5 = (v 1).val; unfold encodeV; omega
  · change encodeV v / 25 % 5 = (v 2).val; unfold encodeV; omega
  · change encodeV v / 125 % 5 = (v 3).val; unfold encodeV; omega

theorem encodeV_lt (v : V) : encodeV v<625 := by unfold encodeV; omega

abbrev CodeRow := Nat × F
def codeRows (ys : Fin 12→V) (g : Fin 12) : List CodeRow :=
  ((masks.filter (fun u=> !(selected u g))).map (fun u=>
    (encodeV (negativeOddSum (selectedList ys u)),if u=0 then 1 else 0)))

def codeMatrix (rs : List CodeRow) : List (LinRow 35) :=
  rs.map (fun r=>ofRow (evalRow (decodeV r.1) r.2))

theorem codeMatrix_eq (ys : Fin 12→V) (g : Fin 12) :
    codeMatrix (codeRows ys g)=baseMatrix ys g := by
  simp only [codeMatrix,codeRows,baseMatrix,baseRows,List.map_map]
  apply List.map_congr_left
  intro u hu
  simp [decode_encodeV]

-- A smaller list of genuine row indices suffices: every retained row still
-- holds for the actual cubic. Repetitions and arbitrary order are harmless.
def selectRows {α : Type} (rs : List α) (is : List Nat) : List α := is.filterMap (fun i=>rs[i]?)

theorem selectRows_mem {α : Type} (rs : List α) (is : List Nat) (r : α) (h : r∈selectRows rs is) : r∈rs := by
  obtain ⟨i,hi,he⟩ := List.mem_filterMap.mp h
  exact List.mem_of_getElem? he

theorem selectRows_map {α β : Type} (rs : List α) (is : List Nat) (f : α→β) :
    selectRows (rs.map f) is=(selectRows rs is).map f := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp only [selectRows,List.filterMap_cons,List.getElem?_map]
    cases h : rs[i]? <;> simp [selectRows] at ih ⊢ <;> exact ih

theorem selected_code_holds (ys : Fin 12→V) (g : Fin 12) (is : List Nat) (codes : List CodeRow)
    (hcodes : selectRows (codeRows ys g) is=codes) (a : Coeff)
    (h : ∀ r∈baseMatrix ys g,Satisfies r a) : ∀ r∈codeMatrix codes,Satisfies r a := by
  intro r hr
  rw [←hcodes,codeMatrix,←selectRows_map,←codeMatrix,codeMatrix_eq] at hr
  exact h r (selectRows_mem _ _ _ hr)

-- Exact cached matrix equality, via componentwise row comparison.
def matrixEq {n : Nat} (rs ss : List (LinRow n)) : Bool :=
  match rs,ss with
  | [],[] => true
  | r::rs,s::ss => eqCheck r s && matrixEq rs ss
  | _,_ => false

theorem matrixEq_eq {n : Nat} (rs ss : List (LinRow n)) (h : matrixEq rs ss=true) : rs=ss := by
  induction rs generalizing ss with
  | nil => cases ss <;> simp [matrixEq] at h ⊢
  | cons r rs ih =>
    cases ss with
    | nil => simp [matrixEq] at h
    | cons s ss =>
      simp only [matrixEq,Bool.and_eq_true] at h
      rw [eqCheck_eq _ _ h.1,ih _ h.2]

def listVec {n : Nat} (l : List F) : DavenportPunctureLinear132.Vec n := fun i=>l[i.val]!
def matrixFromLists {n : Nat} (l : List (List F × F)) : List (LinRow n) :=
  l.map (fun r=>⟨listVec r.1,r.2⟩)

/-- The selected cached row matrix can replace the full literal one in the
pencil checker. Its equality and actual membership are both proved. -/
theorem canonical_endpoint_in_cached_pencil {k : Nat} (xs : List CRTVec) (ys : B→V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (is : List Nat) (codes : List CodeRow) (mat : List (LinRow 35))
    (hcodes : selectRows (codeRows (fun i=>ys (key i)) g) is=codes)
    (hmat : matrixEq (codeMatrix codes) mat=true)
    (cert : AffineCert 35 k) (allowed : List V) (plans : DavenportPunctureLinear132.Vec k→CenterPlan)
    (hcheck : checkPencil mat cert (outsideSum (fun i=>ys (key i)) g) allowed plans=true) : z∈allowed := by
  let yy : Fin 12→V := fun i=>ys (key i)
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  obtain ⟨a,he⟩ := coefficient_rep p hd
  have hb := actual_base_holds yy g z p a he hrows
  have hsel := selected_code_holds yy g is codes hcodes a hb
  rw [matrixEq_eq _ _ hmat] at hsel
  have hzero := actual_center_zero yy g z p a he hrows
  have hr := actual_center_rows yy g z p a he hrows
  have h := checkPencil_sound mat cert _ _ allowed plans a hcheck hsel hzero hr
  rwa [actual_label_center] at h

#print axioms decode_encodeV
#print axioms codeMatrix_eq
#print axioms selected_code_holds
#print axioms matrixEq_eq
#print axioms canonical_endpoint_in_cached_pencil
end DavenportPunctureCodes132
