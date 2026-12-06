// Independent exact verifier of four explicit binary non-Pappus q-matroid codes.
// C++17; compile without -DNDEBUG. No random numbers or floating point.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
struct F {
 U Q,mod; std::vector<U> e,l;
 F(U s,U p):Q(1u<<s),mod(p),e(Q-1),l(Q){
  assert((mod&Q)&&mod<2*Q&&(mod&1)); U x=1;
  for(U i=0;i<Q-1;++i){assert(x&&x<Q&&(!l[x])&&(i==0||x!=1));e[i]=x;l[x]=i;x<<=1;if(x&Q)x^=mod;}
  assert(x==1); // every nonzero residue is a power of X, hence invertible
  for(U a=1;a<Q;++a)assert(e[l[a]]==a);
 }
 U m(U a,U b)const{return a&&b?e[(l[a]+l[b])%(Q-1)]:0;}
 U inv(U a)const{assert(a);return e[(Q-1-l[a])%(Q-1)];}
};
using M=std::array<std::array<U,2>,6>;
struct Cert{U s,p,a,b;std::array<U,4>B;std::array<U,9>z;};
constexpr Cert certs[]={
 {17,131081,120040,99793,{121487,106606,38198,114977},{1,115782,2043,84392,7886,80373,42982,103189,94276}},
 {18,262183,44705,127014,{156395,255506,177943,23778},{1,58150,253039,167540,164251,128866,144234,104087,220461}},
 {19,524327,293619,40075,{356766,473439,352447,317458},{1,432266,174326,488313,13367,497193,358857,146906,77889}},
 {20,1048585,833606,511842,{649916,323132,482071,139269},{1,362592,443543,569686,39520,556257,169437,982448,111059}}
};
std::array<M,512> blocks(F const& f,Cert const& c){
 std::array<M,512>P{};
 for(int i=0;i<2;++i)for(int j=0;j<2;++j){U I=i==j,A=i?c.b:c.a,B=c.B[2*i+j],C=f.m(f.inv(A),B),D=f.m(f.inv(A^1),B^I);
  U H[9][3]={{I,0,0},{I,0,I},{I,0,I?A:0},{0,I,0},{0,I,I},{0,I,B},{I,I,I},{C,I,B},{D,I,D^B}};
  for(int h=0;h<9;++h)for(int k=0;k<3;++k){assert(c.z[h]);P[1<<h][2*k+i][j]=f.m(c.z[h],H[h][k]);}
 }
 for(U x=1;x<512;++x)if(x&(x-1)){U b=x&-x;for(int i=0;i<6;++i)for(int j=0;j<2;++j)P[x][i][j]=P[b][i][j]^P[x^b][i][j];}
 return P;
}
int rank(F const&f,M const&x,M const&y,M const&z){
 U A[6][6];for(int i=0;i<6;++i)for(int j=0;j<2;++j){A[i][j]=x[i][j];A[i][j+2]=y[i][j];A[i][j+4]=z[i][j];}
 int r=0;for(int j=0;j<6&&r<6;++j){int k=r;while(k<6&&!A[k][j])++k;if(k==6)continue;
  for(int l=0;l<6;++l)std::swap(A[r][l],A[k][l]);U t=f.inv(A[r][j]);for(int l=j;l<6;++l)A[r][l]=f.m(A[r][l],t);
  for(int i=r+1;i<6;++i){U a=A[i][j];for(int l=j;l<6;++l)A[i][l]^=f.m(a,A[r][l]);}++r;
 }return r;
}
bool exception(U x,U y,U z){if((x&(x-1))||(y&(y-1))||(z&(z-1)))return false;
 U mask=x|y|z;for(U b:{7u,161u,81u,74u,290u,140u,276u,56u})if(mask==b)return true;return false;
}
int main(){for(auto c:certs){F f(c.s,c.p);auto P=blocks(f,c);unsigned good=0,bad=0;
 // Generate RREF matrices by independently enumerating the free entries
 // after choosing the three strictly increasing pivot columns.
 for(int i=0;i<7;++i)for(int j=i+1;j<8;++j)for(int k=j+1;k<9;++k){
  std::vector<std::pair<int,int>> free;int piv[3]={i,j,k};for(int r=0;r<3;++r)for(int l=piv[r]+1;l<9;++l)if(l!=i&&l!=j&&l!=k)free.push_back({r,l});
  for(U w=0;w<(1u<<free.size());++w){U b[3]={1u<<i,1u<<j,1u<<k};for(unsigned t=0;t<free.size();++t)if(w&(1u<<t))b[free[t].first]|=1u<<free[t].second;
   bool e=exception(b[0],b[1],b[2]);int r=rank(f,P[b[0]],P[b[1]],P[b[2]]);if(r!=(e?4:6)){std::cerr<<"rank mismatch "<<c.s<<" "<<b[0]<<" "<<b[1]<<" "<<b[2]<<" "<<r<<"\n";return 1;}if(e)++bad;else ++good;
  }
 }assert(bad==8&&good==788027);std::cout<<"width "<<2*c.s<<": "<<good<<" rank-six and "<<bad<<" rank-four planes\n";
}}
