import R32TomographyCertAgent49
import R32UniformAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- The special lines (of weight 22 rather than 21) must concur.
def extrasThrough (e : Nat → Nat) (x y : Nat) : Int := sumN 4 (fun d => if lin3 d x y=e d then 1 else 0)

def extraChoices (a b c d : Nat) : Nat → Nat := fun j => if j=0 then a else if j=1 then b else if j=2 then c else d

theorem concur_check : ∀ a b c d : Fin 3,
    (∀ x y : Fin 3, (20+extrasThrough (extraChoices a.val b.val c.val d.val) x.val y.val)%3=0) →
      (a.val+b.val)%3=c.val ∧ (a.val+2*b.val)%3=d.val := by decide +kernel

theorem special_lines_concur (c : Nat → Nat → Nat → Int) (e : Nat → Nat)
    (hcol : colSum c 0=64) (he : ∀ d<4,e d<3)
    (hlines : ∀ d<4,∀ t<3,lineSum c d t 0=21+(if t=e d then 1 else 0)) :
    ∃ x y, x<3 ∧ y<3 ∧ ∀ d<4,lin3 d x y=e d := by
  have hm : ∀ x y : Fin 3, (20+extrasThrough (extraChoices (e 0) (e 1) (e 2) (e 3)) x.val y.val)%3=0 := by
    intro x y
    have h := fourLines_identity c x.val y.val 0 x.isLt y.isLt
    rw [hcol,sumN_congr _ _ _ (fun d hd => hlines d hd _ (lin3_lt d _ _))] at h
    rw [sumN_add,sumN_const] at h
    have heq : extrasThrough (extraChoices (e 0) (e 1) (e 2) (e 3)) x.val y.val=extrasThrough e x.val y.val := by
      unfold extrasThrough; apply sumN_congr; intro d hd
      have hd' : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega
      rcases hd' with rfl|rfl|rfl|rfl <;> rfl
    rw [heq]
    change (84+extrasThrough e x.val y.val)=64+3*c x.val y.val 0 at h
    omega
  have h := concur_check ⟨e 0,he 0 (by decide)⟩ ⟨e 1,he 1 (by decide)⟩ ⟨e 2,he 2 (by decide)⟩ ⟨e 3,he 3 (by decide)⟩ hm
  refine ⟨e 0,e 1,he 0 (by decide),he 1 (by decide),?_⟩
  intro d hd
  have hd' : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega
  rcases hd' with rfl|rfl|rfl|rfl
  · simp [lin3,Nat.mod_eq_of_lt (he 0 (by decide))]
  · simp [lin3,Nat.mod_eq_of_lt (he 1 (by decide))]
  · exact h.1
  · exact h.2

-- The normalization orbit in C7 is exactly the residual multipliers 1,2,4.
def rotateEx (p : List Int) (k : Nat) : List Int :=
  (List.range 21).map (fun i => p.getD (crt21 (i%3) ((5*i*k)%7)) 0)
-- k here acts on the source z, so using k=1,2,4 covers the inverse units as well.
def orbitEx : List (List Int) := liftedProfiles.flatMap (fun p => [rotateEx p 1,rotateEx p 2,rotateEx p 4])

theorem orbitEx_certificate : liftedProfiles.length=23 ∧
    orbitEx.all (fun p => expandedProfiles.contains p)=true ∧
    expandedProfiles.all (fun p => orbitEx.contains p)=true := by decide +kernel

theorem expanded_mem_of_lifted (p : List Int) (k : Nat) (hp : p∈liftedProfiles) (hk:k=1 ∨ k=2 ∨ k=4) :
    rotateEx p k∈expandedProfiles := by
  have hm : rotateEx p k ∈ orbitEx := by
    unfold orbitEx
    apply List.mem_flatMap.mpr
    refine ⟨p,hp,?_⟩
    rcases hk with rfl|rfl|rfl <;> simp
  have h := List.all_eq_true.mp orbitEx_certificate.2.1 _ hm
  simpa using h

#print axioms special_lines_concur
#print axioms orbitEx_certificate
end R32Agent49
