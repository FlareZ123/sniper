#include <algorithm>
#include <array>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long;
using A=array<ll,5>;
static constexpr ll NEG=-(1LL<<50);
static const A BAD{NEG,NEG,NEG,NEG,NEG};
struct Layer{
 int s,h,w;vector<A> a;
 Layer(int s_,int h_):s(s_),h(h_),w(min(s,h)+1),a(w*w,BAD){}
 const A& get(int p,int m)const{return p<0||m<0||p>=w||m>=w||p+m>s?BAD:a[p*w+m];}
 A& at(int p,int m){return a[p*w+m];}
};
static ll getC(int n,int k){ll r=k/2;return n%2==0?r*(r+1):k%2==0?r*r:r*(r+2);}
static ll gap(int n,int k){return k==2?getC(n,k):min(getC(n,k),ll(n-6));}
static vector<ll> partial(vector<ll> x){sort(x.begin(),x.end());int h=x.size()/2;vector<ll> d(h+1);for(int k=1;k<=h;++k)d[k]=d[k-1]+x[x.size()-k]-x[k-1];return d;}
static vector<ll> spider(int n,int a,int b,int c){vector<ll> t{0};for(int s:{a,b,c})for(int j=1;j<=s;++j)t.push_back(ll(j)*(n-2*s-1+j));return partial(t);}
static vector<ll> path(int n){vector<ll> t;for(int j=0;j<n;++j)t.push_back(ll(j)*(j+1)/2+ll(n-1-j)*(n-j)/2);return partial(t);}
static vector<array<int,3>> predicted(int n,int k){vector<array<int,3>> v;int H=(n-1)/2;ll C=getC(n,k);if(k==2||C<=n-6){if(n%2){v.push_back({1,H-1,H});if(k%2&&H>=3)v.push_back({1,H-2,H+1});}else{v.push_back({1,H,H});if(H>=2)v.push_back({1,H-1,H+1});}}if(k>=3&&C>=n-6)v.push_back({1,1,n-3});if(n==6&&k==3)v.push_back({1,2,2});if(n==8&&k==3)v.push_back({2,2,3});if(n==9&&k==3)v.push_back({2,3,3});if(n==10&&k==5){v.push_back({1,2,6});v.push_back({1,3,5});v.push_back({1,4,4});v.push_back({2,3,4});}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
static bool check(int n){int h=n/2;vector<Layer> B,G;for(int s=0;s<n;++s){B.emplace_back(s,h);G.emplace_back(s,h);}G[0].at(0,0)[0]=0;
 for(int s=1;s<n;++s){
  if(s<=h){for(int p=0;p<=s;++p)for(int m=0;m+p<=s;++m){A& out=B[s].at(p,m);for(int l=0;l<=4;++l){ll q=max({G[s-1].get(p-1,m)[l],G[s-1].get(p,m-1)[l],G[s-1].get(p,m)[l]});if(q!=NEG){int lnew=s==1?1:l;out[lnew]=max(out[lnew],q+ll(n-2*s)*(p-m));}}}}
  for(int a=1;a<=min(h,s);++a){int b=s-a;for(int p=0;p<=a;++p)for(int m=0;m+p<=a;++m){const A& u=B[a].get(p,m);for(int q=0;q<=min(b,h-p);++q)for(int r=0;r<=min(b-q,h-m);++r){const A& v=G[b].get(q,r);A& w=G[s].at(p+q,m+r);for(int l=1;l<=4;++l)if(u[l]!=NEG)for(int j=0;j<=4;++j)if(v[j]!=NEG){int i=min(l+j,4);w[i]=max(w[i],u[l]+v[j]);}}}}
 }
 auto dp=path(n);vector<vector<array<int,3>>> opt(h+1);for(int a=1;a<=(n-1)/3;++a)for(int b=a;b<=(n-1-a)/2;++b){int c=n-1-a-b;auto d=spider(n,a,b,c);for(int k=2;k<=h;++k){if(dp[k]-d[k]<gap(n,k)){cerr<<"spider beat target "<<n<<" "<<k<<"\n";return false;}if(dp[k]-d[k]==gap(n,k))opt[k].push_back({a,b,c});}}
 for(int k=2;k<=h;++k){ll g=gap(n,k);ll v=max({G[n-1].get(k,k-1)[4],G[n-1].get(k-1,k)[4],G[n-1].get(k,k)[4]});if(v>=dp[k]-g){cerr<<"FOUR LEAF TIE OR BEAT n="<<n<<" k="<<k<<" gap="<<dp[k]-v<<" target="<<g<<"\n";return false;}if(opt[k].empty()){cerr<<"missing spider "<<n<<" "<<k<<"\n";return false;}auto ex=predicted(n,k);if(ex!=opt[k]){cout<<"EX "<<n<<" "<<k<<" actual";for(auto a:opt[k])cout<<" ("<<a[0]<<","<<a[1]<<","<<a[2]<<")";cout<<" predicted";for(auto a:ex)cout<<" ("<<a[0]<<","<<a[1]<<","<<a[2]<<")";cout<<"\n";return false;}}
 return true;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):60;ll cases=0;if(lo<4||hi>100||lo>hi)return 2;for(int n=lo;n<=hi;++n){if(!check(n))return 1;cases+=n/2-1;cout<<n<<" PASS\n"<<flush;}cout<<"PASS "<<cases<<" cases\n";}
