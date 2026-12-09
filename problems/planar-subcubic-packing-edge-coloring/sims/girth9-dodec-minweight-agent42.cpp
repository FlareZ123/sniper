#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
const int N=20,M=30,F=12;
const int face[F][5]={{0,19,3,2,1},{0,10,11,18,19},{0,1,8,9,10},{1,2,6,7,8},{2,3,4,5,6},{3,19,18,17,4},{4,17,16,15,5},{5,15,14,7,6},{7,14,13,9,8},{9,13,12,11,10},{11,12,16,17,18},{12,13,14,15,16}};
vector<Edge> edges; vector<pair<int,int>> adj[N]; int fe[F][5],p[M],q[M];vector<int> ef[M];
int w[M],res[F],leftn[F],A[5][3][3][6];vector<vector<int>> cycles;
int port(int st,int i){return st%3==i;}
bool word(int L,int u,int i,int v,int j){for(int x=0;x<(1<<L);x++)if(!(x&(x<<1)) && (x&1)==port(u,i) && ((x>>(L-1))&1)==port(v,j) && ((L-__builtin_popcount((unsigned)x))&1)==((u/3)^(v/3)))return true;return false;}
void init(){set<Edge> es;for(auto&f:face)for(int i=0;i<5;i++)es.insert(minmax(f[i],f[(i+1)%5]));edges.assign(es.begin(),es.end());assert(edges.size()==M);
 for(int e=0;e<M;e++){auto[u,v]=edges[e];p[e]=adj[u].size();q[e]=adj[v].size();adj[u].push_back({v,e});adj[v].push_back({u,e});}for(auto&a:adj)assert(a.size()==3);
 for(int f=0;f<F;f++)for(int i=0;i<5;i++){int e=lower_bound(edges.begin(),edges.end(),Edge(minmax(face[f][i],face[f][(i+1)%5])))-edges.begin();fe[f][i]=e;ef[e].push_back(f);}for(auto&f:ef)assert(f.size()==2);
 for(int l=1;l<=4;l++)for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int u=0;u<6;u++)for(int v=0;v<6;v++)if(word(l,u,i,v,j))A[l][i][j][u]|=1<<v;
 // Every simple core cycle of fewer than 9 edges, counted once by least vertex and direction.
 for(int s=0;s<N;s++){vector<int> path;bool seen[N]={};seen[s]=1;function<void(int)>rec=[&](int u){if(path.size()>=8)return;for(auto[v,e]:adj[u])if(v==s){if(path.size()>=2&&path[0]<e){path.push_back(e);cycles.push_back(path);path.pop_back();}}else if(v>s&&!seen[v]){seen[v]=1;path.push_back(e);rec(v);path.pop_back();seen[v]=0;}};rec(s);}assert(cycles.size()==42);
 // The two explicit automorphisms generate the first-face dihedral action.
 int rot[N]={19,0,1,2,6,7,8,9,10,11,18,17,16,12,13,14,15,5,4,3};int ref[N]={0,19,3,2,6,5,4,17,18,11,10,9,13,12,16,15,14,7,8,1};
 for(auto perm:{rot,ref}){set<int> im(perm,perm+N);assert(im.size()==N&&*im.begin()==0&&*im.rbegin()==N-1);for(auto[u,v]:edges)assert(es.count(minmax(perm[u],perm[v])));for(int f=0;f<F;f++){set<int> a;for(int u:face[f])a.insert(perm[u]);bool ok=false;for(auto&z:face)if(a==set<int>(z,z+5))ok=true;assert(ok);}}
 for(int i=0;i<5;i++){assert(rot[face[0][i]]==face[0][(i+1)%5]);assert(ref[face[0][i]]==face[0][(5-i)%5]);}
}
using Dom=array<int,N>;
bool propagate(Dom&d,vector<int>que){for(size_t k=0;k<que.size();k++){int u=que[k];for(auto[v,e]:adj[u]){int i=edges[e].first==u?p[e]:q[e],j=edges[e].first==u?q[e]:p[e];int s=0;for(int b=d[u];b;b&=b-1)s|=A[w[e]+1][i][j][__builtin_ctz((unsigned)b)];int nv=d[v]&s;if(!nv)return false;if(nv!=d[v]){d[v]=nv;que.push_back(v);}}}return true;}
bool solve(Dom d){int u=-1,best=7;for(int i=0;i<N;i++){int b=__builtin_popcount((unsigned)d[i]);if(b>1&&b<best){best=b;u=i;}}if(u<0){for(int e=0;e<M;e++){auto[x,y]=edges[e];assert(word(w[e]+1,__builtin_ctz((unsigned)d[x]),p[e],__builtin_ctz((unsigned)d[y]),q[e]));}return true;}for(int b=d[u];b;b&=b-1){Dom z=d;z[u]=b&-b;if(propagate(z,{u})&&solve(z))return true;}return false;}
long long tested=0;
void visit(){for(auto&cy:cycles){int s=0;for(int e:cy)s+=w[e]+1;assert(s>=9);}Dom d;d.fill(63);d[0]=7;vector<int>que(N);iota(que.begin(),que.end(),0);assert(propagate(d,que)&&solve(d));tested++;}
void enumerate(){int v=-1,score=100;for(int f=0;f<F;f++){if(res[f]<0||res[f]>3*leftn[f])return;if(leftn[f]>0){int s=10*leftn[f]+min(res[f],3*leftn[f]-res[f]);if(s<score){score=s;v=f;}}}if(v<0){visit();return;}vector<int>ue;for(int e:fe[v])if(w[e]<0)ue.push_back(e);function<void(int)>rec=[&](int i){if(i==(int)ue.size()){if(res[v]==0)enumerate();return;}int e=ue[i],u=ef[e][0]^ef[e][1]^v;int lo=max({0,res[v]-3*(leftn[v]-1),res[u]-3*(leftn[u]-1)}),hi=min({3,res[v],res[u]});for(int x=lo;x<=hi;x++){w[e]=x;res[v]-=x;res[u]-=x;leftn[v]--;leftn[u]--;rec(i+1);leftn[v]++;leftn[u]++;res[v]+=x;res[u]+=x;w[e]=-1;}};rec(0);}
int main(){init();long long reps=0,all=0;int patterns=0;for(int k=0;k<1024;k++){string s;int sum=0;for(int i=0;i<5;i++){int x=(k>>(2*i))&3;s+=char('0'+x);sum+=x;}if(sum!=4)continue;set<string> orbit;for(int r=0;r<5;r++)orbit.insert(s.substr(r)+s.substr(0,r));string t=s;reverse(t.begin(),t.end());for(int r=0;r<5;r++)orbit.insert(t.substr(r)+t.substr(0,r));if(s!=*orbit.begin())continue;fill(w,w+M,-1);fill(res,res+F,4);fill(leftn,leftn+F,5);for(int j=0;j<5;j++){int e=fe[0][j],x=s[j]-'0';w[e]=x;for(int f:ef[e]){res[f]-=x;leftn[f]--;}}assert(res[0]==0);tested=0;enumerate();cout<<s<<" "<<orbit.size()<<" "<<tested<<"\n";patterns++;reps+=tested;all+=tested*orbit.size();}assert(patterns==9&&reps==788164&&all==5485070);cout<<"PASS "<<reps<<" representatives, "<<all<<" assignments\n";}
