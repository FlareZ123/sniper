// Exact residue-join for two-prime primitive collisions.
// Output every survivor as TSV, for an independent unbounded inverse replay.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=__uint128_t;
using W=boost::multiprecision::uint256_t;
using ull=unsigned long long;
string dec(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U gcd128(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
U pow128(U p,int e){U z=1;for(int i=0;i<e;i++){assert(z<=~U(0)/p);z*=p;}return z;}
struct Entry{U v;vector<int> h;};
void gen(int e,int m,vector<int>&h,vector<Entry>&v,int p){
 if(!e){U P=1,old=1,pj=1;for(int x:h){U next=old*pow128(p,x);pj*=p;P+=pj*(next-old);old=next;}v.push_back({P,h});return;}
 for(int x=min(e,m);x>=1;x--){h.push_back(x);gen(e-x,x,h,v,p);h.pop_back();}
}
vector<int> primes(int n){vector<bool>s(n+1,true);s[0]=s[1]=false;for(int i=2;i<=n/i;i++)if(s[i])for(int j=i*i;j<=n;j+=i)s[j]=false;vector<int>v;for(int i=2;i<=n;i++)if(s[i])v.push_back(i);return v;}
U modq(U q){return q*q*(q-1)*(q-1);}
int maxq(U d){int lo=1,hi=2;while(modq(hi)<=d){assert(hi<=50000000);hi*=2;}while(lo+1<hi){int m=lo+(hi-lo)/2;if(modq(m)<=d)lo=m;else hi=m;}return lo;}
string hs(const vector<int>&h){string s;for(int i:h){if(!s.empty())s+=",";s+=to_string(i);}return s;}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: p e_min e_max\n";return 1;}int p=stoi(argv[1]),emin=stoi(argv[2]),emax=stoi(argv[3]);assert(p>=2&&emin>=2&&emax>=emin);
 // Keep all direct order sums within 128 bits and sieve sizes practical.
 assert(pow128(p,2*emax)>0);int Q=maxq(pow128(p,2*emax)-1);auto ps=primes(max(Q,p));assert(binary_search(ps.begin(),ps.end(),p));
 for(int e=emin;e<=emax;e++){
  vector<Entry>v;vector<int>h;gen(e,e,h,v,p);sort(v.begin(),v.end(),[](auto&a,auto&b){return a.v<b.v;});
  for(size_t i=1;i<v.size();i++)assert(v[i].v>v[i-1].v);
  int qmax=maxq(v.back().v-v.front().v);vector<pair<U,int>>r(v.size());
  ull qcount=0,join=0,div=0,lead=0,interval=0;
  for(int q:ps){if(q<=p)continue;if(q>qmax)break;qcount++;U M=modq(q);
   for(int i=0;i<(int)v.size();i++)r[i]={v[i].v%M,i};sort(r.begin(),r.end());
   for(size_t i=0;i<r.size();){size_t j=i+1;while(j<r.size()&&r[j].first==r[i].first)j++;
    for(size_t x=i;x<j;x++)for(size_t y=i;y<x;y++){
     join++;auto&A=v[r[x].second];auto&B=v[r[y].second];assert(A.v>B.v);U g=gcd128(A.v,B.v),a=A.v/g,b=B.v/g,D=a-b;
     if(D%M||a%q==0||b%q==0||gcd128(a,q-1)!=1||gcd128(b,q-1)!=1)continue;div++;
     U t=D;int k=0;while(t%q==0){t/=q;k++;}assert(k>=2);U u=t%q,bb=b%q;if(u!=bb&&u!=(U)q-bb)continue;lead++;
     int dp=(int)A.h.size()-(int)B.h.size();assert(dp>=0);
     bool ok=false;int dq=0;
     if(dp==0){if(k>=3 && W(D)*q<W(b))ok=true;}
     else{
      W z=1;
      for(int d=1;d<=dp;d++){
       z*=q;
       // Strict normalized ratio interval at q, without overflow in the chosen range.
       W lo=W(b)*z*q,hi=W(a)*(q+1);
       if(lo>=hi)break;
       if(W(a)*q<W(b)*z*(q+1)){ok=true;dq=d;break;}
      }
     }
     if(!ok)continue;interval++;
     cout<<p<<'\t'<<e<<'\t'<<q<<'\t'<<dec(a)<<'\t'<<dec(b)<<'\t'<<dp<<'\t'<<dq<<'\t'<<hs(A.h)<<'\t'<<hs(B.h)<<'\n';
    }
    i=j;
   }
  }
  cerr<<"PASS_JOIN "<<p<<' '<<e<<" partitions="<<v.size()<<" qmax="<<qmax<<" qcount="<<qcount<<" join="<<join<<" div="<<div<<" lead="<<lead<<" interval="<<interval<<"\n";
 }
}
