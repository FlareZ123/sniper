// Independent exhaustive small-order check: fixed-cardinality masks and
// meet-in-the-middle oriented triples; no recursive graph/path enumeration.
#include <array>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <vector>
using namespace std;
using U=uint32_t;
struct Small {
 int n,m; vector<pair<int,int>> E;
 Small(int nn):n(nn){for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)E.push_back({i,j});m=E.size();}
 bool has6(U mask) const {
  array<U,7>A{},out{},in{}; array<int,7>d{};
  for(U b=mask;b;b&=b-1){int k=__builtin_ctz(b);auto [u,v]=E[k];A[u]|=1u<<v;A[v]|=1u<<u;}
  for(int i=0;i<n;++i)d[i]=__builtin_popcount(A[i]);
  for(int i=0;i<n;++i)for(U b=A[i];b;b&=b-1){int j=__builtin_ctz(b);if(d[i]<=d[j]){out[i]|=1u<<j;in[j]|=1u<<i;}}
  array<array<U,21>,7>L{},R{}; array<int,7>nl{},nr{};
  for(int i=0;i<n;++i){
   for(U b=in[i];b;b&=b-1){int j=__builtin_ctz(b);for(U c=in[j]&~(1u<<i);c;c&=c-1){int k=__builtin_ctz(c);U s=(1u<<i)|(1u<<j)|(1u<<k);bool dup=false;for(int z=0;z<nl[i];++z)if(L[i][z]==s)dup=true;if(!dup)L[i][nl[i]++]=s;}}
   for(U b=out[i];b;b&=b-1){int j=__builtin_ctz(b);for(U c=out[j]&~(1u<<i);c;c&=c-1){int k=__builtin_ctz(c);U s=(1u<<i)|(1u<<j)|(1u<<k);bool dup=false;for(int z=0;z<nr[i];++z)if(R[i][z]==s)dup=true;if(!dup)R[i][nr[i]++]=s;}}
  }
  for(int i=0;i<n;++i)for(U b=out[i];b;b&=b-1){int j=__builtin_ctz(b);for(int l=0;l<nl[i];++l)for(int r=0;r<nr[j];++r)if(!(L[i][l]&R[j][r]))return true;}
  return false;
 }
 void layer(int e, unsigned long long &total,unsigned long long &oldfree,unsigned long long &sat) const {
  total=oldfree=sat=0;U limit=1u<<m,mask=e?((1u<<e)-1):0;
  for(;;){++total;if(!has6(mask)){++oldfree;bool ok=true;for(U b=(limit-1)^mask;b;b&=b-1){U bit=b&-b;if(!has6(mask|bit)){ok=false;break;}}if(ok)++sat;}
   if(e==0)break;
   U x=mask&-mask,y=mask+x;if(y>=limit)break;mask=y|(((mask^y)/x)>>2);
  }
 }
};
int main(){for(int n:{6,7}){Small G(n);unsigned long long t,o,s;for(int e=0;e<=G.m;++e){G.layer(e,t,o,s);printf("n=%d e=%d total=%llu oldfree=%llu sat=%llu\n",n,e,t,o,s);if(n==7&&e==11){assert(t==352716&&o==247842&&s==0);}if(s){assert((n==6&&e==14&&s==15)||(n==7&&e==13&&s==1260));break;}}}}
