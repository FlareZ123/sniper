#!/usr/bin/env python3
"""Exact derivative checks for the 60/120-degree rhombus endpoint proof.

Run: python sims/perimeter_rhombus_endpoints_agent4.py
Requires SymPy. Recomputes the formal critical-branch derivatives from the
fixed-base support formula and moving Euclidean frames. The analytic blow-up,
implicit-function and compactness arguments are in the companion manuscript;
this script does not purport to formalize them.
"""

import sympy as sp


def same(name, actual, expected):
    if isinstance(actual, sp.MatrixBase):
        residuals = list(actual - expected)
    else:
        residuals = [actual - expected]
    for residual in residuals:
        if sp.simplify(residual) != 0:
            raise AssertionError(f"{name}: {sp.factor(residual)}")
    print(f"PASS {name}")


def main():
    rt = sp.sqrt(3)
    u, v, big_d, p, q = sp.symbols("u v D p q", positive=True)
    model = (big_d + p*(1/u-u) + q*(1/v-v))/(1-u*v)
    seed = {u: 1/rt, v: 1/rt, big_d: 2, p: rt/2, q: rt/2}
    data = [big_d, p, q]
    uv = [u, v]
    h_uv = sp.hessian(model, uv).subs(seed)
    mixed = sp.Matrix([[sp.diff(model, angle, datum) for datum in data]
                       for angle in uv]).subs(seed)
    data_grad = sp.Matrix([sp.diff(model, datum) for datum in data]).subs(seed)
    h_data = sp.simplify(-mixed.T*h_uv.inv()*mixed)
    same("positive critical Hessian", h_uv, sp.Matrix([[sp.Rational(27,2),9],
                                                       [9,sp.Rational(27,2)]]))
    same("optimized data Hessian", h_data,
         sp.Matrix([[-sp.Rational(3,20), rt/10, rt/10],
                    [rt/10, -sp.Rational(21,5), sp.Rational(19,5)],
                    [rt/10, sp.Rational(19,5), -sp.Rational(21,5)]]))

    a, b, c, d = sp.symbols("a b c d", real=True)
    variables = [a,b,c,d]
    polygon = [sp.Matrix([0,0]), sp.Matrix([1,0]),
               sp.Matrix([a,b]), sp.Matrix([c,d])]
    at = {a: sp.Rational(3,2), b: rt/2, c: sp.Rational(1,2), d: rt/2}
    gradients, hessians, margins = [], [], []
    margin_pairs = [("f",3,0),("g",3,2),("f",1,2),("g",1,0)]
    for i in range(4):
        origin = polygon[i]
        edge = polygon[(i+1)%4] - origin
        tangent = edge/sp.sqrt(edge.dot(edge))
        normal = sp.Matrix([-tangent[1],tangent[0]])
        left = polygon[(i-1)%4] - origin
        right = polygon[(i+2)%4] - origin
        observed = sp.Matrix([2*(right-left).dot(tangent),
                              left.dot(normal), right.dot(normal)])
        jacobian = observed.jacobian(variables).subs(at).applyfunc(sp.simplify)
        gradients.append((jacobian.T*data_grad).applyfunc(sp.simplify))
        hessian = jacobian.T*h_data*jacobian
        for j in range(3):
            hessian += data_grad[j]*sp.hessian(observed[j],variables).subs(at)
        hessians.append(hessian.applyfunc(sp.simplify))
        uv_jacobian = (-h_uv.inv()*mixed*jacobian).applyfunc(sp.simplify)

        coords = [sp.Matrix([(point-origin).dot(tangent),
                             (point-origin).dot(normal)]) for point in polygon]
        side, chosen, rival = margin_pairs[i]
        angle = u if side == "f" else v
        sign = -2 if side == "f" else 2
        expression = sign*(coords[chosen][0]-coords[rival][0]) \
            +(coords[chosen][1]-coords[rival][1])*(1/angle-angle)
        fixed = expression.subs({angle:1/rt})
        derivative = sp.Matrix([[sp.diff(fixed,var).subs(at) for var in variables]])
        row = 0 if side == "f" else 1
        derivative += sp.diff(expression,angle).subs({angle:1/rt}).subs(at) \
            *uv_jacobian[row,:]
        margins.append(derivative.applyfunc(sp.simplify))

    same("four branch gradients", sp.Matrix.hstack(*gradients).T,
         sp.Matrix([[3,rt,-3,rt],[0,0,0,2*rt],[0,0,0,2*rt],[3,rt,-3,rt]]))
    kernel = sp.Matrix([[-1/rt,1,1/rt],[1,0,0],[0,1,0],[0,0,1]])
    x,y,z = sp.symbols("x y z",real=True)
    xyz = sp.Matrix([x,y,z])
    e1 = 16*rt*x*y-16*x*z-3*y*y-18*rt*y*z+19*z*z
    e2 = 20*rt*x*y-20*x*z+3*y*y-18*rt*y*z+17*z*z
    actual_quadratics = sp.Matrix([
        (xyz.T*kernel.T*(hessians[3]-hessians[0])*kernel*xyz)[0],
        (xyz.T*kernel.T*(hessians[2]-hessians[1])*kernel*xyz)[0]])
    same("restricted quadratic terms", actual_quadratics,
         -sp.Rational(3,10)*sp.Matrix([e1,e2]))
    expected_margin = sp.Matrix([[16*rt/15,-2,-2*rt/3],
                                 [4*rt/3,-sp.Rational(8,5),-8*rt/15],
                                 [-4*rt/3,-2,26*rt/15],
                                 [-16*rt/15,-sp.Rational(8,5),28*rt/15]])
    same("four support-margin derivatives", sp.Matrix.vstack(*margins)*kernel,
         expected_margin)
    factored = sp.Matrix([16*rt*(y-z/rt)*(x-rt*y/16-19*z/16),
                          20*rt*(y-z/rt)*(x+rt*y/20-17*z/20)])
    same("quadratic cone factorizations", sp.Matrix([e1,e2]),factored)
    same("plane support obstruction", (expected_margin*xyz).subs(y,z/rt),
         4*rt/15*sp.Matrix([4*x-5*z,5*x-4*z,-5*x+4*z,-4*x+5*z]))
    jacobian = sp.Matrix([e1,e2]).jacobian([x,y]).subs({x:1,y:-rt,z:1})
    same("blow-up transverse determinant",jacobian.det(),576*rt)
    print("8/8 exact endpoint checks passed; the local uniqueness proof is analytic.")


if __name__ == "__main__":
    main()
