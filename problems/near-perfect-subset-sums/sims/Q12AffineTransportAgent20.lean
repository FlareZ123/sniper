import Q12IncidenceTransportAgent20
namespace Q12Incidence

-- Prime-square incidence transport. Primality is not needed for this identity.
-- D[y,i] is the indexed through-count, low[i] the fixed low digit sum,
-- T[i] the high digit sum, and h[y] the full conditional offset.
theorem affine_row_transport {I Y : Type} (xs : List I) (ys : List Y)
    (D : Y → I → Int) (p : Int) (low T v : I → Int) (h w : Y → Int)
    (hr : ∀ y ∈ ys, p*p ∣ (p*lsum xs (fun i => D y i*T i)-h y))
    (hc : ∀ i ∈ xs, p ∣ (lsum ys (fun y => w y*D y i)-v i))
    (hoff : p*p ∣ (lsum xs (fun i => v i*low i)+lsum ys (fun y => w y*h y))) :
    p*p ∣ lsum xs (fun i => v i*(low i+p*T i)) := by
  let M := lsum ys (fun y => w y*lsum xs (fun i => D y i*T i))
  have swap : M = lsum xs (fun i => lsum ys (fun y => w y*D y i)*T i) := by
    unfold M
    calc
      _ = lsum ys (fun y => lsum xs (fun i => w y*(D y i*T i))) := by
        apply lsum_congr; intro y _; rw [lsum_mul_left]
      _ = lsum xs (fun i => lsum ys (fun y => w y*(D y i*T i))) := lsum_swap ys xs _
      _ = _ := by
        apply lsum_congr; intro i _; rw [← lsum_mul]
        apply lsum_congr; intro y _; simp [Int.mul_assoc]
  have row : p*p ∣ p*M-lsum ys (fun y => w y*h y) := by
    have H := lsum_dvd ys (fun y => w y*(p*lsum xs (fun i => D y i*T i)-h y)) (p*p) (by
      intro y hy; obtain ⟨k,hk⟩:=hr y hy; refine ⟨w y*k,?_⟩; rw [hk]; grind)
    have he : lsum ys (fun y => w y*(p*lsum xs (fun i => D y i*T i)-h y)) = p*M-lsum ys (fun y => w y*h y) := by
      calc
        _ = lsum ys (fun y => p*(w y*lsum xs (fun i => D y i*T i))-w y*h y) := by
          apply lsum_congr; intro y _; grind
        _ = _ := by rw [lsum_sub,lsum_mul_left]
    rw [he] at H; exact H
  have col : p*p ∣ p*M-p*lsum xs (fun i => v i*T i) := by
    have H := lsum_dvd xs (fun i => p*(lsum ys (fun y => w y*D y i)-v i)*T i) (p*p) (by
      intro i hi; obtain ⟨k,hk⟩:=hc i hi; refine ⟨k*T i,?_⟩; rw [hk]; grind)
    have he : lsum xs (fun i => p*(lsum ys (fun y => w y*D y i)-v i)*T i) = p*M-p*lsum xs (fun i => v i*T i) := by
      calc
        _ = lsum xs (fun i => p*(lsum ys (fun y => w y*D y i)*T i)-p*(v i*T i)) := by
          apply lsum_congr; intro i _; grind
        _ = _ := by rw [lsum_sub,lsum_mul_left,lsum_mul_left,swap]
    rw [he] at H; exact H
  have H := Int.dvd_sub (Int.dvd_add hoff row) col
  have he : lsum xs (fun i => v i*(low i+p*T i)) =
      (lsum xs (fun i => v i*low i)+lsum ys (fun y => w y*h y)) +
      (p*M-lsum ys (fun y => w y*h y)) -
      (p*M-p*lsum xs (fun i => v i*T i)) := by
    calc
      _ = lsum xs (fun i => v i*low i+p*(v i*T i)) := by
        apply lsum_congr; intro i _; grind
      _ = _ := by rw [lsum_add,lsum_mul_left]; omega
  rw [he]; exact H

