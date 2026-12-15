#include <array>
#include <vector>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <map>
#include <sstream>
using namespace std; using U=uint32_t;
const int N=19;const U FULL=(1u<<N)-1;
struct Row{U a=0,b=0;};
Row sum(Row x,Row y){U z=FULL^(x.a|x.b),w=FULL^(y.a|y.b);return {(x.a&w)|(z&y.a)|(x.b&y.b),(x.b&w)|(z&y.b)|(x.a&y.a)};}
Row neg(Row x){return{x.b,x.a};}
struct Space{array<Row,N> rows{};int rank=0;int first=-1;unsigned count=0;
 void insert(Row r){while(r.a|r.b){int i=__builtin_ctz(r.a|r.b);if(r.b>>i&1)r=neg(r);if(!(rows[i].a|rows[i].b)){rows[i]=r;++rank;return;}r=sum(r,neg(rows[i]));}}
 bool contains(Row r){while(r.a|r.b){int i=__builtin_ctz(r.a|r.b);if(r.b>>i&1)r=neg(r);if(!(rows[i].a|rows[i].b))return false;r=sum(r,neg(rows[i]));}return true;}
 void add(U m){++count;if(first<0){first=m;return;}if(rank==N)return;insert({m&~U(first),U(first)&~m});}
};
int add[27][27],negq[27];int bt[19]={3,5,7,8,10,12,14,16,17};int c[19];

