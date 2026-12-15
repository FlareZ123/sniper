// Exact support maximization over all outer attachments to a fixed B-Q base.
// C++17; no solver; B=10,Q=8,O=5. Six residual shapes of Agent116.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <limits>
#include <functional>
#include <numeric>
#include <chrono>
#include <string>
#include <cassert>
using namespace std;
using I=int64_t;using V=array<I,4>;
const I NEG=-(I(1)<<60);constexpr int N=256;
int pc[N],tc[N],pow3[8]; V r[9][11];
V operator+(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V x(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
I dot(const V&a,const V&b){__int128 s=0;for(int i=0;i<4;i++)s+=(__int128)a[i]*b[i];assert(-(__int128(1)<<58)<s&&s<(__int128(1)<<58));return I(s);}
struct Outer{int ww;vector<pair<int,int>>edges;array<vector<pair<int,bool>>,5>adj;};
vector<Outer> shapes(){vector<Outer>v;for(auto p:vector<array<int,4>>{{0,0,0,0},{0,0,0,1},{0,1,0,0},{0,3,0,0},{0,0,1,0},{0,2,1,0}}){Outer o;o.ww=p[3];o.edges={{0,1}};for(int i=0;i<2;i++)for(int j=0;j<3;j++)if(p[i]>>j&1)o.edges.push_back({i,j+2});if(p[2])o.edges.push_back({3,4});for(auto [i,j]:o.edges){bool cap=i>=2&&j>=2;for(auto [k,l]:o.edges)if(i!=k&&i!=l&&j!=k&&j!=l)cap=true;o.adj[i].push_back({j,cap});o.adj[j].push_back({i,cap});}assert(o.edges.size()<=3);v.push_back(o);}return v;}
vector<Outer> os;
struct Core{array<int,N> b;array<bool,N>s1,s2;};
bool build(const array<int,10>&B,Core&d){int row[8]={},common[N];common[0]=1023;d.b[0]=10;d.s1[0]=true;d.s2[0]=true;for(int j=0;j<10;j++){assert(B[j]>=0&&B[j]<255);for(int i=0;i<8;i++)if(B[j]>>i&1)row[i]|=1<<j;}
 for(int s=1;s<N;s++){int bit=__builtin_ctz((unsigned)s);common[s]=common[s&(s-1)]&row[bit];int a=pc[s],b=__builtin_popcount((unsigned)common[s]);d.b[s]=b;if(a+b>12)return false;d.s1[s]=a+b<=11;d.s2[s]=a+b<=10;}
 for(int j=0;j<8;j++)for(int s=0;s<N;s++)if(s>>j&1){d.s1[s]=d.s1[s]&&d.s1[s^(1<<j)];d.s2[s]=d.s2[s]&&d.s2[s^(1<<j)];}return true;}
using W=array<I,N>;
struct Ray{I w0[9][11],w1[9][11],w2[9][11];};
vector<Ray> pre;
struct Weights{W v1,v2;I base,mx1,mx2,mx2cap;};
Weights weights(const Core&d,const Ray&e){Weights w;w.base=0;w.mx1=w.mx2=w.mx2cap=NEG;for(int s=0;s<N;s++){int a=pc[s],b=d.b[s];w.base+=e.w0[a][b];w.v1[s]=e.w1[a][b];w.v2[s]=e.w2[a][b];}
 for(int j=0;j<8;j++)for(int s=0;s<N;s++)if(s>>j&1){w.v1[s]+=w.v1[s^(1<<j)];w.v2[s]+=w.v2[s^(1<<j)];}
 for(int m=0;m<N;m++){if(d.s1[m]&&m!=255)w.mx1=max(w.mx1,w.v1[m]);if(d.s2[m]){w.mx2=max(w.mx2,w.v2[m]);if(pc[m]<=6)w.mx2cap=max(w.mx2cap,w.v2[m]);}}return w;}
int freeDigit[6561];
W message(const W&v,const W&edge,const Core&d,bool cap){array<I,6561>z;for(int n=0;n<N;n++)z[tc[n]]=v[n];for(int c=0;c<6561;c++)if(freeDigit[c]){int i=freeDigit[c];z[c]=max(z[c-2*i],z[c-i]);}
 W ans;ans.fill(NEG);for(int m=0;m<N;m++){int f=2*tc[255^m];for(int s=m;;s=(s-1)&m){if(d.s2[s]&&(!cap||pc[s]<=6)){I t=z[f+tc[s]];if(t!=NEG)ans[m]=max(ans[m],t+edge[s]);}if(!s)break;}}return ans;}
I support(const Core&d,const Outer&o,const Weights&w,bool force_exact=false){const auto&v1=w.v1;const auto&v2=w.v2;I mx1=w.mx1,mx2=w.mx2,mx2cap=w.mx2cap,base=w.base;if(mx1==NEG||o.ww&&!d.s1[255])return NEG;
 I upper=base+(o.ww?4*mx1+v1[255]:5*mx1);for(auto [i,j]:o.edges){bool cap=false;for(auto [k,b]:o.adj[i])if(k==j)cap=b;I m=cap?mx2cap:mx2;if(m==NEG)return NEG;upper+=m;}if(upper<0&&!force_exact)return upper;
 array<bool,5>seen{};function<W(int,int)>dfs=[&](int i,int par){seen[i]=true;W v;for(int m=0;m<N;m++)v[m]=(d.s1[m]&&((m==255)==bool(o.ww>>i&1)))?v1[m]:NEG;for(auto [j,cap]:o.adj[i])if(j!=par){W w=message(dfs(j,i),v2,d,cap);for(int m=0;m<N;m++)if(v[m]==NEG||w[m]==NEG)v[m]=NEG;else v[m]+=w[m];}return v;};I ans=base;for(int i=0;i<5;i++)if(!seen[i]){W v=dfs(i,-1);I a=*max_element(v.begin(),v.end());if(a==NEG)return NEG;ans+=a;}assert(ans<=upper);return ans;}
vector<V>rays;long long profiles=0,invalid=0,closed[6]={},emptycnt[6]={},open[6]={};I gap[6];long long tested=0;int shard=0,shards=1;ofstream out;bool output_open=false;
void check(array<int,10>B){long long id=profiles++;if(id%shards!=shard)return;tested++;Core d;if(!build(B,d)){invalid++;return;}bool ok[6]={};int left=6;for(auto&ray:pre){Weights w=weights(d,ray);for(int k=0;k<6;k++)if(!ok[k]){I z=support(d,os[k],w);if(z<0){closed[k]++;if(z==NEG)emptycnt[k]++;else gap[k]=min(gap[k],-z);ok[k]=true;left--;}}if(!left)break;}for(int k=0;k<6;k++)if(!ok[k]){open[k]++;if(output_open){out<<k;for(int m:B)out<<' '<<m;out<<'\n';}}}
void ferrers(int j,int last,array<int,10>&B){if(j==10){check(B);return;}for(int k=last;k<8;k++){B[j]=(1<<k)-1;ferrers(j+1,k,B);}}
void twins(int t){int mult[8]={},h[256]={};vector<array<int,8>>perms;array<int,8>p{};iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+t));int m=1<<t;
 function<void()>emit=[&](){int col[8]={},row=0;for(int s=0;s<m;s++)for(int j=0;j<h[s];j++){for(int k=0;k<t;k++)if(s>>k&1)col[k]|=1<<row;row++;}assert(row==8);for(int i=0;i<t;i++){if(col[i]==255)return;for(int j=0;j<i;j++)if(col[i]==col[j])return;}
 for(auto&p:perms){bool ok=true,identity=true;for(int i=0;i<t;i++){if(mult[i]!=mult[p[i]]){ok=false;break;}if(p[i]!=i)identity=false;}if(!ok||identity)continue;for(int s=0;s<m;s++){int z=0;for(int i=0;i<t;i++)if(s>>i&1)z|=1<<p[i];if(h[z]<h[s])return;if(h[z]>h[s])break;}}
 array<int,10>B{};int j=0;for(int i=0;i<t;i++)for(int k=0;k<mult[i];k++)B[j++]=col[i];assert(j==10);check(B);};
 function<void(int,int)>hist=[&](int s,int left){if(s==m-1){h[s]=left;emit();return;}for(int n=0;n<=left;n++){h[s]=n;hist(s+1,left-n);}};
 function<void(int,int,int)>mul=[&](int i,int left,int minm){if(i==t){if(!left)hist(0,8);return;}for(int j=minm;j<=left/(t-i);j++){mult[i]=j;mul(i+1,left-j,j);}};mul(0,10,1);}
