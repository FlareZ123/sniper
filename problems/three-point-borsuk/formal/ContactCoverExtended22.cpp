// Strengthened capped-slack certificate through z=69/80.
// Build: c++ -std=c++17 -O3 ContactCoverExtended22.cpp -o contact22ext
// All integer arithmetic below is arbitrary precision. No LP solver required.
#include <array>
#include <algorithm>
#include <bitset>
#include <unordered_map>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using Z=boost::multiprecision::cpp_int;
constexpr int N=11, M=21;
constexpr int znum=69,zden=80,umult=281,uden=20,tcapnum=29,tcapden=100,tnum=17,tden=100;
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
 add({{0,4*uden},{1,4*uden},{2,4*uden},{3,4*uden},{10,-18*umult}},-15*umult);
 for(int i=4;i<8;i++)add({{i,1},{i+1,-1}},0);
 add({{8,48},{9,-64},{10,64}},9);
 add({{4,-18*tden+6*tnum},{9,12*tden},{10,-49*tden}},-18*tden-6*tnum);
 int ij[3][2]={{0,1},{0,2},{1,2}};
 for(int k=0;k<3;k++) add({{0,1},{1,1},{2,1},{3,1},{k,-3},{3,-3},{4+ij[k][0],-6},{4+ij[k][1],-6},{9,6},{10,-18}},-6);
 for(int s:{-1,1}) add({{4,20*s},{5,20*s},{6,20*s},{7,20*s},{8,20*s}},12);
 add({{10,64},{9,-64}},9);
 add({{9,1}},1);
 add({{10,-6}},-5);
 add({{10,zden}},znum);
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
Z test(const Vertex& v,const std::array<int,3>& c,int high,int second){
 // scale all numerators by fourteen to allow the cap C=(8U+3z)/14
 Z den=14*v[N], y=14*v[9], z=14*v[10], U=14*(v[0]+v[1]+v[2]+v[3]);
 Z cap=8*(v[0]+v[1]+v[2]+v[3])+3*v[10];
 std::vector<std::pair<Edge,Z>> ed;
 for(int k=0;k<4;k++){
  if(k==high){ed.push_back({choices[k][c[k]],cap});ed.push_back({choices[k][second],14*v[k]-cap});}
  else ed.push_back({choices[k][k==3?0:c[k]],14*v[k]});
 }
 std::array<std::array<Z,5>,5> G{};
 for(int i=0;i<5;i++)for(int j=i;j<5;j++){
  if(i==j) G[i][j]=6*den;
  else{Z S=0;for(auto [e,m]:ed)if(has(e,i)==has(e,j))S+=m;G[i][j]=6*den-9*z+3*S-U;}
  G[j][i]=G[i][j];
 }
 std::array<std::array<Z,5>,5> K{};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)K[i][j]=G[i][j]-G[i][4]-G[4][j]+G[4][4];
 for(int i=0;i<4;i++)K[i][4]=K[4][i]=84*(v[4+i]-v[8]);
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
// Exact halfspace clipping. Every new vertex lies on an old edge. Its endpoints
// share N-1 independent active inequalities. Check the exact rank of common rows.
Z value(const Row& r,const Vertex& v){Z a=-r[N]*v[N];for(int j=0;j<N;j++)a+=r[j]*v[j];return a;}
Vertex intersect(const Vertex& a,const Vertex& b,const Z& va,const Z& vb){
 Vertex v;for(int i=0;i<=N;i++)v[i]=va*b[i]-vb*a[i];
 req(v[N]>0,"bad intersection denominator");Z g=v[N];for(int j=0;j<N;j++)g=gcdz(g,v[j]);for(auto& x:v)x/=g;return v;
}
using Vs=std::set<Vertex>;
struct Poly{Vs V;std::vector<Row> R;};
int rank_active(const std::vector<Row>& rows,std::uint64_t mask){
 // Integer row elimination; scaling a row by a nonzero pivot preserves rank.
 std::vector<Row> a;for(size_t i=0;i<rows.size();i++)if(mask&(1ULL<<i))a.push_back(rows[i]);
 int k=0;
 for(int j=0;j<N&&k<(int)a.size();j++){
  int t=k;while(t<(int)a.size()&&a[t][j]==0)++t;if(t==(int)a.size())continue;
  std::swap(a[k],a[t]);Z pivot=a[k][j];
  for(int i=k+1;i<(int)a.size();i++)if(a[i][j]!=0){Z c=a[i][j],g=0;for(int l=j+1;l<N;l++){a[i][l]=pivot*a[i][l]-c*a[k][l];g=gcdz(g,a[i][l]);}a[i][j]=0;if(g>1)for(int l=j+1;l<N;l++)a[i][l]/=g;}
  ++k;if(k>=N-1)return k;
 }
 return k;
}
void clip(Poly& p,Row r){
 req(p.R.size()<64,"too many active rows");
 struct Entry{const Vertex* v;Z val;std::bitset<64> active;};
 std::vector<Entry> lo,hi;Vs out;
 for(const auto& v:p.V){Z a=value(r,v);if(a<=0)out.insert(v);if(a==0)continue;Entry e{&v,a,{}};for(size_t k=0;k<p.R.size();k++)if(value(p.R[k],v)==0)e.active.set(k);(a<0?lo:hi).push_back(std::move(e));}
 std::unordered_map<std::uint64_t,bool> cache;
 for(const auto& a:lo)for(const auto& b:hi){auto common=a.active&b.active;if(common.count()<N-1)continue;auto mask=common.to_ullong();auto it=cache.find(mask);bool edge;if(it==cache.end()){edge=rank_active(p.R,mask)>=N-1;cache.emplace(mask,edge);}else edge=it->second;if(edge)out.insert(intersect(*b.v,*a.v,b.val,a.val));}
 p.V=std::move(out);p.R.push_back(r);for(const auto& v:p.V)for(const auto& row:p.R)req(value(row,v)<=0,"infeasible clipped vertex");std::cout<<"clip vertices="<<p.V.size()<<std::endl;
}
Row row(std::initializer_list<std::pair<int,int>> entries,int rhs){Row r{};for(auto [i,c]:entries)r[i]+=c;r[N]=rhs;return r;}
int main(){
 build();enumerate(0,0);
 std::cout<<"systems="<<total<<" nonsingular="<<nonsingular<<" feasible_bases="<<feasible_count<<" distinct_vertices="<<vertices.size()<<std::endl;
 req(total==352716,"incomplete active-basis enumeration");req(!vertices.empty(),"empty certificate domain");
 Poly p{std::move(vertices),rows};
 // U<=10delta+1.5 Tcap
 clip(p,row({{0,2*tcapden},{1,2*tcapden},{2,2*tcapden},{3,2*tcapden},{10,-90*tcapden}},-75*tcapden+3*tcapnum));
 // Tangent upper bounds on absolute sum a: T+y/4.
 for(int sign:{-1,1})clip(p,row({{0,-8},{1,-8},{2,-8},{3,-8},{4,12*sign},{5,12*sign},{6,12*sign},{7,12*sign},{8,12*sign},{9,-3},{10,360}},300));
 int ij[3][2]={{0,1},{0,2},{1,2}};
 // Weighted (2/5,3/10,3/10) variance for three pairs.
 for(int k=0;k<3;k++)clip(p,row({{0,3},{1,3},{2,3},{3,3},{k,-9},{3,-9},{4+ij[k][0],-24},{4+ij[k][1],-24},{9,24},{10,-73}},-24));
 // Cap on all ten u's. Only one group can have total above C. If a group
 // exceeds C, its allocation vertices put C on one edge and remainder on another.
 std::uint64_t tests=0;Z minnum=0,minden=1;bool first=true;
 for(int high=-1;high<3;high++){
  Poly q=p;
  if(high<0){for(int k=0;k<4;k++)clip(q,row({{0,-8},{1,-8},{2,-8},{3,-8},{k,14},{10,-3}},0));}
  else{clip(q,row({{0,8},{1,8},{2,8},{3,8},{high,-14},{10,3}},0));}
  std::cout<<"case="<<high<<" vertices="<<q.V.size()<<std::endl;
  for(const auto& v:q.V)for(int c0=0;c0<3;c0++)for(int c1=0;c1<3;c1++)for(int c2=0;c2<3;c2++)for(int sec=0;sec<(high<0?1:3);sec++){
   std::array<int,3> c={c0,c1,c2};if(high>=0&&sec==c[high])continue;
   Z d=test(v,c,high,sec);++tests;
   if(d<=0){std::cerr<<"NONPOSITIVE determinant="<<d<<" high="<<high<<" vertex=";for(auto x:v)std::cerr<<x<<",";std::cerr<<" choices="<<c0<<c1<<c2<<" sec="<<sec<<std::endl;return 1;}
   Z scale=84*v[N],qq=scale*scale*scale*scale*scale;
   if(first||d*minden<minnum*qq){first=false;minnum=d;minden=qq;}
  }
 }
 req(tests==209034,"unexpected determinant count");
 Z g=gcdz(minnum,minden);std::cout<<"tests="<<tests<<" min_determinant="<<minnum/g<<"/"<<minden/g<<"\nPASS\n";
}
