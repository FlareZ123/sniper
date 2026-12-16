// Exact streamed gap-coefficient certificate; compile with g++ -O3 -std=c++17 ... -lgmpxx -lgmp.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;
using Poly=unordered_map<Key,mpz_class>;
const int SHIFT=6, MASK=63;
unsigned long binom[64][64];
int width,dim,order,total_deficit;
mpz_class base,half,highmask;
struct Gap{int b;bool free;};
struct Result{bool ok=true;Key bad=0;int negstep=-1;unsigned long groups=0,steps=0;int lo=1000000,hi=0;};
int expof(Key k,int i){return (k>>(SHIFT*i))&MASK;}
int weight(Key k){int z=0;for(int i=0;i<dim;i++)z+=expof(k,i);return z;}
void accumulate(Poly& p,Key k,const mpz_class& v,unsigned long c){if(c==1)p[k]+=v;else if(c)mpz_addmul_ui(p[k].get_mpz_t(),v.get_mpz_t(),c);}
// Check one q polynomial exactly. The packed width proves balanced digit uniqueness.
bool check(mpz_class v,Key alpha,Result& R){
 if(v==0)return true;
 int g=weight(alpha);R.groups++;
 if(v>0){mpz_class z;mpz_and(z.get_mpz_t(),v.get_mpz_t(),highmask.get_mpz_t());if(z==0){R.lo=min(R.lo,g);R.hi=max(R.hi,g);return true;}}
 vector<mpz_class> a;mpz_class digit;
 while(v!=0){mpz_fdiv_r_2exp(digit.get_mpz_t(),v.get_mpz_t(),width);if(digit>=half)digit-=base;a.push_back(digit);v-=digit;mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),width);}
 int L=0;
 while(any_of(a.begin(),a.end(),[](auto const& x){return x<0;})){
  mpz_class sum=0;for(auto const& x:a)sum+=x;R.steps++;
  if(sum<0){R.ok=false;R.bad=alpha;R.negstep=L;return false;}
  if(sum>0){R.lo=min(R.lo,g+L);R.hi=max(R.hi,g+L);}
  for(int j=(int)a.size()-2;j>=0;j--)a[j]+=a[j+1];
  a.erase(a.begin());L++;
 }
 if(any_of(a.begin(),a.end(),[](auto const& x){return x>0;})){R.lo=min(R.lo,g+L);R.hi=max(R.hi,g+L);}
 return true;
}
// Fast test of constant and all first derivatives before the full transform.
bool prelim(const Poly& p,const vector<int>& free,Result& R){
 mpz_class c=0;vector<mpz_class> d(dim);
 for(auto const& [k,v]:p){c+=v;for(int i:free){int e=expof(k,i);if(e)mpz_addmul_ui(d[i].get_mpz_t(),v.get_mpz_t(),e);}}
 Result dummy;if(!check(c,0,dummy)){R=dummy;return false;}
 for(int i:free){dummy=Result();if(!check(d[i],Key(1)<<(SHIFT*i),dummy)){R=dummy;return false;}}
 return true;
}
// Stream the binomial shift in all free coordinates. Only one coefficient slice
// per level is retained; early failures do not require the entire shifted polynomial.
bool stream(const Poly& p,const vector<int>& free,int level,Key alpha,Result& R){
 if(level==(int)free.size()){
  auto it=p.find(0);if(it==p.end())return true;return check(it->second,alpha,R);
 }
 int i=free[level],maxexp=0;Key clear=~(Key(MASK)<<(SHIFT*i));
 for(auto const& [k,v]:p)if(v!=0)maxexp=max(maxexp,expof(k,i));
 for(int e=0;e<=maxexp;e++){
  Poly z;z.reserve(p.size()/(maxexp+1)+16);
  for(auto const& [k,v]:p){int a=expof(k,i);if(a>=e && v!=0)accumulate(z,k&clear,v,binom[a][e]);}
  if(!stream(z,free,level+1,alpha|(Key(e)<<(SHIFT*i)),R))return false;
 }
 return true;
}
Result symbolic(const Poly& original,const vector<Gap>& gaps){
 Poly p;vector<int> free;int maxq=0;
 for(int i=0;i<dim;i++)if(gaps[i].free)free.push_back(i);
 for(auto const& [k,v]:original){Key k2=0;int offset=0;for(int i=0;i<dim;i++){int e=expof(k,i);offset+=e*gaps[i].b;if(gaps[i].free)k2|=Key(e)<<(SHIFT*i);}p[k2]+=(v<<(width*offset));}
 for(auto const& [k,v]:p)if(v!=0)maxq=max(maxq,(int)(mpz_sizeinbase(v.get_mpz_t(),2)/width)+2);
 // With coefficients strictly below the half-base, a nonzero polynomial
 // of degree d has packed magnitude at least base^d/2; the bit-length
 // bound therefore covers every q-degree before and after the gap shift.
 highmask=0;for(int i=0;i<maxq+4;i++)mpz_setbit(highmask.get_mpz_t(),width*i+width-1);
 Result R;if(!prelim(p,free,R))return R;
 vector<int> maxima(dim);for(auto const& [k,v]:p)if(v!=0)for(int i:free)maxima[i]=max(maxima[i],expof(k,i));
 stable_sort(free.begin(),free.end(),[&](int a,int b){return maxima[a]<maxima[b];});
 stream(p,free,0,0,R);if(R.ok && R.groups && R.lo<2*total_deficit-order*(order-1)/2){R.ok=false;R.negstep=-2;}
 return R;
}
int main(int argc,char**argv){
 if(argc!=2){cerr<<"usage: packed_gap_certificate BASEFILE\n";return 2;}
 for(int n=0;n<64;n++){binom[n][0]=binom[n][n]=1;for(int k=1;k<n;k++)binom[n][k]=binom[n-1][k-1]+binom[n-1][k];}
 ifstream in(argv[1]);unsigned long count;in>>width>>dim>>order>>total_deficit>>count;if(dim>10||dim<1||width<1)return 2;
 base=mpz_class(1)<<width;half=base>>1;Poly original;original.reserve(count);
 for(unsigned long i=0;i<count;i++){Key k;string v;in>>k>>v;original[k]=mpz_class(v,16);}
 if(!in)return 2;
 vector<vector<Gap>> stack(1,vector<Gap>(dim,{0,true}));unsigned long leaves=0,splits=0,groups=0,steps=0;int maxoff=0,K=0;
 while(!stack.empty()){
  auto g=stack.back();stack.pop_back();Result R=symbolic(original,g);
  if(!R.ok){int pick=-1,ex=0;for(int i=0;i<dim;i++)if(g[i].free&&g[i].b<8&&expof(R.bad,i)>ex){pick=i;ex=expof(R.bad,i);}if(pick<0){cerr<<"FAIL step "<<R.negstep<<" alpha "<<R.bad<<" region";for(auto v:g)cerr<<" "<<v.b<<":"<<v.free;cerr<<"\n";return 1;}auto g0=g,g1=g;g0[pick].free=false;g1[pick].b++;stack.push_back(g1);stack.push_back(g0);splits++;
  }else{leaves++;groups+=R.groups;steps+=R.steps;K=max(K,R.hi+order*(order-1)/2-1);for(auto v:g)maxoff=max(maxoff,v.b);}
 }
 cout<<"PASS "<<leaves<<" "<<splits<<" "<<K<<" "<<groups<<" "<<steps<<" "<<maxoff<<endl;
}
