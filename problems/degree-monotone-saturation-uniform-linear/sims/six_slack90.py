"""Exact replay of new upper seed unions for residues 5 and 7."""
from six_bowtie90 import BOWTIE, BASE, union, check
from six_residue_director import S

for r, seed, p, count in [(5, S[8], 11, 112), (7, S[10], 13, 144)]:
    g = union(BOWTIE, seed)
    n,e,_ = g
    assert n%12 == r and 4*e-5*n == p
    assert check(g) == count
    print(r,n,e,p,count,'PASS')
    print('base padding check', check(union(g,BASE)), 'PASS')
