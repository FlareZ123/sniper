#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <set>
#include <string>
#include <vector>
using namespace std;
using P=array<int,3>;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
int dot(P a,P b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
vector<P> normals(){vector<P> v;for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){P x={a,b,c};for(int y:x)if(y){if(y==1)v.push_back(x);break;}}return v;}
vector<P> plane(P h){vector<P> out;for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)if(mod(dot(h,{a,b,c}),7)==0)out.push_back({a,b,c});return out;}
P high(int k){return {k/49,(k/7)%7,k%7};}
using Clock=chrono::steady_clock;
double elapsed(Clock::time_point a){return chrono::duration<double>(Clock::now()-a).count();}

void stoch(P h,double seconds,uint64_t seed){
 auto V=normals(),X=plane(h);int n=X.size();
 vector<array<array<uint8_t,13>,343>> lab(n);
 vector<array<int,13>> group(n);vector<vector<int>> allowed(n);
 for(int i=0;i<n;i++)for(int v=0;v<13;v++)group[i][v]=7*v+mod(dot(V[v],X[i]),7);
 for(int i=0;i<n;i++)for(int b=0;b<343;b++){
  P H=high(b);bool ok=true;
  for(int v=0;v<13;v++){
   int d=dot(V[v],X[i]),tau=mod(d,7);int q=mod((d-tau)/7+dot(V[v],H),7);
   lab[i][b][v]=q;if(i && tau==0 && q==0)ok=false;
  }
  if((i==0&&b==0)||(i&&ok))allowed[i].push_back(b);
 }
 mt19937_64 rng(seed);array<array<int,7>,91> cnt{};array<int,91> wt;vector<int>a(n),best_a;int best=100000;
 auto start=Clock::now();uint64_t steps=0,restarts=0;uniform_real_distribution<double> uni(0,1);
 auto init=[&](){for(auto &z:cnt)z.fill(0);wt.fill(1);for(int i=0;i<n;i++){a[i]=allowed[i][rng()%allowed[i].size()];for(int v=0;v<13;v++)cnt[group[i][v]][lab[i][a[i]][v]]++;}};
 auto energy=[&](){int e=0;for(auto z:cnt)for(int c:z)e+=c*(c-1)/2;return e;};
 auto emit=[&](int E){cout<<"BEST plane "<<h[0]<<h[1]<<h[2]<<" seed "<<seed<<" energy "<<E<<" steps "<<steps<<" seconds "<<elapsed(start)<<" points ";for(int i=0;i<n;i++){P H=high(a[i]);cout<<"["<<X[i][0]+7*H[0]<<","<<X[i][1]+7*H[1]<<","<<X[i][2]+7*H[2]<<"]"<<(i+1==n?'\n':' ');}cout.flush();};
 init();int since=0;int restartbest=10000;
 while(elapsed(start)<seconds){
  int E=energy();if(E<best){best=E;best_a=a;emit(E);if(E==0)break;}
  if(E<restartbest){restartbest=E;since=0;}else since++;
  if(since>10000){init();since=0;restartbest=10000;restarts++;continue;}
  int i=-1,score=-1;vector<int> tie;
  if(rng()%10==0)i=1+rng()%(n-1);
  else{for(int j=1;j<n;j++){int s=0;for(int v=0;v<13;v++)s+=wt[group[j][v]]*(cnt[group[j][v]][lab[j][a[j]][v]]-1);if(s>score){score=s;tie.clear();tie.push_back(j);}else if(s==score)tie.push_back(j);}i=tie[rng()%tie.size()];}
  int old=a[i],oldcost=0;for(int v=0;v<13;v++)oldcost+=wt[group[i][v]]*(cnt[group[i][v]][lab[i][old][v]]-1);
  int mincost=1000000;tie.clear();
  for(int b:allowed[i])if(b!=old){int cost=0;for(int v=0;v<13;v++)cost+=wt[group[i][v]]*(cnt[group[i][v]][lab[i][b][v]]-(lab[i][b][v]==lab[i][old][v]));if(cost<mincost){mincost=cost;tie.clear();tie.push_back(b);}else if(cost==mincost)tie.push_back(b);}
  int b=tie[rng()%tie.size()];double temp=2.0-1.8*double(steps%5000)/5000.0;
  if(mincost<=oldcost || uni(rng)<exp(double(oldcost-mincost)/temp)){
   for(int v=0;v<13;v++){cnt[group[i][v]][lab[i][old][v]]--;cnt[group[i][v]][lab[i][b][v]]++;}a[i]=b;
  }
  steps++;
  if(steps%1000==0){for(int g=0;g<91;g++){bool bad=false;for(int c:cnt[g])bad|=c>1;if(bad)wt[g]++;}if(*max_element(wt.begin(),wt.end())>30)for(int &w:wt)w=max(1,w/2);}
 }
 cout<<"STOCH_DONE best "<<best<<" steps "<<steps<<" restarts "<<restarts<<" seconds "<<elapsed(start)<<"\n";
}

