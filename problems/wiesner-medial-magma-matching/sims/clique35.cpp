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
static int pop(const Bits&b){int s=0;for(U x:b)s+=__builtin_popcountll(x);return s;}
struct Class{vector<int> v;H lo,hi;int d=INF,minzeros=6;};
struct Solver{
 H e,h;int n,L,cap,pivot;uint64_t limit,nodes=0,rankprune=0,classprune=0,optprune=0,pairprune=0,quota=0,leaves=0;bool cutoff=false;
 vector<H> v;vector<Bits> adj,cheap;vector<int> supports,path,sol;
 array<vector<H>,6> pat;array<vector<int>,6> pc;array<array<vector<Bits>,6>,6> compat;Opt allopts;
 array<vector<array<int,64>>,6> subset;vector<Opt> mask;
 int pen[6][13][20]={},upper[6][13]={},lower[6][13]={},nc[6][20]={};
 static constexpr int K=17;
 const int lambda[K]={0,-3,-2,-1,1,2,-6,-8,-10,-12,-16,-20,-24,-4,-8,4,8};
 const int tau[K]={0,0,0,0,0,0,2,2,2,2,4,4,4,1,1,0,0};
 vector<int> interval; // z,r,l,u,d
 int &ic(int z,int r,int l,int u,int d){return interval[((((z*13+r)*20+l)*20+u)*K+d)];}
 Solver(H e_,const vector<H>&all,uint64_t l):e(e_),limit(l){
  cap=e[0]>=6?347:350;pivot=int(min_element(e.begin(),e.end())-e.begin());
  for(int z=0;z<6;z++){
   h[z]=13-e[z];H q{};q[z]=h[z];mixed(z,0,e[z],q,pat[z]);allopts[z]=Bits((pat[z].size()+63)/64);
   for(int i=0;i<(int)pat[z].size();i++){put(allopts[z],i);pc[z].push_back(cost(pat[z][i]));subset[z].push_back({});for(int u=1;u<64;u++)for(int a=0;a<6;a++)if(u>>a&1)subset[z][i][u]+=pat[z][i][a];}
  }
  for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(b!=c){compat[b][c].resize(pat[b].size(),Bits(allopts[c].size()));for(int i=0;i<(int)pat[b].size();i++)for(int j=0;j<(int)pat[c].size();j++)if(ov(pat[b][i],pat[c][j])<=3)put(compat[b][c][i],j);}
  interval.assign(6*13*20*20*K,INF);
  for(int z=0;z<6;z++)for(int r=0;r<13;r++){
   vector<int>w;int base=0;auto add=[&](int a,int b){base+=a;w.push_back(b-a);};
   for(int b=0;b<6;b++){int lo=b==z?h[z]:0,hi=b==z?h[z]:min(3,e[b]);if(hi>0)add(max(0,2*(lo-r)),max(0,2*(r-hi)));}
   int d=2*(r-2);add(max(0,-d),max(0,d));for(int s=0;s<13;s++)if(r!=s){int a=r+s-7;add(max(0,-a),max(0,a));}
   sort(w.begin(),w.end());pen[z][r][0]=base;for(int j=1;j<20;j++)pen[z][r][j]=j>(int)w.size()?INF:pen[z][r][j-1]+w[j-1];
   int u=w.size();if(z==0)u=min(u,e[0]>=6?5:e[0]==5?7:9);else if(h[z]>=10)u=min(u,9);if(r>0){int k=r+1,den=bin(k),s=0;for(int j=0;j<6;j++)if(j!=z)s+=bin(max(0,k-e[j]));u=min(u,9-(s+den-1)/den);if(z==0)u=min(u,5);}upper[z][r]=u;lower[z][r]=r<h[z];
   for(int l=0;l<=19;l++)for(int k=0;k<K;k++){int best=INF;for(int t=l;t<20;t++){if(t>=lower[z][r]&&t<=upper[z][r])best=min(best,pen[z][r][t]+(lambda[k]+tau[k]*r)*t);ic(z,r,l,t,k)=best;}}
  }
  for(int z=0;z<6;z++)for(int x=1;x<20;x++){for(int r=0;r<13;r++)nc[z][x]+=upper[z][r]>=x;}
  for(const H&x:all){bool ok=true;for(int z=0;z<6;z++)if((e[z]==0&&x[z]==0)||x[z]>upper[z][0]||(z>0&&min(6,x[0])+min(h[z],x[z])>9))ok=false;if(!ok)continue;
   Opt op=options(x);for(int b=0;b<6;b++)if(!nonempty(op[b]))ok=false;if(!ok)continue;v.push_back(x);mask.push_back(move(op));
  }
  n=v.size();L=(n+63)/64;vector<Bits> old(n,Bits(L));vector<int> deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){
   bool ok=true;for(int z=0;z<6;z++){if(e[z]<=1&&v[i][z]==0&&v[j][z]==0)ok=false;int x=min(v[i][z],v[j][z]);if(x>0&&nc[z][x]<2)ok=false;}if(!ok)continue;
   int o=ov(v[i],v[j]);if(o>=1&&o<=9){put(old[i],j);put(old[j],i);deg[i]++;deg[j]++;}}
  vector<int> ord(n),inv(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(deg[i]!=deg[j])return deg[i]>deg[j];return i<j;});for(int i=0;i<n;i++)inv[ord[i]]=i;
  vector<H> reordered(n);vector<Opt> masks(n);adj.assign(n,Bits(L));cheap.assign(n,Bits(L));supports.resize(n);
  for(int i=0;i<n;i++){reordered[i]=v[ord[i]];masks[i]=move(mask[ord[i]]);for(int z=0;z<6;z++)if(reordered[i][z])supports[i]|=1<<z;for(int j:elems(old[ord[i]])){put(adj[i],inv[j]);if(ov(v[ord[i]],v[j])==9)put(cheap[i],inv[j]);}}v=move(reordered);mask=move(masks);
 }
 Opt options(const H&x)const{Opt op;for(int b=0;b<6;b++){op[b]=Bits(allopts[b].size());for(int j=0;j<(int)pat[b].size();j++){H q=pat[b][j];q[0]+=6;int o=ov(x,q);if(o>=1&&o<=9)put(op[b],j);}}return op;}
 int arc(Opt&op)const{
  // Ordinary arc consistency plus selected-row Hall inequalities.
  int cnt[64]={};for(int i:path)cnt[supports[i]]++;for(int z=0;z<6;z++)for(int u=0;u<64;u++)if(u>>z&1)cnt[u]+=cnt[u^(1<<z)];
  vector<int> us;for(int u=1;u<63;u++)if(cnt[u])us.push_back(u);
  for(int b=0;b<6;b++)for(int i:elems(op[b])){bool ok=true;for(int u:us)if(subset[b][i][u]<cnt[u]){ok=false;break;}if(!ok)clear(op[b],i);}
  bool changed=true;while(changed){changed=false;for(int b=0;b<6;b++){for(int i:elems(op[b])){bool ok=true;for(int c=0;c<6;c++)if(c!=b&&!meet(compat[b][c][i],op[c])){ok=false;break;}if(!ok){clear(op[b],i);changed=true;}}if(!nonempty(op[b]))return INF;}}
  int m=0;for(int b=0;b<6;b++){int x=INF;for(int i:elems(op[b]))x=min(x,pc[b][i]);m+=x;}return m;
 }
 int inc(int i)const{int d=0;for(int j:path)d+=9-ov(v[i],v[j]);return d;}
 vector<Class> color(const Bits&q,const vector<int>&d){
  auto rem=q;vector<Class> cc;
  while(nonempty(rem)){auto avail=rem;Class c;c.lo.fill(19);c.hi.fill(0);
   for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);c.v.push_back(i);c.d=min(c.d,d[i]);c.minzeros=min(c.minzeros,6-__builtin_popcount((unsigned)supports[i]));for(int z=0;z<6;z++){c.lo[z]=min(c.lo[z],v[i][z]);c.hi[z]=max(c.hi[z],v[i][z]);}clear(rem,i);clear(avail,i);for(int j=w;j<L;j++)avail[j]&=~adj[i][j];}cc.push_back(move(c));
  }
  return cc;
 }
 int cheapcolor(const Bits&q,int stop){auto rem=q;int c=0;while(nonempty(rem)){if(++c>=stop)return c;auto avail=rem;for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);clear(rem,i);clear(avail,i);for(int j=w;j<L;j++)avail[j]&=~cheap[i][j];}}return c;}
 static int minsum(vector<int>x,int k){if((int)x.size()<k)return INF;if(k==0)return 0;sort(x.begin(),x.end());return accumulate(x.begin(),x.begin()+k,0);}
 int rankbound(int z,const int cnt[20],int k,int low[13],int high[13]){
  vector<int>a,b;for(int i:path){a.push_back(v[i][z]);b.push_back(v[i][z]);}int t=k;for(int x=0;x<20&&t;x++){int u=min(t,cnt[x]);for(int i=0;i<u;i++)a.push_back(x);t-=u;}if(t)return INF;t=k;for(int x=19;x>=0&&t;x--){int u=min(t,cnt[x]);for(int i=0;i<u;i++)b.push_back(x);t-=u;}if(t)return INF;sort(a.rbegin(),a.rend());sort(b.rbegin(),b.rend());for(int r=0;r<13;r++){low[r]=max(a[r],lower[z][r]);high[r]=min(b[r],upper[z][r]);if(low[r]>high[r])return INF;}return 0;
 }
 int rankdp(int z,const int cnt[20],const int lo[13],const int hi[13],int d){
  vector<int>a;for(int i:path)a.push_back(v[i][z]);sort(a.rbegin(),a.rend());int p=a.size(),dp[14][20],nd[14][20];for(int j=0;j<=p;j++)fill(dp[j],dp[j]+20,INF);dp[0][19]=0;
  for(int r=0;r<13;r++){for(int j=0;j<=p;j++)fill(nd[j],nd[j]+20,INF);for(int j=0;j<=min(r,p);j++){int best=INF;for(int x=19;x>=0;x--){best=min(best,dp[j][x]);if(best==INF||x<lo[r]||x>hi[r])continue;int val=best+pen[z][r][x]+(lambda[d]+tau[d]*r)*x;
   if(cnt[x])nd[j][x]=min(nd[j][x],val);if(j<p&&a[j]==x)nd[j+1][x]=min(nd[j+1][x],val);
  }}for(int j=0;j<=p;j++)copy(nd[j],nd[j]+20,dp[j]);}return *min_element(dp[p],dp[p]+20);
 }
 bool ranks(const int counts[6][20],int k,int M,int delta,int qn){
  int lo[6][13],hi[6][13];for(int z=0;z<6;z++)if(rankbound(z,counts[z],k,lo[z],hi[z])>=INF)return false;
  int total[K]={};for(int z=0;z<6;z++)for(int r=0;r<13;r++)for(int d=0;d<K;d++){int u=ic(z,r,lo[z][r],hi[z][r],d);if(u>=INF)return false;total[d]+=u;}
  for(int d=0;d<K;d++)if(total[d]>2*(352-M)+247*lambda[d]+702*tau[d]-(2+tau[d])*delta)return false;
  if(qn<1200||path.size()>=4){for(int d:{0,2,7,10}){int sum=0;for(int z=0;z<6;z++){int a=rankdp(z,counts[z],lo[z],hi[z],d);if(a>=INF)return false;sum+=a;}if(sum>2*(352-M)+247*lambda[d]+702*tau[d]-(2+tau[d])*delta)return false;}}
  return true;
 }
 bool classdfs(const vector<Class>&cc,const vector<vector<int>>&m,int at,int need,int budget,vector<int>&sel){
  if(need==0)return true;if((int)cc.size()-at<need)return false;
  vector<int> vals;for(int i=at;i<(int)cc.size();i++){int x=cc[i].d;for(int j:sel){if(m[i][j]>=INF){x=INF;break;}x+=m[i][j];}vals.push_back(x);}if(minsum(vals,need)>budget)return false;
  for(int i=at;i<=(int)cc.size()-need;i++){int x=vals[i-at];if(x>budget)continue;sel.push_back(i);if(classdfs(cc,m,i+1,need-1,budget-x,sel))return true;sel.pop_back();}return false;
 }
 int pairbound(const vector<Class>&cc,int k,int budget,int qn){
  int w=cc.size();if(k<2||qn>400)return 0;vector<vector<int>> m(w,vector<int>(w,INF));
  for(int i=0;i<w;i++)for(int j=0;j<i;j++){int b=INF;for(int x:cc[i].v){for(int y:cc[j].v)if(has(adj[x],y)){b=min(b,9-ov(v[x],v[y]));if(b==0)break;}if(b==0)break;}m[i][j]=m[j][i]=b;}
  vector<int> vals;for(int i=0;i<w;i++){vector<int>x;for(int j=0;j<w;j++)if(i!=j)x.push_back(m[i][j]);int b=minsum(x,k-1);vals.push_back(min(INF,2*cc[i].d+b));}int bb=minsum(vals,k);if(bb>=INF||bb>2*budget)return INF;
  if(w<=k+5){vector<int>sel;if(!classdfs(cc,m,0,k,budget,sel))return INF;}
  return (bb+1)/2;
 }
 // A subset of vertices is mandatory if avoiding it leaves too few classes
 // capable of supplying a given necessary population. Pick shortest such union.
 vector<int> mandatory(const vector<Class>&cc,int k,int z=-1,int thr=0,bool ge=true){
  if(k<=0)return {};vector<vector<int>> ss;for(auto&c:cc){vector<int>a;for(int i:c.v)if(z<0||(ge?v[i][z]>=thr:v[i][z]<thr))a.push_back(i);if(!a.empty())ss.push_back(move(a));}
  if((int)ss.size()<k)return {};sort(ss.begin(),ss.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<int>out;for(int i=0;i<=(int)ss.size()-k;i++)out.insert(out.end(),ss[i].begin(),ss[i].end());return out;
 }
 bool weighted(const vector<Class>&cc,const Opt&op,int k){
  for(int z=0;z<6;z++){
   vector<int> req;for(int b=0;b<6;b++){int x=19;for(int i:elems(op[b]))x=min(x,pat[b][i][z]);req.push_back(x);}sort(req.rbegin(),req.rend());vector<int> maxv;for(auto&c:cc)maxv.push_back(c.hi[z]);sort(maxv.rbegin(),maxv.rend());int demand=0;
   for(int j=1;j<=6;j++){demand+=req[j-1];int capacity=0;for(int i:path)capacity+=min(j,v[i][z]);for(int i=0;i<k;i++)capacity+=min(j,maxv[i]);if(capacity<demand)return false;}
  }
  return true;
 }
 bool dfs(Bits q,int k,H rem,Opt op,int M,int delta){
  if(!k){leaves++;sol=path;return true;}if(limit&&nodes>=limit){cutoff=true;return true;}nodes++;
  int slack=352-M-delta;if(slack<0){pairprune++;return false;}
  int used[6][20]={};for(int i:path)for(int z=0;z<6;z++)for(int x=1;x<=v[i][z];x++)used[z][x]++;
  int count[6][20]={};vector<int>d(n,INF),cand;
  for(int i:elems(q)){bool ok=true;for(int z=0;z<6;z++){if(v[i][z]==0&&rem[z]==0)ok=false;for(int x=1;x<=v[i][z];x++)if(used[z][x]>=nc[z][x]){ok=false;break;}}if(ok)for(int b=0;b<6;b++)if(!meet(op[b],mask[i][b])){ok=false;break;}
   if(ok){d[i]=inc(i);if(d[i]>slack)ok=false;}if(!ok){clear(q,i);continue;}cand.push_back(i);for(int z=0;z<6;z++)count[z][v[i][z]]++;
  }
  int qn=cand.size();if(qn<k)return false;
  for(int z=0;z<6;z++)if(qn-count[z][0]<k-rem[z]){quota++;return false;}
  auto cc=color(q,d);int w=cc.size();if(w<k){classprune++;return false;}
  vector<int> dm,zm;for(auto&c:cc){dm.push_back(c.d);zm.push_back(c.minzeros);}int dd=minsum(dm,k);if(dd>slack||minsum(zm,k)>accumulate(rem.begin(),rem.end(),0)){classprune++;return false;}
  // Future-future deficit: color the graph consisting only of zero-deficit edges.
  int c0=cheapcolor(q,k);int lb0=0;if(c0<k){int a=k/c0,b=k%c0;lb0=(c0-b)*bin(a)+b*bin(a+1);}int additional=dd+lb0;if(additional>slack){pairprune++;return false;}
  int pb=pairbound(cc,k,slack,qn);if(pb>=INF){pairprune++;return false;}additional=max(additional,pb);
  if(!ranks(count,k,M,delta+additional,qn)){rankprune++;return false;}
  vector<int> branch=mandatory(cc,k);assert(!branch.empty());
  for(int z=0;z<6;z++){
   int positive=0;for(auto&c:cc)positive+=c.hi[z]>0;if(positive<k-rem[z]){quota++;return false;}if(k>rem[z]){auto s=mandatory(cc,k-rem[z],z,1,true);if(!s.empty()&&s.size()<branch.size())branch=move(s);}
   for(int x=1;x<20;x++){int low=0;for(auto&c:cc)low+=c.lo[z]<x;int a=nc[z][x]-used[z][x];if(a<0||low<k-a){quota++;return false;}if(a<k){auto s=mandatory(cc,k-a,z,x,false);if(!s.empty()&&s.size()<branch.size())branch=move(s);}}
  }
  if(!weighted(cc,op,k)){quota++;return false;}
  // Branch over a mandatory union; omit previously tried members only.
  sort(branch.begin(),branch.end(),[&](int i,int j){if(d[i]!=d[j])return d[i]<d[j];return i>j;});
  for(int i:branch){clear(q,i);auto qq=q;intersect(qq,adj[i]);if(pop(qq)<k-1)continue;H r=rem;for(int z=0;z<6;z++)r[z]-=v[i][z]==0;Opt oo=op;for(int b=0;b<6;b++)intersect(oo[b],mask[i][b]);path.push_back(i);int mm=arc(oo);if(mm<=cap){if(dfs(move(qq),k-1,r,move(oo),mm,delta+d[i]))return true;}else optprune++;path.pop_back();}
  return false;
 }
 int run(){int M=arc(allopts);if(M>cap)return 0;for(int i=0;i<n;i++){
  if(v[i][pivot]==0)continue;bool anchor=true;for(int z=1,prev=-1;z<6;z++)if(z!=pivot){if(prev>=0&&e[z]==e[prev]&&v[i][z]<v[i][prev])anchor=false;prev=z;}if(!anchor)continue;
  H rem=e;for(int z=0;z<6;z++)rem[z]-=v[i][z]==0;if(*min_element(rem.begin(),rem.end())<0)continue;
  auto q=adj[i];for(int j:elems(q))if(v[j][pivot]>v[i][pivot])clear(q,j);Opt op=allopts;for(int b=0;b<6;b++)intersect(op[b],mask[i][b]);path={i};int mm=arc(op);if(mm>cap){optprune++;path.clear();continue;}
  if(dfs(move(q),12,rem,move(op),mm,0))return cutoff?2:1;path.clear();
 }return 0;}
};
int main(int argc,char**argv){int E=argc>1?atoi(argv[1]):17;uint64_t limit=argc>2?stoull(argv[2]):1000000;set<H> selected;if(argc>3){ifstream in(argv[3]);if(!in)return 3;H q;while(in>>q[0]>>q[1]>>q[2]>>q[3]>>q[4]>>q[5])selected.insert(q);}vector<H> all;H q{};comps(0,19,q,all);int counts[4]={};uint64_t nodes=0;
 for(int a=0;a<=9;a++)for(int b=a;b<=9;b++)for(int c=b;c<=9;c++)for(int d=c;d<=9;d++)for(int f=d;f<=9;f++){int e0=E-a-b-c-d-f;if(e0<0||e0>9)continue;H e={e0,a,b,c,d,f},h;if(argc>3&&!selected.count(e))continue;int M=0,cap=e0>=6?347:350;for(int z=0;z<6;z++){h[z]=13-e[z];M+=bin(h[z])+max(0,e[z]-5);}if(M>cap)continue;if((h[0]>=8&&h[5]>=9)||(h[0]>=10&&h[5]==8&&h[4]>=9)){counts[3]++;continue;}cerr<<"START ";for(int x:e)cerr<<x<<' ';cerr<<endl;Solver s(e,all,limit);int stat=s.run();counts[stat]++;nodes+=s.nodes;cout<<E;for(int x:e)cout<<' '<<x;cout<<" M="<<M<<" n="<<s.n<<" status="<<stat<<" nodes="<<s.nodes<<" rank="<<s.rankprune<<" class="<<s.classprune<<" pair="<<s.pairprune<<" quota="<<s.quota<<" opts="<<s.optprune<<" leaves="<<s.leaves<<endl;}
 cout<<"TOTAL excluded="<<counts[0]<<" relaxed="<<counts[1]<<" cutoff="<<counts[2]<<" known="<<counts[3]<<" nodes="<<nodes<<endl;}