-- A left-null row with nonzero affine offset certifies inconsistency.
theorem affine_null_impossible {I Y : Type} (xs : List I) (ys : List Y)
    (D : Y → I → Int) (p : Int) (T : I → Int) (h w : Y → Int)
    (hr : ∀ y ∈ ys, p*p ∣ (p*lsum xs (fun i => D y i*T i)-h y))
    (hc : ∀ i ∈ xs, p ∣ lsum ys (fun y => w y*D y i))
    (hbad : ¬ p*p ∣ lsum ys (fun y => w y*h y)) : False := by
  let M := lsum ys (fun y => w y*lsum xs (fun i => D y i*T i))
  have swap : M = lsum xs (fun i => lsum ys (fun y => w y*D y i)*T i) := by
    unfold M
    calc
      _ = lsum ys (fun y => lsum xs (fun i => w y*(D y i*T i))) := by
        apply lsum_congr; intro y _; rw [lsum_mul_left]
      _ = lsum xs (fun i => lsum ys (fun y => w y*(D y i*T i))) := lsum_swap ys xs _
      _ = _ := by
        apply lsum_congr; intro i _; rw [← lsum_mul]
        apply lsum_congr; intro y _; simp [Int.mul_assoc]
  have hd : p ∣ M := by
    rw [swap]; apply lsum_dvd; intro i hi
    obtain ⟨k,hk⟩:=hc i hi; exact ⟨k*T i,by rw [hk]; simp [Int.mul_assoc]⟩
  have hd2 : p*p ∣ p*M := by
    obtain ⟨k,hk⟩:=hd; exact ⟨k,by rw [hk]; simp [Int.mul_assoc]⟩
  have H := lsum_dvd ys (fun y => w y*(p*lsum xs (fun i => D y i*T i)-h y)) (p*p) (by
    intro y hy; obtain ⟨k,hk⟩:=hr y hy; refine ⟨w y*k,?_⟩; rw [hk]; grind)
  have he : lsum ys (fun y => w y*(p*lsum xs (fun i => D y i*T i)-h y)) = p*M-lsum ys (fun y => w y*h y) := by
    calc
      _ = lsum ys (fun y => p*(w y*lsum xs (fun i => D y i*T i))-w y*h y) := by
        apply lsum_congr; intro y _; grind
      _ = _ := by rw [lsum_sub,lsum_mul_left]
  rw [he] at H
  have HH := Int.dvd_sub hd2 H
  apply hbad
  have hcancel : p*M-(p*M-lsum ys (fun y => w y*h y))=lsum ys (fun y => w y*h y) := by omega
  rw [hcancel] at HH
  exact HH

-- Actual indexed-subset version: conditional projected target lists may differ
-- by quotient residue, so unlike homogeneous transport this covers coupled
-- p^2 coordinates whose low digit is fixed by the quotient.
theorem affine_actual_transport (xs ys : List Nat) (F : Nat → List (List Nat))
    (p : Int) (low T v : Nat → Int) (target : Nat → List Int) (w : Nat → Int)
    (hn : xs.Nodup) (hs : ∀ y s, s ∈ F y → s.Sublist xs)
    (hu : ∀ y ∈ ys,
      ((F y).map (fun s => lsum s (fun i => low i+p*T i) % (p*p))).Perm (target y))
    (hc : ∀ i ∈ xs, p ∣ (lsum ys (fun y => w y*through (F y) i)-v i))
    (hoff : p*p ∣ (lsum xs (fun i => v i*low i)+lsum ys (fun y => w y*(
      lsum (target y) id-lsum xs (fun i => through (F y) i*low i))))) :
    p*p ∣ lsum xs (fun i => v i*(low i+p*T i)) := by
  let a := fun i => low i+p*T i
  let D := fun y i => through (F y) i
  let h := fun y => lsum (target y) id-lsum xs (fun i => D y i*low i)
  apply affine_row_transport xs ys D p low T v h w _ hc hoff
  intro y hy
  have H := lsum_mod_diff (F y) (fun s => lsum s a) (fun s => lsum s a%(p*p)) (p*p) (by
    intro s _; rw [Int.dvd_iff_emod_eq_zero,← Int.emod_eq_emod_iff_emod_sub_eq_zero,Int.emod_emod])
  have he := lsum_perm (hu y hy) id
  rw [lsum_map] at he
  change lsum (F y) (fun s => lsum s a%(p*p)) = lsum (target y) id at he
  rw [he,incidence xs (F y) a hn (hs y)] at H
  change p*p ∣ lsum xs (fun i => D y i*a i)-lsum (target y) id at H
  have he2 : lsum xs (fun i => D y i*a i) = lsum xs (fun i => D y i*low i)+p*lsum xs (fun i => D y i*T i) := by
    calc
      _ = lsum xs (fun i => D y i*low i+p*(D y i*T i)) := by
        apply lsum_congr; intro i _; unfold a; grind
      _ = _ := by rw [lsum_add,lsum_mul_left]
  rw [he2] at H
  unfold h
  have he3 : p*lsum xs (fun i => D y i*T i)-(lsum (target y) id-lsum xs (fun i => D y i*low i)) =
      lsum xs (fun i => D y i*low i)+p*lsum xs (fun i => D y i*T i)-lsum (target y) id := by omega
  rw [he3]; exact H

#print axioms affine_actual_transport
#print axioms affine_row_transport
#print axioms affine_null_impossible
end Q12Incidence
