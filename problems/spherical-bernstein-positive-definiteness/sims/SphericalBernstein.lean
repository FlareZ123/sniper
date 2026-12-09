import Std

namespace SphericalBernstein

-- A rational finite algebraic core of the analytic Gram-congruence argument.
def fs {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

@[simp] theorem fs_nil {α : Type} (f : α → Rat) : fs [] f = 0 := rfl
@[simp] theorem fs_cons {α : Type} (i : α) (l : List α) (f : α → Rat) :
    fs (i :: l) f = f i + fs l f := rfl

theorem fs_zero {α : Type} (l : List α) : fs l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [ih, Rat.zero_add]

theorem fs_congr {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ i, f i = g i) : fs l f = fs l g := by
  rw [show f = g from funext h]

theorem fs_add {α : Type} (l : List α) (f g : α → Rat) :
    fs l (fun i => f i + g i) = fs l f + fs l g := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons i l ih => simp only [fs_cons, ih]; grind

theorem fs_mul_left {α : Type} (l : List α) (f : α → Rat) (c : Rat) :
    fs l (fun i => c * f i) = c * fs l f := by
  induction l with
  | nil => simp [Rat.mul_zero]
  | cons i l ih => simp only [fs_cons, ih, Rat.mul_add]

theorem fs_mul_right {α : Type} (l : List α) (f : α → Rat) (c : Rat) :
    fs l (fun i => f i * c) = fs l f * c := by
  induction l with
  | nil => simp [Rat.zero_mul]
  | cons i l ih => simp only [fs_cons, ih, Rat.add_mul]

theorem fs_swap {α β : Type} (l : List α) (m : List β) (f : α → β → Rat) :
    fs l (fun i => fs m (fun j => f i j)) =
      fs m (fun j => fs l (fun i => f i j)) := by
  induction l with
  | nil => simp [fs_zero]
  | cons i l ih =>
    simp only [fs_cons, ih]
    rw [fs_add]

def PSD {α : Type} (l : List α) (K : α → α → Rat) : Prop :=
  ∀ c : α → Rat, 0 ≤ fs l (fun i => fs l (fun j => c i * K i j * c j))

def pullback {α β : Type} (l : List α) (K : α → α → Rat) (w : β → α → Rat)
    (x y : β) : Rat := fs l (fun i => fs l (fun j => w x i * K i j * w y j))

theorem psd_pullback {α β : Type} (l : List α) (m : List β)
    (K : α → α → Rat) (w : β → α → Rat) (hK : PSD l K) :
    PSD m (pullback l K w) := by
  intro c
  let d : α → Rat := fun i => fs m (fun x => c x * w x i)
  have hd := hK d
  unfold pullback
  have h : fs m (fun x => fs m (fun y => c x * fs l (fun i => fs l (fun j =>
    w x i * K i j * w y j)) * c y)) =
    fs l (fun i => fs l (fun j => d i * K i j * d j)) := by
    calc
      _ = fs m (fun x => fs m (fun y => fs l (fun i => fs l (fun j =>
        c x * w x i * K i j * (c y * w y j))))) := by
          apply fs_congr; intro x
          apply fs_congr; intro y
          rw [← fs_mul_left, ← fs_mul_right]
          apply fs_congr; intro i
          rw [← fs_mul_left, ← fs_mul_right]
          apply fs_congr; intro j
          grind
      _ = fs m (fun x => fs l (fun i => fs m (fun y => fs l (fun j =>
        c x * w x i * K i j * (c y * w y j))))) := by
          apply fs_congr; intro x; exact fs_swap m l _
      _ = fs l (fun i => fs m (fun x => fs m (fun y => fs l (fun j =>
        c x * w x i * K i j * (c y * w y j))))) := fs_swap m l _
      _ = fs l (fun i => fs m (fun x => fs l (fun j => fs m (fun y =>
        c x * w x i * K i j * (c y * w y j))))) := by
          apply fs_congr; intro i; apply fs_congr; intro x; exact fs_swap m l _
      _ = fs l (fun i => fs l (fun j => fs m (fun x => fs m (fun y =>
        c x * w x i * K i j * (c y * w y j))))) := by
          apply fs_congr; intro i; exact fs_swap m l _
      _ = fs l (fun i => fs l (fun j => d i * K i j * d j)) := by
          apply fs_congr; intro i; apply fs_congr; intro j
          unfold d
          have he : ∀ x : β, fs m (fun y => c x * w x i * K i j * (c y * w y j)) =
            c x * w x i * K i j * fs m (fun y => c y * w y j) := by
              intro x; exact fs_mul_left m _ _
          rw [fs_congr m _ _ he, fs_mul_right, fs_mul_right]
  rw [h]
  exact hd

-- A finite nonnegative mixture of PSD kernels stays PSD.
theorem fs_nonneg {α : Type} (l : List α) (f : α → Rat)
    (h : ∀ x, 0 ≤ f x) : 0 ≤ fs l f := by
  induction l with
  | nil => simp
  | cons i l ih => exact Rat.add_nonneg (h i) ih

theorem psd_mix {α β : Type} (l : List α) (m : List β)
    (a : β → Rat) (K : β → α → α → Rat)
    (ha : ∀ z, 0 ≤ a z) (hK : ∀ z, PSD l (K z)) :
    PSD l (fun x y => fs m (fun z => a z * K z x y)) := by
  intro c
  have h : fs l (fun i => fs l (fun j => c i * fs m (fun z => a z * K z i j) * c j)) =
    fs m (fun z => a z * fs l (fun i => fs l (fun j => c i * K z i j * c j))) := by
    calc
      _ = fs l (fun i => fs l (fun j => fs m (fun z => a z * (c i * K z i j * c j)))) := by
        apply fs_congr; intro i; apply fs_congr; intro j
        rw [← fs_mul_left, ← fs_mul_right]; apply fs_congr; intro z; grind
      _ = fs l (fun i => fs m (fun z => fs l (fun j => a z * (c i * K z i j * c j)))) := by
        apply fs_congr; intro i; exact fs_swap l m _
      _ = fs m (fun z => fs l (fun i => fs l (fun j => a z * (c i * K z i j * c j)))) := fs_swap l m _
      _ = _ := by
        apply fs_congr; intro z
        have he : ∀ i : α, fs l (fun j => a z * (c i * K z i j * c j)) =
          a z * fs l (fun j => c i * K z i j * c j) := by
            intro i; exact fs_mul_left l _ _
        rw [fs_congr l _ _ he, fs_mul_left]
  rw [h]
  exact fs_nonneg m _ (fun z => Rat.mul_nonneg (ha z) (hK z c))

#print axioms psd_pullback
#print axioms psd_mix
end SphericalBernstein
