from fractions import Fraction as Q
# Each is a strict rational comparison used in the analytic manuscript.
checks = {
    'apex_localization': (Q(3)*(Q(2171,1879)**2), Q(4)),
    'apex_angle_lower': (Q(11,24)-Q(6,125), Q(2,5)),
    'apex_angle_upper': (Q(3,5), Q(11,21)+Q(6,125)),
    'apex_projection': (Q(81,100), Q(2504,3125)),
    'apex_gain_denominator': (Q(24,5), Q(13,6)*(Q(13,6)+Q(6,125))),
    'apex_loss': (Q(53,100), Q(7,13)*Q(1,12)+Q(9,19)*Q(625,621)),
    'apex_margin': (Q(23,50)*Q(49,100)/Q(24,5)-Q(53,100)*Q(2,25), Q(1,250)),
    'base_threshold0': (3*Q(231,200)**2, Q(4)),
    'base_threshold1': (Q(1119,1000)**2, Q(5,4)),
    'bisector_lower': (Q(1,5)-Q(3,5)*Q(1,5)+Q(2,5)*Q(1,5)**2, Q(21,1000)),
    'negative_slope_bound': (Q(1,10), 2*Q(9,100)*Q(129,100)/Q(64,25)),
    'negative_endpoint': (Q(19,10)*Q(9,100), Q(31,200)),
    'positive_endpoint_small_e': (Q(3,10)-Q(1,10)-Q(3,10)*Q(69,400)/Q(64,25), Q(31,200)),
    'nonnegative_t_bound': (Q(64,25), Q(2)+2*Q(6,5)*Q(3,20)),
    'positive_derivative': (2*(1-Q(9,1024)-Q(15,128))/(1+Q(9,1024))**2, Q(17,10)),
    'positive_d_bound': (Q(1,10), Q(31,200)/Q(17,10)),
    'negative_d_bound': (Q(1,10), Q(31,380)+Q(49,380)*Q(2,15)),
    'negative_t_bound': (Q(3,20), Q(31,380)+Q(36,95)*Q(2,15)),
    'middle_d_bound': (Q(1,10), Q(31,200)-Q(43,100)*Q(2,15)),
    'sine_upper': (Q(13,20)**2, Q(23,80)**2*5),
    'sine_lower': (Q(99,100)*Q(17,40), Q(2,5)),
    'eta_upper': (Q(71,100)-Q(71,100)**3/6, Q(13,20)),
    'middle_over_longer': (Q(81,100), (Q(16,5)+Q(9,400)/Q(4,5))/4),
    'base_cusp_plus': (2*(1-Q(19,25)**2/2), 2*Q(13,20)),
    'base_cusp_minus': (4*Q(799,800)-2*Q(5,4), 2*Q(13,20)),
    'base_event_long': (2+(Q(64,25)-Q(23,20)**2)/4, Q(23,10)),
    'base_event_short': (2+(Q(4,5)**2-Q(9,400))/Q(23,20)**2, Q(23,10)),
    'base_event_bisector': (1+Q(32,23), Q(23,10)),
    'first_cut_area': (Q(3), Q(433,250)**2),
    'offset_cut_bound': (Q(58,125), (Q(23,20)-Q(3,25))**2/(2*Q(23,20))),
    'offset_quadratic': (Q(8,5), Q(19,10)/Q(391,400)-Q(10,23)),
    'offset_a_square': (2*Q(4,5)*Q(26,7)*Q(24,7), Q(20)),
    'offset_e_coeff': (Q(1,5), Q(249,1280)),
    'offset_d_coeff': (Q(16,25), Q(203,320)),
    'angle_derivative': (Q(640,1209), Q(1,2)),
    'weighted_gain': (Q(4,45)*Q(9,19), Q(1,25)),
    'tip_weight': (Q(1,4), Q(9,37)),
    'tip_quadratic': (Q(13,50), Q(100,391)),
    'harmonic_den_loss': (Q(9,25), Q(17,16)*Q(27,80)),
    'harmonic_denom_upper': (Q(15), Q(19,5)*Q(3079,800)),
    'harmonic_denom_lower': (Q(11,3)*Q(193,54), Q(13)),
    'harmonic_quad': (Q(3,100), Q(9,325)),
    'final_e_margin': (Q(1,36)-Q(3,100)*(Q(9,16)*Q(1,5)+Q(3,2)*Q(1,10))-Q(13,50)*(Q(1,25)*Q(1,5)+Q(32,125)*Q(1,10)), Q(1,100)),
    'final_d_margin': (Q(1,50)-Q(3,100)*Q(1,10)-Q(13,50)*Q(256,625)*Q(1,10), Q(1,200)),
}
for e in [Q(1,10),Q(1,5)]:
    checks[f'positive_endpoint_{e.numerator}_{e.denominator}'] = (Q(3,10)-e+Q(3,10)*(Q(43,20)*e-Q(69,400))/Q(1209,400), Q(31,200)-Q(9,50)*e)
for name, (left,right) in checks.items():
    assert left > right, (name,left,right)
print(f'PASS {len(checks)} exact rational inequalities')
# Emit kernel-checkable natural cross-multiplications; no native_decide.
if __name__ == '__main__':
    import sys
    if '--lean' in sys.argv:
        print('import Lean')
        for name,(left,right) in checks.items():
            assert min(left,right)>=0
            print(f'-- {left} > {right}')
            print(f'theorem {name} : ({left.numerator} : Nat) * {right.denominator} > {right.numerator} * {left.denominator} := by decide')
        print('#print axioms final_e_margin')
        print('#print axioms final_d_margin')
