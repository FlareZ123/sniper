// Exact projected score, heuristic annealing. No UNSAT conclusion from search.
#include <array>
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
#include <cmath>
#include <chrono>
using namespace std;
using Mask=uint16_t;
struct World {int pv,bit; array<int,4> rule,hat; bool missed;};
struct View {int i,j,b,d; array<int,6> col; Mask mask=0;};
struct Rule {int i,b,d; unsigned mask; array<vector<int>,8> hit;};
struct Choice{uint8_t loss,cost,A,C;};
Choice table[65536];
vector<Rule> rule;
vector<View> view;
vector<World> world;
int ri[4][8][8],pi[2][8][8];
int bits[6][6];
int loss=0,cost=0;
int pop(unsigned x){return __builtin_popcount(x);}
int sh(int i){return i%2;}
void precompute(){
  for(int a=0;a<6;a++)for(int c=0;c<6;c++)bits[a][c]=(a==0&&c==0)?0:(c==0)?a:(a==0)?5+c:(a==c)?10+a:-1;
  vector<array<int,3>> choices;
  for(int A=0;A<64;A++)if(pop(A)==2)for(int C=0;C<64;C++)if(pop(C)==2){
    int miss=0;for(int a=0;a<6;a++)for(int c=0;c<6;c++)if(bits[a][c]>=0&&!(A>>a&1)&&!(C>>c&1))miss|=1<<bits[a][c];
    choices.push_back({miss,A,C});
  }
  for(int m=0;m<65536;m++){
    int best=100;for(auto p:choices){int l=pop(m&p[0]),c=(p[1]&1)+(p[2]&1),s=3*l+c;
      if(s<best){best=s;table[m]={(uint8_t)l,(uint8_t)c,(uint8_t)p[1],(uint8_t)p[2]};}}
  }
}
void init(){
  for(int i=0;i<4;i++)for(int b=0;b<8;b++)for(int d=0;d<8;d++){
    ri[i][b][d]=-1;if(b&&d&&b!=d)continue;
    ri[i][b][d]=rule.size();rule.push_back({i,b,d,0,{}});
  }
  for(int s=0;s<2;s++)for(int b=1;b<8;b++)for(int d=1;d<8;d++)if(b!=d){
    pi[s][b][d]=view.size();View v{s,s+2,b,d,{}};int k=0;for(int x=0;x<8;x++)if(x!=b&&x!=d)v.col[k++]=x;view.push_back(v);
  }
  for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int c=0;c<8;c++)for(int d=0;d<8;d++){
    if(a==b||a==d||c==b||c==d)continue;
    if(a&&b&&c&&d&&a!=c&&b!=d)continue;
    World w{-1,-1,{ri[0][b][d],ri[1][a][c],ri[2][b][d],ri[3][a][c]},{a,b,c,d},false};
    if(w.rule[0]<0){w.pv=pi[0][b][d];auto &v=view[w.pv];int x=find(v.col.begin(),v.col.end(),a)-v.col.begin(),y=find(v.col.begin(),v.col.end(),c)-v.col.begin();w.bit=bits[x][y];}
    if(w.rule[1]<0){if(w.pv>=0)abort();w.pv=pi[1][a][c];auto &v=view[w.pv];int x=find(v.col.begin(),v.col.end(),b)-v.col.begin(),y=find(v.col.begin(),v.col.end(),d)-v.col.begin();w.bit=bits[x][y];}
    if(w.pv>=0&&w.bit<0)abort();
    int id=world.size();world.push_back(w);
    for(int i=0;i<4;i++)if(w.rule[i]>=0)rule[w.rule[i]].hit[w.hat[i]].push_back(id);
  }
}
bool missed(World &w){for(int i=0;i<4;i++)if(w.rule[i]>=0&&(rule[w.rule[i]].mask>>w.hat[i]&1))return false;return true;}
void recompute(){loss=cost=0;for(auto &v:view)v.mask=0;for(auto &r:rule)cost+=r.mask&1;
  for(auto &w:world){w.missed=missed(w);if(!w.missed)continue;if(w.pv<0)loss++;else view[w.pv].mask|=1<<w.bit;}
  for(auto &v:view){loss+=table[v.mask].loss;cost+=table[v.mask].cost;}
}
void update(int k,int a,int b){auto &r=rule[k];cost-=r.mask&1;r.mask^=(1u<<a)|(1u<<b);cost+=r.mask&1;
  for(int x:{a,b})for(int id:r.hit[x]){auto &w=world[id];bool m=missed(w);if(m==w.missed)continue;w.missed=m;
    if(w.pv<0)loss+=m?1:-1;else{auto &v=view[w.pv];loss-=table[v.mask].loss;cost-=table[v.mask].cost;v.mask^=1<<w.bit;loss+=table[v.mask].loss;cost+=table[v.mask].cost;}
  }
}
void dump(const char*path){int masks[4][8][8]={};for(auto &r:rule)masks[r.i][r.b][r.d]=r.mask;for(auto &v:view){auto c=table[v.mask];for(int x=0;x<6;x++){if(c.A>>x&1)masks[v.i][v.b][v.d]|=1<<v.col[x];if(c.C>>x&1)masks[v.j][v.b][v.d]|=1<<v.col[x];}}
  // Literal check on all required worlds, independent of the cached score.
  int fail=0,cc=0;for(auto &w:world){auto h=w.hat;if(!(masks[0][h[1]][h[3]]>>h[0]&1)&&!(masks[1][h[0]][h[2]]>>h[1]&1)&&!(masks[2][h[1]][h[3]]>>h[2]&1)&&!(masks[3][h[0]][h[2]]>>h[3]&1))fail++;}
  for(int i=0;i<4;i++)for(int b=0;b<8;b++)for(int d=0;d<8;d++){int m=masks[i][b][d];if(pop(m)!=2||(m>>b&1)||(m>>d&1))abort();cc+=m&1;}
  if(fail!=loss||cc!=cost)abort();ofstream o(path);o<<loss<<' '<<cost<<'\n';for(int i=0;i<4;i++)for(int b=0;b<8;b++)for(int d=0;d<8;d++)o<<masks[i][b][d]<<' ';o<<'\n';
}
int main(int argc,char**argv){uint64_t seed=argc>1?stoull(argv[1]):85;int sec=argc>2?stoi(argv[2]):20;const char*path=argc>3?argv[3]:"best.txt";mt19937_64 rng(seed);precompute();init();cerr<<"rules "<<rule.size()<<" views "<<view.size()<<" worlds "<<world.size()<<'\n';
  auto rnd=[&](int n){return (int)(rng()%n);};auto uniform=[&](){return (rng()>>11)*0x1.0p-53;};
  for(auto&r:rule){int a,b;do{a=rnd(8);}while(a==r.b||a==r.d);do{b=rnd(8);}while(b==a||b==r.b||b==r.d);r.mask=(1u<<a)|(1u<<b);}
  ifstream prior(path);if(prior){int oldl,oldc;prior>>oldl>>oldc;int masks[4][8][8];for(int i=0;i<4;i++)for(int b=0;b<8;b++)for(int d=0;d<8;d++)prior>>masks[i][b][d];if(prior)for(auto&r:rule)r.mask=masks[r.i][r.b][r.d];}
  recompute();int bestL=loss,bestC=cost;dump(path);vector<int> best;for(auto&r:rule)best.push_back(r.mask);
  auto start=chrono::steady_clock::now();uint64_t iter=0,stall=0;int pen=5;double T=2.2;
  while(true){
    if((iter&65535)==0){double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(elapsed>=sec)break;
      if(stall>250000){for(size_t k=0;k<rule.size();k++)rule[k].mask=best[k];recompute();stall=0;T=2.8;pen=3+rnd(7);}
      T=max(0.35,T*0.94);}
    int k=rnd(rule.size());auto&r=rule[k];int a,b;do{a=rnd(8);}while(!(r.mask>>a&1));do{b=rnd(8);}while((r.mask>>b&1)||b==r.b||b==r.d);
    int old=pen*loss+cost;update(k,a,b);int delta=pen*loss+cost-old;if(delta>0&&uniform()>=exp(-delta/T))update(k,a,b);
    if(loss<bestL||(loss==bestL&&cost<bestC)){bestL=loss;bestC=cost;best.clear();for(auto&r:rule)best.push_back(r.mask);dump(path);cerr<<iter<<" loss "<<loss<<" cost "<<cost<<'\n';stall=0;if(!loss&&cost<=64)break;}else stall++;
    iter++;
  }
  cerr<<"FINAL "<<bestL<<' '<<bestC<<" iterations "<<iter<<'\n';
}
