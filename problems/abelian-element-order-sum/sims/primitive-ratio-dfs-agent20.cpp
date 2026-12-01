// Exact primitive collision census for finite abelian groups, by sorted-product DFS.
// C++20, all arithmetic equality tests use full unsigned 128-bit integers.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <mutex>
#include <span>
#include <stdexcept>
#include <string>
#include <thread>
#include <tuple>
#include <utility>
#include <vector>
using U=uint64_t; using W=__uint128_t;
struct State { W value; U code; };
struct Fac { int pi,e; U k; };
struct Count { W orders=0,types=0,pairs=0,leaf=0,internal=0; };
struct Task { int pi,e; U n; };
U bound,lower; std::vector<int> primes; std::vector<std::vector<std::vector<W>>> cache;
std::vector<Task> tasks; std::atomic<size_t> cursor{0},done{0}; std::mutex output;
std::string str(W x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
U isqrt(U x){U a=std::sqrt((long double)x);while(W(a+1)*(a+1)<=x)++a;while(W(a)*a>x)--a;return a;}
std::vector<int> make_primes(U n){std::vector<bool> comp(n+1);std::vector<int> out;for(U i=2;i<=n;++i)if(!comp[i]){out.push_back(i);if(i<=n/i)for(U j=i*i;j<=n;j+=i)comp[j]=true;}return out;}
// Enumerate conjugate partitions (nonincreasing column heights). s=sum heights so far.
void gen_rec(int rem,int top,int s,int j,W val,const std::vector<W>& pow,std::vector<W>& out){
 if(!rem){out.push_back(val);return;}for(int h=std::min(rem,top);h>=1;--h)gen_rec(rem-h,h,s+h,j+1,val+pow[j+1]*(pow[s+h]-pow[s]),pow,out);
}
std::vector<W> gen(int p,int e){std::vector<W> pow(e+1,1);for(int i=1;i<=e;i++)pow[i]=pow[i-1]*p;std::vector<W> a;gen_rec(e,e,0,0,1,pow,a);std::sort(a.begin(),a.end());if(std::adjacent_find(a.begin(),a.end())!=a.end())throw std::runtime_error("unexpected local collision");return a;}
std::span<const W> local(int pi,int e,std::array<W,3>& scratch){
 if(pi<(int)cache.size())return cache[pi][e];
 W p=primes[pi],p2=p*p,p3=p2*p,p4=p2*p2;
 if(e==2){scratch[0]=p3-p+1;scratch[1]=p4-p3+p2-p+1;return {scratch.data(),2};}
 if(e==3){W p5=p4*p,p6=p5*p;scratch[0]=p4-p+1;scratch[1]=p5-p4+p3-p+1;scratch[2]=p6-p5+p4-p3+p2-p+1;return {scratch.data(),3};}
 throw std::runtime_error("local exponent outside cache");
}
std::vector<int> find_cols(int p,int e,W target){std::vector<W> pow(e+1,1);for(int i=1;i<=e;++i)pow[i]=pow[i-1]*p;std::vector<int> cols;std::function<bool(int,int,int,int,W)> f=[&](int rem,int top,int s,int j,W val){if(!rem)return val==target;for(int h=std::min(rem,top);h>=1;--h){cols.push_back(h);if(f(rem-h,h,s+h,j+1,val+pow[j+1]*(pow[s+h]-pow[s])))return true;cols.pop_back();}return false;};if(!f(e,e,0,0,1))throw std::runtime_error("decode missing local value");return cols;}
void decode(U code,const std::vector<Fac>& factors){for(auto x:factors){std::array<W,3> tmp;auto a=local(x.pi,x.e,tmp);auto j=code%x.k;code/=x.k;auto cols=find_cols(primes[x.pi],x.e,a[j]);std::cout<<primes[x.pi]<<"^(";for(int i=1;i<=cols[0];++i){int len=0;for(int h:cols)len+=h>=i;std::cout<<(i>1?",":"")<<len;}std::cout<<") ";}if(code)throw std::runtime_error("decode code overflow");std::cout<<"\n";}
bool all_diff(U a,U b,const std::vector<Fac>& f){for(auto x:f){if(a%x.k==b%x.k)return false;a/=x.k;b/=x.k;}return true;}
void test_pair(U n,W value,U a,U b,const std::vector<Fac>& f,Count& cnt){if(a==b)throw std::runtime_error("same index");if(!all_diff(a,b,f))return;cnt.pairs++;std::lock_guard<std::mutex> g(output);std::cout<<"PRIMITIVE n="<<n<<" psi="<<str(value)<<"\n";decode(a,f);decode(b,f);std::cout<<std::flush;}
void check_sorted(U n,const std::vector<State>& a,const std::vector<Fac>& f,Count& cnt){for(size_t i=0;i<a.size();){size_t j=i+1;while(j<a.size()&&a[j].value==a[i].value)++j;for(size_t k=i;k<j;k++)for(size_t l=k+1;l<j;l++)test_pair(n,a[i].value,a[k].code,a[l].code,f,cnt);i=j;}}
void build(const std::vector<State>& a,std::span<const W> b,std::vector<State>& out){
 U m=a.size();out.resize(m*b.size());
 if(b.size()==2){size_t i=0,j=0,k=0;while(i<m&&j<m){W x=a[i].value*b[0],y=a[j].value*b[1];if(x<=y){out[k++]={x,a[i].code};++i;}else{out[k++]={y,a[j].code+m};++j;}}while(i<m){out[k++]={a[i].value*b[0],a[i].code};++i;}while(j<m){out[k++]={a[j].value*b[1],a[j].code+m};++j;}return;}
 size_t k=0;for(size_t j=0;j<b.size();++j)for(auto x:a)out[k++]={x.value*b[j],x.code+m*j};std::sort(out.begin(),out.end(),[](auto& x,auto& y){return x.value<y.value;});
}
// Leaf: compare distinct local component values via intersections of sorted scaled lists.
// Equal local digits cannot give a primitive pair, so same-digit blocks are not searched.
void leaf_test(U n,const std::vector<State>& a,std::span<const W> b,const std::vector<Fac>& f,Count& cnt,std::vector<State>& scratch){
 U m=a.size(),k=b.size();if(std::min(m,k)>12){build(a,b,scratch);check_sorted(n,scratch,f,cnt);return;}
 if(k<=m){for(U l=0;l<k;++l)for(U r=l+1;r<k;++r){U i=0,j=0;while(i<m&&j<m){W x=a[i].value*b[l],y=a[j].value*b[r];if(x<y){++i;continue;}if(x>y){++j;continue;}U ii=i+1,jj=j+1;while(ii<m&&a[ii].value==a[i].value)++ii;while(jj<m&&a[jj].value==a[j].value)++jj;for(U u=i;u<ii;++u)for(U v=j;v<jj;++v)test_pair(n,x,a[u].code+m*l,a[v].code+m*r,f,cnt);i=ii;j=jj;}}}
 else {for(U l=0;l<m;++l)for(U r=l+1;r<m;++r){if(a[l].value==a[r].value)continue;U i=0,j=0;while(i<k&&j<k){W x=a[l].value*b[i],y=a[r].value*b[j];if(x<y)++i;else if(x>y)++j;else {test_pair(n,x,a[l].code+m*i,a[r].code+m*j,f,cnt);++i;++j;}}}}
}
void walk(U n,int start,const std::vector<State>& a,std::vector<Fac>& f,Count& cnt){
 U rem=bound/n;std::vector<State> next;
 for(int pi=start;pi<(int)primes.size();++pi){U q=primes[pi];if(q>rem/q)break;U qp=q*q;
  for(int e=2;;++e){U nn=n*qp;bool child=pi+1<(int)primes.size()&&U(primes[pi+1])<=isqrt(bound/nn);
   if(child||nn>lower){std::array<W,3> tmp;auto b=local(pi,e,tmp);U total=a.size()*b.size();f.push_back({pi,e,b.size()});
    if(nn>lower){cnt.orders++;cnt.types+=total;if(child)cnt.internal++;else cnt.leaf++;}
    if(child){build(a,b,next);if(nn>lower)check_sorted(nn,next,f,cnt);walk(nn,pi+1,next,f,cnt);}else leaf_test(nn,a,b,f,cnt,next);
    f.pop_back();
   }
   if(qp>rem/q)break;
   qp*=q;
  }
 }
}
int main(int argc,char**argv){bound=argc>1?std::stoull(argv[1]):1000000000000000ULL;lower=argc>2?std::stoull(argv[2]):10000000000000ULL;int nt=argc>3?std::stoi(argv[3]):4;if(bound>10000000000000000ULL||bound<36||lower>=bound||nt<1||nt>16)throw std::runtime_error("usage: bound<=1e16, lower<bound, 1..16 threads");auto begin=std::chrono::steady_clock::now();primes=make_primes(isqrt(bound/4));
 // For p>10000, exponent>=4 cannot occur under bound<=1e16, with another prime.
 for(int pi=0;pi<(int)primes.size()&&primes[pi]<=10000;++pi){int p=primes[pi];std::vector<std::vector<W>> v(2);U pp=U(p)*p;for(int e=2;pp<=bound/4;++e){v.push_back(gen(p,e));if(pp>bound/4/p)break;pp*=p;}cache.push_back(std::move(v));}
 for(int pi=0;pi+1<(int)primes.size();++pi){U p=primes[pi],q=primes[pi+1];if(W(p)*p*q*q>bound)break;U pp=p*p;for(int e=2;W(pp)*q*q<=bound;++e){tasks.push_back({pi,e,pp});if(pp>bound/p)break;pp*=p;}}
 // Schedule estimated high-work root tasks early. Cost roughly partition count times sqrt(bound/n).
 std::sort(tasks.begin(),tasks.end(),[](Task a,Task b){auto score=[](Task t){return cache[t.pi][t.e].size()/std::sqrt((long double)t.n);};return score(a)>score(b);});
 std::cerr<<"B="<<bound<<" lower="<<lower<<" primes="<<primes.size()<<" cache="<<cache.size()<<" tasks="<<tasks.size()<<" threads="<<nt<<"\n";
 std::vector<Count> counts(nt);std::vector<std::thread> threads;for(int ti=0;ti<nt;++ti)threads.emplace_back([&,ti]{for(;;){size_t k=cursor.fetch_add(1);if(k>=tasks.size())break;auto t=tasks[k];std::array<W,3> tmp;auto b=local(t.pi,t.e,tmp);std::vector<State> root;root.reserve(b.size());for(U j=0;j<b.size();++j)root.push_back({b[j],j});std::vector<Fac> f={{t.pi,t.e,b.size()}};walk(t.n,t.pi+1,root,f,counts[ti]);size_t d=++done;if(d%100==0||d==tasks.size()){std::lock_guard<std::mutex> g(output);std::cerr<<"done "<<d<<"/"<<tasks.size()<<" t="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";}}});for(auto& t:threads)t.join();Count total;for(auto c:counts){total.orders+=c.orders;total.types+=c.types;total.pairs+=c.pairs;total.leaf+=c.leaf;total.internal+=c.internal;}std::cout<<"TOTAL B="<<bound<<" lower="<<lower<<" multi_orders="<<str(total.orders)<<" multi_types="<<str(total.types)<<" primitive_pairs="<<str(total.pairs)<<" leaf="<<str(total.leaf)<<" internal="<<str(total.internal)<<"\n";
}
