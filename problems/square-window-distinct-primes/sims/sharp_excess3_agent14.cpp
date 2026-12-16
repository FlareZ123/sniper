// Exact certificate of the finite range for the sharp r=3 threshold.
// Run ./sharp_excess3 small; ./sharp_excess3 plan; ./sharp_excess3 block K [first last].
// Segment indices are half-open. All arithmetic affecting certificates is integral.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using u64=uint64_t;
constexpr int SMALL=4095, LIMIT=89999;
constexpr u64 SEG=1ULL<<26;
u64 ub(int l){return (420ULL*l*l+361ULL*(l-1))/(2*361);}
vector<int> primes_to(int n){vector<unsigned char> prime(n+1,1);prime[0]=prime[1]=0;for(int p=2;p*p<=n;++p)if(prime[p])for(int j=p*p;j<=n;j+=p)prime[j]=0;vector<int> ps;for(int p=2;p<=n;++p)if(prime[p])ps.push_back(p);return ps;}
void small(){
 int M=ub(SMALL);vector<int> lpf(M+1),pi(SMALL+1);lpf[1]=1;
 for(int p=2;p<=M;++p)if(!lpf[p]){if(p<=SMALL)pi[p]=1;for(int n=p;n<=M;n+=p)lpf[n]=p;}
 for(int l=1;l<=SMALL;++l)pi[l]+=pi[l-1];
 int exceptions=0;
 auto check=[&](int l,int high,bool full){
  int need=pi[high]-2,end=ub(high),count=0,mincount=l;
  for(int b=1;b<=end;++b){count+=(lpf[b]<=l);if(b>l)count-=(lpf[b-l]<=l);if(b>=l){mincount=min(mincount,count);if(count<need){if(!full)return false;++exceptions;cout<<"violation L="<<l<<" ["<<b-l+1<<","<<b<<"] omega="<<l+pi[l]-count<<"\n";assert(l==19&&b==219&&count==pi[l]-3);}}}
  if(high>l)cout<<"block "<<l<<".."<<high<<" smooth-min="<<mincount<<" need="<<need<<"\n";
  return true;
 };
 int blocks=0,singles=0;for(int l=1;l<=SMALL;){int hi=min(SMALL,l+max(1,l/8));while(hi>l&&!check(l,hi,false))hi=l+(hi-l)/2;if(hi==l){check(l,l,true);++singles;}else ++blocks;l=hi+1;}
 assert(exceptions==1);cout<<"PASS small singles="<<singles<<" blocks="<<blocks<<" through "<<SMALL<<"\n";
}
struct Block{int l,h;u64 B,nseg;};
vector<Block> plan(){vector<Block> ret;for(int l=SMALL+1;l<=LIMIT;){int h=min(LIMIT,l+l/2);u64 B=ub(h);ret.push_back({l,h,B,(B-l+SEG)/SEG});l=h+1;}return ret;}
struct Result{int lower;u64 grids,exact;};
Result verify_segment(const Block& block,u64 si,const vector<unsigned char>& good,int need){
 int l=block.l,dmin=l/2;u64 start=l+si*SEG,end=min(block.B,start+SEG-1),lo=start-l+1,base=lo&~63ULL;
 assert(start<=end&&si<block.nseg);vector<u64> bits((end-base)/64+1);
 auto mark=[&](u64 n){bits[(n-base)>>6]|=1ULL<<((n-base)&63);};
 // Every marked product is l-smooth. Main divisors d are in [floor(l/2),l].
 for(int d=dmin;d<=l;++d){u64 q0=(lo+d-1)/d,q1=end/d;for(u64 q=q0,n=q0*d;q<=q1;++q,n+=d)if(good[q])mark(n);}
 // Small pair products fill the initial range and strengthen the subset.
 for(int d=1;d<dmin;++d){u64 q0=max<u64>(d,(lo+d-1)/d),q1=min<u64>(dmin-1,end/d);for(u64 q=q0,n=q0*d;q<=q1;++q,n+=d)mark(n);}
 vector<uint32_t> prefix(bits.size()+1);for(size_t i=0;i<bits.size();++i)prefix[i+1]=prefix[i]+__builtin_popcountll(bits[i]);
 auto count=[&](u64 a,u64 b){assert(lo<=a&&a<=b&&b<=end);a-=base;b-=base;size_t i=a>>6,j=b>>6;u64 left=~0ULL<<(a&63),right=~0ULL>>(63-(b&63));if(i==j)return __builtin_popcountll(bits[i]&left&right);return int(prefix[j]-prefix[i+1])+__builtin_popcountll(bits[i]&left)+__builtin_popcountll(bits[j]&right);};
 int mincount=l;u64 grids=0,exact=0;
 for(u64 a=start;a<=end;a+=64){u64 b=min(end,a+63);int c=count(b-l+1,a);++grids;if(c>=need){mincount=min(mincount,c);continue;}for(u64 j=a;j<=b;++j){c=count(j-l+1,j);++exact;mincount=min(mincount,c);if(c<need){cerr<<"Insufficient product subset at l="<<l<<" b="<<j<<" count="<<c<<" need="<<need<<"\n";abort();}}}
 return {mincount,grids,exact};
}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"plan";if(mode=="small"){small();return 0;}auto blocks=plan();if(mode=="plan"){for(size_t i=0;i<blocks.size();++i){auto b=blocks[i];cout<<i<<" "<<b.l<<".."<<b.h<<" endpoints="<<b.B<<" segments="<<b.nseg<<"\n";}return 0;}assert(mode=="block"&&argc>=3);int k=stoi(argv[2]);assert(0<=k&&k<(int)blocks.size());auto b=blocks[k];int qmax=b.B/(b.l/2);auto ps=primes_to(max(b.h,qmax));int need=upper_bound(ps.begin(),ps.end(),b.h)-ps.begin()-2;vector<unsigned char> good(qmax+1,1);good[0]=0;for(int p:ps)if(p>b.l)for(int j=p;j<=qmax;j+=p)good[j]=0;
 u64 begin=argc>=4?stoull(argv[3]):0,finish=argc>=5?stoull(argv[4]):b.nseg;assert(begin<finish&&finish<=b.nseg);vector<Result> results(finish-begin);
 #pragma omp parallel for schedule(dynamic)
 for(u64 i=begin;i<finish;++i)results[i-begin]=verify_segment(b,i,good,need);
 int mn=b.l;u64 grids=0,exact=0;for(auto r:results){mn=min(mn,r.lower);grids+=r.grids;exact+=r.exact;}cout<<"PASS block "<<k<<" L="<<b.l<<".."<<b.h<<" segments="<<begin<<".."<<finish<<" lower="<<mn<<" need="<<need<<" grids="<<grids<<" exact="<<exact<<"\n";
}