struct Bits{array<uint64_t,6>w{};int count()const{int s=0;for(auto a:w)s+=popcount(a);return s;}bool any()const{for(auto a:w)if(a)return true;return false;}void add(int a){w[a/64]|=1ULL<<(a%64);}Bits intersect(const Bits&b)const{Bits c;for(int i=0;i<6;i++)c.w[i]=w[i]&b.w[i];return c;}bool intersects(const Bits&b)const{for(int i=0;i<6;i++)if(w[i]&b.w[i])return true;return false;}};
struct Exact{
 vector<P> V,X;vector<vector<P>> lifts;vector<vector<array<int,13>>> labels;
 vector<vector<vector<Bits>>> compat;vector<array<array<Bits,16>,13>> bylabel;
 array<Bits,16> initial;array<int,16> choice{},witness{};array<uint64_t,17> depths{};
 Clock::time_point start;double limit;bool stopped=false;uint64_t nodes=0;int maxdepth=0;
 Exact(P h,double sec):V(normals()),limit(sec){
  set<P> reps;for(P x:plane(h))if(x!=P{0,0,0}){P y=x;for(int u:{2,4}){P z;for(int i=0;i<3;i++)z[i]=mod(u*x[i],7);y=min(y,z);}reps.insert(y);}X.assign(reps.begin(),reps.end());
  if(X.size()!=16)throw runtime_error("wrong coarse orbit count");
  array<int,49> orbitid;orbitid.fill(-1);set<int> canon;for(int x=1;x<49;x++)canon.insert(min({x,18*x%49,30*x%49}));int id=0;for(int x:canon){for(int u:{1,18,30})orbitid[x*u%49]=id;id++;}if(id!=16)throw runtime_error("wrong value orbit count");
  lifts.resize(16);labels.resize(16);bylabel.resize(16);
  for(int i=0;i<16;i++)for(int b=0;b<343;b++){
   P H=high(b),q;for(int j=0;j<3;j++)q[j]=X[i][j]+7*H[j];array<int,13> ll;bool ok=true;
   for(int v=0;v<13;v++){int z=mod(dot(V[v],q),49);if(z==0){ok=false;break;}ll[v]=orbitid[z];}
   if(ok){int k=lifts[i].size();lifts[i].push_back(q);labels[i].push_back(ll);initial[i].add(k);for(int v=0;v<13;v++)bylabel[i][v][ll[v]].add(k);}
  }
  int gv=0;while(mod(dot(V[gv],X[0]),7)==0)gv++;
  int z=mod(dot(V[gv],X[0]),7),teich=1;for(int j=0;j<7;j++)teich=teich*z%49;
  initial[0]=initial[0].intersect(bylabel[0][gv][orbitid[teich]]);
  compat.resize(16,vector<vector<Bits>>(16));
  for(int i=0;i<16;i++)for(int j=0;j<16;j++)if(i!=j){
   compat[i][j].resize(lifts[i].size());Bits full;for(int k=0;k<(int)lifts[j].size();k++)full.add(k);
   for(int k=0;k<(int)lifts[i].size();k++){Bits bad;for(int v=0;v<13;v++)for(int w=0;w<6;w++)bad.w[w]|=bylabel[j][v][labels[i][k][v]].w[w];for(int w=0;w<6;w++)compat[i][j][k].w[w]=full.w[w]&~bad.w[w];}
  }
 }
 bool dfs(const array<Bits,16>&dom,unsigned assigned,int depth){
  nodes++;depths[depth]++;maxdepth=max(maxdepth,depth);
  if((nodes&65535)==0 && elapsed(start)>limit){stopped=true;return false;}
  if(depth==16){witness=choice;return true;}
  int i=-1,best=10000;for(int j=0;j<16;j++)if(!(assigned>>j&1)){int c=dom[j].count();if(c<best){best=c;i=j;}}
  if(best==0)return false;
  Bits left=dom[i];
  for(int word=0;word<6;word++)while(left.w[word]){
   int bit=countr_zero(left.w[word]);left.w[word]&=left.w[word]-1;int k=64*word+bit;
   auto next=dom;bool ok=true;unsigned mask=assigned|(1U<<i);
   for(int j=0;j<16;j++)if(!(mask>>j&1)){next[j]=next[j].intersect(compat[i][j][k]);if(!next[j].any()){ok=false;break;}}
   if(ok){choice[i]=k;if(dfs(next,mask,depth+1))return true;if(stopped)return false;}
  }
  return false;
 }
 void run(P h){
  cout<<"EXACT_START plane "<<h[0]<<h[1]<<h[2]<<" domains ";for(auto b:initial)cout<<b.count()<<" ";cout<<"\n"<<flush;
  start=Clock::now();bool ok=dfs(initial,0,0);
  cout<<(ok?"SAT":stopped?"UNKNOWN":"UNSAT")<<" plane "<<h[0]<<h[1]<<h[2]<<" nodes "<<nodes<<" maxdepth "<<maxdepth<<" seconds "<<elapsed(start)<<" depths ";for(auto n:depths)cout<<n<<" ";cout<<"\n";
  if(ok){cout<<"POINTS [0,0,0] ";for(int i=0;i<16;i++)for(int u:{1,18,30}){P x=lifts[i][witness[i]];cout<<"["<<x[0]*u%49<<","<<x[1]*u%49<<","<<x[2]*u%49<<"] ";}cout<<"\n";}
  cout.flush();
 }
};

int main(int argc,char**argv){
 if(argc!=7){cerr<<"usage: search stoch|exact seconds seed h0 h1 h2\n";return 2;}
 string mode=argv[1];double sec=stod(argv[2]);uint64_t seed=stoull(argv[3]);P h={stoi(argv[4]),stoi(argv[5]),stoi(argv[6])};
 if(mode=="stoch")stoch(h,sec,seed);else if(mode=="exact"){Exact e(h,sec);e.run(h);}else return 2;
}
