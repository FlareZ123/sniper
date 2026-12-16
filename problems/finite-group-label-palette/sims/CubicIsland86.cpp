#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;using Ed=pair<int,int>;
int add4(int x,int y){int z=0;for(int i=0;i<4;i++)z|=((((x>>(2*i))&3)+((y>>(2*i))&3))&3)<<(2*i);return z;}
int rep(int x){return min(x,x^170);}int low(int x){int l=0;for(int i=0;i<4;i++)l|=((x>>(2*i))&1)<<i;return l;}int parity(int x){return __builtin_parity((unsigned)x);}
using Mask=vector<array<U,2>>;array<U,2> lm[16]{};int perm[256][128];
struct E{int u,v,d,g,sign;};
Mask addedge(const Mask&m,const E&e){Mask z=m;for(int g=0;g<(int)m.size();g++)for(int k=0;k<2;k++)for(U s=m[g][k];s;s&=s-1){int r=64*k+__builtin_ctzll(s),t=perm[e.d][r];z[g^e.g][t/64]|=1ull<<(t%64);}return z;}
bool fullclass(const Mask&m,int g,int l){return (m[g][0]&lm[l][0])==lm[l][0]&&(m[g][1]&lm[l][1])==lm[l][1];}
bool universal(const Mask&m,int o){for(int g=0;g<(int)m.size();g++)for(int l=0;l<16;l++)if(parity(g)==parity(l)&&!fullclass(m,g,l)&&!fullclass(m,g^o,l^15))return false;return true;}
struct C{int E;vector<vector<int>>groups;};
vector<C> configs;vector<Ed> nn={{1,2},{1,3},{2,3}};
vector<Ed> active(const C&c){vector<Ed>a={{0,1},{0,2},{0,3}};for(int j=0;j<3;j++)if(c.E>>j&1)a.push_back(nn[j]);for(int i=0;i<(int)c.groups.size();i++)for(int u:c.groups[i])a.emplace_back(u,4+i);return a;}
void configs_init(){for(int E0:{0,1,3}){vector<int> s;int d[4]={0,2,2,2};for(int i=0;i<3;i++)if(E0>>i&1){d[nn[i].first]--;d[nn[i].second]--;}for(int i=1;i<4;i++)for(int k=0;k<d[i];k++)s.push_back(i);set<vector<vector<int>>> seen;vector<vector<int>> g;auto rec=[&](auto&&self,int i)->void{if(i==(int)s.size()){auto gg=g;sort(gg.begin(),gg.end());seen.insert(gg);return;}for(int j=0;j<(int)g.size();j++){g[j].push_back(s[i]);self(self,i+1);g[j].pop_back();}g.push_back({s[i]});self(self,i+1);g.pop_back();};rec(rec,0);for(auto gg:seen)configs.push_back({E0,gg});}}
struct Cut{int bits,req;vector<int> cross;};
struct Search{
 const C&c;int g,N,o;vector<E> er;vector<Cut> cuts;vector<int> cnt;Mask base;unordered_set<string> seen;vector<int> chosen;long long nodes=0,terminal=0,maxdepth=0;bool oddBridge=false;
 E edge(int u,int v,int sign){int d=0,g=0;for(int w:{u,v}){if(w<4)d|=((w==v&&sign)?3:1)<<(2*w);else g|=1<<(w-4);}return {u,v,d,g,sign};}
 Search(const C&cc,int oo):c(cc),g(cc.groups.size()),N(4+g),o(oo){auto a=active(c);base.resize(1<<g);base[0][0]=1;for(auto[u,v]:a)base=addedge(base,edge(u,v,0));for(int u=0;u<N;u++)for(int v=u+1;v<N;v++){er.push_back(edge(u,v,0));if(v<4)er.push_back(edge(u,v,1));}
 for(int m=1;m<(1<<(N-1));m++){int d=0;for(auto[u,v]:a)d+=((m>>u)^(m>>v))&1;int par=parity(m&15)^parity((m>>4)&o);if(d==1&&par){oddBridge=true;return;}int cm=((1<<N)-1)^m;bool sing=false;for(int x:{m,cm})if(__builtin_popcount((unsigned)x)==1){int j=__builtin_ctz((unsigned)x);if(j<4)sing=true;else if(c.groups[j-4].size()==3&&set<int>(c.groups[j-4].begin(),c.groups[j-4].end()).size()==3)sing=true;}
 int req=sing?3:(4+par);if(d>=req)continue;Cut cut{m,req-d,{}};for(int j=0;j<(int)er.size();j++)if(((m>>er[j].u)^(m>>er[j].v))&1)cut.cross.push_back(j);cuts.push_back(cut);cnt.push_back(0);}
 }
 void push(int e){chosen.push_back(e);for(int j=0;j<(int)cuts.size();j++)if(((cuts[j].bits>>er[e].u)^(cuts[j].bits>>er[e].v))&1)cnt[j]++;}
 void pop(){int e=chosen.back();chosen.pop_back();for(int j=0;j<(int)cuts.size();j++)if(((cuts[j].bits>>er[e].u)^(cuts[j].bits>>er[e].v))&1)cnt[j]--;}

