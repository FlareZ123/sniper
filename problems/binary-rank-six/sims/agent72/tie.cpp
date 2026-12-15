#define LIBRARY
#include "basis.cpp"
struct Tied : Matrix {
 int rcodes[6]{},ccodes[6]{};
 explicit Tied(U m):Matrix(m){int i=0;for(U u=m;u;u&=u-1)rcodes[i++]=first(u);for(int j=0;j<6;j++)for(int k=0;k<6;k++)ccodes[j]|=D[k][j]<<k;}
 U rowTie()const{U r=rowCandidates();for(U u=r&~rows;u;u&=u-1){int x=first(u);for(int j=0;j<6;j++){int a=0;for(int k=0;k<6;k++)if(x>>k&1)a+=adj[k][j];if(std::abs(a)==std::abs(det)){
  int dx=pc(x)-pc(rcodes[j]);if(dx>0||(dx==0&&canon((rows^(U(1)<<rcodes[j]))|(U(1)<<x))>rows)){r^=U(1)<<x;break;}
 }}}return r;}
 U colTie()const{U c=colCandidates();for(U u=c&~cols;u;u&=u-1){int x=first(u);for(int j=0;j<6;j++){int a=0;for(int k=0;k<6;k++)if(x>>k&1)a+=adj[j][k];if(std::abs(a)==std::abs(det)){
  int dx=pc(x)-pc(ccodes[j]);if(dx<0)continue;U m=0;if(!dx){for(int k=0;k<6;k++){int z=(rcodes[k]&~(1<<j))|((x>>k&1)<<j);m|=U(1)<<z;}assert(pc(m)==6);}
  if(dx>0||canon(m)>rows){c^=U(1)<<x;break;}
 }}}return c;}
};
#ifndef TIELIB
int main(){prep();auto B=allBases();std::array<uint64_t,15> hist{},eligible{},eligprod{};std::array<std::array<uint64_t,64>,15> mins{};
for(U x:B){Tied m(x);auto a=m.rowTie(),b=m.colTie();int n=pc(a),k=pc(b),d=std::abs(m.det);hist[d]++;if(std::min(n,k)>=13)eligible[d]++;if(std::min(n,k)>=12&&(n+1)*(k+1)>360)eligprod[d]++;mins[d][std::min(n,k)]++;if(std::min(n,k)>=12)std::cout<<std::hex<<x<<" "<<a<<" "<<b<<std::dec<<" "<<m.det<<"\n";}
for(int d=1;d<15;d++)if(hist[d]){std::cerr<<"DET "<<d<<" "<<hist[d]<<" >=13 "<<eligible[d]<<" prod "<<eligprod[d]<<" minhist ";for(int i=6;i<64;i++)if(mins[d][i])std::cerr<<i<<":"<<mins[d][i]<<" ";std::cerr<<"\n";}}
#endif
