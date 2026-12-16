import Std

/-! Exact scalar certificates for weighted greedy hypergraph matching.
Positive Bernstein identities hold over any ordered field; kernel checks here are over Rat.
Not a formalization of the probability or entropy theorem. -/
namespace WeightedGreedy58
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def poly (w : Rat) : Rat := 2000*w^6 - 94715904*w^4 + 5112856576*w^3 + 58787364864*w^2 + 6597069766656000

theorem interval0 (w : Rat) (ha : 0 <= w) (hb : w <= 128) : 0 <= poly w := by
  have hA : 0 <= w-0 := by grind
  have hB : 0 <= 128-w := by grind
  have heq : (128 : Rat)^6 * poly w = 6597069766656000*(w-0)^0*(128-w)^6 + 39582418599936000*(w-0)^1*(128-w)^5 + 99919218685771776*(w-0)^2*(128-w)^4 + 146516521470918656*(w-0)^3*(128-w)^3 + 111477284916953088*(w-0)^4*(128-w)^2 + 24752205764493312*(w-0)^5*(128-w)^1 + 1653665488175104*(w-0)^6*(128-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (6597069766656000 : Rat)*(w-0)^0*(128-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (39582418599936000 : Rat)*(w-0)^1*(128-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (99919218685771776 : Rat)*(w-0)^2*(128-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (146516521470918656 : Rat)*(w-0)^3*(128-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (111477284916953088 : Rat)*(w-0)^4*(128-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (24752205764493312 : Rat)*(w-0)^5*(128-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (1653665488175104 : Rat)*(w-0)^6*(128-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (128 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (128 : Rat)^6)
  · simpa using hp
  · decide

theorem interval1 (w : Rat) (ha : 128 <= w) (hb : w <= 144) : 0 <= poly w := by
  have hA : 0 <= w-128 := by grind
  have hB : 0 <= 144-w := by grind
  have heq : (16 : Rat)^6 * poly w = 1653665488175104*(w-128)^0*(144-w)^6 + 8068216324620288*(w-128)^1*(144-w)^5 + 15731743650742272*(w-128)^2*(144-w)^4 + 15484027116978176*(w-128)^3*(144-w)^3 + 7964805323292672*(w-128)^4*(144-w)^2 + 1987025817305088*(w-128)^5*(144-w)^1 + 189088351125504*(w-128)^6*(144-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (1653665488175104 : Rat)*(w-128)^0*(144-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (8068216324620288 : Rat)*(w-128)^1*(144-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (15731743650742272 : Rat)*(w-128)^2*(144-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (15484027116978176 : Rat)*(w-128)^3*(144-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (7964805323292672 : Rat)*(w-128)^4*(144-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (1987025817305088 : Rat)*(w-128)^5*(144-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (189088351125504 : Rat)*(w-128)^6*(144-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (16 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (16 : Rat)^6)
  · simpa using hp
  · decide

theorem interval2 (w : Rat) (ha : 144 <= w) (hb : w <= 148) : 0 <= poly w := by
  have hA : 0 <= w-144 := by grind
  have hB : 0 <= 148-w := by grind
  have heq : (4 : Rat)^6 * poly w = 189088351125504*(w-144)^0*(148-w)^6 + 921406179115008*(w-144)^1*(148-w)^5 + 1824830722670592*(w-144)^2*(148-w)^4 + 1871507856818176*(w-144)^3*(148-w)^3 + 1043410763907072*(w-144)^4*(148-w)^2 + 299121828691968*(w-144)^5*(148-w)^1 + 34706035113984*(w-144)^6*(148-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (189088351125504 : Rat)*(w-144)^0*(148-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (921406179115008 : Rat)*(w-144)^1*(148-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (1824830722670592 : Rat)*(w-144)^2*(148-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (1871507856818176 : Rat)*(w-144)^3*(148-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (1043410763907072 : Rat)*(w-144)^4*(148-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (299121828691968 : Rat)*(w-144)^5*(148-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (34706035113984 : Rat)*(w-144)^6*(148-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (4 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (4 : Rat)^6)
  · simpa using hp
  · decide

theorem interval3 (w : Rat) (ha : 148 <= w) (hb : w <= 152) : 0 <= poly w := by
  have hA : 0 <= w-148 := by grind
  have hB : 0 <= 152-w := by grind
  have heq : (4 : Rat)^6 * poly w = 34706035113984*(w-148)^0*(152-w)^6 + 117350592675840*(w-148)^1*(152-w)^5 + 134554583826432*(w-148)^2*(152-w)^4 + 63870724997120*(w-148)^3*(152-w)^3 + 37344047529984*(w-148)^4*(152-w)^2 + 42779321303040*(w-148)^5*(152-w)^1 + 17395980697600*(w-148)^6*(152-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (34706035113984 : Rat)*(w-148)^0*(152-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (117350592675840 : Rat)*(w-148)^1*(152-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (134554583826432 : Rat)*(w-148)^2*(152-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (63870724997120 : Rat)*(w-148)^3*(152-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (37344047529984 : Rat)*(w-148)^4*(152-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (42779321303040 : Rat)*(w-148)^5*(152-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (17395980697600 : Rat)*(w-148)^6*(152-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (4 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (4 : Rat)^6)
  · simpa using hp
  · decide

theorem interval4 (w : Rat) (ha : 152 <= w) (hb : w <= 160) : 0 <= poly w := by
  have hA : 0 <= w-152 := by grind
  have hB : 0 <= 160-w := by grind
  have heq : (8 : Rat)^6 * poly w = 17395980697600*(w-152)^0*(160-w)^6 + 227569009950720*(w-152)^1*(160-w)^5 + 1214453945204736*(w-152)^2*(160-w)^4 + 2975100223619072*(w-152)^3*(160-w)^3 + 3655778451849216*(w-152)^4*(160-w)^2 + 2210662616924160*(w-152)^5*(160-w)^1 + 525703997030400*(w-152)^6*(160-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (17395980697600 : Rat)*(w-152)^0*(160-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (227569009950720 : Rat)*(w-152)^1*(160-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (1214453945204736 : Rat)*(w-152)^2*(160-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (2975100223619072 : Rat)*(w-152)^3*(160-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (3655778451849216 : Rat)*(w-152)^4*(160-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (2210662616924160 : Rat)*(w-152)^5*(160-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (525703997030400 : Rat)*(w-152)^6*(160-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (8 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (8 : Rat)^6)
  · simpa using hp
  · decide

theorem interval5 (w : Rat) (ha : 160 <= w) (hb : w <= 192) : 0 <= poly w := by
  have hA : 0 <= w-160 := by grind
  have hB : 0 <= 192-w := by grind
  have heq : (32 : Rat)^6 * poly w = 525703997030400*(w-160)^0*(192-w)^6 + 6928469443215360*(w-160)^1*(192-w)^5 + 34565192423571456*(w-160)^2*(192-w)^4 + 83040065931968512*(w-160)^3*(192-w)^3 + 103834167275421696*(w-160)^4*(192-w)^2 + 65385207724769280*(w-160)^5*(192-w)^1 + 16430826887577600*(w-160)^6*(192-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (525703997030400 : Rat)*(w-160)^0*(192-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (6928469443215360 : Rat)*(w-160)^1*(192-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (34565192423571456 : Rat)*(w-160)^2*(192-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (83040065931968512 : Rat)*(w-160)^3*(192-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (103834167275421696 : Rat)*(w-160)^4*(192-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (65385207724769280 : Rat)*(w-160)^5*(192-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (16430826887577600 : Rat)*(w-160)^6*(192-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (32 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (32 : Rat)^6)
  · simpa using hp
  · decide

theorem interval6 (w : Rat) (ha : 192 <= w) (hb : w <= 256) : 0 <= poly w := by
  have hA : 0 <= w-192 := by grind
  have hB : 0 <= 256-w := by grind
  have heq : (64 : Rat)^6 * poly w = 16430826887577600*(w-192)^0*(256-w)^6 + 164984468526858240*(w-192)^1*(256-w)^5 + 671942067181584384*(w-192)^2*(256-w)^4 + 1423028630597926912*(w-192)^3*(256-w)^3 + 1657780960197869568*(w-192)^4*(256-w)^2 + 1010380817181966336*(w-192)^5*(256-w)^1 + 252377500993191936*(w-192)^6*(256-w)^0 := by
    unfold poly
    grind
  have h0 : 0 <= (16430826887577600 : Rat)*(w-192)^0*(256-w)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 <= (164984468526858240 : Rat)*(w-192)^1*(256-w)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 <= (671942067181584384 : Rat)*(w-192)^2*(256-w)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 <= (1423028630597926912 : Rat)*(w-192)^3*(256-w)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 <= (1657780960197869568 : Rat)*(w-192)^4*(256-w)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 <= (1010380817181966336 : Rat)*(w-192)^5*(256-w)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 <= (252377500993191936 : Rat)*(w-192)^6*(256-w)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 <= (64 : Rat)^6 * poly w := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (64 : Rat)^6)
  · simpa using hp
  · decide

theorem tail (w : Rat) (ha : 256 <= w) : 0 <= poly w := by
  have hA : 0 <= w-256 := by grind
  have heq : poly w = 252377500993191936*(w-256)^0 + 7873190449643520*(w-256)^1 + 95590671187968*(w-256)^2 + 579212410880*(w-256)^3 + 1871364096*(w-256)^4 + 3072000*(w-256)^5 + 2000*(w-256)^6 := by
    unfold poly
    grind
  have h0 : 0 <= (252377500993191936 : Rat)*(w-256)^0 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h1 : 0 <= (7873190449643520 : Rat)*(w-256)^1 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h2 : 0 <= (95590671187968 : Rat)*(w-256)^2 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h3 : 0 <= (579212410880 : Rat)*(w-256)^3 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h4 : 0 <= (1871364096 : Rat)*(w-256)^4 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h5 : 0 <= (3072000 : Rat)*(w-256)^5 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h6 : 0 <= (2000 : Rat)*(w-256)^6 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  rw [heq]
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6

theorem poly_nonneg (w : Rat) (hw : 0 <= w) : 0 <= poly w := by
  rcases Rat.le_total (a := w) (b := 128) with h128 | h128
  · exact interval0 w hw h128
  rcases Rat.le_total (a := w) (b := 144) with h144 | h144
  · exact interval1 w h128 h144
  rcases Rat.le_total (a := w) (b := 148) with h148 | h148
  · exact interval2 w h144 h148
  rcases Rat.le_total (a := w) (b := 152) with h152 | h152
  · exact interval3 w h148 h152
  rcases Rat.le_total (a := w) (b := 160) with h160 | h160
  · exact interval4 w h152 h160
  rcases Rat.le_total (a := w) (b := 192) with h192 | h192
  · exact interval5 w h160 h192
  rcases Rat.le_total (a := w) (b := 256) with h256 | h256
  · exact interval6 w h192 h256
  exact tail w h256

theorem improved_scalar_poly (u : Rat) (hu : 0 <= u) :
    0 <= 2000*u^6 - 5781*u^4 + 2438*u^3 + 219*u^2 + 1500 := by
  have hp := poly_nonneg (128*u) (Rat.mul_nonneg (by decide) hu)
  have heq : poly (128*u) = (4398046511104 : Rat)*(2000*u^6 - 5781*u^4 + 2438*u^3 + 219*u^2 + 1500) := by
    unfold poly
    grind
  rw [heq] at hp
  apply Rat.le_of_mul_le_mul_left (c := (4398046511104 : Rat))
  · simpa using hp
  · decide

theorem clearing (u : Rat) :
    1000*((1219/1000 : Rat)*u^2*(u+1)^2 - (2*u^2+1)*(-u^4+4*u^2-3/2)) =
      2000*u^6 - 5781*u^4 + 2438*u^3 + 219*u^2 + 1500 := by grind

theorem old_scalar_poly (u : Rat) (hu : 0 <= u) :
    0 <= 36*u^6 - 104*u^4 + 44*u^3 + 4*u^2 + 27 := by
  have hp := improved_scalar_poly u hu
  have h1 : 0 <= u^2 := Rat.pow_nonneg hu
  have hu1 : 0 <= u+1 := by grind
  have h2 : 0 <= (u+1)^2 := Rat.pow_nonneg hu1
  have hm : 0 <= (29/500 : Rat)*u^2*(u+1)^2 := Rat.mul_nonneg (Rat.mul_nonneg (by grind) h1) h2
  have heq : 36*u^6 - 104*u^4 + 44*u^3 + 4*u^2 + 27 =
      (18/1000 : Rat)*(2000*u^6 - 5781*u^4 + 2438*u^3 + 219*u^2 + 1500) + (29/500 : Rat)*u^2*(u+1)^2 := by grind
  rw [heq]
  exact Rat.add_nonneg (Rat.mul_nonneg (by grind) hp) hm

-- Variance recentering identity for a single surviving vertex.
theorem recenter (d q qnew : Rat) :
    (d-qnew)^2 = (d-q)^2 - 2*(d-q)*(qnew-q) + (qnew-q)^2 := by grind

-- Pair-collision charge for multiplicity k=3 and k=4; exact polynomial identity.
theorem triple_union_charge (a b c : Bool) :
    ((if a || b || c then 1 else 0) : Nat) + (if a && b then 1 else 0) + (if a && c then 1 else 0) + (if b && c then 1 else 0) >=
    (if a then 1 else 0) + (if b then 1 else 0) + (if c then 1 else 0) := by
  cases a <;> cases b <;> cases c <;> decide

theorem exponent_triple : (5 : Rat) - 2781/1000 = 2219/1000 := by grind
theorem exponent_strict : (2219/1000 : Rat) < 20/9 := by grind
theorem cap_square (d D : Rat) (hd : 0 <= d) (hD : d <= D) :
    (D-d)^2 <= D*(D-d) := by
  have hg : 0 <= D-d := by grind
  have hm : 0 <= d*(D-d) := Rat.mul_nonneg hd hg
  grind

#print axioms improved_scalar_poly
#print axioms clearing
#print axioms old_scalar_poly
#print axioms recenter
#print axioms triple_union_charge
#print axioms exponent_triple
#print axioms exponent_strict
#print axioms cap_square
end WeightedGreedy58
