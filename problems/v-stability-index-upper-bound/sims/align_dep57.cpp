// Exact dependent-alignment filter for arbitrary small E, with prime-line buckets.
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cstdint>
#include <limits>
#include <unordered_map>
using namespace std;
constexpr int MAXN=32;
using R=array<int,MAXN>;using I=uint64_t;
int mod(int x,int p){int z=x%p;return z<0?z+p:z;}
struct Scan {
 int n,d,E,p,NP; vector<I> powd; vector<int> powp;
 vector<pair<int,int>> pairs, rows;
 vector<vector<R>> z;
 vector<vector<vector<int>>> buckets;
 vector<int> a0codes;
 struct Cache{bool built=false;vector<vector<vector<I>>> tests;};
 vector<Cache> dirs;
 vector<I> hashkey;vector<int> hashstamp;int stamp=0,mask;
 uint64_t count=0,dependent=0,pruned=0,aligned=0;
 Scan(int n,int d,int E,int p):n(n),d(d),E(E),p(p){powd={1};powp={1};for(int i=1;i<=n;i++){if(powd.back()>numeric_limits<I>::max()/d||powp.back()>10000000/p)abort();powd.push_back(powd.back()*d);powp.push_back(powp.back()*p);}NP=powp[n];dirs.resize(NP);
  z.resize(n);buckets.resize(n,vector<vector<int>>(NP));
  for(int i=0;i<n;i++){R w{};w[i]=-1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k){buckets[i][codep(w)].push_back(z[i].size());z[i].push_back(w);}return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){w[j]=t;self(self,j+1,k-t);}w[j]=0;};dfs(dfs,0,E);}
  for(auto&w:z[0])a0codes.push_back(codep(w));
  for(int a=0;a<d;a++)for(int b=0;b<d;b++)if(a||b)pairs.push_back({a,b});
  int H=1;while(H<4*d*d)H*=2;hashkey.resize(H);hashstamp.resize(H);mask=H-1;
 }
 int codep(const R&r){int ans=0;for(int j=0;j<n;j++)ans+=mod(r[j],p)*powp[j];return ans;}
 I diffcode(const R&a,const R&b){I ans=0;for(int j=0;j<n;j++)ans+=I(mod(b[j]-a[j],d))*powd[j];return ans;}
 int hash(I x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;return x&mask;}
 void put(I x){int i=hash(x);while(hashstamp[i]==stamp&&hashkey[i]!=x)i=(i+1)&mask;hashstamp[i]=stamp;hashkey[i]=x;}
 bool has(I x){int i=hash(x);while(hashstamp[i]==stamp){if(hashkey[i]==x)return true;i=(i+1)&mask;}return false;}
 // Actual direction modulo p (zero allowed) or -1 if no common order-p subgroup.
 int direction(const R&u,const R&v,int gu,int gv){if((d/gu)%p||(d/gv)%p)return -1;int i=0;while(i<n&&mod(u[i]/gu,p)==0)i++;if(i==n)abort();int x=mod(u[i]/gu,p),y=mod(v[i]/gv,p);if(!y)return -1;
   for(int j=0;j<n;j++)if(mod(x*(v[j]/gv)-y*(u[j]/gu),p))return -1;
   if(gu%p==0&&gv%p==0)return 0;
   int inv=1;while(inv*x%p!=1)inv++;R b{};for(int j=0;j<n;j++)b[j]=mod(inv*(u[j]/gu),p);return codep(b);
 }
 void build(int dir){Cache &C=dirs[dir];if(C.built)return;C.built=true;R b{};for(int j=0;j<n;j++)b[j]=dir/powp[j]%p;
  for(int t=0;t<(int)z[0].size();t++){
   auto&a=z[0][t];vector<int> labels;for(int l=0;l<(dir?p:1);l++){R c{};for(int j=0;j<n;j++)c[j]=mod(a[j]+l*b[j],p);labels.push_back(codep(c));}
   bool ok=true;for(int i=1;i<n;i++){bool yes=false;for(int v:labels)if(!buckets[i][v].empty()){yes=true;break;}if(!yes){ok=false;break;}}
   if(!ok)continue;vector<vector<I>> tests;for(int i=1;i<n;i++){vector<I> ds;for(int v:labels)for(int j:buckets[i][v])ds.push_back(diffcode(a,z[i][j]));sort(ds.begin(),ds.end());ds.erase(unique(ds.begin(),ds.end()),ds.end());tests.push_back(move(ds));}sort(tests.begin(),tests.end(),[](auto&a,auto&b){return a.size()<b.size();});C.tests.push_back(move(tests));
  }
 }
 bool align(const R&u,const R&v,int Lu,int Lv,int dir){build(dir);auto&tests=dirs[dir].tests;if(tests.empty()){pruned++;return false;}stamp++;R b{};for(int s=0;s<Lu;s++){R c=b;for(int t=0;t<Lv;t++){I id=0;for(int j=0;j<n;j++)id+=I(c[j])*powd[j];put(id);for(int j=0;j<n;j++){c[j]+=v[j];if(c[j]>=d)c[j]-=d;}}for(int j=0;j<n;j++){b[j]+=u[j];if(b[j]>=d)b[j]-=d;}}
  for(auto&a:tests){bool pass=true;for(auto&ds:a){bool ok=false;for(I x:ds)if(has(x)){ok=true;break;}if(!ok){pass=false;break;}}if(pass)return true;}return false;
 }
 void leaf(){R u{},v{};vector<pair<int,int>> rev;int gu=d,gv=d;for(int i=0;i<n;i++){auto[a,b]=rows[i];u[i]=a;v[i]=b;gu=gcd(gu,a);gv=gcd(gv,b);rev.push_back({b,a});}if(u==v)return;sort(rev.begin(),rev.end());if(rows>rev)return;count++;
 int dir=direction(u,v,gu,gv);if(dir<0)return;dependent++;
 if(align(u,v,d/gu,d/gv,dir)){aligned++;cout<<n<<" "<<d;for(int j=0;j<n;j++)cout<<" "<<u[j];for(int j=0;j<n;j++)cout<<" "<<v[j];cout<<"\n";}}
 void walk(int k,int a,int b,int start){if(k==0){if(!a&&!b)leaf();return;}if(a+b<k)return;if(k==1){if(a>=d||b>=d||!(a||b))return;pair<int,int> q={a,b};if(start<(int)pairs.size()&&q>=pairs[start]){rows.push_back(q);leaf();rows.pop_back();}return;}
 for(int l=start;l<(int)pairs.size();l++){auto[x,y]=pairs[l];if(x>a)break;if(y>b||a+b-x-y<k-1)continue;rows.push_back({x,y});walk(k-1,a-x,b-y,l);rows.pop_back();}}
 void run(){walk(n,d,d,0);cerr<<"n="<<n<<" d="<<d<<" E="<<E<<" p="<<p<<" ideals="<<count<<" dep="<<dependent<<" modp_excluded="<<pruned<<" aligned="<<aligned<<"\n"<<flush;}
};
int main(int argc,char**argv){if(argc!=5)return 2;Scan(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),atoi(argv[4])).run();}
