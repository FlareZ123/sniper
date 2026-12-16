#!/usr/bin/env python3
"""Independent literal-prefix replay of A57 exact Q3 witness and block certificates.
No floating point. A118 2026-12-12.
"""
def classical(N):
    g=[0,1,2,2]
    m=3
    while len(g)<=N:
        assert 0<g[m]<m
        g.extend([m]*g[m])
        m+=1
    return g

def greedy(r,N):
    a=[0,1,2,2,2]
    m=3
    while len(a)<=N:
        assert m+1<len(a)
        c=a[m+1]-a[max(0,m+1-r)]
        assert c>0
        a.extend([m]*c)
        m+=1
    for j in range(1,len(a)):
        s=sum(a[max(0,j-r+1):j+1])
        if s<len(a):
            assert a[s]==j
    return a

W=[60,170,107,183,49,60,74,89,106,122,142,162,183,22,23,23,23,23,24,25,25,25,26,27]
B=[(27,27),(28,28),(29,29),(30,30),(31,31),(32,32),(33,34),(35,36),(37,38),(39,40),(41,43),(44,46),(47,50),(51,55),(56,61),(62,68),(69,77),(78,88),(89,101),(102,118),(119,140),(141,168),(169,205),(206,254),(255,321),(322,413),(414,543),(544,730),(731,1005),(1006,1023)]
g=classical(1024)
for r,n in enumerate(W,3):
    a=greedy(r,n)
    M=r if r<5 else g[r-1]
    S=sum(a[max(0,n-r+1):n+1])
    d=(r-1)*S-(r+1)*M
    assert d>0 and d*d>r*n*n*(r-1)**2,(r,n)
for lo,hi in B:
    d=(lo-1)*(2+sum(g[1:lo]))-(lo+1)*g[hi-1]
    assert d>0 and d*d>hi**3*(lo-1)**2
assert [r for l,h in B for r in range(l,h+1)]==list(range(27,1024))
print("A57 exact 24 small witnesses + 30 contiguous interval blocks: PASS")
