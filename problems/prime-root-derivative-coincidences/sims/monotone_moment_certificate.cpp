// Exact compressed dyadic-moment certificate for prime-root derivative signs.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror monotone_moment_certificate.cpp -o moment
// ./moment 128 4 10000000 ; ./moment 1024 5 100000000
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <string>
#include <utility>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using I=__int128_t;
using W=boost::multiprecision::int256_t;
constexpr int BITS=80, TERMS=64, MAXR=6, MAXS=MAXR+TERMS-1, CHUNK=128;
constexpr I S=I(1)<<BITS, LIM=I(1)<<116;
struct Iv { I lo=0, hi=0; };
using Powers=std::array<Iv,MAXR+1>;
using Moments=std::array<Iv,MAXS+1>;
Iv add(Iv a,Iv b){Iv z{a.lo+b.lo,a.hi+b.hi};if(z.lo>z.hi||z.lo<=-LIM||z.hi>=LIM)std::abort();return z;}
Iv neg(Iv a){return {-a.hi,-a.lo};}
I fl(I a,I d){assert(d>0);return a/d-(a%d<0);}
I ce(I a,I d){assert(d>0);return a/d+(a%d>0);}
I narrow(W a){if(a<=-W(LIM)||a>=W(LIM))std::abort();return static_cast<I>(a);}
I flw(W a,W d){assert(d>0);W q=a/d,r=a%d;return narrow(q-(r<0));}
I cew(W a,W d){assert(d>0);W q=a/d,r=a%d;return narrow(q+(r>0));}
Iv mul(Iv a,Iv b){W x=W(a.lo)*b.lo,y=W(a.lo)*b.hi,z=W(a.hi)*b.lo,w=W(a.hi)*b.hi;return {flw(std::min(std::min(x,y),std::min(z,w)),W(S)),cew(std::max(std::max(x,y),std::max(z,w)),W(S))};}
Iv div(Iv a,int d){return {fl(a.lo,d),ce(a.hi,d)};}
int sign(Iv a){return a.lo>0?1:a.hi<0?-1:0;}
int64_t choose(int n,int k){int64_t c=1;for(int j=1;j<=k;++j)c=c*(n-j+1)/j;return c;}
std::vector<int> sieve(int X){std::vector<bool> b(X+1);b[0]=b[1]=true;for(int i=2;i<=X/i;++i)if(!b[i])for(int64_t j=int64_t(i)*i;j<=X;j+=i)b[j]=true;std::vector<int> p;for(int i=2;i<=X;++i)if(!b[i])p.push_back(i);return p;}
void accumulate(Powers& p,int d,bool positive,int R){Iv a{S,S};for(int s=1;s<=R;++s){a=div(a,d);p[s]=add(p[s],positive||s%2==0?a:neg(a));}}
Powers plus(Powers a,const Powers& b,int R){for(int s=1;s<=R;++s)a[s]=add(a[s],b[s]);return a;}
struct Block{int j,L,begin,end;std::vector<Moments> prefix;Moments total{};};
// Store exact outward moment enclosures at each CHUNK-prime prefix, plus final prefix.
std::vector<Block> make_blocks(const std::vector<int>& p,int R){std::vector<Block> bs;int n=int(p.size());for(int j=1,b=0;b<n;++j){int L=1<<j;int e=int(std::lower_bound(p.begin()+b,p.end(),2*L)-p.begin());if(e==b)continue;Block blk{j,L,b,e,{}, {}};blk.prefix.reserve((e-b)/CHUNK+1);blk.prefix.push_back({});Moments m{};for(int t=b;t<e;++t){Iv a{S,S};for(int s=1;s<=R+TERMS-1;++s){I l=a.lo*L,h=a.hi*L; // a <= S+1; L <= 2^26: no overflow
 a={fl(l,p[t]),ce(h,p[t])};m[s]=add(m[s],a);}if((t-b+1)%CHUNK==0)blk.prefix.push_back(m);}blk.total=m;bs.push_back(std::move(blk));b=e;}return bs;}
