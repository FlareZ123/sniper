#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <iostream>
#include <array>
#include <cstdint>
using I=int64_t;
int M,G,D,W[4];
std::vector<I> C,T[4];I best;std::array<int,4> arg,ph;
void rec(int i){
 if(i==D){
  std::vector<I> s(M);
  for(int j=0;j<M;j++)for(int k=0;k<D;k++)s[j]+=W[k]*T[k][ph[k]*M+j];
  std::nth_element(s.begin(),s.begin()+M/3,s.end(),std::greater<I>());
  I t=0;for(int j=0;j<M/3;j++)t+=s[j];
  if(t>best){best=t;arg=ph;}
  return;
 }
 for(int l=0;l<(i==1?G/2+1:G);l++){ph[i]=l;rec(i+1);}
}
int main(int argc,char** argv){
 assert(argc>=4);M=atoi(argv[1]);G=atoi(argv[2]);D=argc-3;
 assert(D>=1&&D<=4&&M%3==0&&M%G==0&&G%2==0);
 for(int k=0;k<D;k++){W[k]=atoi(argv[k+3]);assert(W[k]>0&&W[k]<=10);}
 C.resize(M);for(int j=0;j<M;j++)std::cin>>C[j];assert(std::cin);
 for(int k=0;k<D;k++){T[k].resize(G*M);for(int l=0;l<G;l++)for(int j=0;j<M;j++)T[k][l*M+j]=C[((j<<k)+l*(M/G))%M];}
 ph[0]=0;best=-1;rec(1);
 std::cout<<M<<' '<<G<<' '<<D<<' '<<best<<' ';for(int k=0;k<D;k++)std::cout<<arg[k]<<' ';std::cout<<'\n';
}
