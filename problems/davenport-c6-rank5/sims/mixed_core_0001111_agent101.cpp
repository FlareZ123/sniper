#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
const int N=243;
uint8_t A[N][N],negv[N];
int pow3[5]={1,3,9,27,81};
using B=bitset<N>;
B cube,shiftcube[N];
int addv(int a,int b){int x=0,m=1;for(int j=0;j<5;j++){x+=((a%3+b%3)%3)*m;a/=3;b/=3;m*=3;}return x;}
void prep(){for(int a=0;a<N;a++){negv[a]=addv(a,a);for(int b=0;b<N;b++)A[a][b]=addv(a,b);}for(int i=0;i<32;i++){int x=0;for(int j=0;j<5;j++)if(i>>j&1)x+=pow3[j];cube[x]=1;}for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(cube[b])shiftcube[a][A[a][b]]=1;}

struct Pattern{
  uint32_t mask[32]{};int cs=0;unsigned bvals=0;
  explicit Pattern(const string&s){const int G[7]={3,5,7,8,10,12,14};for(int i=0;i<7;i++)cs=(cs+(s[i]-'0'))%3;for(int m=0;m<128;m++){int g=0,c=0;for(int i=0;i<7;i++)if(m>>i&1){g^=G[i];c+=s[i]-'0';}mask[g]|=1u<<(c%3);}for(int c=0;c<3;c++)if(mask[0]>>c&1)bvals|=1u<<c;}
};
struct Pair{
  int a;B sums;array<B,N> F;
  Pair(int aa,const vector<int>&all):a(aa){sums[0]=1;for(int b:all)if(b!=a){B t=sums;for(int x=0;x<N;x++)if(sums[x])t[A[x][b]]=1;sums=t;}for(int x=0;x<N;x++)if(sums[x])for(int y=0;y<N;y++)F[y][negv[A[x][y]]]=1;}
};

struct Scan{
  Pattern P;array<int,9> seq;int T=0;vector<int> vals;vector<Pair> pairs;array<int,9> pi{};
  long long configs=0;bool found=false;
  Scan(const array<int,9>&g,const Pattern&p):P(p),seq(g){for(int x:g)T=A[T][x];vals.assign(g.begin(),g.end());sort(vals.begin(),vals.end());vals.erase(unique(vals.begin(),vals.end()),vals.end());for(int a:vals)pairs.emplace_back(a,vals);for(int i=0;i<9;i++)pi[i]=int(lower_bound(vals.begin(),vals.end(),g[i])-vals.begin());}
  B coreAllowed(const Pair&q,const int*v,int g)const{B b;b.set();for(int c=0;c<3;c++)if(P.mask[g]>>c&1)b &= ~q.F[v[1+3*c]];return b;}
  bool interiorFeasible(const Pair&q,const int*v,int g)const{B b=coreAllowed(q,v,g);for(int x=0;x<N;x++)if(b[x]&&b[A[q.a][negv[x]]])return true;return false;}
  void buildW(const Pair&q,const int*v,int C,array<uint16_t,N>&qm,B&U)const{U.reset();for(int g=0;g<16;g++){B b=coreAllowed(q,v,g),w;if(b.count()>N/2)w.set();else for(int x=0;x<N;x++)if(b[x])for(int y=x;y<N;y++)if(b[y])w[negv[A[C][A[x][y]]]]=1;U|=w;for(int z=0;z<N;z++)if(w[z])qm[z]|=uint16_t(1u<<g);}}
  bool xorPossible(const vector<int>&ext,int w,int target,const vector<array<uint16_t,N>>&qm)const{uint16_t dp=1;for(int i:ext){uint16_t next=0,mask=qm[pi[i]][w];for(int x=0;x<16;x++)if(dp>>x&1)for(int q=0;q<16;q++)if(mask>>q&1)next|=uint16_t(1u<<(x^q));dp=next;if(!dp)return false;}return (dp>>target)&1;}
  bool dfs(int at,int count,int gi,int g,const array<array<bool,3>,9>&feas,const vector<B>&U,const vector<array<uint16_t,N>>&qm,B common,vector<int>&ext,vector<int>&inside,int&ww){if(at==9){if((count&1)==0||ext.empty())return false;for(int w=0;w<N;w++)if(common[w]&&xorPossible(ext,w,g,qm)){ww=w;return true;}return false;}if(feas[pi[at]][gi]){inside.push_back(at);if(dfs(at+1,count+1,gi,g,feas,U,qm,common,ext,inside,ww))return true;inside.pop_back();}B next=common&U[pi[at]];if(next.any()){ext.push_back(at);if(dfs(at+1,count,gi,g,feas,U,qm,next,ext,inside,ww))return true;ext.pop_back();}return false;}
  bool check(int x,int y){int t=negv[x],z=A[x][negv[y]];t=A[t][negv[z]];int v[9]={0,t,negv[t],z,A[t][z],A[negv[t]][z],negv[z],A[t][negv[z]],A[negv[t]][negv[z]]};int Y=negv[A[T][v[1+3*P.cs]]];
    array<array<bool,3>,9> feas{};bool any=false;const int ig[3]={3,5,7};
    for(size_t k=0;k<pairs.size();k++)for(int j=0;j<3;j++){feas[k][j]=interiorFeasible(pairs[k],v,ig[j]);any|=feas[k][j];}
    if(!any)return false;
    vector<B> U(pairs.size());vector<array<uint16_t,N>> qm(pairs.size());
    for(size_t k=0;k<pairs.size();k++)buildW(pairs[k],v,A[Y][pairs[k].a],qm[k],U[k]);
    for(int j=0;j<3;j++){vector<int> ext,inside;B all;all.set();int ww=-1;if(dfs(0,0,j,ig[j],feas,U,qm,all,ext,inside,ww)){found=true;cerr<<"SURVIVOR pattern=0001111 orbit=";for(int a:seq)cerr<<a<<",";cerr<<" holes="<<x<<","<<y<<" t="<<t<<" z="<<z<<" interiorType="<<ig[j]<<" interiorIndices=";for(int i:inside)cerr<<i<<",";cerr<<" exteriorIndices=";for(int i:ext)cerr<<i<<",";cerr<<" w="<<ww<<"\n";return true;}}
    return false;
  }
  bool run(){B all;all[0]=1;for(int a:seq){B n=all;for(int x=0;x<N;x++)if(all[x])n[A[x][a]]=1;all=n;}B h=cube;for(int x=0;x<N;x++)if(all[x])h|=shiftcube[x];B H=~h;for(int x=0;x<N;x++)if(H[x])for(int y=0;y<N;y++)if(H[y]&&x!=y){configs++;if(check(x,y))return true;}return false;}
};

int main(){prep();Pattern P("0001111");assert(P.bvals==((1u<<1)|(1u<<2)));long long reps=0,totalConfigs=0;int a,b,c,d,orbit,holes;while(cin>>a>>b>>c>>d>>orbit>>holes){array<int,9>g{1,3,9,27,81,a,b,c,d};Scan s(g,P);if(s.run()){cout<<"SURVIVOR reps="<<reps+1<<" priorConfigs="<<totalConfigs<<" currentConfigs="<<s.configs<<"\n";return 0;}totalConfigs+=s.configs;reps++;if(reps%100==0)cerr<<"progress reps="<<reps<<" configs="<<totalConfigs<<"\n";}assert(reps==3044);assert(totalConfigs==2853282);cout<<"NO ONE-PAIR-COMPATIBLE MIXED TYPE ASSIGNMENT: reps="<<reps<<" ordered hole configurations="<<totalConfigs<<"\n";return 0;}