// All quantities in this expansion are nonnegative.  For m >= TERMS,
// consecutive coefficients times (x/L)^m have ratio <= (1+(R-1)/(TERMS+1))/2 < 2/3.
// Thus the discarded tail is at most 3 * binomial(s+TERMS-1,s-1) * (x/L)^TERMS * count/L^s.
struct Expansion{std::array<Iv,TERMS+1> weight;int j;Expansion(int x,const Block& b):j(b.j){assert(2*x<=b.L);weight[0]={S,S};for(int m=1;m<=TERMS;++m){weight[m]={fl(weight[m-1].lo*x,b.L),ce(weight[m-1].hi*x,b.L)};}}
 Powers sum(const Moments& a,int count,int R)const{Powers result{};if(count==0)return result;for(int s=1;s<=R;++s){W lo=0,hi=0;for(int m=0;m<TERMS;++m){int64_t c=choose(s+m-1,s-1);lo+=W(a[s+m].lo)*weight[m].lo*c;hi+=W(a[s+m].hi)*weight[m].hi*c;}hi+=W(S)*count*weight[TERMS].hi*choose(s+TERMS-1,s-1)*3;W den=W(S)<<(j*s); // j<=26, s<=6, BITS+j*s<=236
 result[s]={flw(lo,den),cew(hi,den)};}return result;}
};
struct RowEvaluator{
 const std::vector<int>& p;const std::vector<Block>& blocks;int i,x,R,N,far;std::vector<Powers> near,full;std::vector<Expansion> exp;std::map<int,Powers> cache;uint64_t evaluations=0;
 RowEvaluator(const std::vector<int>& pp,const std::vector<Block>& bb,int root,int order):p(pp),blocks(bb),i(root),x(p[i]),R(order),N(int(p.size())),far(int(blocks.size())){
  for(int b=0;b<int(blocks.size());++b){if(blocks[b].L>=2*x){far=b;break;}}
  int end=far<int(blocks.size())?blocks[far].begin:N;
  Powers a{};for(int j=0;j<i;++j)accumulate(a,x-p[j],false,R);near.reserve(end-i);near.push_back(a);for(int j=i+1;j<end;++j){accumulate(a,p[j]-x,true,R);near.push_back(a);}full.push_back(a);
  for(int b=far;b<int(blocks.size());++b){const auto& blk=blocks[b];exp.emplace_back(x,blk);a=plus(a,exp.back().sum(blk.total,blk.end-blk.begin,R),R);full.push_back(a);}
 }
 Powers moments(int n)const{assert(i+1<=n&&n<=N);int end=far<int(blocks.size())?blocks[far].begin:N;if(n<=end)return near[n-i-1];int b=far;while(blocks[b].end<n)++b;const auto& blk=blocks[b];if(n==blk.end)return full[b-far+1];int count=(n-blk.begin)/CHUNK*CHUNK;Powers a=plus(full[b-far],exp[b-far].sum(blk.prefix[count/CHUNK],count,R),R);for(int j=blk.begin+count;j<n;++j)accumulate(a,p[j]-x,true,R);return a;}
 const Powers& coeff(int n){auto it=cache.find(n);if(it!=cache.end())return it->second;auto a=moments(n);Powers h{};h[0]={S,S};for(int r=1;r<=R;++r){Iv c{};for(int s=1;s<=r;++s){auto t=mul(h[r-s],a[s]);c=add(c,s%2?t:neg(t));}h[r]=div(c,r);}++evaluations;return cache.emplace(n,h).first->second;}
 int sgn(int n,int r){return sign(coeff(n)[r]);}
};
struct Run{int l,u,s;};
void append(std::vector<Run>& v,int l,int u,int s){assert(l<=u&&s!=0);if(v.empty()){v.push_back({l,u,s});return;}auto& z=v.back();if(l<z.u||l>z.u+1)std::abort();if(z.s==s){z.u=std::max(z.u,u);return;}if(l==z.u)std::abort();v.push_back({l,u,s});}
// Exact sign classification over a monotone block of coefficient sequence.
bool classify(RowEvaluator& e,int r,int l,int u,int direction,std::vector<Run>& out){int sl=e.sgn(l,r),su=e.sgn(u,r);if(sl==0||su==0)return false;if(sl==su){append(out,l,u,sl);return true;}if(sl==direction||su==-direction)std::abort();int a=l,b=u;while(b-a>1){int m=a+(b-a)/2;int s=e.sgn(m,r);if(s==0)return false;if(s==sl)a=m;else b=m;}append(out,l,a,sl);append(out,b,u,su);return true;}
int main(int argc,char** argv){int K=argc>1?std::stoi(argv[1]):128,R=argc>2?std::stoi(argv[2]):4,X=argc>3?std::stoi(argv[3]):10000000;if(K<2||K>10000||R<1||R>MAXR||X<10||X>100000000)return 2;auto p=sieve(X);int N=int(p.size());if(K>N)return 2;auto blocks=make_blocks(p,R);std::ofstream cross;if(argc>4){cross.open(argv[4]);if(!cross)return 2;cross<<"i,r,left_n,right_n,left_sign,right_sign\n";}std::cout<<"scale=2^"<<BITS<<" terms="<<TERMS<<" chunk="<<CHUNK<<" K="<<K<<" R="<<R<<" X="<<X<<" primes="<<N<<"\n";std::vector<int> sealed(R+1),finite(R+1),maxcut(R+1),unknown(R+1);std::vector<uint64_t> coverage(R+1),transitions(R+1);uint64_t evals=0;
 for(int i=1;i<K;++i){RowEvaluator e(p,blocks,i,R);std::vector<Run> prev{{i+1,N,1}};bool tail=true;int cut=i+1;std::cout<<"i="<<i+1<<" p="<<p[i]<<" sealed-prefixes";for(int r=1;r<=R;++r){int l=std::max(i+1,r+1);if(l>N){std::cout<<" 0";break;}std::vector<Run> out;bool ok=true;if(l==N){int s=e.sgn(N,r);if(s==0)ok=false;else append(out,N,N,s);}else for(auto run:prev){int a=std::max(l,run.l),b=std::min(N-1,run.u);if(a>b)continue;if(!classify(e,r,a,b+1,run.s,out)){ok=false;break;}}
 if(!ok){++unknown[r];std::cout<<" ?";for(int s=r+1;s<=R;++s)std::cout<<" ?";break;}if(out.empty()||out.front().l!=l||out.back().u!=N)std::abort();if(int(out.size())-1>std::min(r,i))std::abort();++finite[r];coverage[r]+=uint64_t(N-l+1);transitions[r]+=out.size()-1;if(cross.is_open())for(size_t z=1;z<out.size();++z)cross<<i+1<<","<<r<<","<<out[z-1].u<<","<<out[z].l<<","<<out[z-1].s<<","<<out[z].s<<"\n";tail=tail&&out.back().s==1;if(tail){cut=std::max(cut,out.back().l);++sealed[r];maxcut[r]=std::max(maxcut[r],cut);std::cout<<" "<<cut;}else std::cout<<" 0";prev=std::move(out);}
 evals+=e.evaluations;std::cout<<" queries="<<e.evaluations<<"\n";}
 for(int r=1;r<=R;++r)std::cout<<"r="<<r<<" all-n-certified="<<sealed[r]<<" finite-rows="<<finite[r]<<" max-prefix="<<maxcut[r]<<" coverage="<<coverage[r]<<" transitions="<<transitions[r]<<" unknown="<<unknown[r]<<"\n";
 std::cout<<"coefficient-vector queries="<<evals<<"\n";
 if(K==128&&R==4&&X==10000000){if(sealed!=std::vector<int>({0,127,113,95,75})||maxcut!=std::vector<int>({0,75922,487801,508905,586249}))return 1;for(int r=1;r<=R;++r)if(finite[r]!=K-1||unknown[r])return 1;std::cout<<"PASS default independent compressed certificate\n";}
 if(K==3000&&R==6&&X==100000000){if(sealed!=std::vector<int>({0,2947,2517,2123,1687,1306,994})||maxcut!=std::vector<int>({0,5731681,5171252,5650468,5647442,5756360,5747452})||evals!=735003)return 1;for(int r=1;r<=R;++r)if(finite[r]!=K-1||unknown[r])return 1;std::cout<<"PASS expanded compressed certificate\n";}
 if(cross.is_open()){cross.flush();if(!cross)return 2;}return 0;}
