// Full-degree odd mixed endpoint: simultaneous irreducible-modulus sieve.
// Non-scattered dual branch G=(T^i,f_i), deg f_i<=5. Selected f, all p of degree9.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int Q=1<<18;
int m512[512][512], qlog[Q], qexp[2*(Q-1)];
int binmul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&512)a^=529;}return x;}
int rawmul(int a,int b){int x=a&511,y=a>>9,z=b&511,w=b>>9;int p=m512[x][z],q=m512[y][w],s=m512[x^y][z^w];return (p^q)|((s^p)<<9);}
int rawpow(int a,int n){int z=1;while(n){if(n&1)z=rawmul(z,a);a=rawmul(a,a);n>>=1;}return z;}
int kmul(int a,int b){return a&&b?qexp[qlog[a]+qlog[b]]:0;}
int fs[4]={0,1,512,513};
vector<U> moduli;
void initmoduli(){
 for(int a=0;a<512;a++)for(int b=0;b<512;b++)m512[a][b]=binmul(a,b);
 int g=2;for(;;g++){bool ok=true;for(int p:{3,7,19,73})if(rawpow(g,(Q-1)/p)==1)ok=false;if(ok)break;}
 vector<char> seen(Q);int v=1;for(int i=0;i<Q-1;i++){assert(v&&!seen[v]);seen[v]=1;qlog[v]=i;qexp[i]=qexp[i+Q-1]=v;v=rawmul(v,g);}assert(v==1);
 fill(seen.begin(),seen.end(),0);
 for(int a=0;a<Q;a++)if(!seen[a]){
  vector<int> roots;int v=a;do{assert(!seen[v]);seen[v]=1;roots.push_back(v);v=kmul(kmul(v,v),kmul(v,v));}while(v!=a);
  if(roots.size()!=9)continue;
  int p[10]={1};int d=0;for(int r:roots){for(int j=d+1;j>=0;j--)p[j]=(j?p[j-1]:0)^kmul(r,p[j]);d++;}
  U z=0;for(int j=0;j<=9;j++){int c=find(fs,fs+4,p[j])-fs;assert(c<4);z|=c<<(2*j);}assert((z>>18)==1&&(z&3));moduli.push_back(z);
 }
 sort(moduli.begin(),moduli.end());assert(moduli.size()==29120&&adjacent_find(moduli.begin(),moduli.end())==moduli.end());cerr<<"moduli "<<moduli.size()<<"\n";
}
U scale(U x,int c){if(c==0)return 0;if(c==1)return x;U y=((x&0x55555555u)<<1)^((x&0xaaaaaaaau)>>1)^(x&0xaaaaaaaau);return c==2?y:y^x;}
U mul(U a,U b){U s=0;while(b){s^=scale(a,b&3);a<<=2;b>>=2;}return s;}
U products[1024][4096];
bool badpair[4096];
struct Dir{U x;array<int,5> u;int p;};vector<Dir> dirs;
void setup(){initmoduli();for(int a=0;a<1024;a++)for(int b=0;b<4096;b++)products[a][b]=mul(a,b);
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)badpair[a|(b<<6)]=(!a||!b||a==b||scale(a,2)==b||scale(a,3)==b);
 for(int a=1;a<1024;a++){Dir D;D.x=a;for(int j=0;j<5;j++)D.u[j]=(a>>(2*j))&3;D.p=0;while(!D.u[D.p])D.p++;if(D.u[D.p]==1)dirs.push_back(D);}assert(dirs.size()==341);
 mt19937 gen(9531);shuffle(dirs.begin(),dirs.end(),gen);
}
bool insert(U *piv,U a){while(a){int j=(31-__builtin_clz(a))/2;int c=(a>>(2*j))&3;if(!piv[j]){piv[j]=scale(a,c==1?1:5-c);return true;}a^=scale(piv[j],c);}return false;}
int rnk(const U* xs,int n){U piv[11]={};int r=0;for(int i=0;i<n;i++)r+=insert(piv,xs[i]);return r;}
U rem(U *piv,U a){for(int j=10;j>=0;j--)if(piv[j])a^=scale(piv[j],(a>>(2*j))&3);return a;}
using Graph=array<U,5>;
bool initial(const Graph &f){if(rnk(f.data(),5)!=5)return false;U h[8];for(int i=0;i<4;i++){h[i]=f[i+1]^(f[i]<<2);h[4+i]=h[i]<<2;}return rnk(h,8)==8;}
int quotient(const U* piv0,U x){U a=x;for(int j=10;j>=0;j--)if(piv0[j])a^=scale(piv0[j],(a>>(2*j))&3);int z=0,k=0;for(int j=0;j<11;j++)if(!piv0[j]){z|=((a>>(2*j))&3)<<(2*k++);}assert(k==3);return z;}
struct PScore{int s;U p;};
PScore search(const Graph &f,int lim){
 // low 20 bits = modulus, high bits = failure count
 vector<U> cand(moduli.begin(),moduli.end());int forced=0;
 for(const Dir &D:dirs){U y=0;for(int i=0;i<5;i++)y^=scale(f[i],D.u[i]);U piv[11]={};int rank=0;
  for(int i=0;i<5;i++)if(i!=D.p){U h=products[D.x][f[i]]^(y<<(2*i));rank+=insert(piv,h);rank+=insert(piv,h<<2);}
  if(rank<8){if(++forced>lim)return {lim+1,0};continue;}
  int v[10];for(int j=0;j<10;j++)v[j]=quotient(piv,1u<<(2*j))|(quotient(piv,1u<<(2*j+2))<<6);
  // In packed F4^6, field scaling acts independently on each two-bit digit.
  int l[1024],h[1024];l[0]=h[0]=0;for(int a=1;a<1024;a++){int j=__builtin_ctz((U)a)/2,c=(a>>(2*j))&3,b=a^(c<<(2*j));l[a]=l[b]^scale(v[j],c);h[a]=h[b]^scale(v[5+j],c);}
  size_t end=0;for(U p:cand){U q=p+(U(badpair[l[p&1023]^h[(p>>10)&1023]])<<20);if((q>>20)+forced<=lim)cand[end++]=q;}cand.resize(end);
  if(cand.empty())return {lim+1,0};
 }
 U best=*min_element(cand.begin(),cand.end());return {int(best>>20)+forced,best&((1u<<20)-1)};
}
// Literal polynomial mod check for a reported graph/irreducible modulus.
U mod(U a,U p){while(a>>18){int d=(31-__builtin_clz(a))/2;int c=(a>>(2*d))&3;a^=scale(p,c)<<(2*(d-9));}return a;}
int literal_score(const Graph &f,U p){int bad=0;for(const Dir&D:dirs){U y=0;for(int i=0;i<5;i++)y^=scale(f[i],D.u[i]);U h[8];int k=0;for(int i=0;i<5;i++)if(i!=D.p){U d=products[D.x][f[i]]^(y<<(2*i));h[k++]=mod(d,p);h[k++]=mod(d<<2,p);}bad+=rnk(h,8)!=8;}return bad;}
int main(int argc,char**argv){setup();uint64_t seed=argc>1?stoull(argv[1]):5304;int iters=argc>2?atoi(argv[2]):100000,lim=argc>3?atoi(argv[3]):4;mt19937_64 gen(seed);vector<pair<int,Graph>> elite;int glob=lim+1,exact=0,passed=0;
 for(int it=0;it<iters;it++){Graph f;if(!elite.empty()&&gen()%100<90){f=elite[gen()%elite.size()].second;int k=1+gen()%4;while(k--){int j=gen()%5,a=gen()%6;f[j]^=(1+gen()%3)<<(2*a);}}else for(U&x:f)x=gen()%4096;f[0]&=~15u;if(!initial(f))continue;passed++;
  auto res=search(f,lim);exact++;if(res.p){assert(literal_score(f,res.p)==res.s);elite.push_back({res.s,f});sort(elite.begin(),elite.end());if(elite.size()>50)elite.resize(50);if(res.s<glob){glob=res.s;cout<<"BEST "<<glob<<" p "<<res.p<<" f";for(U a:f)cout<<" "<<a;cout<<" it "<<it<<" exact "<<exact<<endl;}if(!res.s)return 0;}
  if(it%1000==999)cout<<"progress "<<it+1<<" exact "<<exact<<" best "<<glob<<" elite "<<elite.size()<<endl;
 }
 cout<<"DONE exact "<<exact<<" best "<<glob<<endl;
}
