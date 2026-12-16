"""Numerical diagnostics, not premises of the sharp comparison proof."""
import itertools
import math
import numpy as np


def energy_matrix(mu):
    n = len(mu)
    t = np.diag(mu[:-1] + mu[1:])
    if n > 2:
        t += np.diag(-mu[1:-1], 1) + np.diag(-mu[1:-1], -1)
    return t


def exact_formula(alpha, beta, rho):
    h = (beta - alpha) / math.sqrt(1 - rho*rho)
    return (h + math.sqrt(h*h + 4*alpha*beta))/2


def run():
    rng = np.random.default_rng(20261210)
    masks_checked = 0
    extremizers_checked = 0
    angle_checks = 0
    for n in range(2, 12):
        for trial in range(8):
            mu = np.ones(n) if trial == 0 else np.exp(rng.uniform(-2, 2, n))
            T = energy_matrix(mu)
            diag = np.diag(T)**0.5
            R = np.eye(n-1) - T/diag[:, None]/diag[None, :]
            rho = np.linalg.eigvalsh(R)[-1]
            if trial == 0:
                assert abs(rho - math.cos(math.pi/n)) < 1e-12
            _, e = np.linalg.eigh(R)
            e = abs(e[:, -1])/diag
            u = e*(np.arange(n-1)%2 == 0)
            v = e-u
            assert abs(float(e@T@e) - (1-rho)*float((e*diag)@(e*diag))) < 1e-10
            if n > 2:
                assert abs((u@T@v)/math.sqrt((u@T@u)*(v@T@v)) + rho) < 1e-10
            vals, vecs = np.linalg.eigh(T)
            A = (vecs*vals**0.5)@vecs.T
            Ai = (vecs*vals**-0.5)@vecs.T
            for alpha, beta in [(0.,1.),(.2,1.),(.5,1.),(.9,1.),(.2,2.),(1.,1.)]:
                C = exact_formula(alpha,beta,rho)
                maxnorm = 0.
                for mask in itertools.product((alpha,beta), repeat=n-1):
                    P = (A*np.array(mask))@Ai
                    norm = np.linalg.svd(P, compute_uv=False)[0]
                    maxnorm = max(maxnorm,norm)
                    assert norm <= C + 1e-9, (n,mu,alpha,beta,mask,norm,C)
                    masks_checked += 1
                assert abs(maxnorm-C)<1e-9
                if n>2 and alpha<beta:
                    r = (C*C-beta*beta)/(rho*(C*C-alpha*beta))
                    p=u+r*v
                    q=beta*u+alpha*r*v
                    assert np.all(p>0)
                    assert abs(math.sqrt((q@T@q)/(p@T@p))-C)<1e-9
                    extremizers_checked+=1
            for _ in range(20):
                a,b=rng.random(n-1),rng.random(n-1)
                c=a@T@b/math.sqrt((a@T@a)*(b@T@b))
                assert c>=-rho-1e-12
                angle_checks+=1
    print(f'PASS: {masks_checked:,} endpoint-mask norms, {extremizers_checked:,} explicit positive extremizers, {angle_checks:,} angle tests.')


if __name__ == '__main__':
    run()
