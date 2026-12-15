// Exact rational certificate for the five-contact cover in dimension four.
// Build: c++ -std=c++17 -O3 ContactCover22.cpp -o contact22
// All integer arithmetic below is arbitrary precision. No LP solver required.
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using Z=boost::multiprecision::cpp_int;
constexpr int N=11, M=21;
using Row=std::array<Z,N+1>;
using Vertex=std::array<Z,N+1>; // numerator vector, positive common denominator
using Mat=std::array<Row,N>;
std::vector<Row> rows;
void req(bool ok, const char* msg){if(!ok) throw std::runtime_error(msg);}
Z absz(Z a){return a<0?-a:a;}
Z gcdz(Z a,Z b){a=absz(a);b=absz(b);while(b!=0){Z c=a%b;a=b;b=c;}return a;}
void add(std::initializer_list<std::pair<int,int>> entries,int rhs){Row r{};for(auto [i,c]:entries)r[i]+=c;r[N]=rhs;rows.push_back(r);}
// b[0..3], a[4..8], y[9], z[10].
void build(){
 for(int i=0;i<4;i++)add({{i,-1}},0);
 add({{0,-2},{1,-2},{2,-2},{3,-2},{10,90}},75);
 add({{0,8},{1,8},{2,8},{3,8},{10,-486}},-405);
 for(int i=4;i<8;i++)add({{i,1},{i+1,-1}},0);
 add({{8,48},{9,-64},{10,64}},9);
 add({{4,-18},{9,12},{10,-49}},-18);
 int ij[3][2]={{0,1},{0,2},{1,2}};
 for(int k=0;k<3;k++) add({{0,1},{1,1},{2,1},{3,1},{k,-3},{3,-3},{4+ij[k][0],-6},{4+ij[k][1],-6},{9,6},{10,-18}},-6);
 for(int s:{-1,1}) add({{4,2*s},{5,2*s},{6,2*s},{7,2*s},{8,2*s}},1);
 add({{10,64},{9,-64}},9);
 add({{9,1}},1);
 add({{10,-6}},-5);
 add({{10,7}},6);
 req(rows.size()==M,"incorrect constraint count");
}
// Solve an integer square system, with one RHS, by fraction-free elimination.
// A zero pivot column means the selected active normals are dependent.
bool solve(Mat A,Vertex& v){
 Z prev=1;
 for(int k=0;k<N;k++){
  int p=k;while(p<N && A[p][k]==0)++p;
  if(p==N)return false;
  if(p!=k)std::swap(A[p],A[k]);
  Z pivot=A[k][k];
  for(int i=k+1;i<N;i++){
   Z mik=A[i][k];
   for(int j=k+1;j<=N;j++){
    Z val=pivot*A[i][j]-mik*A[k][j];
    req(val%prev==0,"nonexact Bareiss division");A[i][j]=val/prev;
   }
   A[i][k]=0;
  }
  prev=pivot;
 }
 Z den=A[N-1][N-1];
 for(int i=N-1;i>=0;i--){Z val=A[i][N]*den;for(int j=i+1;j<N;j++)val-=A[i][j]*v[j];req(val%A[i][i]==0,"nonexact back substitution");v[i]=val/A[i][i];}
 if(den<0){den=-den;for(int i=0;i<N;i++)v[i]=-v[i];}
 v[N]=den;
 Z g=den;for(int i=0;i<N;i++)g=gcdz(g,v[i]);for(auto& x:v)x/=g;
 return true;
}
bool feasible(const Vertex& v){for(const Row& r:rows){Z val=0;for(int j=0;j<N;j++)val+=r[j]*v[j];if(val>r[N]*v[N])return false;}return true;}
// Determinant by fraction-free elimination (exact divisions, arbitrary precision).
template<int K> Z determinant(std::array<std::array<Z,K>,K> A){
 Z prev=1;int sign=1;
 for(int k=0;k<K-1;k++){
  int p=k;while(p<K && A[p][k]==0)++p;
  if(p==K)return 0;
  if(p!=k){std::swap(A[p],A[k]);sign=-sign;}
  Z pivot=A[k][k];
  for(int i=k+1;i<K;i++){
   Z mik=A[i][k];for(int j=k+1;j<K;j++){Z val=pivot*A[i][j]-mik*A[k][j];req(val%prev==0,"nonexact determinant division");A[i][j]=val/prev;}A[i][k]=0;
  }
  prev=pivot;
 }
 return sign*A[K-1][K-1];
}
struct Edge{int i,j;};
constexpr Edge choices[4][3]={{{0,1},{2,3},{2,4}},{{0,2},{1,3},{1,4}},{{1,2},{0,3},{0,4}},{{3,4},{3,4},{3,4}}};
bool has(Edge e,int i){return e.i==i||e.j==i;}
// Use B=(e_0-e_4,...,e_3-e_4), H=B^T G B, h=B^T a.
// Check det([[H,h],[h^T,y]])>0. The mathematical bound gives H>0.
// Every entry is scaled by 6*den; exact sign is unchanged.
Z test(const Vertex& v,int c0,int c1,int c2){
 const Z& den=v[N];const Z& y=v[9];const Z& z=v[10];Z U=v[0]+v[1]+v[2]+v[3];
 std::array<Edge,4> ed={choices[0][c0],choices[1][c1],choices[2][c2],choices[3][0]};
 std::array<std::array<Z,5>,5> G{};
 for(int i=0;i<5;i++)for(int j=i;j<5;j++){
  if(i==j) G[i][j]=6*den;
  else{Z S=0;for(int k=0;k<4;k++)if(has(ed[k],i)==has(ed[k],j))S+=v[k];G[i][j]=6*den-9*z+3*S-U;}
  G[j][i]=G[i][j];
 }
 std::array<std::array<Z,5>,5> K{};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)K[i][j]=G[i][j]-G[i][4]-G[4][j]+G[4][4];
 for(int i=0;i<4;i++)K[i][4]=K[4][i]=6*(v[4+i]-v[8]);
 K[4][4]=6*y;
 return determinant<5>(K);
}
std::uint64_t total=0,nonsingular=0,feasible_count=0;std::set<Vertex> vertices;
std::array<int,N> idx{};
void enumerate(int k,int start){
 if(k==N){++total;Mat A{};for(int i=0;i<N;i++)A[i]=rows[idx[i]];Vertex v{};if(!solve(A,v))return;++nonsingular;if(!feasible(v))return;++feasible_count;
  vertices.insert(v);return;}
 for(int j=start;j<=M-(N-k);j++){idx[k]=j;enumerate(k+1,j+1);}
}
int main(){
 build();enumerate(0,0);
 std::cout<<"systems="<<total<<" nonsingular="<<nonsingular<<" feasible_bases="<<feasible_count<<" distinct_vertices="<<vertices.size()<<std::endl;
 req(total==352716,"incomplete active-basis enumeration");req(!vertices.empty(),"empty certificate domain");
 std::uint64_t tests=0; bool first=true;Z minnum=0,minden=1;
 Vertex worst{};std::array<int,3> wc{};
 for(const auto& v:vertices)for(int c0=0;c0<3;c0++)for(int c1=0;c1<3;c1++)for(int c2=0;c2<3;c2++){
  Z d=test(v,c0,c1,c2);++tests;
  if(d<=0){std::cerr<<"NONPOSITIVE determinant="<<d<<" vertex=";for(auto x:v)std::cerr<<x<<",";std::cerr<<" choices="<<c0<<c1<<c2<<std::endl;return 1;}
  Z scale=6*v[N],q=scale*scale*scale*scale*scale;
  if(first||d*minden<minnum*q){first=false;minnum=d;minden=q;worst=v;wc={c0,c1,c2};}
 }
 Z g=gcdz(minnum,minden);std::cout<<"tests="<<tests<<" min_determinant="<<minnum/g<<"/"<<minden/g<<" worst_vertex=";for(auto x:worst)std::cout<<x<<",";std::cout<<" choices="<<wc[0]<<wc[1]<<wc[2]<<"\nPASS\n";
}
