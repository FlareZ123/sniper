"""Exact necessary cubic arithmetic from the parity-cascade theorem."""

def order(D,g):
    return 2**(D+1)+2**(g-D-1)-2


def admissible(D,g):
    n=order(D,g)
    if n%2 or 3*n%g:return False
    m=g-D
    if m==1:return False
    return (3*n*(2**D-2**(m-2))%(2*(D+1))==0 and
            all(n*(4**q-1)%(g+2*q)==0 for q in range(1,(2*D-g+1)//2+1)))


def main():
    survivors=[(D,g) for D in range(2,501) for g in range(D+1,2*D)
               if g%2 and admissible(D,g)]
    assert not survivors
    print('D<=500, surviving pairs:',survivors)
    print('PASS: no arithmetic survivor with D<g<=2D-1')

if __name__=='__main__':main()