void rowtwins(int t){int mult[8]={},h[256]={};vector<array<int,8>>perms;array<int,8>p{};iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+t));int m=(1<<t)-1;
 function<void()>emit=[&](){for(int i=0;i<t;i++)for(int j=0;j<i;j++){bool diff=false;for(int s=0;s<m;s++)if(h[s]&&((s>>i&1)!=(s>>j&1))){diff=true;break;}if(!diff)return;}
 for(auto&p:perms){bool ok=true,identity=true;for(int i=0;i<t;i++){if(mult[i]!=mult[p[i]]){ok=false;break;}if(p[i]!=i)identity=false;}if(!ok||identity)continue;for(int s=0;s<m;s++){int z=0;for(int i=0;i<t;i++)if(s>>i&1)z|=1<<p[i];if(h[z]<h[s])return;if(h[z]>h[s])break;}}
 array<int,10>B{};int j=0;for(int s=0;s<m;s++){int mask=0,pos=0;for(int i=0;i<t;i++){if(s>>i&1)mask|=((1<<mult[i])-1)<<pos;pos+=mult[i];}for(int k=0;k<h[s];k++)B[j++]=mask;}assert(j==10);check(B);};
 function<void(int,int)>hist=[&](int s,int left){if(s==m-1){h[s]=left;emit();return;}for(int n=0;n<=left;n++){h[s]=n;hist(s+1,left-n);}};
 function<void(int,int,int)>mul=[&](int i,int left,int minm){if(i==t){if(!left)hist(0,10);return;}for(int j=minm;j<=left/(t-i);j++){mult[i]=j;mul(i+1,left-j,j);}};mul(0,8,1);}
