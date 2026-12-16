// Exact interval-CRT meet-in-middle for one-gap {0,1,2,4}.
// Input: n split, followed by p count and count distinct residues for each prime.
// Output all (K,k) with K a nonempty squarefree product, k^2<K,
// and k mod p in its residue set at every p|K.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using U=uint64_t; using W=__uint128_t; using I=__int128_t;
U inv(U a,U m){if(m==1)return 0;I r=m,s=a%m,t=0,u=1;while(s){I q=r/s,z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);t%=m;if(t<0)t+=m;return U(t);}
U mul(U a,U b,U m){return W(a)*b%m;}
U imod(I x,U m){x%=I(m);if(x<0)x+=m;return U(x);}
I floorq(I a,I b){I q=a/b,r=a%b;return q-(r<0);}
I ceilq(I a,I b){return -floorq(-a,b);}
W sqrti(W n){W lo=0,hi=W(1)<<64;while(hi-lo>1){W m=(lo+hi)/2;if(m<=n/m)lo=m;else hi=m;}return lo;}
std::string str(W x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
std::string signedstr(I x){return x<0?"-"+str(W(-x)):str(W(x));}
struct P{U p;std::vector<U> r;};
struct Table{U m=1;std::vector<U> r{0};};
std::vector<Table> tables(const std::vector<P>& p){int n=p.size();std::vector<Table> T(1<<n);for(int mask=1;mask<(1<<n);mask++){
 int i=__builtin_ctz(unsigned(mask));auto &prev=T[mask^(1<<i)];auto &cur=T[mask];U q=p[i].p,mi=inv(prev.m,q);assert(W(prev.m)*q<=std::numeric_limits<U>::max());cur.m=prev.m*q;cur.r.clear();cur.r.reserve(prev.r.size()*p[i].r.size());
 for(U x:prev.r)for(U y:p[i].r){U z=mul(imod(I(y)-I(x%q),q),mi,q);cur.r.push_back(x+prev.m*z);} }
 return T;}
int main(){int n,split;assert(std::cin>>n>>split);assert(n>0&&n<=20&&split>0&&split<n);std::vector<P> p(n);for(auto &a:p){int c;assert(std::cin>>a.p>>c);assert(a.p>4&&c>0);a.r.resize(c);for(U &r:a.r){assert(std::cin>>r);assert(r<a.p);}std::sort(a.r.begin(),a.r.end());assert(std::adjacent_find(a.r.begin(),a.r.end())==a.r.end());}
 std::vector<P> pl(p.begin(),p.begin()+split),pr(p.begin()+split,p.end());auto L=tables(pl),R=tables(pr);W covered=0,classes=0;U hits=0;
 for(size_t li=0;li<L.size();li++)for(size_t ri=0;ri<R.size();ri++){
  const auto &l=L[li],&r=R[ri];W K=W(l.m)*r.m;if(K<4)continue;assert(K<(W(1)<<126));W B=sqrti(K-1);covered+=W(l.r.size())*r.r.size();classes++;
  U il=inv(l.m,r.m);std::vector<U> rr;rr.reserve(r.r.size());for(U y:r.r)rr.push_back(mul(y,il,r.m));std::sort(rr.begin(),rr.end());
  for(U x:l.r){I lo=ceilq(-I(B)-I(x),I(l.m)),hi=floorq(I(B)-I(x),I(l.m));if(lo>hi)continue;assert(hi-lo<I(r.m));U base=mul(x%r.m,il,r.m);U a=imod(I(base)+lo,r.m),b=imod(I(base)+hi,r.m);
   auto visit=[&](U low,U high){auto it=std::lower_bound(rr.begin(),rr.end(),low),end=std::upper_bound(rr.begin(),rr.end(),high);for(;it!=end;it++){
    I t=lo+imod(I(*it)-I(base)-lo,r.m);assert(t<=hi);I k=I(x)+I(l.m)*t;assert(k>=-I(B)&&k<=I(B));assert(imod(k,l.m)==x);assert(mul(imod(k,r.m),il,r.m)==*it);hits++;std::cout<<str(K)<<" "<<signedstr(k)<<"\n";
   }};
   if(a<=b)visit(a,b);else{visit(a,r.m-1);visit(0,b);}
  }
 }
 std::cerr<<"subsets="<<str(classes)<<" residue_classes="<<str(covered)<<" interval_hits="<<hits<<"\n";
}