int a9[9][9],n9[9];
int dot(Row w,U mask){return (__builtin_popcount(w.a&mask)+2*__builtin_popcount(w.b&mask))%3;}
vector<Row> eligibleRows(const Space& s){vector<int> free;for(int i=0;i<N;i++)if(!(s.rows[i].a|s.rows[i].b))free.push_back(i);assert(free.size()==4);vector<Row> out;
 for(int code=0;code<81;code++){int t=code;Row w;for(int i:free){int r=t%3;t/=3;if(r==1)w.a|=1u<<i;if(r==2)w.b|=1u<<i;}
  for(int i=N-1;i>=0;i--)if(s.rows[i].a|s.rows[i].b){Row r=s.rows[i];int v=(dot(w,r.a)+2*dot(w,r.b))%3;v=(3-v)%3;if(v==1)w.a|=1u<<i;if(v==2)w.b|=1u<<i;}
  if(dot(w,FULL)!=1)continue;for(Row r:s.rows)assert((dot(w,r.a)+2*dot(w,r.b))%3==0);out.push_back(w);
 }assert(out.size()==27);return out;
}
struct Choice{int g,x,y;};
vector<int> B;vector<int> gs;vector<Row> rows;vector<Choice> dom[4];Choice sel[4];
unsigned h[16][32];unsigned s0[32],ss[16];int xors[16];
long long tested=0,single=0,arc=0,leaves=0,nodes=0;
unsigned trans9(unsigned s,int x){unsigned r=0;while(s){int j=__builtin_ctz(s);s&=s-1;r|=1u<<a9[j][x];}return r;}
unsigned holes9(unsigned s,unsigned t){unsigned r=0;while(s){int x=__builtin_ctz(s);s&=s-1;unsigned v=t;while(v){int y=__builtin_ctz(v);v&=v-1;r|=1u<<n9[a9[x][y]];}}return 511^r;}
bool dfs(int depth,int chosen,array<int,4>& order){if(depth==4){++leaves;return true;}int i=order[depth];bool any=false;for(auto c:dom[i]){++nodes;bool ok=true;for(int m=chosen;;m=(m-1)&chosen){int n=m|(1<<i);xors[n]=xors[m]^c.g;ss[n]=trans9(ss[m],c.x)|trans9(ss[m],c.y);if(ss[n]&~h[n][xors[n]]){ok=false;break;}if(!m)break;}if(ok){sel[i]=c;if(dfs(depth+1,chosen|1<<i,order))return true;}}return any;}
bool compatible(int i,Choice a,int j,Choice b){unsigned s=0;for(int x:{a.x,a.y})for(int y:{b.x,b.y})s|=1u<<a9[x][y];return !(s&~h[(1<<i)|(1<<j)][a.g^b.g]);}
struct W{Row w;unsigned gmask;};
vector<W> allW;
vector<U> masks0[32];
void test(W p,W q,int cls){++tested;
 fill(begin(s0),end(s0),0);for(int g:gs){for(U m:masks0[g]){s0[g]|=1u<<(dot(p.w,m)+3*dot(q.w,m));if(s0[g]==511)break;}}
 auto calc=[&](int mask){unsigned sub=1;for(int i=0;i<4;i++)if(!(mask>>i&1))sub|=trans9(sub,B[i]);for(int g:gs)h[mask][g]=holes9(s0[g],sub);};
 for(int i=0;i<4;i++){calc(1<<i);dom[i].clear();unsigned gm=(i%2?q.gmask:p.gmask);while(gm){int g=__builtin_ctz(gm);gm&=gm-1;unsigned allow=h[1<<i][g];for(int x=0;x<9;x++){int y=a9[B[i]][n9[x]];if(x<=y&&(allow>>x&1)&&(allow>>y&1))dom[i].push_back({g,x,y});}}if(dom[i].empty())return;}
 ++single;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)calc((1<<i)|(1<<j));
 bool changed=true;while(changed){changed=false;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){auto &a=dom[i],&b=dom[j];auto it=remove_if(a.begin(),a.end(),[&](Choice x){return none_of(b.begin(),b.end(),[&](Choice y){return compatible(i,x,j,y);});});if(it!=a.end()){changed=true;a.erase(it,a.end());if(a.empty())return;}}}
 ++arc;
 for(int m=1;m<16;m++)if(__builtin_popcount((U)m)>=3)calc(m);
 array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[](int a,int b){return dom[a].size()<dom[b].size();});xors[0]=0;ss[0]=1;
 if(dfs(0,0,order)){cout<<"FULL ATOM class "<<cls<<" C_L=";for(int i=0;i<N;i++)cout<<dot(p.w,1u<<i)+3*dot(q.w,1u<<i)<<",";cout<<" B_splits=";for(int i=0;i<4;i++)cout<<"("<<sel[i].g<<","<<sel[i].x<<","<<sel[i].y<<")";cout<<"\n";exit(42);}
}
int main(int argc,char**argv){for(int a=0;a<27;a++)for(int b=0;b<27;b++){int s=0,p=1;for(int i=0;i<3;i++){s+=((a/p%3+b/p%3)%3)*p;p*=3;}add[a][b]=s;if(!s)negq[a]=b;if(a<9&&b<9){a9[a][b]=s;if(!s)n9[a]=b;}}
 ifstream in(argv[1]);string ln;int k=0;map<pair<int,int>,int> hist;
 while(getline(in,ln)){if(ln.rfind("LIFT ",0))continue;istringstream is(ln.substr(5));for(int i=0;i<9;i++)is>>c[i];for(int j=0;j<5;j++){is>>bt[9+2*j]>>c[9+2*j]>>c[10+2*j];bt[10+2*j]=bt[9+2*j];}
  vector<Space> f(32*27);for(auto &m:masks0)m.clear();int prev=0,b=0,q=0;for(U i=0;i<=FULL;i++){U m=i^(i>>1);if(i){int j=__builtin_ctz(m^prev);b^=bt[j];q=add[q][(m>>j&1)?c[j]:negq[c[j]]];}f[b*27+q].add(m);if(!q)masks0[b].push_back(m);prev=m;}
  assert(f[0].count==2);int valid=0,empty=0;vector<int> vg;allW.clear();map<pair<U,U>,U> wh;
  for(int g=1;g<32;g++)if(!((0xaa55u>>g)&1))for(int z=0;z<27;z++){auto &a=f[g*27+z];assert(a.first>=0);if(!a.contains({FULL,0})){if(!(z==0&&a.rank==15)){cerr<<"BAD atom="<<k<<" g="<<g<<" z="<<z<<" rank="<<a.rank<<" count="<<a.count<<"\n";abort();}valid++;vg.push_back(g);for(Row w:eligibleRows(a))wh[{w.a,w.b}]|=1u<<g;}}
  assert(valid<=2);hist[{valid,empty}]++;for(auto x:wh)allW.push_back({{x.first.first,x.first.second},x.second});gs={0};for(int g:vg){auto s=gs;for(int h:s)gs.push_back(h^g);}sort(gs.begin(),gs.end());gs.erase(unique(gs.begin(),gs.end()),gs.end());
  long long t=tested,s=single,a=arc,d=nodes;for(int cls=0;cls<2;cls++){B=cls?vector<int>{1,4,1,5}:vector<int>{1,3,1,3};for(W p:allW)for(W q:allW)test(p,q,cls);}
  cout<<"ATOM "<<k++<<" eligible_types="<<valid<<" rows="<<allW.size()<<" tested="<<tested-t<<" all_domains="<<single-s<<" arc="<<arc-a<<" nodes="<<nodes-d<<"\n";
 }
 cout<<"TOTAL atoms="<<k<<" tested="<<tested<<" all_domains="<<single<<" arc="<<arc<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";
}
