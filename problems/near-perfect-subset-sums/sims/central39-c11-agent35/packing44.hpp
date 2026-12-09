#pragma once
// Explicit witness for the single exceptional normalized C44 profile.
bool packing44(const vector<int>&n){
 const vector<int> row={2,2,3,1, 2,1,2,2, 2,2,2,1, 2,1,2,2, 2,2,2,1, 3,1,2,1, 3,1,2,1, 2,2,2,1, 2,1,2,2, 2,2,2,1, 2,1,2,2};
 for(int j=0;j<44;j++)if(n[j]!=row[4*(j%11)+j%4])return false;
 const vector<vector<int>> blocks={{1,25,41},{7,25,35},{11,21,35},{11,25,31},{15,21,31}};
 for(auto&b:blocks){int sz=0,sum=0;for(int j:b){assert(n[j]==1);sz+=n[j];sum+=j*n[j];}assert(sz==3&&sum%44==23);}
 auto P=cyc(n);for(I x:P[R])assert(x==N/44);
 vector<vector<I>>D(44,vector<I>(44)); // transpose: one row per fixed occurrence
 for(int i=0;i<44;i++){vector<I>v(44),w(44);for(int s=0;s<R;s++){for(int y=0;y<44;y++)w[y]=P[s][y]-v[(y-i+44)%44];v=w;}for(int y=0;y<44;y++)D[i][(y+i)%44]=v[y];}
 for(int q:{25,49,23,41,43,47,53,59,61,67,71,73}){
  Matrix A(44,vector<int>(44));for(int i=0;i<44;i++)for(int y=0;y<44;y++)A[i][y]=mod(D[i][y],q);
  for(int j=1;j<5;j++){vector<int>b(44);for(int i:blocks[j])b[i]++;for(int i:blocks[0])b[i]--;for(int&v:b)v=mod(v,q);
   auto s=solve(A,b,q==25?5:q==49?7:q,q,44);assert(s.ok);
   // Directly verify the row-space certificate, independent of the solver's verdict.
   for(int i=0;i<44;i++){I v=0;for(int y=0;y<44;y++)v+=D[i][y]*s.sol[y];assert(mod(v,q)==b[i]);}
  }
 }
 return true;
}
