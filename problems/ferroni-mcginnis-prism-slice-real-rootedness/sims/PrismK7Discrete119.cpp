// Exact discrete-simplex sign certificate for k=7, 14<=n<=319.
// Build: g++ -O3 -std=c++17 PrismK7Discrete119.cpp -lgmpxx -lgmp -o prism7
// Run: ./prism7 [first_dimension [last_dimension]]
// Floating point is used solely to propose rational samples; all checks exact.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Key=std::pair<int,int>;
using Row=std::array<int,22>;
const long DEN=1000000;
const int SCALE=60;
void req(bool p,const char *s){if(!p)throw std::runtime_error(s);}
Z choose(int n,int j){if(j<0||j>n)return 0;Z v;mpz_bin_uiui(v.get_mpz_t(),n,j);return v;}
int smallchoose(int n,int j){return int(choose(n,j).get_si());}
std::vector<Key> keys(){std::vector<Key> k{{7,0}};for(int a=1;a<=6;++a)for(int j=1;j<=7-a;++j)k.emplace_back(a,j);req(k.size()==22,"key count");return k;}
std::vector<Row> weights(const std::vector<Key>&k){
 std::set<Row> unique;
 for(int r=4;r<=7;++r)for(int A=0;A<=6;++A)for(int B=0;A+B<=6;++B)for(int C=0;A+B+C<=6;++C){
  int R=6-A-B-C;Row row{};
  for(int a=0;a<=A;++a)for(int b=0;b<=B;++b)for(int c=0;c<=C;++c)for(int e=0;e<=R;++e){
   int s=a+2*b+3*c+r*e,j=a+b+c+e;if(s>6)continue;
   int m=SCALE*smallchoose(A,a)*smallchoose(B,b)*smallchoose(C,c)*smallchoose(R,e);
   int q=smallchoose(6,j);req(m%q==0,"scale");m/=q;if(j%2)m=-m;
   auto it=std::find(k.begin(),k.end(),Key{7-s,j});req(it!=k.end(),"type");row[it-k.begin()]+=m;
  }
  int norm=0;for(int x:row)norm+=std::abs(x);req(norm<=7*SCALE,"row norm");unique.insert(row);
 }
 return {unique.begin(),unique.end()};
}
std::vector<Z> advance_poly(const std::vector<Z>&v,int a){
 std::vector<Z> w(v.size()+a-1);Z run=0;
 for(int i=0;i<int(w.size());++i){if(i<int(v.size()))run+=v[i];if(i>=a&&i-a<int(v.size()))run-=v[i-a];w[i]=run;}return w;
}
Z power(long x,unsigned j){Z t;mpz_ui_pow_ui(t.get_mpz_t(),x,j);return t;}
int main(int argc,char**argv){
 int first=argc>1?std::stoi(argv[1]):14,last=argc>2?std::stoi(argv[2]):319;
 req(14<=first&&first<=last&&last<=319,"range");
 auto k=keys();auto rows=weights(k);std::array<std::vector<Z>,8> polys;for(int a=1;a<=7;++a)polys[a]={Z(1)};
 const Z D=power(DEN,7);std::vector<Z> Dpow{Z(1)};uint64_t sample_count=0,sign_count=0;
 const long double pi=acosl(-1.0L);
 for(int n=1;n<=last;++n){
  for(int a=1;a<=7;++a)polys[a]=advance_poly(polys[a],a);
  if(n<first)continue;
  int d=6*n/7;while(int(Dpow.size())<=d)Dpow.push_back(Dpow.back()*D);
  std::array<Z,7> bn;for(int j=0;j<=6;++j)bn[j]=choose(n,j);
  std::vector<std::vector<Z>> sec;
  for(auto [a,j]:k){
   std::vector<Z> co((int(polys[a].size())-1+j)/a+1);
   req(int(co.size())<=d+1,"section degree");
   for(int i=0;i<int(co.size());++i)if(a*i>=j&&a*i-j<int(polys[a].size()))co[i]=polys[a][a*i-j];
   sec.push_back(std::move(co));
  }
  long prev=0;
  for(int ell=1;ell<d;++ell){
   long double phi=ell*pi/n;
   long p=llroundl(DEN*sinl(phi)/sinl(phi+pi/7));req(p>prev,"ordered samples");prev=p;
   Z x=-power(p,7);std::array<Z,22> values;size_t bits=0;
   for(size_t h=0;h<k.size();++h){
    const auto&co=sec[h];int m=int(co.size())-1;Z v=co[m];
    for(int i=1;i<=m;++i){v*=x;if(co[m-i]!=0)mpz_addmul(v.get_mpz_t(),co[m-i].get_mpz_t(),Dpow[i].get_mpz_t());}
    if(d>m)v*=Dpow[d-m];v*=bn[k[h].second];if(ell%2)v=-v;
    bits=std::max(bits,mpz_sizeinbase(v.get_mpz_t(),2));values[h]=std::move(v);
   }
   // Exact lower bound for each dot product. Set Q=2^shift, and write
   // values[h]=Q*floor(values[h]/Q)+e_h, 0<=e_h<Q. Then
   // dot/Q >= sum w_h floor(values[h]/Q)+sum_{w_h<0} w_h.
   // (Strictness is established by requiring this lower bound >0.)
   unsigned shift=bits>48?unsigned(bits-48):0;std::array<int64_t,22> quot{};
   for(size_t h=0;h<k.size();++h){Z q;mpz_fdiv_q_2exp(q.get_mpz_t(),values[h].get_mpz_t(),shift);req(q.fits_slong_p(),"quotient width");quot[h]=q.get_si();req(std::abs(quot[h])<=(1LL<<48),"quotient bound");}
   for(const auto&w:rows){
    int64_t lower=0;for(size_t h=0;h<k.size();++h)lower+=int64_t(w[h])*quot[h]+std::min(w[h],0);
    if(lower<=0){std::cerr<<"FAIL n="<<n<<" ell="<<ell<<" p="<<p<<" lower="<<lower<<"\n";return 1;}++sign_count;
   }
   ++sample_count;
  }
  if(n%20==0||n==last)std::cout<<"through "<<n<<": samples="<<sample_count<<" signs="<<sign_count<<" rows="<<rows.size()<<std::endl;
 }
 std::cout<<"PASS "<<first<<".."<<last<<" "<<sample_count<<" samples "<<sign_count<<" exact discrete Bernstein signs\n";
}
