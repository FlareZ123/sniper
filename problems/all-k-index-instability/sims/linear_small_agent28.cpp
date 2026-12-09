// Finite bridges for PGL2(7), PGL2(9), PGL3(3), GL2(4), PGL3(4).
// C++17, deterministic search; actual A,B,C witnesses written for every case.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mat=array<int,9>;
struct Field{
 int q,p,f;vector<int> neg,inv;vector<vector<int>> ad,mu;
 Field(int Q):q(Q){p=(q==4?2:q==9?3:q);f=(q==4||q==9?2:1);ad.assign(q,vector<int>(q));mu=ad;neg.assign(q,-1);inv=neg;
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(f==1){ad[a][b]=(a+b)%p;mu[a][b]=a*b%p;}else{int a0=a%p,a1=a/p,b0=b%p,b1=b/p;ad[a][b]=(a0+b0)%p+p*((a1+b1)%p); // x^2+x+1 over F2, x^2+1 over F3
   int c0=(a0*b0+(p-1)*a1*b1)%p,c1=(a0*b1+a1*b0+(q==4?a1*b1:0))%p;mu[a][b]=c0+p*c1;}
   if(ad[a][b]==0)neg[a]=b;if(mu[a][b]==1)inv[a]=b;}
  for(int a=1;a<q;++a)assert(inv[a]>=0);
 }
 int dot(int a,int b,int c,int d)const{return ad[mu[a][b]][mu[c][d]];}
};
struct Group{
 int q,d,sz,n,e,h,h2,h3,h4,h5;bool projective,cyclic;Field F;vector<Mat> g;vector<int> id,iv;vector<array<int,6>> blocks;
 int code(const Mat&a)const{int v=0;for(int i=0;i<sz;++i)v=v*q+a[i];return v;}
 Mat canon(Mat a)const{if(projective){for(int i=0;i<sz;++i)if(a[i]){int z=F.inv[a[i]];for(int j=0;j<sz;++j)a[j]=F.mu[a[j]][z];break;}}return a;}
 int det(Mat a)const{if(d==2)return F.ad[F.mu[a[0]][a[3]]][F.neg[F.mu[a[1]][a[2]]]];int v=0;for(int i=0;i<3;++i){int j=(i+1)%3,k=(i+2)%3;int m=F.ad[F.mu[a[3+j]][a[6+k]]][F.neg[F.mu[a[3+k]][a[6+j]]]];v=F.ad[v][F.mu[a[i]][m]];}return v;}
 int idx(Mat a)const{int x=id[code(canon(a))];assert(x>=0);return x;}
 int prod(int x,int y)const{const auto&a=g[x],&b=g[y];Mat c{};for(int i=0;i<d;++i)for(int j=0;j<d;++j){int v=0;for(int k=0;k<d;++k)v=F.ad[v][F.mu[a[d*i+k]][b[d*k+j]]];c[d*i+j]=v;}return idx(c);}
 Group(int Q,int D,bool P):q(Q),d(D),sz(d*d),projective(P),F(q){int limit=1;for(int i=0;i<sz;++i)limit*=q;id.assign(limit,-1);
  for(int x=0;x<limit;++x){int y=x;Mat a{};for(int i=sz-1;i>=0;--i){a[i]=y%q;y/=q;}if(a!=canon(a)||!det(a))continue;id[x]=g.size();g.push_back(a);}
  n=g.size();int want=1,r=1;for(int i=0;i<d;++i)r*=q;int pow=1;for(int i=0;i<d;++i){want*=r-pow;pow*=q;}assert(n==want/(projective?q-1:1));Mat I{};for(int i=0;i<d;++i)I[i*d+i]=1;e=idx(I);
  // Inverse via Gauss-Jordan, independent of order calculations.
  iv.resize(n);for(int x=0;x<n;++x){Mat a=g[x],b=I;for(int i=0;i<d;++i){int j=i;while(j<d&&!a[j*d+i])++j;assert(j<d);for(int k=0;k<d;++k){swap(a[i*d+k],a[j*d+k]);swap(b[i*d+k],b[j*d+k]);}int z=F.inv[a[i*d+i]];for(int k=0;k<d;++k){a[i*d+k]=F.mu[a[i*d+k]][z];b[i*d+k]=F.mu[b[i*d+k]][z];}for(int j2=0;j2<d;++j2)if(j2!=i){int z2=F.neg[a[j2*d+i]];for(int k=0;k<d;++k){a[j2*d+k]=F.ad[a[j2*d+k]][F.mu[z2][a[i*d+k]]];b[j2*d+k]=F.ad[b[j2*d+k]][F.mu[z2][b[i*d+k]]];}}}assert(a==I);iv[x]=idx(b);assert(prod(x,iv[x])==e);}
  h=-1;for(int x=0;x<n;++x){int a=prod(x,x),b=prod(a,x);if(a!=e&&b!=e&&prod(b,b)==e){h=x;h2=a;h3=b;h4=prod(b,x);h5=prod(h4,x);break;}}cyclic=h>=0;if(cyclic){assert(prod(h5,h)==e);}else{for(int x=0;x<n&&h<0;++x){int a=prod(x,x);if(x==e||a==e||prod(a,x)!=e)continue;for(int t=0;t<n;++t)if(t!=e&&prod(t,t)==e&&prod(prod(t,x),t)==a){h=x;h2=a;h3=t;h4=prod(x,t);h5=prod(a,t);break;}}assert(h>=0);}vector<char> seen(n);for(int x=0;x<n;++x)if(!seen[x]){array<int,6> b={x,prod(x,h),prod(x,h2),prod(x,h3),prod(x,h4),prod(x,h5)};for(int y:b){assert(!seen[y]);seen[y]=1;}blocks.push_back(b);}
 }
 vector<int> diff(const vector<int>&a)const{vector<char> hit(n);for(int x:a)for(int y:a)hit[prod(iv[x],y)]=1;vector<int>D;for(int x=0;x<n;++x)if(hit[x])D.push_back(x);return D;}
 vector<int> greedy(const vector<int>&D,const vector<int>&start,const vector<int>&order)const{vector<char>hit(n);vector<int>b;auto add=[&](int x){b.push_back(x);for(int y:D)hit[prod(y,x)]=1;};for(int x:start){if(hit[x])return {};add(x);}for(int x:order)if(!hit[x])add(x);return b;}
 bool direct(const vector<int>&a,const vector<int>&b)const{vector<char> hit(n);for(int x:a)for(int y:b){int z=prod(x,y);if(hit[z])return false;hit[z]=1;}for(int y=0;y<n;++y){bool yes=false;for(int x:a)if(hit[prod(x,y)]){yes=true;break;}if(!yes)return false;}return true;}
};
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void printvec(const vector<int>&v){cout<<v.size();for(int x:v)cout<<' '<<x;cout<<'\n';}
int main(int argc,char**argv){assert(argc==3||argc==4);string type=argv[1];int q=stoi(argv[2]),d=type=="P3"?3:2;Group G(q,d,type!="G2");cerr<<type<<' '<<q<<" n="<<G.n<<" order6="<<G.h<<'\n';
 int K=type=="G2"?G.n/3:type=="P2"?40:type=="P3"&&q==3?280:960;if(argc==4)K=stoi(argv[3]);if(K>G.n/3)K=G.n/3;if(type!="G2"&&K%2)--K;vector<int> order(G.n),bl(G.blocks.size());iota(order.begin(),order.end(),0);iota(bl.begin(),bl.end(),0);vector<int>B2={G.e,G.h3},B3=G.cyclic?vector<int>{G.e,G.h2,G.h4}:vector<int>{G.e,G.h,G.h2}; auto pattern=[&](const array<int,6>&b,mt19937_64&rng){int x=b[rng()%6];int step=G.cyclic?G.h:(rng()%2?G.h4:G.h5);return array<int,2>{x,G.prod(x,step)};};
 // First find a seed at K, except G2 where we certify all k directly.
 if(type!="G2"){bool ok=false;mt19937_64 rng(mix(1234567+G.n+K));for(int trial=0;trial<1000&&!ok;++trial){shuffle(bl.begin(),bl.end(),rng);vector<int>a;for(int i=0;i<K/2;++i){auto &b=G.blocks[bl[i]];auto pair=pattern(b,rng);a.push_back(pair[0]);a.push_back(pair[1]);}if(G.direct(a,B2)){auto D=G.diff(a);auto C=G.greedy(D,B3,order);assert(C.size()>=3&&G.direct(a,C));cout<<type<<' '<<q<<' '<<K<<" bridge "<<trial<<'\n';printvec(a);printvec(B2);printvec(C);printvec(B3);cout<<G.h<<' '<<G.h3<<' '<<G.cyclic<<'\n';ok=true;cerr<<"BRIDGE PASS K="<<K<<" trial="<<trial<<'\n';}}
  if(!ok){cerr<<"BRIDGE FAIL\n";return 1;}}
 // PGL3(4) lower range through 960 comes from normal-kernel lift of GL2(4).
 int first=(type=="P3"&&q==4)?961:2, last=type=="G2"?K:K-1;int worst=0;
 for(int k=first;k<=last;++k){bool ok=false;mt19937_64 rng(mix(uint64_t(G.n)*100000+k));for(int trial=0;trial<1000&&!ok;++trial){vector<int>a;shuffle(bl.begin(),bl.end(),rng);for(int i=0;i<(k+1)/2;++i){auto&b=G.blocks[bl[i]];auto pair=pattern(b,rng);a.push_back(pair[0]);if(int(a.size())<k)a.push_back(pair[1]);}if(trial%3==2){shuffle(order.begin(),order.end(),rng);a.assign(order.begin(),order.begin()+k);}auto D=G.diff(a);if(D.size()==size_t(G.n))continue;shuffle(order.begin(),order.end(),rng);auto B=G.greedy(D,{},order);for(int j=0;j<12;++j){shuffle(order.begin(),order.end(),rng);vector<int>start;if(j==0)start=B2;if(j==1)start=B3;auto C=G.greedy(D,start,order);if(C.empty()||C.size()==B.size())continue;assert(G.direct(a,B)&&G.direct(a,C));cout<<type<<' '<<q<<' '<<k<<" gap "<<trial<<'\n';printvec(a);printvec(B);printvec(C);ok=true;worst=max(worst,trial);break;}}
  if(!ok){cerr<<"GAP FAIL k="<<k<<'\n';return 1;}}
 cerr<<"GAP PASS "<<first<<".."<<last<<" maxtrial="<<worst<<'\n';
}
