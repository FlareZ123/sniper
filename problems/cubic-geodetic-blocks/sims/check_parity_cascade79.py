"""Exact necessary cubic arithmetic from the parity-cascade theorem."""

def order(D,g):
    return 2**(D+1)+2**(g-D-1)-2


def admissible(D,g):
    n=order(D,g)
    if n%2 or 3*n%g:return False
    return all(n*(4**q-1)%(g+2*q)==0 for q in range(1,(2*D-g-1)//2+1))


def main():
    survivors=[(D,g) for D in range(2,501) for g in range(D+1,2*D)
               if g%2 and admissible(D,g)]
    assert survivors==[(7,13),(11,21),(17,33),(53,105),(74,147),(196,391),(494,987)]
    assert all(g==2*D-1 for D,g in survivors)
    print('D<=500, surviving pairs:',survivors)
    print('PASS: no arithmetic survivor with D<g<=2D-3')

if __name__=='__main__':main()
