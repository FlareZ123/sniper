// Exact max-volume basis enumeration for binary matrices of ordinary rank six.
// This enumerates all independent 6-row subsets of the nonzero 6-cube modulo
// coordinate permutations. Rows are unordered; their numeric order fixes D.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;
using A=std::array<int,6>;
constexpr int P=101;
int inv[P];
std::vector<A> perms;
std::vector<std::array<std::array<U,256>,8>> ptables;
std::array<U,6> coord;
std::unordered_map<unsigned,std::vector<int>> cache;
int pc(U x){return std::popcount(x);}
int first(U x){assert(x);return std::countr_zero(x);}
int mod(int x){x%=P;return x<0?x+P:x;}
void prep(){
 for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 A p{0,1,2,3,4,5};
 do{
  perms.push_back(p);std::array<std::array<U,256>,8> t{};
  for(int b=0;b<8;b++){
   U single[8]={};
   for(int j=0;j<8;j++){int r=b*8+j,s=0;for(int k=0;k<6;k++)if(r>>k&1)s|=1<<p[k];single[j]=U(1)<<s;}
   for(int j=1;j<256;j++)t[b][j]=t[b][j&(j-1)]|single[first((U)j)];
  }
  ptables.push_back(t);
 }while(std::next_permutation(p.begin(),p.end()));
 for(int j=0;j<6;j++)for(int r=1;r<64;r++)if(r>>j&1)coord[j]|=U(1)<<r;
}
U permute(U x,int i){const auto &t=ptables[i];return t[0][x&255]|t[1][x>>8&255]|t[2][x>>16&255]|t[3][x>>24&255]|t[4][x>>32&255]|t[5][x>>40&255]|t[6][x>>48&255]|t[7][x>>56&255];}
// Canonical under S_6: first sort coordinate degrees, then take minimum
// over all permutations doing so. This is orbit-invariant and collision-free.
U canon(U x){
 A w{},s{};for(int i=0;i<6;i++)w[i]=pc(x&coord[i]);s=w;std::sort(s.begin(),s.end());unsigned key=0;
 for(int i=0;i<6;i++)key=(key<<3)|(std::lower_bound(s.begin(),s.end(),w[i])-s.begin());
 auto it=cache.find(key);
 if(it==cache.end()){
  std::vector<int> v;
  for(int i=0;i<720;i++){bool yes=true;for(int j=0;j<6;j++)if(w[j]!=s[perms[i][j]]){yes=false;break;}if(yes)v.push_back(i);}
  assert(!v.empty());it=cache.emplace(key,std::move(v)).first;
 }
 U ans=~U(0);for(int i:it->second)ans=std::min(ans,permute(x,i));return ans;
}
struct Span {
 int b[6][6]{};int rank=0;
 bool insert(int row,bool store){
  int x[6];for(int j=0;j<6;j++)x[j]=row>>j&1;
  for(int j=0;j<6;j++)if(x[j]){
   if(b[j][j]){int k=x[j];for(int i=j;i<6;i++)x[i]=mod(x[i]-k*b[j][i]);}
   else{if(store){int k=inv[x[j]];for(int i=j;i<6;i++)b[j][i]=x[i]*k%P;rank++;}return true;}
  }
  return false;
 }
 explicit Span(U m){for(;m;m&=m-1)insert(first(m),true);}
};
std::vector<U> allBases(){
 std::vector<U> old{0};
 for(int k=0;k<6;k++){
  std::unordered_set<U> next;
  for(U x:old){Span s(x);assert(s.rank==k);for(int r=1;r<64;r++)if(!(x>>r&1)&&s.insert(r,false))next.insert(canon(x|(U(1)<<r)));}
  old.assign(next.begin(),next.end());std::sort(old.begin(),old.end());
  std::cerr<<"BASIS_ORBITS "<<k+1<<" "<<old.size()<<"\n";
 }
 return old;
}
struct Matrix {
 U rows,cols=0;
 int D[6][6]{},adj[6][6]{},det=0;
 explicit Matrix(U r):rows(r){
  assert(pc(r)==6);int G[6][12]{};int i=0;for(U u=r;u;u&=u-1,i++)for(int j=0;j<6;j++)D[i][j]=G[i][j]=first(u)>>j&1;
  for(int j=0;j<6;j++){int v=0;for(int k=0;k<6;k++)v|=D[k][j]<<k;assert(v);cols|=U(1)<<v;G[j][j+6]=1;}
  assert(pc(cols)==6);int d=1;
  for(int j=0;j<6;j++){
   int k=j;while(k<6&&!G[k][j])k++;assert(k<6);
   if(k!=j){for(int l=0;l<12;l++)std::swap(G[k][l],G[j][l]);d=mod(-d);}
   int t=G[j][j];d=d*t%P;int q=inv[t];for(int l=0;l<12;l++)G[j][l]=G[j][l]*q%P;
   for(int a=0;a<6;a++)if(a!=j){int z=G[a][j];for(int l=0;l<12;l++)G[a][l]=mod(G[a][l]-z*G[j][l]);}
  }
  det=d>P/2?d-P:d;assert(det&&std::abs(det)<=14);
  for(int j=0;j<6;j++)for(int k=0;k<6;k++){assert(G[j][k]==(j==k));int v=mod(d*G[j][k+6]);adj[j][k]=v>P/2?v-P:v;assert(std::abs(adj[j][k])<=6);}
  // Check over integers, independent of the modular elimination path.
  for(int j=0;j<6;j++)for(int k=0;k<6;k++){int u=0,v=0;for(int l=0;l<6;l++){u+=D[j][l]*adj[l][k];v+=adj[j][l]*D[l][k];}assert(u==(j==k?det:0)&&v==(j==k?det:0));}
 }
 // x = binary values on basis columns. Coefficients in chosen row basis
 // are x D^{-1}. y = binary values on basis rows; D^{-1}y similarly.
 U rowCandidates()const{U x=0;for(int r=1;r<64;r++){bool yes=true;for(int j=0;j<6;j++){int a=0;for(int k=0;k<6;k++)if(r>>k&1)a+=adj[k][j];if(std::abs(a)>std::abs(det)){yes=false;break;}}if(yes)x|=U(1)<<r;}assert((x&rows)==rows);return x;}
 U colCandidates()const{U x=0;for(int c=1;c<64;c++){bool yes=true;for(int j=0;j<6;j++){int a=0;for(int k=0;k<6;k++)if(c>>k&1)a+=adj[j][k];if(std::abs(a)>std::abs(det)){yes=false;break;}}if(yes)x|=U(1)<<c;}assert((x&cols)==cols);return x;}
 bool compatible(int r,int c)const{int z=0;for(int j=0;j<6;j++)if(r>>j&1)for(int k=0;k<6;k++)if(c>>k&1)z+=adj[j][k];return z==0||z==det;}
 bool positive(int r,int c)const{int z=0;for(int j=0;j<6;j++)if(r>>j&1)for(int k=0;k<6;k++)if(c>>k&1)z+=adj[j][k];assert(z==0||z==det);return z==det;}
};
#ifndef LIBRARY
int main(int argc,char**argv){
 prep();auto B=allBases();
 std::array<uint64_t,15> hist{},eligible{},eligprod{};
 int maxmin=0;uint64_t num=0;
 for(U x:B){Matrix m(x);auto a=m.rowCandidates(),b=m.colCandidates();int n=pc(a),k=pc(b),d=std::abs(m.det);hist[d]++;if(std::min(n,k)>=13)eligible[d]++;if(std::min(n,k)>=12&&(n+1)*(k+1)>360)eligprod[d]++;maxmin=std::max(maxmin,std::min(n,k));if(std::min(n,k)>=12){std::cout<<std::hex<<x<<" "<<a<<" "<<b<<std::dec<<" "<<m.det<<"\n";++num;}}
 std::cerr<<"BASIS_CANDIDATES "<<num<<" maxmin "<<maxmin<<"\n";
 for(int d=1;d<15;d++)if(hist[d])std::cerr<<"DET "<<d<<" "<<hist[d]<<" >=13 "<<eligible[d]<<" prod "<<eligprod[d]<<"\n";
}
#endif