void nearferrers(){array<int,10>B;function<void(int,int)>rec=[&](int j,int last){if(j==9){vector<pair<int,int>>blocks;int p=0;for(int i=0;i<9;i++){int d=pc[B[i]];if(d>p){blocks.push_back({p,d-p});p=d;}}if(p<8)blocks.push_back({p,8-p});function<void(int,int)>extra=[&](int i,int mask){if(i==(int)blocks.size()){if(mask==255)return;bool incomparable=false;for(int j=0;j<9;j++)if((mask&B[j])!=mask&&(mask&B[j])!=B[j])incomparable=true;if(incomparable){B[9]=mask;check(B);}return;}auto [start,n]=blocks[i];for(int c=0;c<=n;c++)extra(i+1,mask|(((1<<c)-1)<<start));};extra(0,0);return;}for(int d=last;d<8;d++){B[j]=(1<<d)-1;rec(j+1,d);}};rec(0,0);}
int main(int argc,char**argv){if(argc<3){cerr<<"usage core_forest rays.txt ferrers|twins|rowtwins|near [t] [shard] [shards] [open.txt]\n";return 2;}ifstream f(argv[1]);V v;while(f>>v[0]>>v[1]>>v[2]>>v[3])rays.push_back(v);assert(!rays.empty());for(auto&ell:rays)for(I x:ell)assert(-1000000<=x&&x<=1000000);for(int i=0;i<8;i++)pow3[i]=(i?3*pow3[i-1]:1);for(int m=0;m<N;m++){pc[m]=__builtin_popcount((unsigned)m);for(int i=0;i<8;i++)if(m>>i&1)tc[m]+=pow3[i];}r[0][0]={1,0,0,0};for(int a=1;a<=8;a++)r[a][0]=x(r[a-1][0]);for(int a=0;a<=8;a++)for(int b=1;b<=10;b++)r[a][b]=r[a][b-1]+x(r[a][b-1]);for(auto&ell:rays){Ray e;for(int a=0;a<=8;a++)for(int b=0;b<=10;b++){e.w0[a][b]=dot(r[a][b],ell);e.w1[a][b]=dot(x(r[a][b]),ell);e.w2[a][b]=dot(x(x(r[a][b])),ell);}pre.push_back(e);}for(int c=0;c<6561;c++){int cc=c;for(int i=0;i<8;i++){if(cc%3==2){freeDigit[c]=pow3[i];break;}cc/=3;}}os=shapes();fill(gap,gap+6,numeric_limits<I>::max());string mode=argv[2];int t=0,arg=3;if(mode=="twins"||mode=="rowtwins")t=stoi(argv[arg++]);if(argc>arg)shard=stoi(argv[arg++]);if(argc>arg)shards=stoi(argv[arg++]);assert(0<=shard&&shard<shards);if(argc>arg){out.open(argv[arg]);assert(out);output_open=true;}auto st=chrono::steady_clock::now();if(mode=="ferrers"){array<int,10>B;ferrers(0,0,B);}else if(mode=="twins"&&1<=t&&t<=5)twins(t);else if(mode=="rowtwins"&&1<=t&&t<=4)rowtwins(t);else if(mode=="near")nearferrers();else return 2;cout<<"MODE "<<mode<<" t "<<t<<" shard "<<shard<<'/'<<shards<<" total "<<profiles<<" tested "<<tested<<" invalid "<<invalid<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<'\n';long long nopen=0;for(int k=0;k<6;k++){cout<<"CASE "<<k<<" closed "<<closed[k]<<" empty "<<emptycnt[k]<<" open "<<open[k]<<" gap "<<gap[k]<<'\n';assert(closed[k]+open[k]==tested-invalid);nopen+=open[k];}cout<<(nopen?"OPEN":"PASS")<<' '<<nopen<<endl;return nopen?1:0;}
