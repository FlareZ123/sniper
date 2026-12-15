#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
const int N=243; uint8_t A[N][N],negv[N]; int pow3[5]={1,3,9,27,81}; using B=bitset<N>; B cube,shiftcube[N];
int addv(int a,int b){int x=0,m=1;for(int j=0;j<5;j++){x+=((a%3+b%3)%3)*m;a/=3;b/=3;m*=3;}return x;}
void prep(){for(int a=0;a<N;a++){negv[a]=addv(a,a);for(int b=0;b<N;b++)A[a][b]=addv(a,b);}for(int i=0;i<32;i++){int x=0;for(int j=0;j<5;j++)if(i>>j&1)x+=pow3[j];cube[x]=1;}for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(cube[b])shiftcube[a][A[a][b]]=1;}
struct Pattern{uint32_t mask[32]{};int cs=0;unsigned bvals=0;explicit Pattern(const string&s){const int G[7]={3,5,7,8,10,12,14};for(int i=0;i<7;i++)cs=(cs+s[i]-'0')%3;for(int m=0;m<128;m++){int g=0,c=0;for(int i=0;i<7;i++)if(m>>i&1){g^=G[i];c+=s[i]-'0';}mask[g]|=1u<<(c%3);}for(int c=0;c<3;c++)if(mask[0]>>c&1)bvals|=1u<<c;}};
struct Pair{int a;B sums;array<B,N> F;Pair(int aa,const vector<int>&all):a(aa){sums[0]=1;for(int b:all)if(b!=a){B t=sums;for(int x=0;x<N;x++)if(sums[x])t[A[x][b]]=1;sums=t;}for(int x=0;x<N;x++)if(sums[x])for(int y=0;y<N;y++)F[y][negv[A[x][y]]]=1;}};
uint32_t xorPerm(uint32_t x,int q){if(q&1)x=((x&0x55555555u)<<1)|((x>>1)&0x55555555u);if(q&2)x=((x&0x33333333u)<<2)|((x>>2)&0x33333333u);if(q&4)x=((x&0x0f0f0f0fu)<<4)|((x>>4)&0x0f0f0f0fu);if(q&8)x=((x&0x00ff00ffu)<<8)|((x>>8)&0x00ff00ffu);if(q&16)x=(x<<16)|(x>>16);return x;}
uint32_t xorConv(uint32_t dp,uint32_t choices){uint32_t out=0;while(choices){int q=__builtin_ctz(choices);choices&=choices-1;out|=xorPerm(dp,q);}return out;}
struct Scan{Pattern P;array<int,9> seq;int T=0;vector<int> vals;vector<Pair> pairs;array<int,9> pi{};long long configs=0;bool found=false;Scan(const array<int,9>&g,const Pattern&p):P(p),seq(g){for(int x:g)T=A[T][x];vals.assign(g.begin(),g.end());sort(vals.begin(),vals.end());vals.erase(unique(vals.begin(),vals.end()),vals.end());for(int a:vals)pairs.emplace_back(a,vals);for(int i=0;i<9;i++)pi[i]=int(lower_bound(vals.begin(),vals.end(),g[i])-vals.begin());}
 B coreAllowed(const Pair&q,const int*v,int g)const{B b;b.set();for(int c=0;c<3;c++)if(P.mask[g]>>c&1)b &= ~q.F[v[1+3*c]];return b;}
 void buildTypes(const Pair&q,const int*v,int C,array<uint32_t,N>&types,B&U)const{array<B,16>Bq;for(int q0=0;q0<16;q0++)Bq[q0]=coreAllowed(q,v,q0);types.fill(0);U.reset();
  for(int q0=0;q0<16;q0++){B w;if(Bq[q0].count()>N/2)w.set();else for(int x=0;x<N;x++)if(Bq[q0][x])for(int y=x;y<N;y++)if(Bq[q0][y])w[negv[A[C][A[x][y]]]]=1;for(int w0=0;w0<N;w0++)if(w[w0])types[w0]|=uint32_t(1u<<(16+q0));}
  const int gs[3]={3,5,7};for(int gi=0;gi<3;gi++){int g=gs[gi];bool core=false;for(int q0=0;q0<16&&!core;q0++){B b=Bq[q0]&Bq[q0^g];for(int x=0;x<N;x++)if(b[x]&&b[A[q.a][negv[x]]]){core=true;break;}}
   if(core){for(int w0=0;w0<N;w0++)types[w0]|=uint32_t(1u<<g);continue;}
   B W;for(int q0=0;q0<16;q0++){const B &b0=Bq[q0],&b1=Bq[q0^1],&b2=Bq[q0^g],&b3=Bq[q0^g^1];for(int y=0;y<N;y++)if(b0[y]){int z=A[C][negv[y]];if(!b3[z])continue;for(int x=0;x<N;x++)if(b1[x]){int w0=A[x][negv[y]];if(b2[A[z][negv[w0]]])W[w0]=1;}}}for(int w0=0;w0<N;w0++)if(W[w0])types[w0]|=uint32_t(1u<<g);
  }
  for(int w0=0;w0<N;w0++)if(types[w0])U[w0]=1;
 }
 bool check(int x,int y){int t=negv[x],z=A[x][negv[y]];t=A[t][negv[z]];int v[9]={0,t,negv[t],z,A[t][z],A[negv[t]][z],negv[z],A[t][negv[z]],A[negv[t]][negv[z]]};int Y=negv[A[T][v[1+3*P.cs]]];vector<array<uint32_t,N>>types(pairs.size());vector<B>U(pairs.size());for(size_t k=0;k<pairs.size();k++)buildTypes(pairs[k],v,A[Y][pairs[k].a],types[k],U[k]);B common;common.set();for(int i=0;i<9;i++)common &= U[pi[i]];if(common.none())return false;
  for(int w0=0;w0<N;w0++)if(common[w0])for(int gi=0;gi<3;gi++){int g=vector<int>{3,5,7}[gi];uint32_t none=1,used=0;for(int i=0;i<9;i++){uint32_t mask=types[pi[i]][w0],ext=mask&0xffff0000u;bool low=(mask>>g)&1u;uint32_t nnone=xorConv(none,ext),nused=xorConv(used,ext);if(low)nused|=xorPerm(none,g)|xorPerm(used,g);none=nnone;used=nused;if(!none&&!used)break;}if(used&1u){found=true;cerr<<"SURVIVOR pattern=0001111 orbit=";for(int a:seq)cerr<<a<<",";cerr<<" holes="<<x<<","<<y<<" t="<<t<<" z="<<z<<" interiorType="<<g<<" w="<<w0<<"\n";return true;}}
  return false;
 }
 bool run(){B all;all[0]=1;for(int a:seq){B n=all;for(int x=0;x<N;x++)if(all[x])n[A[x][a]]=1;all=n;}B h=cube;for(int x=0;x<N;x++)if(all[x])h|=shiftcube[x];B H=~h;for(int x=0;x<N;x++)if(H[x])for(int y=0;y<N;y++)if(H[y]&&x!=y){configs++;if(check(x,y))return true;}return false;}
};
int main(){prep();Pattern P("0001111");assert(P.bvals==((1u<<1)|(1u<<2)));long long reps=0,totalConfigs=0;int a,b,c,d,orbit,holes;while(cin>>a>>b>>c>>d>>orbit>>holes){array<int,9>g{1,3,9,27,81,a,b,c,d};Scan s(g,P);if(s.run()){cout<<"SURVIVOR reps="<<reps+1<<" priorConfigs="<<totalConfigs<<" currentConfigs="<<s.configs<<"\n";return 0;}totalConfigs+=s.configs;reps++;if(reps%100==0)cerr<<"progress reps="<<reps<<" configs="<<totalConfigs<<"\n";}assert(reps==3044);assert(totalConfigs==2853282);cout<<"NO ONE-PAIR-COMPATIBLE MIXED TYPE ASSIGNMENT: reps="<<reps<<" ordered hole configurations="<<totalConfigs<<"\n";return 0;}
