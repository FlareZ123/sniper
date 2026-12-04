// Exact geometric lifting of q=23 cyclic orientation records, three scaled tiles.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
constexpr int q=23,N=24;
const int f[6][4]={{4,8,2,16},{-13,7,3,-15},{9,-15,-3,11}, {2,6,8,10},{-5,7,-3,-11},{3,-13,-5,1}};
// Generate the actual linked frames in main to avoid transcription errors.
int F[6][4];
struct Tile{int t,a,s;};struct Slot{int tile,shift,res,tr;};
vector<Tile> tiles;vector<Slot> slots;array<vector<int>,q*2> groups;vector<int> partners[8*N];
vector<int> forb[N][N];
struct State{array<int,N> p,d;array<int,N> size;array<bool,8*N> used{};State(){iota(p.begin(),p.end(),0);d.fill(0);size.fill(1);}};
pair<int,int> find(const State&s,int i){int z=0;while(s.p[i]!=i){z+=s.d[i];i=s.p[i];}return {i,z};}
// equality row_i-row_j = delta. Reject if a forced same-track collision occurs.
bool join(State&s,int i,int j,int delta,int n){auto [a,x]=find(s,i);auto [b,y]=find(s,j);if(a==b)return x-y==delta;int dif=delta-x+y; // row_a-row_b
 if(s.size[a]>s.size[b]){swap(a,b);dif=-dif;}
 for(int u=0;u<n;u++){auto [c,z]=find(s,u);if(c!=a)continue;for(int v=0;v<n;v++){auto [e,w]=find(s,v);if(e!=b)continue;int dis=dif+z-w;auto &bad=forb[u][v];if(find(bad.begin(),bad.end(),dis)!=bad.end())return false;}}
 s.p[a]=b;s.d[a]=dif;s.size[b]+=s.size[a];return true;}
uint64_t nodes=0,assignments=0,solutions=0,capacity_pruned=0;int bound=0;
bool rec(State&s,int remain){nodes++;int n=tiles.size();if(!remain){solutions++;cout<<"LIFT";for(int i=0;i<n;i++){auto [a,b]=find(s,i);cout<<" "<<tiles[i].t<<","<<tiles[i].a<<","<<tiles[i].s<<","<<a<<","<<b;}cout<<endl;return true;}
 int best=-1;vector<pair<int,State>> cand;for(int i=0;i<int(slots.size());i++)if(!s.used[i]){auto a=slots[i];vector<pair<int,State>> c;for(int j:partners[i])if(!s.used[j]){auto b=slots[j];State u=s;if(join(u,a.tile,b.tile,b.shift-a.shift,n))c.emplace_back(j,u);if(best>=0&&c.size()>=cand.size())break;}if(c.empty())return false;if(best<0||c.size()<cand.size()){best=i;cand=move(c);if(cand.size()==1)break;}}
 assert(best>=0&&!cand.empty());for(auto&[j,u]:cand){u.used[best]=u.used[j]=true;if(rec(u,remain-2))return true;}return false;}
void prepare(){for(auto&v:groups)v.clear();slots.clear();for(int i=0;i<int(tiles.size());i++){auto[t,a,s]=tiles[i];int D=0;for(int x:F[t])D=max(D,abs(x));for(int k=0;k<4;k++)for(int sg:{-1,1}){int off=(D+sg*F[t][k])/2;assert((D+sg*F[t][k])%2==0);if(t<3)off*=q;int p=a+off,tr=(k/2)^(s<0);Slot x{i,p/q,p%q,tr};groups[2*x.res+tr].push_back(slots.size());slots.push_back(x);}}
 for(int i=0;i<q;i++)assert(groups[2*i].size()==groups[2*i+1].size());for(int i=0;i<int(tiles.size());i++)for(int j=0;j<int(tiles.size());j++)forb[i][j].clear();for(int i=0;i<int(slots.size());i++){auto a=slots[i];partners[i]=groups[2*a.res+1-a.tr];for(int j:groups[2*a.res+a.tr])if(j!=i){auto b=slots[j];if(a.tile==b.tile){assert(a.shift!=b.shift);continue;}forb[a.tile][b.tile].push_back(b.shift-a.shift);}}
}
void run(vector<Tile> h){assert(h.size()+3<=N);tiles=h;prepare();array<int,q> nc;for(int r=0;r<q;r++)nc[r]=groups[2*r].size();uint64_t start=nodes,as=assignments,pr=capacity_pruned;bool found=false;for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++){// any singleton scaled tile needs all four opposite-track slots supplied by horizontal tiles.
 if((a!=b&&a!=c&&nc[a]<4)||(b!=a&&b!=c&&nc[b]<4)||(c!=a&&c!=b&&nc[c]<4)){capacity_pruned++;continue;}
 tiles=h;tiles.push_back({0,a,-1});tiles.push_back({1,b,1});tiles.push_back({2,c,-1});prepare();assignments++;State s;if(rec(s,slots.size())){found=true;goto done;}}
 done:cout<<"RECORD horizontal="<<h.size()<<" tested="<<assignments-as<<" capacity_pruned="<<capacity_pruned-pr<<" nodes="<<nodes-start<<" found="<<found<<endl;}
int main(){const int u[2][4]={{2,4,1,8},{1,3,4,5}};for(int i=0;i<2;i++){int a=u[i][0],b=u[i][1],c=u[i][2],d=u[i][3];int f[3][4]={{2*a,2*b,2*c,2*d},{-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d},{-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d}};for(int j=0;j<3;j++)for(int k=0;k<4;k++)F[3*i+j][k]=f[j][k];}string line;int n=0;while(getline(cin,line)){if(line.rfind("PLACEMENTS",0)!=0)continue;replace(line.begin(),line.end(),',',' ');istringstream ss(line.substr(10));vector<Tile> h;Tile x;while(ss>>x.t>>x.a>>x.s){x.t+=3;h.push_back(x);}assert(!h.empty());n++;run(h);if(solutions)break;}cout<<"DONE records="<<n<<" assignments="<<assignments<<" capacity_pruned="<<capacity_pruned<<" nodes="<<nodes<<" solutions="<<solutions<<endl;}
