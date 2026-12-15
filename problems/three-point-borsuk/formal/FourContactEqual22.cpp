// Exact cover certificate for four equal-weight enclosing contacts.
// Build: c++ -std=c++17 -O3 FourContactEqual22.cpp -o fourcontact22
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
constexpr int N=8;
using Row=std::array<Z,N+1>;
using Vertex=std::array<Z,N+1>; // numerator vector, positive common denominator
using Mat=std::array<Row,N>;
std::vector<Row> rows;
void req(bool ok, const char* msg){if(!ok) throw std::runtime_error(msg);}
Z absz(Z a){return a<0?-a:a;}
Z gcdz(Z a,Z b){a=absz(a);b=absz(b);while(b!=0){Z c=a%b;a=b;b=c;}return a;}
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
// Coordinates A=g01=g23, B=g02=g13, a0,a1,a2, y,w,z;
// C=g03=g12=-1-A-B, a3=-a0-a1-a2.
using Linear=std::array<int,N+1>; // last is constant
Linear a(int i){Linear r{};if(i<3)r[2+i]=1;else for(int k=2;k<5;k++)r[k]=-1;return r;}
Linear g(int i,int j){Linear r{};int k=(i^j)-1;if(k<2)r[k]=1;else{r[0]=r[1]=-1;r[N]=-1;}return r;}
void accumulate(Row& r,const Linear& v,int c){for(int k=0;k<N;k++)r[k]+=c*v[k];r[N]-=c*v[N];}
int main(){
 Poly p;
 // Common denominator 1800 for the initial box.
 int lo[N]={-1170,-1170,-1800,-1800,-1800,0,-1800,1600};
 int hi[N]={144,144,1800,1800,1800,1800,1800,1629};
 for(int i=0;i<N;i++){p.R.push_back(row({{i,-1800}},-lo[i]));p.R.push_back(row({{i,1800}},hi[i]));}
 for(int mask=0;mask<(1<<N);mask++){Vertex v{};for(int i=0;i<N;i++)v[i]=(mask&(1<<i))?hi[i]:lo[i];v[N]=1800;Z d=v[N];for(int i=0;i<N;i++)d=gcdz(d,v[i]);for(auto& x:v)x/=d;p.V.insert(v);}
 // -13/20 <= C <= 2/25.
 clip(p,row({{0,20},{1,20}},-7));clip(p,row({{0,-25},{1,-25}},27));
 // a0<=a1<=a2<=a3.
 for(int i=0;i<3;i++){Row r{};accumulate(r,a(i),1);accumulate(r,a(i+1),-1);clip(p,r);}
 // If all four centers (8/25)v_i+(23/200)e and -(1/4)e miss x:
 // (16/25)a3+(23/100)w-y+z <= 4625/40000;
 // -(1/2)w-y+z <= 1/16.
 // t^2+h^2=(4096+529)/40000.
 {Row r=row({{5,-40000},{6,9200},{7,40000}},4625);accumulate(r,a(3),25600);clip(p,r);}
 clip(p,row({{5,-16},{6,-8},{7,16}},1));
 // Conditional triple average with weights (3/7,3/7,1/7).
 {Row r=row({{5,12},{7,-49}},-20);accumulate(r,a(0),-16);clip(p,r);}
 // Uniform and (2/5,3/10,3/10) weighted triple variance constraints.
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
  {Row r=row({{5,2},{7,-9}},-4);accumulate(r,a(i),-2);accumulate(r,a(j),-2);accumulate(r,g(i,j),-2);clip(p,r);}
  {Row r=row({{5,24},{7,-100}},-42);accumulate(r,a(i),-24);accumulate(r,a(j),-24);accumulate(r,g(i,j),-18);clip(p,r);}
 }
 // Verify y-w^2-sum_{j=1}^3(a0+aj)^2/[2(1+g0j)]>0 at all vertices.
 // Each term is quadratic-over-linear; the whole expression is concave.
 Z minnum=0,minden=1;bool first=true;std::uint64_t tests=0;
 for(const auto& v:p.V){
  Z d=v[N],A=v[0],B=v[1],C=-d-A-B;
  std::array<Z,3> D={2*(d+A),2*(d+B),2*(d+C)};
  std::array<Z,3> S={v[2]+v[3],v[2]+v[4],-v[3]-v[4]};
  for(const Z& q:D)req(q>0,"nonpositive denominator");
  Z prod=D[0]*D[1]*D[2],den=d*d*prod,num=(v[5]*d-v[6]*v[6])*prod;
  for(int j=0;j<3;j++)num-=S[j]*S[j]*d*(prod/D[j]);
  if(num<=0){std::cerr<<"NONPOSITIVE margin "<<num<<"/"<<den<<" vertex=";for(auto q:v)std::cerr<<q<<",";std::cerr<<"\n";return 1;}
  ++tests;if(first||num*minden<minnum*den){minnum=num;minden=den;first=false;}
 }
 req(tests>0,"empty domain");Z d=gcdz(minnum,minden);
 std::cout<<"vertices="<<tests<<" min_margin="<<minnum/d<<"/"<<minden/d<<"\nPASS\n";
}
