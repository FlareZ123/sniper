"""Exact arithmetic diagnostics for the Fourier-ratio prime-power obstruction."""
import math

def ratio_count_mod(p, h, k, alpha):
    twice = 0
    for ell in range(1, h):
        if ell % p == 0:
            continue
        t = alpha * ell % h
        u = (1-alpha) * ell % h
        L = (k-t-u)//h
        assert L >= -2
        twice += (k-ell+1)*(L+2)*(L+1)
    return twice * pow(2,-1,p) % p

def literal_count(h,k,alpha):
    return sum(k-t-u+1 for t in range(1,k) for u in range(1,k-t+1)
               if math.gcd(t,h)==math.gcd(u,h)==1 and (t-alpha*(t+u))%h==0)

def main():
    primes = (3,5,7,11,13,17,19,23,29,31)
    lift = base = literal = 0
    for p in primes:
        for j in range(2,5):
            h = p**j
            if h > 5000:
                continue
            for e in (-3,-2,-1,0,1):
                alpha = 3 if p==7 and e in (-3,1) else 2
                C = int(e in (-3,1))
                W = 0 if alpha==3 else pow(8,-1,p)
                for q in range(1,p+3):
                    assert ratio_count_mod(p,h,q*h+e,alpha)==(C-W)*q%p
                    lift += 1
        for k in range(p*p):
            if all(ratio_count_mod(p,p,k,a)==0 for a in range(2,p)):
                assert k in (0,1,p*p-1,p*p-2,p*p-3)
            base += 1
    for p,h in ((3,3),(3,9),(3,27),(5,5),(5,25),(7,7)):
        for alpha in range(2,h):
            if alpha%p in (0,1):
                continue
            for k in range(0,min(2*h,35)):
                assert ratio_count_mod(p,h,k,alpha)==literal_count(h,k,alpha)%p
                literal += 1
    assert (lift,base,literal)==(1335,3354,1000)
    print(f"PASS: {lift} lift profiles, {base} first-layer residues, {literal} literal counts")

if __name__=="__main__":
    main()
