#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using H=array<int,6>;using U=uint64_t;using Bits=vector<U>;using Opt=array<Bits,6>;
const int INF=100000000;
int ov(const H&a,const H&b){int z=0;for(int j=0;j<6;j++)z+=min(a[j],b[j]);return z;}
int bin(int x){return x*(x-1)/2;}
int cost(const H&h){int c=0;for(int x:h)c+=bin(x);return c;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void mixed(int z,int k,int left,H&h,vector<H>&out){if(k==6){if(left==0)out.push_back(h);return;}if(k==z){mixed(z,k+1,left,h,out);return;}for(int i=0;i<=min(3,left);i++){h[k]=i;mixed(z,k+1,left-i,h,out);}}
static void clear(Bits&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
static void put(Bits&p,int i){p[i>>6]|=1ULL<<(i&63);}
static bool has(const Bits&p,int i){return (p[i>>6]>>(i&63))&1;}
static bool nonempty(const Bits&p){for(U x:p)if(x)return true;return false;}
static bool meet(const Bits&a,const Bits&b){for(size_t w=0;w<a.size();w++)if(a[w]&b[w])return true;return false;}
static void intersect(Bits&a,const Bits&b){for(size_t w=0;w<a.size();w++)a[w]&=b[w];}
static vector<int> elems(const Bits&b){vector<int>a;for(int w=0;w<(int)b.size();w++){U x=b[w];while(x){int i=64*w+__builtin_ctzll(x);x&=x-1;a.push_back(i);}}return a;}
struct Solver{
 H e,h;int n,L,cap,baseM;uint64_t limit,nodes=0,leafs=0,optprune=0,rankprune=0;bool cutoff=false;
 vector<H> v,other;vector<Bits> adj;vector<int> zeros,path,sol;
 array<vector<H>,6> pat;array<vector<int>,6> pc;array<array<vector<Bits>,6>,6> compat;Opt allopts;
 vector<Opt> mask;int pen[6][13][20]={},upper[6][13]={},lower[6][13]={};
 unordered_map<U,int> mem[6];
 Solver(H e_,const vector<H>&all,uint64_t l):e(e_),limit(l){
  cap=e[0]>=6?347:350;baseM=0;for(int z=0;z<6;z++){h[z]=13-e[z];H q{};q[z]=h[z];mixed(z,0,e[z],q,pat[z]);allopts[z]=Bits((pat[z].size()+63)/64);for(int i=0;i<(int)pat[z].size();i++){put(allopts[z],i);pc[z].push_back(cost(pat[z][i]));}baseM+=bin(h[z])+max(0,e[z]-5);}
  for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(b!=c){compat[b][c].resize(pat[b].size(),Bits(allopts[c].size()));for(int i=0;i<(int)pat[b].size();i++)for(int j=0;j<(int)pat[c].size();j++)if(ov(pat[b][i],pat[c][j])<=3)put(compat[b][c][i],j);}
  for(int z=0;z<6;z++)for(int r=0;r<13;r++){
   vector<int>w;int base=0;auto add=[&](int a,int b){base+=a;w.push_back(b-a);};
   for(int b=0;b<6;b++){int lo=b==z?h[z]:0,hi=b==z?h[z]:min(3,e[b]);if(hi>0)add(max(0,2*(lo-r)),max(0,2*(r-hi)));}
   int d=2*(r-2);add(max(0,-d),max(0,d));for(int s=0;s<13;s++)if(r!=s){int a=r+s-7;add(max(0,-a),max(0,a));}
   sort(w.begin(),w.end());pen[z][r][0]=base;for(int j=1;j<20;j++)pen[z][r][j]=j>(int)w.size()?INF:pen[z][r][j-1]+w[j-1];
   int u=w.size();if(z==0)u=min(u,e[0]>=6?5:e[0]==5?7:9);else if(h[z]>=10)u=min(u,9);if(r>0){int k=r+1,den=bin(k),s=0;for(int j=0;j<6;j++)if(j!=z)s+=bin(max(0,k-e[j]));u=min(u,9-(s+den-1)/den);}upper[z][r]=u;lower[z][r]=r<h[z];
  }
  for(const H&x:all){bool ok=true;for(int z=0;z<6;z++)if((e[z]==0&&x[z]==0)||x[z]>upper[z][0]||(z>0&&min(6,x[0])+min(h[z],x[z])>9))ok=false;if(!ok)continue;
   Opt op=options(x);for(int b=0;b<6;b++)if(!nonempty(op[b]))ok=false;if(!ok)continue;
   if(x[0]>0){v.push_back(x);mask.push_back(move(op));}else other.push_back(x);
  }
  n=v.size();L=(n+63)/64;vector<Bits> old(n,Bits(L));vector<int> deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){int o=ov(v[i],v[j]);if(o>=1&&o<=9){put(old[i],j);put(old[j],i);deg[i]++;deg[j]++;}}
  vector<int> ord(n),inv(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(deg[i]!=deg[j])return deg[i]>deg[j];return i<j;});for(int i=0;i<n;i++)inv[ord[i]]=i;
  vector<H> reordered(n);vector<Opt> masks(n);adj.assign(n,Bits(L));zeros.resize(n);for(int i=0;i<n;i++){reordered[i]=v[ord[i]];masks[i]=move(mask[ord[i]]);for(int z=1;z<6;z++)zeros[i]+=reordered[i][z]==0;for(int j:elems(old[ord[i]]))put(adj[i],inv[j]);}v=move(reordered);mask=move(masks);
 }
 Opt options(const H&x)const{Opt op;for(int b=0;b<6;b++){op[b]=Bits(allopts[b].size());for(int j=0;j<(int)pat[b].size();j++){H q=pat[b][j];q[0]+=6;int o=ov(x,q);if(o>=1&&o<=9)put(op[b],j);}}return op;}
 int arc(Opt&op)const{
  bool changed=true;while(changed){changed=false;for(int b=0;b<6;b++){for(int i:elems(op[b])){bool ok=true;for(int c=0;c<6;c++)if(c!=b&&!meet(compat[b][c][i],op[c])){ok=false;break;}if(!ok){clear(op[b],i);changed=true;}}if(!nonempty(op[b]))return INF;}}
  int m=0;for(int b=0;b<6;b++){int x=INF;for(int i:elems(op[b]))x=min(x,pc[b][i]);m+=x;}return m;
 }
 bool color(const Bits&p,vector<int>&vs,vector<int>&bound,int target,const H&budget){
  auto rem=p;int base=0,minima[6]={},positive[6]={};while(nonempty(rem)){auto avail=rem;++base;int minz=5,m=0;for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);vs.push_back(i);bound.push_back(base);minz=min(minz,zeros[i]);for(int z=1;z<6;z++)if(v[i][z]>0)m|=1<<z;clear(rem,i);clear(avail,i);for(int j=w;j<L;j++)avail[j]&=~adj[i][j];}minima[minz]++;for(int z=1;z<6;z++)positive[z]+=(m>>z)&1;}
  if(base<target)return false;for(int z=1;z<6;z++)if(target-positive[z]>budget[z])return false;int minsum=0,left=target;for(int j=0;j<=5&&left;j++){int t=min(left,minima[j]);minsum+=j*t;left-=t;}return minsum<=accumulate(budget.begin()+1,budget.end(),0);
 }
 // A sorted selected multiset must be a subsequence of the global rank list.
 // Cost is the exact minimum relaxed regret, no total-mass condition yet.
 int rankmin(int z,vector<int> a){sort(a.rbegin(),a.rend());U key=1;for(int x:a)key=key*20+x;auto it=mem[z].find(key);if(it!=mem[z].end())return it->second;
  int k=a.size(),dp[14][20],nd[14][20];for(int j=0;j<14;j++)fill(dp[j],dp[j]+20,INF);dp[0][19]=0;
  for(int r=0;r<13;r++){for(int j=0;j<=k;j++)fill(nd[j],nd[j]+20,INF);for(int j=0;j<=min(r,k);j++){int best=INF;for(int x=19;x>=0;x--){best=min(best,dp[j][x]);if(best==INF||x<lower[z][r]||x>upper[z][r])continue;int val=best+pen[z][r][x];nd[j][x]=min(nd[j][x],val);if(j<k&&a[j]==x)nd[j+1][x]=min(nd[j+1][x],val);}}for(int j=0;j<=k;j++)copy(nd[j],nd[j]+20,dp[j]);}
  int res=*min_element(dp[k],dp[k]+20);if(mem[z].size()<1000000)mem[z][key]=res;return res;
 }
 bool ranks(const vector<H>&a,int M){int s=0;for(int z=0;z<6;z++){vector<int>b;for(auto&x:a)b.push_back(x[z]);int d=rankmin(z,move(b));if(d>=INF)return false;s+=d;if(s>2*(352-M))return false;}return true;}
 bool ranks_path(int M){vector<H>a;for(int i:path)a.push_back(v[i]);return ranks(a,M);}
 // Exact extension search restricted by the already selected highest-star rows.
 bool extend(vector<H>&a,vector<pair<H,Opt>>& cand,int target,H rem,Opt op,int M){
  if(!target){if(!ranks(a,M)){rankprune++;return false;}return true;}
  if(limit&&nodes>=limit){cutoff=true;return true;}nodes++;
  if((int)cand.size()<target)return false;
  for(int z=0;z<6;z++){int c=0;for(auto&x:cand)c+=x.first[z]>0;if(target-c>rem[z])return false;}
  if(!ranks(a,M)){rankprune++;return false;}
  for(int i=(int)cand.size()-1;i>=target-1;i--){auto &x=cand[i];H rr=rem;bool ok=true;for(int z=0;z<6;z++){rr[z]-=x.first[z]==0;if(rr[z]<0)ok=false;}if(!ok)continue;Opt o=op;for(int b=0;b<6;b++)intersect(o[b],x.second[b]);int mm=arc(o);if(mm>cap){optprune++;continue;}vector<pair<H,Opt>> q;for(int j=0;j<i;j++){int ovv=ov(x.first,cand[j].first);if(ovv<1||ovv>9)continue;bool good=true;for(int b=0;b<6;b++)if(!meet(o[b],cand[j].second[b])){good=false;break;}if(good)q.push_back(cand[j]);}a.push_back(x.first);if(extend(a,q,target-1,rr,o,mm))return true;a.pop_back();}
  return false;
 }
 bool full_extension(Opt op,int M,H rem){
  leafs++;vector<H>a;int least=19;for(int i:path){a.push_back(v[i]);least=min(least,v[i][0]);}rem[0]=e[0]; // selected h0 rows are positive
  if(!ranks(a,M)){rankprune++;return false;}
  vector<pair<H,Opt>> cand;
  auto test=[&](const H&x,const Opt*cached){if(x[0]>least)return;for(const H&y:a){int o=ov(x,y);if(o<1||o>9)return;}for(int z=0;z<6;z++)if(x[z]==0&&rem[z]==0)return;Opt o=cached?*cached:options(x);for(int b=0;b<6;b++)if(!meet(op[b],o[b]))return;cand.push_back({x,move(o)});};
  for(int i=0;i<n;i++)test(v[i],&mask[i]);for(const H&x:other)test(x,nullptr);
  return extend(a,cand,13-path.size(),rem,op,M);
 }
 bool dfs(Bits p,int target,H rem,Opt op,int M){
  if(target<=0){if(full_extension(move(op),M,rem)){sol=path;return true;}return false;}if(limit&&nodes>=limit){cutoff=true;return true;}nodes++;
  int total=accumulate(rem.begin()+1,rem.end(),0),nz[6]={},totaln=0;
  for(int i:elems(p)){bool ok=true;for(int z=1;z<6;z++)if(v[i][z]==0&&rem[z]==0)ok=false;for(int b=0;b<6;b++)if(!meet(op[b],mask[i][b]))ok=false;if(!ok){clear(p,i);continue;}nz[zeros[i]]++;totaln++;}
  if(totaln<target)return false;int minzero=0,left=target;for(int j=0;j<=5&&left;j++){int t=min(left,nz[j]);minzero+=j*t;left-=t;}if(minzero>total)return false;
  if(path.size()>=2&&!ranks_path(M)){rankprune++;return false;}
  vector<int>vs,bound;if(!color(p,vs,bound,target,rem))return false;
  for(int k=(int)vs.size()-1;k>=0;k--){if(bound[k]<target)return false;int i=vs[k];clear(p,i);auto q=p;intersect(q,adj[i]);H rr=rem;for(int z=1;z<6;z++)if(v[i][z]==0)rr[z]--;Opt o=op;for(int b=0;b<6;b++)intersect(o[b],mask[i][b]);int mm=arc(o);if(mm>cap){optprune++;continue;}path.push_back(i);if(dfs(move(q),target-1,rr,move(o),mm))return true;path.pop_back();}return false;
 }
 int run(){int M=arc(allopts);if(M>cap)return 0;for(int i=0;i<n;i++){bool anchor=true;for(int z=2;z<6;z++)if(e[z]==e[z-1]&&v[i][z]<v[i][z-1])anchor=false;if(!anchor)continue;H r=e;for(int z=1;z<6;z++)if(v[i][z]==0)r[z]--;if(*min_element(r.begin()+1,r.end())<0)continue;auto p=adj[i];for(int j=0;j<n;j++)if(v[j][0]>v[i][0])clear(p,j);Opt op=allopts;for(int b=0;b<6;b++)intersect(op[b],mask[i][b]);int mm=arc(op);if(mm>cap){optprune++;continue;}path={i};if(dfs(move(p),h[0]-1,r,move(op),mm))return cutoff?2:1;}return 0;}
};
int main(int argc,char**argv){int E=argc>1?atoi(argv[1]):14;uint64_t limit=argc>2?stoull(argv[2]):300000;set<H> selected;if(argc>3){ifstream in(argv[3]);if(!in)return 3;H q;while(in>>q[0]>>q[1]>>q[2]>>q[3]>>q[4]>>q[5])selected.insert(q);}vector<H> all;H q{};comps(0,19,q,all);int counts[4]={};uint64_t nodes=0,leafs=0,opt=0,rank=0;
 for(int a=0;a<=9;a++)for(int b=a;b<=9;b++)for(int c=b;c<=9;c++)for(int d=c;d<=9;d++)for(int f=d;f<=9;f++){int e0=E-a-b-c-d-f;if(e0<0||e0>9)continue;H e={e0,a,b,c,d,f},h;if(argc>3&&!selected.count(e))continue;int M=0,cap=e0>=6?347:350;for(int z=0;z<6;z++){h[z]=13-e[z];M+=bin(h[z])+max(0,e[z]-5);}if(M>cap)continue;if((h[0]>=8&&h[5]>=9)||(h[0]>=10&&h[5]==8&&h[4]>=9)){counts[3]++;continue;}Solver s(e,all,limit);int stat=s.run();counts[stat]++;nodes+=s.nodes;leafs+=s.leafs;opt+=s.optprune;rank+=s.rankprune;cout<<E;for(int x:e)cout<<' '<<x;cout<<" M="<<M<<" n="<<s.n<<" status="<<stat<<" nodes="<<s.nodes<<" leaves="<<s.leafs<<" opt="<<s.optprune<<" rank="<<s.rankprune<<endl;}
 cout<<"TOTAL excluded="<<counts[0]<<" relaxed="<<counts[1]<<" cutoff="<<counts[2]<<" known="<<counts[3]<<" nodes="<<nodes<<" leaves="<<leafs<<" opt="<<opt<<" rank="<<rank<<endl;}