 int qperm(int m,int k){int z=0;for(int a=0;a<16;a++)if(m>>a&1)z|=1<<(a^k);return z;}
 bool extended(const Mask&m){
  vector<pair<int,int>> modes;int safe[16]={};auto a=active(c);
  for(int f=0;f<16;f++){int P=0;bool ok=true;for(int j=0;j<g;j++){int F=(f>>c.groups[j][0])&1;for(int u:c.groups[j])if(((f>>u)&1)!=F)ok=false;if(F&&(o>>j&1))P|=1<<j;}if(!ok||(parity(f)^parity(P))!=1)continue;modes.push_back({f,P});for(int q=0;q<16;q++){bool good=true;for(auto[u,v]:a)if(v<4&&(((f>>u)^(f>>v))&1)&&(((q>>u)^(q>>v))&1))good=false;if(good)safe[f]|=1<<q;}}
  int H[16][64]{};for(int P=0;P<(1<<g);P++)for(int k=0;k<2;k++)for(U s=m[P][k];s;s&=s-1){int r=64*k+__builtin_ctzll(s),l=low(r),h=low(r>>1);H[l][P]|=(1<<h)|(1<<(h^15));}
  for(int p=0;p<16;p++)for(int P=0;P<(1<<g);P++)if(parity(p)^parity(P)){int good[16]={};for(auto[f,G]:modes){for(int h=0;h<16;h++)if(H[p^f][P^G]>>h&1)good[f]|=qperm(safe[f],h);}for(int s=0;s<16;s++){int res=0;for(auto[f,G]:modes)res|=qperm(good[f],f&~s);if(res!=65535)return false;}}
  return true;
 }
 void dfs(const Mask&m){if(oddBridge)return;if(universal(m,o))return;string s;for(int e:chosen)s.push_back(char(e+1));sort(s.begin(),s.end());if(!seen.insert(s).second)return;++nodes;maxdepth=max(maxdepth,(long long)chosen.size());int best=-1;for(int j=0;j<(int)cuts.size();j++)if(cnt[j]<cuts[j].req){if(best<0||cuts[j].cross.size()<cuts[best].cross.size()||(cuts[j].cross.size()==cuts[best].cross.size()&&cuts[j].req-cnt[j]>cuts[best].req-cnt[best]))best=j;}
 if(best<0){if(extended(m))return;terminal++;assert((c.E==3&&c.groups==vector<vector<int>>{{2,3}}&&o==0));if(terminal<=20){cout<<"DIAMOND E "<<c.E<<" groups ";for(auto a:c.groups){cout<<"[";for(int j:a)cout<<j;cout<<"]";}cout<<" parity "<<o<<" edges ";for(int e:chosen)cout<<er[e].u<<"-"<<er[e].v<<":"<<er[e].sign<<",";cout<<" depth "<<chosen.size()<<"\n";}return;}
 for(int e:cuts[best].cross){push(e);dfs(addedge(m,er[e]));pop();}
 }
 void run(){if(oddBridge)return;for(int e=0;e<(int)er.size();e++)if(er[e].u==0&&er[e].v>=4){push(e);dfs(addedge(base,er[e]));pop();}}
};
int main(int argc,char**argv){for(int r=0;r<128;r++){int l=low(r);lm[l][r/64]|=1ull<<(r%64);for(int d=0;d<256;d++)perm[d][r]=rep(add4(r,d));}configs_init();int begin=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):configs.size();cout<<"configs "<<configs.size()<<"\n";long long n=0,f=0;for(int i=begin;i<end;i++){const auto&c=configs[i];long long nn=0,ff=0;for(int o=0;o<(1<<(int)c.groups.size());o++)if(!parity(o)){Search s(c,o);if(s.oddBridge)continue;s.run();nn+=s.nodes;ff+=s.terminal;}n+=nn;f+=ff;cout<<"config "<<i<<" E "<<c.E<<" ";for(auto a:c.groups){cout<<"[";for(int j:a)cout<<j;cout<<"]";}cout<<" nodes "<<nn<<" fail "<<ff<<"\n"<<flush;}cout<<"total nodes "<<n<<" diamond fallback "<<f<<"\n";if(begin==0&&end==(int)configs.size()){assert(configs.size()==79&&n==3258&&f==1);cout<<"PASS cubic-island cover, with connected-diamond fallback\n";}}
