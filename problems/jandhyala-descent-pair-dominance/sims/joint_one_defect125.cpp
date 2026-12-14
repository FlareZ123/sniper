// Exact character computation for all one-defect ribbons, both alternating orientations.
// g++ -O3 -std=c++17 joint_one_defect125.cpp -o joint_one_defect125
// ./joint_one_defect125 8 43
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using I=boost::multiprecision::cpp_int; using U=uint64_t;
I E[65], fac[65], Ep[65][65]; U C[65][65];
int N,M,O,Ev; std::vector<std::pair<int,int>> types;
std::vector<I> F,diag,ca,cb;
I g,ab;
uint64_t partitions,leaves;

void init(int maxn){
 fac[0]=1;for(int n=1;n<=maxn;++n)fac[n]=n*fac[n-1];
 E[0]=E[1]=1;std::vector<I> row={1};
 for(int n=2;n<=maxn;++n){std::vector<I> next(n);for(int j=1;j<n;++j)next[j]=next[j-1]+row[n-1-j];E[n]=0;for(auto& x:next)E[n]+=x;row.swap(next);}
 for(int n=0;n<=maxn;++n){C[n][0]=C[n][n]=1;for(int j=1;j<n;++j)C[n][j]=C[n-1][j-1]+C[n-1][j];for(int j=0;j<=maxn;++j)Ep[n][j]=E[n]*E[j];}
}
// a = 1 for starting descent, 0 for starting ascent. Both odd ribbons have same character.
int sign(int n,int o,int e,int a){
 assert((n-o)%2==0);if((n%2)&&e)return 0;
 return (((n-o)/2+((!(n%2)&&!a)?e:0))%2)?-1:1;
}
void split(size_t k,int j,int o,int e,U ways){
 if(k==types.size()){
  ++leaves;if(j==0||j==N)return;
  int x=sign(j,o,e,1),y=sign(N-j,O-o,Ev-e,j%2);
  if(!x||!y)return;
  I t=Ep[o][O-o]*ways;if(x*y==1)F[j]+=t;else F[j]-=t;return;
 }
 auto [len,c]=types[k];for(int h=0;h<=c;++h)
  split(k+1,j+len*h,o+(len%2?h:0),e+(len%2?0:h),ways*C[c][h]);
}
void cycle_type(){
 ++partitions; O=Ev=0; I z=1;
 for(auto [j,c]:types){if(j%2)O+=c;else Ev+=c;z*=fac[c];for(int h=0;h<c;++h)z*=j;}
 assert(fac[N]%z==0); I w=fac[N]/z;
 I A=E[O]*sign(N,O,Ev,1),B=E[O]*sign(N,O,Ev,0);
 g+=w*A*A;ab+=w*A*B;
 std::fill(F.begin(),F.end(),I(0)); split(0,0,0,0,1);
 I cur=B;
 for(int t=1;t<=M;++t){cur=F[t]-cur;if(t==M){assert(cur==A);break;}
  diag[t]+=w*cur*cur;ca[t]+=w*A*cur;cb[t]+=w*B*cur;
 }
}
void gen(int left,int j){
 if(!left){cycle_type();return;}
 if(j>left)return;
 for(int c=0;c<=left/j;++c){if(c)types.push_back({j,c});gen(left-j*c,j+1);if(c)types.pop_back();}
}
void run(int n){
 N=n;M=n-1;partitions=leaves=0;g=ab=0;
 F.assign(n,0);diag.assign(n,0);ca.assign(n,0);cb.assign(n,0);gen(n,1);
 assert(g%fac[n]==0&&ab%fac[n]==0);g/=fac[n];ab/=fac[n];
 I h=0,dm=0;int winners=0;
 for(int t=1;t<M;++t){assert(diag[t]%fac[n]==0&&ca[t]%fac[n]==0&&cb[t]%fac[n]==0);
  diag[t]/=fac[n];ca[t]/=fac[n];cb[t]/=fac[n];dm=std::max(dm,diag[t]);h=std::max(h,std::max(ca[t],cb[t]));}
 for(int t=1;t<M;++t){bool d=(t==2||t==M-2);bool ea=d&&(n%2||t%2),eb=d&&(n%2||!(t%2));
  assert((ca[t]==h)==ea);assert((cb[t]==h)==eb);winners+=(ca[t]==h)+(cb[t]==h);}
 assert(dm<h);assert(ab>h);if(n%2)assert(ab==g);else assert(ab<g);
 std::cout<<n<<" partitions="<<partitions<<" splits="<<leaves<<" h="<<h<<" g="<<g<<" cross="<<ab<<" oneDiag="<<dm<<" firstBit1Winners="<<winners<<"\n"<<std::flush;
}
int main(int argc,char**argv){int lo=argc>1?std::stoi(argv[1]):8,hi=argc>2?std::stoi(argv[2]):43;assert(8<=lo&&lo<=hi&&hi<=60);init(hi);for(int n=lo;n<=hi;++n)run(n);}
