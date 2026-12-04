// A deliberately relaxed exhaustive q-game lower bound, no symmetry reductions.
// A reply may color any nonempty subset of its full ordinary closure.
// Ordinary and PSD exact upper bounds are proved separately in the manuscript.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint32_t;
struct Solver {
 int n,h,v; U all; std::vector<U> adj; std::vector<unsigned char> d;
 Solver(const std::vector<int>&parts,const std::vector<U>&H):n(std::accumulate(parts.begin(),parts.end(),0)),h(H.size()),v(n*h),all((U(1)<<v)-1),adj(v),d(all+1) {
  assert(v<=24);
  std::vector<int> p;
  for(int i=0;i<int(parts.size());++i) for(int j=0;j<parts[i];++j)p.push_back(i);
  for(int x=0;x<v;++x)for(int y=0;y<v;++y)if((x/n==y/n&&p[x%n]!=p[y%n])||(x%n==y%n&&(H[x/n]&(U(1)<<(y/n)))))adj[x]|=U(1)<<y;
 }
 U force(U b,U w) const { U f=0; for(U v=b;v;v&=v-1){U a=adj[__builtin_ctz(v)]&w;if(a&&!(a&(a-1)))f|=a;}return f; }
 U closure(U b,U w) const {U added=0;while(w){U f=force(b,w);if(!f)break;added|=f;b|=f;w^=f;}return added;}
 int reply(U b,U w) const { U f=closure(b,w);int best=100;for(U s=f;s;s=(s-1)&f){best=std::min(best,int(d[b|s]));if(!best)break;}return best; }
 std::vector<U> comps(U w)const{std::vector<U> c;while(w){U x=w&(-w),a=x;w^=x;while(a){U v=a&(-a);a^=v;U z=adj[__builtin_ctz(v)]&w;w^=z;x|=z;a|=z;}c.push_back(x);}return c;}
 int solve(int q){d[all]=0;for(U b=all;b--;){U w=all^b;int best=100;for(U a=w;a;a&=a-1)best=std::min(best,1+int(d[b|(a&(-a))]));best=std::min(best,reply(b,w));if(best){auto c=comps(w);if(q==0){for(U a:c)best=std::min(best,reply(b,a));}else if(q==1&&c.size()>1){std::vector<int> s;for(U a:c)s.push_back(reply(b,a));for(unsigned i=0;i<c.size();++i)for(unsigned j=i+1;j<c.size();++j){int k=std::max(s[i],s[j]);if(k<best)best=std::min(best,std::max(k,reply(b,c[i]|c[j])));}}}d[b]=best;}return d[0];}
};
long long tested=0,states=0;
void run(const std::vector<int>&p,const std::vector<U>&H){int n=std::accumulate(p.begin(),p.end(),0),m=p.back(),s=n-m,h=H.size(),edges=0,maxd=0;for(U x:H){int d=__builtin_popcount(x);edges+=d;maxd=std::max(maxd,d);}edges/=2;bool tree=edges==h-1,path=tree&&maxd<=2;int z0=s?std::min(n,h*s):n;int z1=s==1&&h==2?std::max(2,m):n;Solver g(p,H);int a=g.solve(0),b=g.solve(1),c=g.solve(2); // solve(2) disables oracle: ordinary forcing
 if(a<z0||b<z1||c<b||((tree||(s&&h*s<=n))&&a!=z0)||(path&&(b!=z1||c!=z1))){std::cerr<<"FAIL h="<<h<<" parts=";for(int x:p)std::cerr<<x<<",";std::cerr<<" H masks=";for(U x:H)std::cerr<<x<<",";std::cerr<<": "<<a<<","<<b<<","<<c<<" bounds "<<z0<<","<<z1<<"\n";std::exit(1);}++tested;states+=3LL*(g.all+1);}
void partitions(int n,int lo,std::vector<int>&p,const std::vector<U>&H){if(n==0){run(p,H);return;}for(int k=lo;k<=n;++k){p.push_back(k);partitions(n-k,k,p,H);p.pop_back();}}
bool connected(const std::vector<U>&H){U s=1,w=1;while(w){U v=w&(-w);w^=v;U z=H[__builtin_ctz(v)]&~s;w|=z;s|=z;}return s==(U(1)<<H.size())-1;}
int main(int argc,char**argv){int maxv=argc>1?std::stoi(argv[1]):16;int maxh=argc>2?std::stoi(argv[2]):4;assert(2<=maxh&&maxh<=5&&maxv<=24);std::vector<int> p;for(int h=2;h<=maxh;++h){int gh=0;for(U code=0;code<(U(1)<<(h*(h-1)/2));++code){std::vector<U>H(h);int k=0;for(int i=0;i<h;++i)for(int j=i+1;j<h;++j,++k)if((code>>k)&1){H[i]|=U(1)<<j;H[j]|=U(1)<<i;}if(!connected(H))continue;++gh;for(int n=1;n*h<=maxv;++n)partitions(n,1,p,H);}std::cout<<"h="<<h<<" labeled connected H="<<gh<<" PASS total products="<<tested<<" states="<<states<<std::endl;}}
