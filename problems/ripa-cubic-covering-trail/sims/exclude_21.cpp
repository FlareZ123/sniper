// Exhaustive 21-link exclusion, using oriented grid intervals and exact integer geometry.
// Build: g++ -O3 -std=c++17 exclude_21.cpp -o exclude_21
// Run: ./exclude_21
#include <array>
#include <vector>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <chrono>
using namespace std;using U=uint64_t;using V=array<int,3>;
V add(V a,V b,int k=1){for(int i=0;i<3;i++)a[i]+=k*b[i];return a;}V sub(V a,V b){return add(a,b,-1);}V cr(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}int dot(V a,V b){return inner_product(a.begin(),a.end(),b.begin(),0);}bool box(V a){return all_of(a.begin(),a.end(),[](int t){return t>=0&&t<4;});}int pc(U x){return __builtin_popcountll(x);}int ix(V a){return 16*a[0]+4*a[1]+a[2];}
struct Edge{V a,b,d;U mask;bool before,after;int p,q;};vector<Edge> es;vector<vector<int>> adj;vector<V> grid;int id[64][64];
void build(){for(int p=0;p<64;p++)grid.push_back({p/16,p/4%4,p%4});for(int p=0;p<64;p++)for(int q=0;q<64;q++)if(p!=q){V a=grid[p],b=grid[q],d=sub(b,a);int n=gcd(gcd(abs(d[0]),abs(d[1])),abs(d[2]));for(int&x:d)x/=n;U u=0;for(int i=0;i<=n;i++)u|=1ULL<<ix(add(a,d,i));id[p][q]=es.size();es.push_back({a,b,d,u,box(add(a,d,-1)),box(add(b,d)),p,q});}adj.resize(es.size());long long arcs=0;for(int i=0;i<(int)es.size();i++)for(int j=0;j<(int)es.size();j++){auto a=es[i],b=es[j];int n=pc(a.mask),m=pc(b.mask),o=pc(a.mask&b.mask);if(o>1||n+m-o<5||((n==2||m==2)&&o))continue;
// Turn = a.b + alpha*a.d = b.a - beta*b.d; alpha,beta >= 0.
V c=cr(a.d,b.d);if(c==V{0,0,0})continue;V w=sub(b.a,a.b);if(dot(w,c))continue;int k=0;while(!c[k])k++;int alpha=cr(w,b.d)[k],beta=cr(a.d,w)[k],den=c[k];if(den<0){den=-den;alpha=-alpha;beta=-beta;}if(alpha<0||beta<0||(a.after&&alpha>=den)||(b.before&&beta>=den))continue;adj[i].push_back(j);arcs++;}cerr<<"edges="<<es.size()<<" arcs="<<arcs<<"\n";assert(es.size()==4032&&arcs==19824);}
bool canonical(int e){auto a=es[e];V s={0,1,2};do{for(int r=0;r<8;r++){V x,y;for(int i=0;i<3;i++){x[i]=a.a[s[i]];y[i]=a.b[s[i]];if(r>>i&1){x[i]=3-x[i];y[i]=3-y[i];}}if(id[ix(x)][ix(y)]<e)return false;}}while(next_permutation(s.begin(),s.end()));return true;}
U cov[22],crossed[22][22];int delta[22],trace[22];long long nodes=0,depth[22]={},reachprune=0;vector<int> seen,queuev,distv;int stamp=0;chrono::steady_clock::time_point t0;
bool reach(int k,int e,U allowed){U u=cov[k],potential=u;stamp++;queuev={e};distv={0};seen[e]=stamp;for(size_t i=0;i<queuev.size();i++){if(distv[i]==21-k)continue;for(int j:adj[queuev[i]])if(seen[j]!=stamp){seen[j]=stamp;U m=es[j].mask,w=m&u;if((w&~allowed)||pc(w)>1||(pc(m)==2&&w))continue;potential|=m;if(potential==~0ULL)return true;queuev.push_back(j);distv.push_back(distv[i]+1);}}return false;}
bool dfs(int k,int e){nodes++;depth[k]++;if(k==21)return cov[k]==~0ULL;if((nodes&0x3ffff)==0)cerr<<"nodes="<<nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" depth="<<k<<"\n";U allowed=cov[k];for(int c=1;c<=k;c++){if(delta[c]==0)allowed&=~cov[c];else if(crossed[k][c])allowed&=(~cov[c]|crossed[k][c]);}
if(k>=7&&!reach(k,e,allowed)){reachprune++;return false;}
for(int j:adj[e]){U m=es[j].mask,w=m&cov[k];if((w&~allowed)||pc(w)>1||(pc(m)==2&&w)||(k==20&&pc(m)==2))continue;U u=cov[k]|m;int d=pc(u)-3*(k+1);if(d<0||d>1)continue;bool ok=true;for(int c=1;c<=k;c++){crossed[k+1][c]=crossed[k][c]|(m&cov[c]);if(pc(crossed[k+1][c])>delta[c]){ok=false;break;}}if(!ok)continue;crossed[k+1][k+1]=0;cov[k+1]=u;delta[k+1]=d;trace[k+1]=j;if(dfs(k+1,j))return true;}return false;}
int main(){build();seen.resize(es.size());t0=chrono::steady_clock::now();int count=0;for(int e=0;e<(int)es.size();e++)if(pc(es[e].mask)>=3&&canonical(e)){long long n=nodes;cov[1]=es[e].mask;delta[1]=pc(cov[1])-3;trace[1]=e;crossed[1][1]=0;if(dfs(1,e)){cerr<<"SAT\n";for(int i=1;i<=21;i++)cout<<es[trace[i]].p<<" "<<es[trace[i]].q<<"\n";return 1;}cerr<<"finish "<<++count<<" "<<nodes-n<<" nodes\n";}cerr<<"UNSAT exhaustive "<<count<<" symmetry starts "<<nodes<<" nodes "<<reachprune<<" reach prunes\n";for(int i=1;i<=21;i++)cerr<<i<<":"<<depth[i]<<" ";cerr<<endl;assert(count==22);assert(nodes==4709112);assert(reachprune==3421616);}
