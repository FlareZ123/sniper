#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using H=array<int,6>;using U=uint64_t;using Bits=vector<U>;
int ov(const H&a,const H&b){int z=0;for(int j=0;j<6;j++)z+=min(a[j],b[j]);return z;}
int bin(int x){return x*(x-1)/2;}
int cost(const H&h){int c=0;for(int x:h)c+=bin(x);return c;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void mixed(int z,int k,int left,H&h,vector<H>&out){if(k==6){if(left==0)out.push_back(h);return;}if(k==z){mixed(z,k+1,left,h,out);return;}for(int i=0;i<=min(3,left);i++){h[k]=i;mixed(z,k+1,left-i,h,out);}}
struct Graph{
 vector<H> v;vector<Bits> adj;int n,L;vector<int> zeros;uint64_t nodes=0,limit;bool cutoff=false;H e,g0;vector<int> path,sol;int rankBudget;int pen[13][20]={};
 static void clear(Bits&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
 static void put(Bits&p,int i){p[i>>6]|=1ULL<<(i&63);}
 static bool has(const Bits&p,int i){return (p[i>>6]>>(i&63))&1;}
 static bool nonempty(const Bits&p){for(U x:p)if(x)return true;return false;}
 Graph(vector<H> a,H e,uint64_t l):v(move(a)),n(v.size()),L((n+63)/64),limit(l),e(e){
  int h0=13-e[0];for(int r=0;r<13;r++){vector<int>w;if(r<h0)w.push_back(2*(h0-r));if(r<2)w.push_back(2*(2-r));for(int s=0;s<13;s++)if(s!=r&&r+s<7)w.push_back(7-r-s);sort(w.begin(),w.end());for(int j=0;j<20;j++)for(int k=0;k<(int)w.size()-j;k++)pen[r][j]+=w[k];}
  vector<Bits> old(n,Bits(L));vector<int>deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(ov(v[i],v[j])<=9){put(old[i],j);put(old[j],i);deg[i]++;deg[j]++;}
  vector<int>ord(n),inv(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(deg[i]!=deg[j])return deg[i]>deg[j];return i<j;});for(int i=0;i<n;i++)inv[ord[i]]=i;
  vector<H> reordered(n);adj.assign(n,Bits(L));zeros.resize(n);for(int i=0;i<n;i++){reordered[i]=v[ord[i]];for(int z=1;z<6;z++)zeros[i]+=reordered[i][z]==0;for(int w=0;w<L;w++){U x=old[ord[i]][w];while(x){int j=64*w+__builtin_ctzll(x);x&=x-1;put(adj[i],inv[j]);}}}v=move(reordered);
 }
 bool color(const Bits&p,vector<int>&vs,vector<int>&bound,int target,const H&budget){
  auto rem=p;int base=0;int minima[6]={},positive[6]={};while(nonempty(rem)){auto avail=rem;++base;int minz=5,mask=0;for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);vs.push_back(i);bound.push_back(base);minz=min(minz,zeros[i]);for(int z=1;z<6;z++)if(v[i][z]>0)mask|=1<<z;clear(rem,i);clear(avail,i);for(int j=w;j<L;j++)avail[j]&=~adj[i][j];}minima[minz]++;for(int z=1;z<6;z++)positive[z]+=(mask>>z)&1;}
  if(base<target)return false;for(int z=1;z<6;z++)if(target-positive[z]>budget[z])return false;int minsum=0,left=target;for(int j=0;j<=5&&left;j++){int t=min(left,minima[j]);minsum+=j*t;left-=t;}return minsum<=accumulate(budget.begin()+1,budget.end(),0);
 }
 bool rank_ok(int target,const int *available){int ct[10]={};for(int i:path)ct[v[i][0]]++;for(int s=9;s>=1&&target;s--){int t=min(target,available[s]);ct[s]+=t;target-=t;}if(target)return false;int r=0,last=0,penalty=0;for(int s=9;s>=1;s--)for(int k=0;k<ct[s];k++){assert(r<13);penalty+=pen[r++][s];last=s;}for(;r<13;r++)penalty+=pen[r][last];return penalty<=rankBudget;}
 bool dfs(Bits p,int target,H rem){
  if(target<=0){if(!rank_ok(0,nullptr))return false;sol=path;return true;}if(limit&&nodes>=limit){cutoff=true;return true;}nodes++;
  int total=accumulate(rem.begin()+1,rem.end(),0),nz[6]={},star[10]={},totaln=0;
  for(int w=0;w<L;w++){U x=p[w];while(x){int i=64*w+__builtin_ctzll(x);x&=x-1;bool ok=true;for(int z=1;z<6;z++)if(v[i][z]==0&&rem[z]==0)ok=false;if(!ok){clear(p,i);continue;}nz[zeros[i]]++;star[v[i][0]]++;totaln++;}}
  if(totaln<target||!rank_ok(target,star))return false;int minzero=0,left=target;for(int j=0;j<=5&&left;j++){int t=min(left,nz[j]);minzero+=j*t;left-=t;}if(minzero>total)return false;
  vector<int>vs,bound;if(!color(p,vs,bound,target,rem))return false;for(int k=(int)vs.size()-1;k>=0;k--){if(bound[k]<target)return false;int i=vs[k];clear(p,i);auto q=p;for(int w=0;w<L;w++)q[w]&=adj[i][w];H r=rem;for(int z=1;z<6;z++)if(v[i][z]==0)r[z]--;path.push_back(i);if(dfs(move(q),target-1,r))return true;path.pop_back();}return false;
 }
 int run(int t,H star,const Bits&allowed,int Mmin){nodes=0;cutoff=false;g0=star;rankBudget=2*(352-Mmin);for(int i=0;i<n;i++){if(!has(allowed,i))continue;bool anchor=true;for(int z=2;z<6;z++)if(e[z]==e[z-1]&&g0[z]==g0[z-1]&&v[i][z]<v[i][z-1])anchor=false;if(!anchor)continue;H r=e;for(int z=1;z<6;z++)if(v[i][z]==0)r[z]--;if(*min_element(r.begin()+1,r.end())<0)continue;auto p=adj[i];for(int w=0;w<L;w++)p[w]&=allowed[w];for(int j=0;j<n;j++)if(v[j][0]>v[i][0])clear(p,j);path={i};if(dfs(move(p),t-1,r))return cutoff?2:1;}return 0;}
 Bits all()const{Bits b(L);for(int i=0;i<n;i++)put(b,i);return b;}
};
int main(int argc,char**argv){
 int E=argc>1?atoi(argv[1]):13;uint64_t lim=argc>2?stoull(argv[2]):3000000;set<H> selected;if(argc>3){ifstream in(argv[3]);if(!in){cerr<<"Cannot open profile filter\n";return 3;}H q;while(in>>q[0]>>q[1]>>q[2]>>q[3]>>q[4]>>q[5])selected.insert(q);}vector<H>all;H h{};comps(0,19,h,all);
 int counts[5]={};long long sub[4]={};uint64_t totalnodes=0;for(int a=0;a<=9;a++)for(int b=a;b<=9;b++)for(int c=b;c<=9;c++)for(int d=c;d<=9;d++)for(int f=d;f<=9;f++){
  int e0=E-a-b-c-d-f;if(e0<0||e0>9)continue;H e={e0,a,b,c,d,f},h;if(argc>3&&!selected.count(e))continue;int M=0,cap=e0>=6?347:350;for(int z=0;z<6;z++){h[z]=13-e[z];M+=bin(h[z])+max(0,e[z]-5);}if(M>cap)continue;
  bool known=(h[0]>=8&&h[5]>=9)||(h[0]>=10&&h[5]==8&&h[4]>=9);if(known){counts[3]++;continue;}vector<H>v;for(auto& x:all){if(x[0]<1||x[0]>9||(e0>=6&&x[0]>=6)||(e0==5&&x[0]>=8))continue;bool ok=true;for(int z=1;z<6;z++)if((e[z]==0&&x[z]==0)||min(6,x[0])+min(h[z],x[z])>9)ok=false;if(ok)v.push_back(x);}Graph g(move(v),e,lim);
  int initial=g.run(h[0],{},g.all(),M);uint64_t nn=g.nodes;int stat=initial;long long local[4]={};if(initial!=0){
   vector<H>patterns[6];for(int z=0;z<6;z++){H q{};q[z]=h[z];mixed(z,0,e[z],q,patterns[z]);}stat=0;
   for(const H&q:patterns[0]){bool canonical=true;for(int z=2;z<6;z++)if(e[z]==e[z-1]&&q[z]<q[z-1])canonical=false;if(!canonical)continue;
    vector<H>options[6];int rowmin=cost(q);bool possible=true;for(int z=1;z<6;z++){int mc=100000;for(const H&p:patterns[z])if(ov(p,q)<=3){options[z].push_back(p);mc=min(mc,cost(p));}if(options[z].empty())possible=false;rowmin+=mc;}if(!possible||rowmin>cap){local[3]++;continue;}
    H Q=q;Q[0]+=6;Bits allowed(g.L);for(int i=0;i<g.n;i++){const H&x=g.v[i];if(ov(Q,x)>9)continue;bool ok=true;for(int z=1;z<6&&ok;z++){bool has=false;for(H p:options[z]){p[0]+=6;if(ov(p,x)<=9){has=true;break;}}if(!has)ok=false;}if(ok)Graph::put(allowed,i);}
    int st=g.run(h[0],q,allowed,rowmin);local[st]++;nn+=g.nodes;stat=max(stat,st);if(st==1){cout<<"  witness E="<<E<<" e=";for(int x:e)cout<<x<<',';cout<<" g0=";for(int x:q)cout<<x<<',';cout<<' ';for(int i:g.sol){for(int x:g.v[i])cout<<x<<',';cout<<' ';}cout<<endl;break;}
   }
  }
  if(initial==0)counts[4]++;counts[stat]++;for(int i=0;i<4;i++)sub[i]+=local[i];totalnodes+=nn;cout<<E;for(int x:e)cout<<' '<<x;cout<<" Mmin="<<M<<" n="<<g.n<<" initial="<<initial<<" status="<<stat<<" projections="<<local[0]<<','<<local[1]<<','<<local[2]<<','<<local[3]<<" nodes="<<nn<<endl;
 }
 cout<<"TOTAL excluded="<<counts[0]<<" relaxed_clique="<<counts[1]<<" cutoff="<<counts[2]<<" known="<<counts[3]<<" root_excluded="<<counts[4]<<" projections="<<sub[0]<<','<<sub[1]<<','<<sub[2]<<','<<sub[3]<<" nodes="<<totalnodes<<endl;
}
