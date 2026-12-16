#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
const ll NEG=LLONG_MIN/4;
struct State { int p,m; ll v; };
struct Layer {int s; vector<ll> a; Layer(int s=0):s(s),a((s+1)*(s+1),NEG){} ll &at(int p,int m){return a[p*(s+1)+m];} ll get(int p,int m) const {return p<0||m<0||p+m>s?NEG:a[p*(s+1)+m];} };
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):40;int minn=argc>2?atoi(argv[2]):2; for(int n=minn;n<=maxn;++n){int h=n/2;vector<Layer> F,G;for(int s=0;s<n;s++){F.emplace_back(s);G.emplace_back(s);}G[0].at(0,0)=0; for(int s=1;s<n;++s){if(s<=h){for(int p=0;p<=s;++p)for(int m=0;p+m<=s;++m){ll v=max({G[s-1].get(p-1,m),G[s-1].get(p,m-1),G[s-1].get(p,m)});if(v>NEG)F[s].at(p,m)=v+(ll)(n-2*s)*(p-m);}}
 for(int a=1;a<=min(s,h);++a){int b=s-a;for(int p=0;p<=a;++p)for(int m=0;p+m<=a;++m){ll x=F[a].at(p,m);if(x==NEG)continue;for(int q=0;q<=b&&p+q<=h;++q)for(int r=0;q+r<=b&&m+r<=h;++r){ll y=G[b].at(q,r);if(y==NEG)continue;ll &v=G[s].at(p+q,m+r);v=max(v,x+y);}}}}
 vector<ll> t(n);for(int i=0;i<n;++i)t[i]=(ll)i*(i+1)/2+(ll)(n-1-i)*(n-i)/2;sort(t.begin(),t.end());ll path=0;for(int k=1;k<=h;++k){path+=t[n-k]-t[k-1];ll val=max({G[n-1].get(k-1,k),G[n-1].get(k,k-1),G[n-1].get(k,k)});if(val!=path){cerr<<"DIFF "<<n<<" "<<k<<" "<<val<<" "<<path<<"\n";return 1;}}cout<<n<<" PASS\n"<<flush;}}
