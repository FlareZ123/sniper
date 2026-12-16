// Full-strip necessary finite-window automaton for {0,1,4}.
// Input: Agent31 catalogue's scalar or planar output. Tests short-relation types.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std; using L=int64_t; using P=array<L,5>;
constexpr int W=78125, SHIFT=3125; // 5^7, 5^5
array<array<uint8_t,7>,W> words;
array<int,W> marks{}, lens{};int generation=0;
uint64_t totalvis=0;
struct Solver{
 P p;int gen,vis=0;bool cyc=false;int longest=0;
 Solver(P p):p(p),gen(++generation){}
 bool has(L x) const {for(L a:p)if(a==x)return true;return false;}
 bool coords(int w,L* u,L* v)const{auto a=words[w];u[0]=0;for(int i=0;i<4;i++){v[i]=u[i]-p[a[2*i]];if(i<3)u[i+1]=v[i]+p[a[2*i+1]];}for(int i=0;i<4;i++){for(int j=0;j<i;j++)if(u[i]==u[j]||v[i]==v[j])return false;for(int j=0;j<4;j++)if(has(u[j]-v[i])!=(j==i||j==i+1))return false;}return true;}
 int dfs(int w){if(marks[w]==gen*2){cyc=true;return 0;}if(marks[w]==gen*2+1)return lens[w];marks[w]=gen*2;++vis;L u[4],v[4];auto a=words[w];u[0]=0;for(int i=0;i<4;i++){v[i]=u[i]-p[a[2*i]];if(i<3)u[i+1]=v[i]+p[a[2*i+1]];}
 int best=0;for(int s=0;s<5;s++){L un=v[3]+p[s];if(!has(un-v[0])||has(un-v[1])||has(un-v[2]))continue;bool ok=true;for(int i=0;i<4;i++)if(un==u[i])ok=false;if(!ok)continue;for(int r=0;r<5;r++){L vn=un-p[r];bool yes=true;for(int i=0;i<4;i++)if(vn==v[i]||has(u[i]-vn))yes=false;if(!yes)continue;int z=(w%SHIFT)*25+s*5+r;int d=dfs(z);if(cyc)return 0;best=max(best,1+d);}}
 marks[w]=gen*2+1;return lens[w]=best;}
 // Enumerate all possible starting words. Only adjacent-distinct words can be valid.
 int run(){for(int w=0;w<W;w++){if(marks[w]>=gen*2)continue;auto a=words[w];bool good=true;for(int i=1;i<7;i++)if(a[i]==a[i-1])good=false;if(!good)continue;L u[4],v[4];if(!coords(w,u,v))continue;int d=dfs(w);if(cyc){totalvis+=vis;return -1;}longest=max(longest,d);}totalvis+=vis;return longest;}
};
bool shortrel(P p){array<L,35>a{};int n=0;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)a[n++]=p[i]+p[j]+p[k];assert(n==35);sort(a.begin(),a.end());return adjacent_find(a.begin(),a.end())!=a.end();}
int main(int argc,char**argv){for(int w=0;w<W;w++){int q=w;for(int i=6;i>=0;i--){words[w][i]=q%5;q/=5;}}ifstream in(argv[1]);bool planar=atoi(argv[2]);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):999999;int total=0,killed=0,maxlen=0,idx=-1;P p;L x,y;while(in>>x){if(planar){in>>y;p[0]=x+100000*y;}else p[0]=x;for(int i=1;i<5;i++){in>>x;if(planar){in>>y;p[i]=x+100000*y;}else p[i]=x;}idx++;if(idx<start||idx>=end||!shortrel(p))continue;total++;Solver s(p);int d=s.run();if(d>=0){killed++;maxlen=max(maxlen,d);cout<<idx<<" "<<d<<" "<<s.vis<<"\n";}if(total%1000==0)cerr<<total<<" killed="<<killed<<" maxlen="<<maxlen<<" states="<<totalvis<<"\n";}cerr<<"FINAL "<<total<<" killed="<<killed<<" maxlen="<<maxlen<<" states="<<totalvis<<"\n";}
