#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t; using L=int64_t;
const L T=29LL*(1LL<<30), D=1000*T;
const I RHS=I(850)*D*D;
const int N=27; using V=array<L,N>; using S=vector<V>;
struct Cut{V a,b;};
int k,n;
vector<pair<int,int>> edges;
vector<vector<int>> nei;
uint64_t nodes=0,leaves=0,fail=0; int maxdepth=0;
I dot(const V&a,const V&b){I q=0;for(auto [i,j]:edges)q+=I(a[i])*b[j]+I(a[j])*b[i];return q;}
V weights(const V&t,int p){V w{};for(int i=0;i<n;i++)w[i]=p*t[i];w[n]=D-p*T;return w;}
Cut cut(const V&w,int s){V a{},b{};L P=D-w[n],L0=D-2*P;I G=0;V deg{};for(int i=0;i<n;i++){deg[i]=L0;for(int j:nei[i])deg[i]+=w[j];G+=I(deg[i])*w[i];}I rem=G;L mass=0;for(int l=0;l<n;l++){int j=(s+l)%n;I f=2*I(deg[j])*w[j];if(f<=rem){a[j]=w[j];mass+=w[j];rem-=f;continue;}a[j]=L((rem+deg[j])/(2*I(deg[j])));mass+=a[j];break;}
 a[n]=D/2-mass;for(int i=0;i<=n;i++){b[i]=w[i]-a[i];if(a[i]<0||b[i]<0){cerr<<"infeasible\n";exit(2);}}return {a,b};}
bool check(const vector<Cut>&cs){for(size_t i=0;i<cs.size();i++)for(size_t j=0;j<=i;j++)if(dot(cs[i].a,cs[j].a)*6498>RHS||dot(cs[i].b,cs[j].b)*6498>RHS)return false;return true;}
bool cover(const S&v,int plo,int phi){vector<V> w;w.reserve(2*n);for(const V&t:v){w.push_back(weights(t,plo));w.push_back(weights(t,phi));}
 // first try the two trivial aligned allocations
 for(int typ=0;typ<2;typ++){vector<Cut> cs;for(auto &u:w){V a{},b{};L m=0;for(int j=0;j<n;j++){a[j]=typ?u[j]/2:u[j];m+=a[j];}a[n]=D/2-m;for(int j=0;j<=n;j++)b[j]=u[j]-a[j];cs.push_back({a,b});}if(check(cs))return true;}
 // choose each common cyclic start independently; vertex allocations may have different endpoints
 for(int s=0;s<n;s++){vector<Cut> cs;cs.reserve(w.size());bool bad=false;for(auto &u:w){Cut c=cut(u,s);if(dot(c.a,c.a)*6498>RHS||dot(c.b,c.b)*6498>RHS){bad=true;break;}cs.push_back(c);}if(!bad&&check(cs))return true;}
 return false;
}
void walk(S v,int plo,int phi,int depth){nodes++;maxdepth=max(maxdepth,depth);if(nodes%100000==0)cerr<<"nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<"\n";
 if(cover(v,plo,phi)){leaves++;return;}
 int i0=0,j0=1;I best=-1;for(int i=0;i<n;i++)for(int j=0;j<i;j++){I d=0;for(int h=0;h<n;h++){I x=I(v[i][h])-v[j][h];d+=x*x;}if(d>best){best=d;i0=i;j0=j;}}
 if(depth>=70||best<=0){cerr<<"failed at depth "<<depth<<" p "<<plo<<" "<<phi<<"\n";fail++;return;}
 V m{};for(int j=0;j<n;j++){if((v[i0][j]+v[j0][j])%2){cerr<<"grid exhausted at "<<depth<<"\n";fail++;return;}m[j]=(v[i0][j]+v[j0][j])/2;}
 S a=v,b=v;a[i0]=m;b[j0]=m;walk(a,plo,phi,depth+1);walk(b,plo,phi,depth+1);
}
int main(int argc,char**argv){if(argc<2)return 2;k=stoi(argv[1]);n=3*k-1;if(k<3||k>9)return 2;nei.assign(n,{});for(int i=0;i<n;i++){for(int j=0;j<n;j++){int d=(j-i+n)%n;if(k<=d&&d<=2*k-1){nei[i].push_back(j);if(i<j)edges.push_back({i,j});}}edges.push_back({i,n});}
 S v(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++){int d=(j-i+n)%n;v[i][j]=(1LL<<30)*(1+((d==0||d==k||d==2*k-1)?10-k:0));}
 const int lo[]={0,0,0,370,370,375,375,380,380,380};const int hi[]={0,0,0,445,440,430,425,420,420,415};int step=5;
 for(int p=lo[k];p<hi[k];p+=step){if(argc>=3&&p!=stoi(argv[2]))continue;cerr<<"k="<<k<<" slab="<<p<<"-"<<p+step<<"\n";walk(v,p,p+step,0);cerr<<"finished nodes="<<nodes<<" leaves="<<leaves<<" fail="<<fail<<" maxdepth="<<maxdepth<<"\n";}
 cout<<"k="<<k<<" nodes="<<nodes<<" leaves="<<leaves<<" fail="<<fail<<" maxdepth="<<maxdepth<<"\n";return fail?1:0;}
