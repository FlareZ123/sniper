#include <cassert>
#include <algorithm>
#include <vector>
#include <iostream>
#include <array>
#include <cstdint>
#include <cstdlib>
using I=int64_t;
int M,G,D,W[8];
std::vector<I> C,T[8],S[8],work; I best;std::array<int,8> arg,ph;
void rec(int i){
 if(i==D){
  std::copy(S[i-1].begin(),S[i-1].end(),work.begin());
  std::nth_element(work.begin(),work.begin()+M/3,work.end(),std::greater<I>());
  I t=0;for(int j=0;j<M/3;j++)t+=work[j];
  if(t>best){best=t;arg=ph;}return;
 }
 for(int l=0;l<(i==1?G/2+1:G);l++){
  ph[i]=l;for(int j=0;j<M;j++)S[i][j]=S[i-1][j]+T[i][l*M+j];rec(i+1);
 }
}
int main(int argc,char** argv){
 M=atoi(argv[1]);G=atoi(argv[2]);D=argc-3;assert(D>=1&&D<=7&&M%3==0&&M%G==0&&G%2==0);
 for(int k=0;k<D;k++){W[k]=atoi(argv[k+3]);assert(W[k]>0&&W[k]<=8);}
 C.resize(M);work.resize(M);for(int j=0;j<M;j++)std::cin>>C[j];assert(std::cin);
 for(int k=0;k<D;k++){T[k].resize(G*M);S[k].resize(M);for(int l=0;l<G;l++)for(int j=0;j<M;j++)T[k][l*M+j]=W[k]*C[((j<<k)+l*(M/G))%M];}
 ph[0]=0;for(int j=0;j<M;j++)S[0][j]=T[0][j];best=-1;rec(1);
 std::cout<<M<<' '<<G<<' '<<D<<' '<<best<<' ';for(int k=0;k<D;k++)std::cout<<arg[k]<<' ';std::cout<<'\n';
}
