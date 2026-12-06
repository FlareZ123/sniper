#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int N;
using A=array<unsigned,10>;
A decode(U g,int n){A a{};int k=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i,++k)if(g>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
// deterministic equitable refinement starting from degrees; canonical order of keys
U canon(U g,int n){A a=decode(g,n);array<int,10> col{},c2{},order{};array<U,10> key{};for(int i=0;i<n;++i){col[i]=popcount(a[i]);order[i]=i;}
 for(int it=0;it<n;++it){for(int i=0;i<n;++i){U h=0;for(unsigned t=a[i];t;t&=t-1)h+=1ull<<(4*col[countr_zero(t)]);key[i]=h+(U(col[i])<<40);}
 sort(order.begin(),order.begin()+n,[&](int i,int j){return key[i]<key[j];});int k=0;for(int t=0;t<n;++t){if(t&&key[order[t]]!=key[order[t-1]])++k;c2[order[t]]=k;}
 if(c2==col)break;col=c2;}
 // permute each class exhaustively; skip permutations of twin vertices, whose swap is automorphism
 array<int,10> p{};array<unsigned,10> twin{};for(int i=0;i<n;++i)for(int j=0;j<i;++j)if((a[i]&~(1u<<j))==(a[j]&~(1u<<i)))twin[i]|=1u<<j;
 U best=~0ull;
 auto dfs=[&](auto&& self,int t,unsigned used,U bits)->void{if(t==n){best=min(best,bits);return;}int c=col[order[t]];for(int x=0;x<n;++x)if(col[x]==c&&!(used>>x&1)&&!(twin[x]&~used)){U b=bits;for(int i=0;i<t;++i)if(a[x]>>p[i]&1)b|=1ull<<(t*(t-1)/2+i);p[t]=x;self(self,t+1,used|(1u<<x),b);}};
 dfs(dfs,0,0,0);if(best==~0ull)abort();return best;
}
struct Stats{U n=0,connected=0,ftz=0,nogood=0,uncovered=0,remaining=0;};
void examine(U g,int n,Stats &st,ofstream &out){++st.n;auto a=decode(g,n);unsigned full=(1u<<n)-1;
 unsigned reach=1;while(true){unsigned b=reach;for(unsigned x=reach;x;x&=x-1)b|=a[countr_zero(x)];if(b==reach)break;reach=b;}if(reach!=full)return;++st.connected;
 // zero forcing: first find Z and every minimum forcing set. Use propagation exactly.
 auto force=[&](unsigned s){while(s!=full){unsigned prev=s;for(unsigned x=s;x;x&=x-1){unsigned w=a[countr_zero(x)]&~s;if(has_single_bit(w))s|=w;}if(s==prev)break;}return s==full;};
 vector<unsigned> seeds;int z=0;for(int k=1;k<=n;++k){for(unsigned s=1;s<=full;++s)if(popcount(s)==k&&force(s))seeds.push_back(s);if(!seeds.empty()){z=k;break;}}
 // Candidate fractional packing of total Z may use only forts which hit each minimum seed exactly once.
 unsigned required=0;for(unsigned s:seeds)required|=s;
 vector<unsigned> good;for(unsigned s=1;s<=full;++s){bool ok=true;for(unsigned t:seeds)if(!has_single_bit(s&t)){ok=false;break;}if(!ok)continue;for(unsigned t=full^s;t;t&=t-1)if(has_single_bit(a[countr_zero(t)]&s)){ok=false;break;}if(ok)good.push_back(s);}
 if(good.empty()){++st.nogood;return;}unsigned coverage=0;for(auto f:good)coverage|=f;if((coverage&required)!=required){++st.uncovered;return;}
 // Z disjoint forts must all be good; DP over disjoint unions (any selected fort intersects fixed seed once)
 array<int,1024> dp{};for(unsigned s=1;s<=full;++s)for(auto f:good)if((s&f)==f)dp[s]=max(dp[s],1+dp[s^f]);if(dp[full]==z){++st.ftz;return;}
 ++st.remaining;out<<g<<' '<<z<<' '<<required<<' '<<good.size();for(auto f:good)out<<' '<<f;out<<'\n';
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):9;vector<U> v={0};for(int n=1;n<=maxn;++n){if(n>1){unordered_set<U> next;for(U g:v)for(U s=0;s<(1ull<<(n-1));++s)next.insert(canon(g|(s<<((n-1)*(n-2)/2)),n));v.assign(next.begin(),next.end());sort(v.begin(),v.end());}
 Stats st;ofstream out("/tmp/fort37_remaining_"+to_string(n)+".txt");for(U g:v)examine(g,n,st,out);cerr<<n<<" graphs "<<st.n<<" connected "<<st.connected<<" ft=Z "<<st.ftz<<" noGood "<<st.nogood<<" uncovered "<<st.uncovered<<" remaining "<<st.remaining<<endl;}}
