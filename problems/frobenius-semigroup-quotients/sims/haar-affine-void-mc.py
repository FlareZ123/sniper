#!/usr/bin/env python3
"""Monte Carlo for the Haar-affine-lattice void probability of T_t."""
import math
import random

random.seed(20261130)

def hits_triangle(t, tau_x, tau_y, angle, a, b):
    c, s = math.cos(angle), math.sin(angle)
    root_y = math.sqrt(tau_y)
    v1 = (c / root_y, s / root_y)
    v2 = ((tau_x*c - tau_y*s)/root_y,
          (tau_x*s + tau_y*c)/root_y)
    det = v1[0]*v2[1] - v1[1]*v2[0]

    def inverse(point):
        x, y = point
        return ((x*v2[1] - y*v2[0])/det,
                (v1[0]*y - v1[1]*x)/det)

    poly = [inverse((0, 0)), inverse((t, 0)), inverse((t, t))]
    xs, ys = [q[0] for q in poly], [q[1] for q in poly]
    if max(ys)-min(ys) <= max(xs)-min(xs):
        lo, hi = math.ceil(min(ys)-b-1e-12), math.floor(max(ys)-b+1e-12)
        for n in range(lo, hi+1):
            yy, cross = n+b, []
            for k in range(3):
                x1,y1=poly[k]; x2,y2=poly[(k+1)%3]
                if abs(y2-y1)<1e-14:
                    if abs(yy-y1)<1e-12: cross.extend((x1,x2))
                elif min(y1,y2)-1e-12<=yy<=max(y1,y2)+1e-12:
                    cross.append(x1+(yy-y1)*(x2-x1)/(y2-y1))
            if cross and math.ceil(min(cross)-a-1e-12)<=math.floor(max(cross)-a+1e-12):
                return True
    else:
        lo, hi = math.ceil(min(xs)-a-1e-12), math.floor(max(xs)-a+1e-12)
        for m in range(lo, hi+1):
            xx, cross = m+a, []
            for k in range(3):
                x1,y1=poly[k]; x2,y2=poly[(k+1)%3]
                if abs(x2-x1)<1e-14:
                    if abs(xx-x1)<1e-12: cross.extend((y1,y2))
                elif min(x1,x2)-1e-12<=xx<=max(x1,x2)+1e-12:
                    cross.append(y1+(xx-x1)*(y2-y1)/(x2-x1))
            if cross and math.ceil(min(cross)-b-1e-12)<=math.floor(max(cross)-b+1e-12):
                return True
    return False

def sample_void(t, count):
    empty = 0
    for _ in range(count):
        theta = random.uniform(-math.pi/6, math.pi/6)
        tau_x = math.sin(theta)
        y_min = math.sqrt(1-tau_x*tau_x)
        tau_y = y_min / random.random()
        angle = random.random()*2*math.pi
        a, b = random.random(), random.random()
        if not hits_triangle(t, tau_x, tau_y, angle, a, b):
            empty += 1
    estimate = empty/count
    stderr = math.sqrt(estimate*(1-estimate)/count)
    return estimate, stderr

if __name__ == "__main__":
    for t in (0.5,0.75,1,1.25,1.5,2,3,4):
        print(t, sample_void(t, 200000))
