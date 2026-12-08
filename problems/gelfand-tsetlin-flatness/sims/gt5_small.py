"""Two small odd-order boundary certificates (n=7,9)."""
from gt5_verify import K,proj,echelon
for n,nu,tar in [(7,[[0,1,3,5,7,9],[2],[4,6,8]],[13,14,17,20,21,24,30]),(9,[[0,2],[1],[3,4,7,8],[5,9],[6],[14,18,21,23,24,29,30],[17,20]],[13,15,31])]:
 assert sum(j>=K*len(nu) for j in echelon(proj(nu,tar),2)[1])>=10
 print('small odd n',n,'characteristic 2 boundary: 10')
