// Independent exact noncentral sieve (r >= 4, m >= 2r+2).
// Build: g++ -O3 -std=c++17 noncentral19.cpp -o noncentral19
// See noncentral-independent-agent19.md for every necessary inequality.
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std; using boost::multiprecision::cpp_int; using ll=long long;
vector<int> primes,spf;
void init(int M){spf.resize(M+1);for(int i=2;i<=M;i++){if(!spf[i]){spf[i]=i;primes.push_back(i);}for(int p:primes){if(p>spf[i]||ll(p)*i>M)break;spf[i*p]=p;}}}
int vbin(int m,int r,int p){int b=m-r,v=0;while(m){m/=p;r/=p;b/=p;v+=m-r-b;}return v;}
vector<pair<int,int>> factor(int n){vector<pair<int,int>> f;while(n>1){int p=spf[n],v=0;do{n/=p;v++;}while(n>1&&n%p==0);f.push_back({p,v});}return f;}
// Augmentation: largest carry-free u <= r in base p.
int augprime(int m,int r){for(int p:primes){if(p>m)break;int v=vbin(m,r,p);if(!v)continue;int pp=1;for(int z=0;z<v;z++)pp*=p;if(pp>r)continue;int b=m-r,unit=1;while(unit<=r/p)unit*=p;int u=0;bool tight=true;for(;unit;unit/=p){int rd=(r/unit)%p,cap=p-1-(b/unit)%p;int d=tight?min(rd,cap):cap;u+=d*unit;if(d<rd)tight=false;}if(r-u>=pp)return p;}return 0;}
// Full matching complement bound; ratios are increasing for i <= r.
bool first(int m,int r){int q=m/(r+1),t=m%(r+1);cpp_int a=t+1,b=r+1;for(auto[p,e]:factor(q)){int v=vbin(m,r,p);while(v--)b*=p;}for(int i=t+1;i<=r;i++){a*=m-i+1;b*=i;if(a>b)return false;}return a<=b;}
// Constant-weight bound plus integer load inequality.
bool plotkin(int m,int r){cpp_int top=1,bot=1;for(int w=r+1;w<=m/2;w++){top*=m-w+1;bot*=w;ll D=ll(m)*(r+1-w)+ll(w)*w;ll bound=(D>0)?ll(m)*(r+1)/D:ll(m)*(r+1);if(3*(r+1)>m)bound=min<ll>(bound,2);if(D<=0&&3*(r+1)<=m)break;if(top>bot*bound)return false;ll K=((top+bot-1)/bot).convert_to<ll>();ll b=K*w/m,u=K*w%m;if(__int128(m)*b*(b-1)+__int128(2)*b*u>__int128(K)*(K-1)*(w-r-1))return false;}return true;}
int powmod(int x,int a,int p){int b=1;x=(x%p+p)%p;while(a){if(a&1)b=ll(b)*x%p;x=ll(x)*x%p;a/=2;}return b;}
// Saturated conditional moment, proven in saturated-primary-agent19.md.
bool sat_ok(int m,int r){int q=m/(r+1);for(auto[p,e]:factor(q))if(vbin(m,r,p))return false;for(int j=1;j<r;j++){for(auto[p,v]:factor(m-j))if(p>r && powmod(-q,j,p)!=1){if(v==1)return false;cpp_int b=1;for(int k=1;k<j&&b<p;k++)b=b*(r+k)/k;if(b<p)return false;}}return true;}
struct Rat {cpp_int n,d; Rat(cpp_int a=0,cpp_int b=1):n(a),d(b){assert(b>0);} };
bool ratless(Rat a,Rat b){return a.n*b.d<b.n*a.d;}
Rat operator+(Rat a,Rat b){return {a.n*b.d+b.n*a.d,a.d*b.d};}
Rat operator-(Rat a,Rat b){return {a.n*b.d-b.n*a.d,a.d*b.d};}
Rat operator*(Rat a,Rat b){return {a.n*b.n,a.d*b.d};}
// Balanced coloring lower bound on mean reduced distance.
bool deficit_ok(int m,int r){int q=m/(r+1),t=m%(r+1),e=0;for(auto[p,w]:factor(q))if(vbin(m,r,p)){if(p==3&&e==0)e=3;else if(p!=3)e=2;}if(!e)return false;
int s=m/2,D=r/2+1;Rat ratio(1),a1,beta;for(int d=1;d<D;d++){ratio=ratio*Rat(ll(r-d+1)*(m-r-d+1),ll(s-d+1)*(m-s-d+1));Rat a=ratio*Rat(D-d);if(d==1)a1=a;else if(ratless(beta,a))beta=a;}
Rat loss=beta;if(ratless(beta,a1))loss=loss+Rat(ll(e)*s*(m-s),ll(m)*(m-1))*(a1-beta);
return !ratless(Rat(ll(r-t)*(r+1+2*t),r+1),Rat(D)-loss);}
// Signed coefficient via exact integer recurrence.  Since P_r = r! e_r,
// no division or floating-point bounds are needed.
bool parity_ok(int m,int r){if(!vbin(m,r,2))return true;for(int x=m%2;x<=m;x+=2){cpp_int a=1,b=x;for(int k=1;k<r;k++){cpp_int c=x*b-cpp_int(k)*(m-k+1)*a;a=b;b=c;}if(b==0)return true;}return false;}
int main(){init(160*157);ll ct[7]={};vector<pair<int,int>> left;for(int r=4;r<=157;r++)for(int m=2*r+2;m<160*r;m++){
ct[0]++;if(!first(m,r))continue;ct[1]++;if(!plotkin(m,r))continue;ct[2]++;if(augprime(m,r))continue;ct[3]++;
if(m%(r+1)==r){if(!sat_ok(m,r))continue;ct[4]++;cerr<<"SAT "<<m<<" "<<r<<"\n";}else {if(!deficit_ok(m,r))continue;ct[5]++;assert(m==245 && r==7);cerr<<"NONSAT "<<m<<" "<<r<<"\n";}
if(!parity_ok(m,r))continue;ct[6]++;left.push_back({m,r});}
const ll expected[7]={1958418,49120,22428,3993,0,1,0};
for(int i=0;i<7;i++)assert(ct[i]==expected[i]);
assert(left.empty());
cout<<"counts ";for(ll x:ct)cout<<x<<" ";cout<<"\n";for(auto[m,r]:left)cout<<m<<" "<<r<<" q="<<m/(r+1)<<" t="<<m%(r+1)<<"\n";
}
