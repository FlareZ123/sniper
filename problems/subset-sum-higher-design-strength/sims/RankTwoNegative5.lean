import Std
namespace RankTwoNegative5

def Q (a b c u : Int) := a*u^2+b*u+c

theorem eliminate_line (a b c p K N : Int)
    (hp : a*p^2+b*p+c=0) (hl : K*p=N) :
    a*N^2+b*N*K+c*K^2=0 := by
  rw [← hl]
  have h := congrArg (fun x : Int => K^2*x) hp
  simp only [Int.mul_zero] at h
  grind only

theorem increment (a b c u : Int) :
    Q a b c u=Q a b c 1+(u-1)*(3*a+b)+a*(u-1)*(u-2) := by
  simp only [Q]
  grind only

theorem monotone_positive (a b c u : Int) (ha : a>0)
    (h1 : Q a b c 1>0) (hd : 3*a+b>0) (hu : u≥1) : Q a b c u>0 := by
  by_cases h : u=1
  · simpa only [h] using h1
  · have h2 : u≥2 := by omega
    have h3 := Int.mul_nonneg (show 0≤u-1 by omega) (show 0≤3*a+b by omega)
    have h4 := Int.mul_nonneg (Int.mul_nonneg (show 0≤a by omega) (show 0≤u-1 by omega)) (show 0≤u-2 by omega)
    have h5 := increment a b c u
    omega

theorem chord (a b c n u : Int) :
    (n-1)*Q a b c u = (n-u)*Q a b c 1+(u-1)*Q a b c n-a*(u-1)*(n-u)*(n-1) := by
  simp only [Q]
  grind only

theorem lower_gap (a b c n u : Int) (ha : a>0)
    (h1 : Q a b c 1<0) (hn : Q a b c n<0)
    (hu : u≥1) (hun : u≤n) : Q a b c u<0 := by
  by_cases hn1 : n=1
  · have he : u=1 := by omega
    simpa only [he] using h1
  · have hn2 : n≥2 := by omega
    by_cases h : u=1
    · simpa only [h] using h1
    · have hp := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤n-u by omega) (show Q a b c 1≤0 by omega)
      have hq := Int.mul_neg_of_pos_of_neg (show 0<u-1 by omega) hn
      have hr := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show 0≤a by omega) (show 0≤u-1 by omega)) (show 0≤n-u by omega)) (show 0≤n-1 by omega)
      have hc := chord a b c n u
      by_cases hh : Q a b c u < 0
      · exact hh
      · have hnon := Int.mul_nonneg (show 0≤n-1 by omega) (show 0≤Q a b c u by omega)
        omega

theorem upper_gap (a b c n u : Int) (ha : a>0)
    (hn : Q a b c n<0) (hn1 : Q a b c (n+1)>0) (hu : u≥n+1) : Q a b c u>0 := by
  have hd : a*(2*n+1)+b>0 := by
    have he : Q a b c (n+1)-Q a b c n=a*(2*n+1)+b := by simp only [Q]; grind only
    omega
  have hm := Int.mul_nonneg (show 0≤a by omega) (show 0≤u-n by omega)
  have he : Q a b c u=Q a b c (n+1)+(u-n-1)*(a*(2*n+1)+b+a*(u-n)) := by simp only [Q]; grind only
  have hnon := Int.mul_nonneg (show 0≤u-n-1 by omega) (show 0≤a*(2*n+1)+b+a*(u-n) by omega)
  omega

theorem integer_gap (a b c n u : Int) (ha : a>0) (hn1 : n≥1)
    (h1 : Q a b c 1<0) (hn : Q a b c n<0) (hup : Q a b c (n+1)>0)
    (hu : u≥1) : Q a b c u≠0 := by
  by_cases h : u≤n
  · have := lower_gap a b c n u ha h1 hn hu h
    omega
  · have := upper_gap a b c n u ha hn hup (by omega)
    omega

#print axioms eliminate_line
#print axioms increment
#print axioms monotone_positive
#print axioms chord
#print axioms lower_gap
#print axioms upper_gap
#print axioms integer_gap
end RankTwoNegative5
