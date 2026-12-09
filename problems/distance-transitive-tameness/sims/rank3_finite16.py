"""Rank-three finite nonaffine graph matching certificates using ATLAS data.

Uses the exact Schreier orbit and literal adjacency verifier by Agent38.
A failed download or search does not establish a mathematical counterexample.
"""
import argparse
from rank3_orbital38 import fetch_data,permutation,perm_from_gens
CASES={
    "HJ100": ("spor/J2","J2G1-p100B0",100,36,14,12),
    "G2-416": ("exc/G24","G24G1-p416B0",416,100,36,20),
    "Co1408": ("clas/U62","U62d2G1-p1408B0",1408,567,246,216),
    "Suz1782": ("spor/Suz","SuzG1-p1782B0",1782,416,100,96),
    "Co2300": ("spor/Co2","Co2G1-p2300B0",2300,891,378,324),
    "Ru4060": ("spor/Ru","RuG1-p4060B0",4060,1755,730,780),
    "Fi14080": ("spor/F22","F22G1-p14080bB0",14080,3159,918,648),
    "Fi137632": ("spor/F23","F23G1-p137632B0",137632,28431,6030,5832),
}
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("case",choices=CASES)
    p.add_argument("--folder")
    a=p.parse_args()
    group,rep,n,k,l,m=CASES[a.case]
    G=[permutation(fetch_data(group,rep,i,a.folder),n) for i in (1,2)]
    perm_from_gens(G,k,l,m)
