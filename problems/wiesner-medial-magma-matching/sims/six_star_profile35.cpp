#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using H = array<int,6>; using U=uint64_t;
int ov(const H&a,const H&b){int z=0;for(int j=0;j<6;j++)z+=min(a[j],b[j]);return z;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
struct Graph{
 vector<H> v;vector<vector<U>> adj;int n,L;vector<int> order,zeros;uint64_t nodes=0,limit;bool cutoff=false;H e;vector<int> path,sol;
 Graph(vector<H> a,H e,uint64_t l):v(move(a)),n(v.size()),L((n+63)/64),limit(l),e(e){adj.assign(n,vector<U>(L));vector<int> deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(ov(v[i],v[j])<=9){adj[i][j>>6]|=1ULL<<(j&63);adj[j][i>>6]|=1ULL<<(i&63);deg[i]++;deg[j]++;}order.resize(n);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){if(deg[i]!=deg[j])return deg[i]>deg[j];return i<j;});zeros.resize(n);for(int i=0;i<n;i++)for(int j=1;j<6;j++)zeros[i]+=v[i][j]==0;}
 static void clear(vector<U>&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
 static bool has(const vector<U>&p,int i){return (p[i>>6]>>(i&63))&1;}
 bool nonempty(const vector<U>&p){for(U x:p)if(x)return true;return false;}
 void color(const vector<U>&p,vector<int>&vs,vector<int>&bound){auto rem=p;int base=0;while(nonempty(rem)){auto avail=rem;++base;for(int i:order)if(has(avail,i)){vs.push_back(i);bound.push_back(base);clear(rem,i);clear(avail,i);for(int w=0;w<L;w++)avail[w]&=~adj[i][w];}}}
 bool dfs(vector<U> p,int target,H rem){if(target<=0){sol=path;return true;}if(nodes++>=limit){cutoff=true;return true;}int total=accumulate(rem.begin()+1,rem.end(),0);int nz[6]={};int totaln=0;
 // A candidate with any exhausted missing-coordinate quota cannot be selected.
 for(int i=0;i<n;i++)if(has(p,i)){bool ok=true;for(int j=1;j<6;j++)if(v[i][j]==0&&rem[j]==0)ok=false;if(!ok){clear(p,i);continue;}nz[zeros[i]]++;totaln++;}
 if(totaln<target)return false;int minzero=0,left=target;for(int j=0;j<=5&&left;j++){int t=min(left,nz[j]);minzero+=j*t;left-=t;}if(minzero>total)return false;
 vector<int> vs,bound;color(p,vs,bound);for(int k=(int)vs.size()-1;k>=0;k--){if(bound[k]<target)return false;int i=vs[k];clear(p,i);auto q=p;for(int w=0;w<L;w++)q[w]&=adj[i][w];H r=rem;for(int j=1;j<6;j++)if(v[i][j]==0)r[j]--;path.push_back(i);if(dfs(move(q),target-1,r))return true;path.pop_back();}return false;}
 int run(int t){for(int i:order){bool anchor=true;for(int j=2;j<6;j++)if(e[j]==e[j-1]&&v[i][j]<v[i][j-1])anchor=false;if(!anchor)continue;H r=e;for(int j=1;j<6;j++)if(v[i][j]==0)r[j]--;if(*min_element(r.begin()+1,r.end())<0)continue;auto p=adj[i];for(int j=0;j<n;j++)if(v[j][0]>v[i][0])clear(p,j);path={i};if(dfs(move(p),t-1,r))return cutoff?2:1;}return 0;}
};
int bin(int x){return x*(x-1)/2;}
int main(int argc,char**argv){int E=argc>1?atoi(argv[1]):12;uint64_t lim=argc>2?stoull(argv[2]):1000000;vector<H> all;H h{};comps(0,19,h,all);int counts[4]={};for(int a=0;a<=9;a++)for(int b=a;b<=9;b++)for(int c=b;c<=9;c++)for(int d=c;d<=9;d++)for(int f=d;f<=9;f++){int e0=E-a-b-c-d-f;if(e0<0||e0>9)continue;H e={e0,a,b,c,d,f},h;int M=0;for(int z=0;z<6;z++){h[z]=13-e[z];M+=bin(h[z])+max(0,e[z]-5);}if(M>350)continue;
 bool known=(h[0]>=8&&h[5]>=9)||(h[0]>=10&&h[5]==8&&h[4]>=9);if(known){counts[3]++;continue;}vector<H> v;for(auto& x:all){if(x[0]<1||x[0]>9||(e0>=6&&x[0]>=6))continue;bool ok=true;for(int j=1;j<6;j++)if((e[j]==0&&x[j]==0)||min(6,x[0])+min(h[j],x[j])>9)ok=false;if(ok)v.push_back(x);}Graph g(move(v),e,lim);int st=g.run(h[0]);counts[st]++;cout<<E;for(int x:e)cout<<' '<<x;cout<<" Mmin="<<M<<" n="<<g.n<<" status="<<st<<" nodes="<<g.nodes<<endl;if(st==1){cout<<"  witness ";for(int i:g.sol){for(int x:g.v[i])cout<<x<<',';cout<<' ';}cout<<endl;}}
 cout<<"TOTAL excluded="<<counts[0]<<" relaxed_clique="<<counts[1]<<" cutoff="<<counts[2]<<" known="<<counts[3]<<endl;
}
