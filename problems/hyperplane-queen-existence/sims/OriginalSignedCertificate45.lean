import Std

/- Kernel-checked original F7 signed projection certificate.
   Agent45 independent replay of Agent23 original cb2eee9a5c343c99b06128f0ee79fd1b2a1c6029.
   Finite weights only: this does not formalize the all-prime absorption theorem. -/
namespace HyperplaneCertificate45
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def weights : Array Int := #[
  -23, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 1,
  1, 1, 0, 0, 0, 0, 1, 1, 1, 1, -1, -1, 1, 1, 0, 1, -1, -1, -1, -1, 1, 0, -1, -1, 1, 1, -1, -1, 0, -1, -1, 1, 1, -1, -1, 0, 1, -1, -1, -1, -1, 1, 1, 1, 1, -1, -1, 1, 1,
  1, 0, 1, 0, 0, 1, 0, 0, 1, -1, -1, -1, -1, 1, 1, -1, 1, 1, 1, 1, -1, 0, -1, 1, -1, -1, 1, -1, 0, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1, 1, 1, -1, 0, 1, -1, -1, -1, -1, 1,
  1, 0, 0, 1, 1, 0, 0, 0, -1, -1, 1, 1, -1, -1, 0, -1, 1, -1, -1, 1, -1, 1, 1, -1, 1, 1, -1, 1, 1, 1, -1, 1, 1, -1, 1, 0, -1, 1, -1, -1, 1, -1, 0, -1, -1, 1, 1, -1, -1,
  1, 0, 0, 1, 1, 0, 0, 0, -1, -1, 1, 1, -1, -1, 0, -1, 1, -1, -1, 1, -1, 1, 1, -1, 1, 1, -1, 1, 1, 1, -1, 1, 1, -1, 1, 0, -1, 1, -1, -1, 1, -1, 0, -1, -1, 1, 1, -1, -1,
  1, 0, 1, 0, 0, 1, 0, 0, 1, -1, -1, -1, -1, 1, 1, -1, 1, 1, 1, 1, -1, 0, -1, 1, -1, -1, 1, -1, 0, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1, 1, 1, -1, 0, 1, -1, -1, -1, -1, 1,
  1, 1, 0, 0, 0, 0, 1, 1, 1, 1, -1, -1, 1, 1, 0, 1, -1, -1, -1, -1, 1, 0, -1, -1, 1, 1, -1, -1, 0, -1, -1, 1, 1, -1, -1, 0, 1, -1, -1, -1, -1, 1, 1, 1, 1, -1, -1, 1, 1
]

def fiber (a b c : Int) (r : Fin 7) : Int :=
  (List.range 343).foldl (fun acc t =>
    let x : Int := Int.ofNat (t / 49)
    let y : Int := Int.ofNat ((t / 7) % 7)
    let z : Int := Int.ofNat (t % 7)
    if (a*x + b*y + c*z) % 7 = Int.ofNat r.val then acc + weights[t]! else acc) 0

theorem weight_count : weights.size = 343 := by decide

theorem all_signed_fibers :
    ∀ a b c : Fin 3,
      (a.val ≠ 1 ∨ b.val ≠ 1 ∨ c.val ≠ 1) →
      ∀ r : Fin 7,
        fiber (Int.ofNat a.val - 1) (Int.ofNat b.val - 1) (Int.ofNat c.val - 1) r = 1 := by
  decide

theorem total_mass : weights.toList.foldl (· + ·) 0 = 7 := by decide

theorem positive_mass : weights.toList.foldl (fun acc x => acc + max x 0) 0 = 150 := by decide

theorem negative_mass : weights.toList.foldl (fun acc x => acc + max (-x) 0) 0 = 143 := by decide

#print axioms all_signed_fibers
#print axioms total_mass
#print axioms positive_mass
#print axioms negative_mass
end HyperplaneCertificate45
