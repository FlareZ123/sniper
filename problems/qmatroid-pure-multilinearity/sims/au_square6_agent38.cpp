#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <chrono>
#include <set>
#include <map>
using namespace std;
using u64=uint64_t;
const int N=64, T=1<<18;
int deg(int x){return 31-__builtin_clz((unsigned)x);}
int rem(int x,int y){while(x&&deg(x)>=deg(y))x^=y<<(deg(x)-deg(y));return x;}
int pmul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;}return c;}
vector<int> irreduc(int d){vector<int> p;for(int x=(1<<d)+1;x<(2<<d);x+=2){bool ok=true;for(int y=2;y<(1<<(d/2+1));y++)if(!rem(x,y)){ok=false;break;}if(ok)p.push_back(x);}return p;}
int A[N];
int parity(int x){return __builtin_parity((unsigned)x);}
int encode(int a,int b,int c){return a|(b<<6)|(c<<12);}
int get(int v,int i){return (v>>(6*i))&63;}
int rank4(int m){int basis[4]={},r=0;for(int j=0;j<4;j++){int x=(m>>(4*j))&15;while(x){int k=deg(x);if(basis[k])x^=basis[k];else{basis[k]=x;r++;break;}}}return r;}
vector<int> low;
struct Use{u64 one=0,two=0,three=0;};
struct Search{
 vector<u64> masks;vector<int> caps;vector<vector<int>> points;u64 repeat=0;
 vector<int8_t> tab[N];vector<int> choices[N];
 int val[N]={};u64 nodes[7]={}; u64 trials[7]={};u64 sol=0,commuting=0,notExcluded=0,allBad=0;
 int minGood=64,maxGood=0;map<int,u64> goodhist;
 u64 G[7][1024]={}; vector<int> active[7]; int qmap[64]; u64 pruned[7]={};
 u64 perm(u64 x,int v){
  if(v&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xaaaaaaaaaaaaaaaaULL)>>1);
  if(v&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xccccccccccccccccULL)>>2);
  if(v&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x&0xf0f0f0f0f0f0f0f0ULL)>>4);
  if(v&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x&0xff00ff00ff00ff00ULL)>>8);
  if(v&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x&0xffff0000ffff0000ULL)>>16);
  if(v&32)x=(x<<32)|(x>>32);return x;
 }
 int proj(int b,int code){int v=qmap[b];for(int i=0;i<3;i++)v|=qmap[get(code,i)]<<(4*(i+1));return v;}
 bool extendGood(int k,int b,int code){int v=proj(b,code),hi=v>>6,lo=v&63;for(int w:active[k+1])G[k+1][w]=0;active[k+1].clear();
  for(int w:active[k]){u64 x=G[k][w]&perm(G[k][w^hi],lo);if(x){G[k+1][w]=x;active[k+1].push_back(w);}}
  return !active[k+1].empty();
 }
 void initGood(int first){int R[4]={0,1,A[1],1^A[1]};fill(qmap,qmap+64,-1);vector<int> span={0};for(int r:R)qmap[r]=0;
  int nb=0;for(int k=0;k<6;k++){int b=1<<k;if(qmap[b]>=0)continue;int len=span.size();for(int i=0;i<len;i++){int v=span[i]^b;span.push_back(v);for(int r:R){if(qmap[v^r]>=0)exit(2);qmap[v^r]=i+(1<<nb);}}nb++;}
  if(nb!=4)exit(2);for(int m=0;m<65536;m++)if(rank4(m)>2)G[0][m>>6]|=1ULL<<(m&63);for(int w=0;w<1024;w++)if(G[0][w])active[0].push_back(w);
  if(!extendGood(0,1,first)){fprintf(stderr,"first eliminates all\n");exit(2);}
 }
 bool addUse(Use &u,int id){u64 b=1ULL<<id;if(!(u.one&b)){u.one|=b;return true;}if(!(repeat&b)||u.three&b)return false;if(u.two&b)u.three|=b;else u.two|=b;return true;}
 int amap(int i,int t){return get(val[t],i);}
 // Quotient by the head plane; bottom subspace projected into 4x4 matrices.
 int good(int x){int R[4]={0,x,A[x],x^A[x]};int qmap[64];fill(qmap,qmap+64,-1);vector<int> span={0};for(int r:R)qmap[r]=0;
  int nb=0;for(int k=0;k<6;k++){int b=1<<k;if(qmap[b]>=0)continue;int len=span.size();for(int i=0;i<len;i++){int v=span[i]^b;span.push_back(v);for(int r:R){if(qmap[v^r]>=0){fprintf(stderr,"quotient collision\n");exit(2);}qmap[v^r]=i+(1<<nb);}}nb++;}
  if(nb!=4||span.size()!=16){fprintf(stderr,"quotient dimension\n");exit(2);}
  int piv[16]={};for(int k=0;k<6;k++){int t=1<<k,v=qmap[t];for(int i=0;i<3;i++)v|=qmap[amap(i,t)]<<(4*(i+1));while(v&&piv[deg(v)])v^=piv[deg(v)];if(!v){fprintf(stderr,"projection kernel\n");exit(2);}piv[deg(v)]=v;}
  bool seen[65536]={};int n=0;for(int m:low){int v=m;for(int k=15;k>=0;k--)if((v>>k&1)&&piv[k])v^=piv[k];if(!seen[v]){seen[v]=true;n++;if(n==1024)return 0;}}
  return 1024-n;
 }
 void printsol(){sol++;bool comm=true;for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int t=1;t<64;t++)if(amap(i,amap(j,t))!=amap(j,amap(i,t)))comm=false;commuting+=comm;
  // Count every distinct head plane having a good affine coset; stop early for rejection.
  int firstBad=0;set<array<int,3>> visited;int nGood=0;for(int x=1;x<64;x++){array<int,3> R={x,A[x],x^A[x]};sort(R.begin(),R.end());if(!visited.insert(R).second)continue;int g=good(x);if(g)nGood++;else{firstBad=x;break;}}
  if(firstBad)allBad++;else notExcluded++;
  goodhist[firstBad]++;
  if(sol<=10||!firstBad){printf("sol");for(int k=0;k<6;k++)printf(" %05x",val[1<<k]);printf(" commute=%d firstBad=%d goodBefore=%d\n",comm,firstBad,nGood);fflush(stdout);}
 }
 void dfs(int k,Use used){nodes[k]++;if(k==6){printsol();return;}int b=1<<k;
  for(int code:choices[b]){trials[k]++;Use u=used;bool ok=true;
   for(int r=0;r<b;r++){int v=code^val[r];int id=tab[b+r][v];if(id<0||!addUse(u,id)){ok=false;break;}}
   if(!ok)continue;
   if(!extendGood(k,b,code)){pruned[k+1]++;continue;}
   for(int r=0;r<b;r++)val[b+r]=code^val[r];dfs(k+1,u);
  }
 }
 void run(vector<int> blocks){
  int off=0;fill(A,A+64,0);for(int f:blocks){int d=deg(f);for(int v=0;v<64;v++){int w=(v>>off)&((1<<d)-1);w<<=1;if(w>>d)w^=f;A[v]|=w<<off;}off+=d;}if(off!=6){fprintf(stderr,"bad blocks\n");exit(2);}for(int v=1;v<64;v++)if(!A[v]||A[v]==v){fprintf(stderr,"bad head\n");exit(2);}
  for(int w=1;w<64;w++){
   u64 m=0;for(int v=0;v<64;v++)if(!parity(w&v)&&!parity(w&A[v]))m|=1ULL<<v;
   if(__builtin_popcountll(m)!=16){fprintf(stderr,"bad plane size\n");exit(2);}auto it=find(masks.begin(),masks.end(),m);if(it==masks.end()){masks.push_back(m);caps.push_back(1);vector<int> pts;for(int v=0;v<64;v++)if(m>>v&1)pts.push_back(v);points.push_back(pts);}else caps[it-masks.begin()]++;
  }
  for(int id=0;id<(int)caps.size();id++){if(caps[id]==3)repeat|=1ULL<<id;else if(caps[id]!=1){fprintf(stderr,"bad multiplicity %d\n",caps[id]);exit(2);}}
  for(int t=1;t<64;t++){tab[t].assign(T,-1);for(int w=0;w<(int)masks.size();w++)if(masks[w]>>t&1){for(int a:points[w])if(a&&a!=t){u64 sa=1ULL|(1ULL<<a)|(1ULL<<t)|(1ULL<<(a^t));for(int b:points[w])if(!(sa>>b&1)){u64 sb=sa;for(int x:{0,a,t,a^t})sb|=1ULL<<(b^x);for(int c:points[w])if(!(sb>>c&1)){int v=encode(a,b,c);if(tab[t][v]>=0){fprintf(stderr,"duplicate tuple\n");exit(2);}tab[t][v]=w;if((t&(t-1))==0)choices[t].push_back(v);}}}}}
  int first=-1;for(int v:choices[1])if(first<0||v<first)first=v;val[0]=0;val[1]=first;printf("blocks=");for(int f:blocks)printf(" %x",f);printf(" planes=%zu first=%05x plane=%d choices=%zu\n",masks.size(),first,tab[1][first],choices[2].size());fflush(stdout);
  auto start=chrono::steady_clock::now();initGood(first);Use u;if(!addUse(u,tab[1][first]))exit(2);dfs(1,u);printf("nodes:");for(int k=1;k<=6;k++)printf(" %llu",(unsigned long long)nodes[k]);printf("\ntrials:");for(int k=1;k<6;k++)printf(" %llu",(unsigned long long)trials[k]);printf("\npruned:");for(int k=1;k<=6;k++)printf(" %llu",(unsigned long long)pruned[k]);printf("\nsol=%llu comm=%llu rejected=%llu survivor=%llu firstBad hist:",(unsigned long long)sol,(unsigned long long)commuting,(unsigned long long)allBad,(unsigned long long)notExcluded);for(auto [k,v]:goodhist)printf(" %d:%llu",k,(unsigned long long)v);printf(" elapsed %.3f\n",chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
 }
};
int main(int argc,char** argv){for(int m=0;m<65536;m++)if(rank4(m)<=2)low.push_back(m);printf("lowrank=%zu\n",low.size());
 vector<vector<int>> types;for(int p:irreduc(6))types.push_back({p});for(int p:irreduc(4))types.push_back({7,p});auto cub=irreduc(3);types.push_back({cub[0],cub[1]});for(int p:cub){types.push_back({pmul(p,p)});types.push_back({p,p});}types.push_back({pmul(pmul(7,7),7)});types.push_back({7,pmul(7,7)});types.push_back({7,7,7});
 printf("types=%zu\n",types.size());fflush(stdout);
 if(argc>1){vector<int> fs;for(int i=1;i<argc;i++)fs.push_back(strtol(argv[i],0,0));Search s;s.run(fs);}else for(auto blocks:types){Search s;s.run(blocks);}
}
