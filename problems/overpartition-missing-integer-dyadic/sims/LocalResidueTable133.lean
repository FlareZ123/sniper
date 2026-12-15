import Std
namespace LocalResidueTable133
abbrev Four := Fin 4
abbrev Bit := Fin 2

def parity (x : Four) : Bit := Fin.ofNat 2 x.val
def isTwo (x : Four) : Bit := if x.val = 2 then 1 else 0
def double (x : Bit) : Four := Fin.ofNat 4 (2*x.val)

-- Split conductor prime p=7 mod 8: all residue fields have nonsquare determinant.
theorem split_seven_aggregate : ∀ (f k : Four),
    k * (f - 2) = f*k - 2*k := by decide

theorem split_seven_rank_two : ∀ (n k : Four), parity n = 0 →
    n - 2*k = double (isTwo n + parity k) := by decide

theorem split_seven_high_rank : ∀ (n k : Four), n = 0 → parity k = 0 →
    n - 2*k = 0 := by decide

-- At p=1 mod 8, f=1 gives no determinant bit; if n even and n=f*k,
-- k parity is then zero, so the aggregate bit equals the index parity.
theorem split_one_rank_two : ∀ (f k : Bit), f*k = 0 →
    (1+f)*k = k := by decide

-- Combining regular local orbits from q_E and from the real field.
theorem regular_orbit_descent (B d F0 F1 : Nat)
    (hB : 2 ∣ B) (hd : d % 2 = 1) (hF : 4 ∣ B-F0-F1)
    (hle : F0+F1 ≤ B) :
    (B-F0-F1)/4 + ((d-1)/2)*(B/2) = (d*B-F0-F1)/4 := by
  obtain ⟨b,hb⟩ := hB
  obtain ⟨a,ha⟩ := hF
  have h : d=2*(d/2)+1 := by omega
  have hs : B=4*a+F0+F1 := by omega
  have hprod : d*B = 2*(d/2)*B+B := by
    calc
      d*B = (2*(d/2)+1)*B := congrArg (fun x : Nat => x*B) h
      _ = 2*(d/2)*B+B := by rw [Nat.add_mul, Nat.one_mul]
  have hb2 : B/2=b := by omega
  have hb4 : (B-F0-F1)/4=a := by omega
  have hd2 : (d-1)/2=d/2 := by omega
  rw [hb4,hd2,hb2,hprod,hb]
  have hr : 2*(d/2)*(2*b)+2*b-F0-F1 = 4*(a+(d/2)*b) := by
    have he : 2*(d/2)*(2*b)=4*((d/2)*b) := by
      calc
        2*(d/2)*(2*b) = (2*2)*((d/2)*b) := by ac_rfl
        _ = 4*((d/2)*b) := by rfl
    rw [he]
    omega
  rw [hr]
  omega

#print axioms split_seven_aggregate
#print axioms split_seven_rank_two
#print axioms split_seven_high_rank
#print axioms split_one_rank_two
#print axioms regular_orbit_descent
end LocalResidueTable133
