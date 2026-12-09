// New coefficient-superset exclusion for n=13, m=20, alpha<=7.
// Derived from pinned c72f4807c0e805a60d5e5799d5262a9a66278975; no n=12 cuts used.
// g++ -O3 -std=c++17 minimum-order13.cpp -o certify && ./certify
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using I=__int128_t; using L=int64_t;
using Vec=array<uint16_t,13>;
constexpr int n=13;
int C[32][32],U[13],M[13][1024],r;
I pw(I x,int k){I a=1;while(k--)a*=x;return a;}
int kk(int a,int k){int b=0;for(int j=k;j>=1&&a;j--){int t=j-1;while(C[t+1][j]<=a)t++;if(t<j)break;a-=C[t][j];b+=C[t][j+1];}return b;}
void prep(int R){r=R;fill(U,U+13,0);U[0]=1;for(int i=0;i<r;i++){int s=n/r+(i<n%r);for(int k=r;k>=1;k--)U[k]+=s*U[k-1];}
 for(int k=1;k<r;k++)for(int a=C[r][k];a<=U[k];a++){
  int b=min({U[k+1],(n-k)*a/(k+1),kk(a,k)});
  while(b>0&&pw(b,k)*pw(C[r][k],k+1)>pw(a,k+1)*pw(C[r][k+1],k))b--;
  M[k][a]=min(b,C[r][k+1]+(n-k)*(a-C[r][k])/k);
 }
}
// All fast tests are equivalent to strict positivity of the leading Hurwitz minors.
template<int R> bool stable(const Vec&v){
 L a=v[2],b=v[3],c=v[4],d=v[5],e=v[6],f=v[7];
 if constexpr(R==4){return (I)n*a*b>(I)b*b+(I)n*n*c;}
 if constexpr(R==5){L A=b*c-a*d,D=a*A-c*c*n+c*d;if(A<=0||D<=0)return false;return (I)n*D+(I)a*b*d-(I)b*b*c+(I)c*d*n-(I)d*d>0;}
 if constexpr(R==6){L A=d*c-e*b,B=d*a-e*n;if(A<=0)return false;L D=A*b-d*B,E=A*n-d*d;if(D<=0)return false;L F=(D*B-A*E)/d;if(F<=0)return false;return (I)F*E>(I)D*D;}
 if constexpr(R==7){L A=e*d-f*c,B=e*b-f*a,C0=e*n-f;if(A<=0)return false;L D=A*c-e*B,E=A*a-e*C0;if(D<=0)return false;L F=(D*B-A*E)/e,G=(D*C0-A*A)/e;if(F<=0)return false;I H=(I)F*E-(I)D*G;if(H<=0)return false;H/=A;return H*G>(I)F*F;}
 return false;
}
uint64_t total,bad,uncut;Vec v{};int lower[13];
int exterior_min[22][13],conditional_lower[22][13];
uint32_t all_h,possible[13],allowed[13][1024];
ofstream residual;
void exterior_table(int R){
 int t=n-R,q=t*(t-1)/2;
 assert(0<=q&&q<=21);
 vector<pair<int,int>> edges;
 for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)edges.push_back({i,j});
 for(auto&row:exterior_min)fill(begin(row),end(row),1000000000);
 int adj[7]{},sz[128]{};bool clique[128]{};clique[0]=true;
 for(int S=1;S<(1<<t);S++)sz[S]=__builtin_popcount((unsigned)S);
 int h=0;uint64_t considered=0;
 for(unsigned id=0;id<(1u<<q);id++){
  if(id){auto [u,w]=edges[__builtin_ctz(id)];h+=(adj[u]>>w&1)?-1:1;adj[u]^=1<<w;adj[w]^=1<<u;}
  int count[13]{};count[0]=1;
  for(int S=1;S<(1<<t);S++){
   int u=__builtin_ctz((unsigned)S),T=S&(S-1);
   clique[S]=clique[T]&&((adj[u]&T)==T);
   if(clique[S])++count[sz[S]];
  }
  if(R+1<=t&&count[R+1])continue;
  ++considered;
  for(int k=0;k<=R;k++)exterior_min[h][k]=min(exterior_min[h][k],count[k]);
 }
 all_h=0;
 for(int h=0;h<=q;h++){
  int cross=58-C[R][2]-h;
  if(exterior_min[h][0]>1||cross<0||cross>t*(R-1))continue;
  all_h|=1u<<h;
  int d=cross/t,rem=cross%t;
  cout<<"conditional r="<<R<<" h="<<h<<" cross="<<cross<<" lower";
  for(int k=3;k<=R;k++){
   conditional_lower[h][k]=C[R][k]+(t-rem)*C[d][k-1]+rem*C[d+1][k-1]+exterior_min[h][k];
   cout<<' '<<conditional_lower[h][k];
  }
  cout<<'\n';
 }
 assert(all_h);
 for(int k=3;k<=R;k++)for(int x=0;x<1024;x++){
  allowed[k][x]=0;
  for(int h=0;h<=q;h++)if((all_h>>h&1)&&conditional_lower[h][k]<=x)allowed[k][x]|=1u<<h;
 }
 cout<<"exterior r="<<R<<" labeled_graphs="<<(1u<<q)<<" omega_at_most_r="<<considered<<'\n';
}
template<int R,int K> void enumerate_coeff(){
 if constexpr(K>R){
  ++total;if(stable<R>(v))return;++bad;++uncut;
  if(uncut<=5){cout<<"unexcluded r="<<R<<" poly ";for(int i=0;i<=R;i++)cout<<v[i]<<',';cout<<" hmask="<<possible[R]<<'\n';}
  residual<<R;for(int i=0;i<=R;i++)residual<<','<<v[i];residual<<','<<possible[R]<<'\n';
 }else{
  int k=K-1,lo=lower[K];
  L numerator=(L)k*k*v[k]*v[k]-(L)n*v[k-1]*v[k];
  L denominator=(L)(k*k-1)*v[k-1];
  if(numerator>0)lo=max<L>(lo,(numerator+denominator-1)/denominator);
  for(int x=lo;x<=M[K-1][v[K-1]];x++){
   possible[K]=possible[K-1]&allowed[K][x];if(!possible[K])continue;
   v[K]=x;enumerate_coeff<R,K+1>();
  }
 }
}
template<int R> void verify_coeff(){
 prep(R);exterior_table(R);total=bad=uncut=0;v={};v[0]=1;v[1]=n;v[2]=58;possible[2]=all_h;
 assert(C[r][2]<=58&&58<=M[1][n]);
 int s=max(0,58-C[r][2]-C[n-r][2]),d=s/(n-r),rem=s%(n-r);
 for(int k=3;k<=r;k++){
  lower[k]=C[r][k]+(n-r-rem)*C[d][k-1]+rem*C[d+1][k-1];
  int extra=1000000000;for(int h=0;h<22;h++)if(all_h>>h&1)extra=min(extra,conditional_lower[h][k]);
  lower[k]=max(lower[k],extra);
 }
 lower[3]=max(lower[3],(58*(4*58-n*n)+3*n-1)/(3*n));
 enumerate_coeff<R,3>();
 cout<<"refined r="<<r<<" total="<<total<<" nonstrict="<<bad<<" unexcluded="<<uncut<<endl;
}
int main(int argc,char**argv){
 for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 int k=argc>1?atoi(argv[1]):0;assert(k==0||k==6||k==7);
 residual.open(argc>2?argv[2]:"agent8_review/edge20_n13_refined_residuals.csv");assert(residual);
 if(k==0||k==6)verify_coeff<6>();
 if(k==0||k==7)verify_coeff<7>();
 return 0;
}
