// Exhaustive scalar-family/all slopes check, with quotient by affine F4 transformations of multiplier.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <chrono>
#include <cstdlib>
using namespace std;
constexpr int Q=1<<18,N=(Q-1)/3,M=(Q/4-1)/3,R=4,Z=2;
constexpr int T[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
int sc0(int a,int x){int z=0;for(int i=0;i<9;i++)z|=T[a][(x>>(2*i))&3]<<(2*i);return z;}
int sh(int x){int h=x>>16;return ((x<<2)&(Q-1))^h^(h<<8);}
int mul0(int a,int b){int z=0;for(int j=8;j>=0;j--)z=sh(z)^sc0((b>>(2*j))&3,a);return z;}
int sc[4][Q], ex[Q-1],lg[Q];
int mul(int a,int b){if(!a||!b)return 0;int x=lg[a]+lg[b];return ex[x>=Q-1?x-(Q-1):x];}
int inv(int a){assert(a);return ex[lg[a]?(Q-1-lg[a]):0];}
int cls(int a){assert(a);return lg[a]%N;}
struct Vec{int x,y;};
Vec add(Vec a,Vec b){return {a.x^b.x,a.y^b.y};}
Vec scale(int c,Vec v){return {sc[c][v.x],sc[c][v.y]};}
int det(Vec a,Vec b){return mul(a.x,b.y)^mul(a.y,b.x);}
int rank4(const array<int,5>& a, array<int,4>& bs){int p[9]{};int n=0;for(int x:a){for(int j=8;j>=0;j--){int d=x>>(2*j)&3;if(!d)continue;if(p[j])x^=sc[d][p[j]];else {p[j]=sc[(d==1?1:d==2?3:2)][x];if(n<4)bs[n]=x;n++;break;}}}return n;}
vector<int> projective(int n){vector<int>out;for(int x=1;x<(1<<(2*n));x++){int i=0;while(((x>>(2*i))&3)==0)i++;if((x>>(2*i)&3)==1)out.push_back(x);}return out;}
int get(const array<int,4>& bs,int co){return sc[co&3][bs[0]]^sc[(co>>2)&3][bs[1]]^sc[(co>>4)&3][bs[2]]^sc[co>>6][bs[3]];}
// for each projective denominator b, exactly 21 representatives a mod span b, up to scale.
struct Pair {uint8_t a,b;};
vector<Pair> pairs;
vector<int> p4=projective(4);
int pi[256];
// coefficient code for determinant d_i(c)=c*d_i+e_i
struct Dir{array<int,5>d,e;};
vector<Dir> dirs;
int lineOf[N], linePacked[M+1];
uint32_t seen[M+1];
uint32_t epoch=0;
int baseSeen[M+1];
// normalized projective quotient representative (constant digit discarded)
int rep(int a){a&=~3;if(!a)return 0;int i=2;while(((a>>i)&3)==0)i+=2;int d=(a>>i)&3;return sc[d==1?1:d==2?3:2][a];}
int compute(int c, bool report=false){
 ++epoch;int remaining=M;for(int i=1;i<=M;i++)if(baseSeen[i]){seen[i]=epoch;remaining--;}
 int used=0;
 for(const auto& d:dirs){
  array<int,5>t;array<int,4>bs;for(int i=0;i<5;i++)t[i]=mul(c,d.d[i])^d.e[i];
  if(rank4(t,bs)!=4)return -1; // not scattered; all slopes rejected
  int logs[85];for(int i=0;i<85;i++){int x=get(bs,p4[i]);assert(x);logs[i]=cls(x);}
  for(auto p:pairs){int j=logs[p.a]-logs[p.b];if(j<0)j+=N;int m=lineOf[j];assert(m);if(seen[m]!=epoch){seen[m]=epoch;if(--remaining==0)return used+1;}}
  used++;
 }
 if(report||remaining){cout<<"uncovered scalar "<<c<<" remaining "<<remaining;for(int i=1;i<=M;i++)if(seen[i]!=epoch)cout<<' '<<linePacked[i];cout<<endl;}
 return remaining?0:used;
}
int main(int argc,char**argv){
 int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):N;
 for(int i=0;i<Q;i++)for(int j=0;j<4;j++)sc[j][i]=sc0(j,i);
 fill(lg,lg+Q,-1);int z=1;for(int i=0;i<Q-1;i++){assert(lg[z]<0);ex[i]=z;lg[z]=i;z=mul0(z,6);}assert(z==1);for(int i=1;i<Q;i++)assert(lg[i]>=0);
 int lineIndex[Q]{};int n=0;for(int x=4;x<Q;x+=4)if(rep(x)==x){lineIndex[x]=++n;linePacked[n]=x;}assert(n==M);for(int i=0;i<N;i++)lineOf[i]=lineIndex[rep(ex[i])];
 // F4 scalar class representative in the exponent table. The first nonzero coefficient is 1.
 fill(pi,pi+256,-1);for(int i=0;i<85;i++)pi[p4[i]]=i;
 for(int j=0;j<85;j++){int b=p4[j],p=0;while(!(b>>(2*p)&3))p++;for(int i=0;i<85;i++){int a=p4[i];if((a>>(2*p)&3)==0)pairs.push_back({(uint8_t)i,(uint8_t)j});}}
 assert(pairs.size()==1785);
 int r[13];r[0]=1;for(int i=1;i<13;i++)r[i]=mul(R,r[i-1]);int A=1^r[6]^sc[Z][r[12]],B=sc[Z][r[2]]^r[4]^sc[Z][r[10]],b=mul(B,inv(A)),h=mul(r[6],b)^r[4];
 vector<Vec> W={{1,0},{r[2],h},{r[4],b},{r[6],1}};
 array<int,4> t0={1,r[2],r[4],r[6]};int logs[85];for(int i=0;i<85;i++)logs[i]=cls(get(t0,p4[i]));for(auto p:pairs){int j=logs[p.a]-logs[p.b];if(j<0)j+=N;baseSeen[lineOf[j]]=1;}
 // precompute all projective directions; e5 is handled by baseSeen. Start with s != 0, to diversify early masks.
 auto p5=projective(5);vector<int>ord;for(int x:p5)if(x!=256&&x>>8)ord.push_back(x);for(int x:p5)if(!(x>>8))ord.push_back(x);assert(ord.size()==340);
 for(int co:ord){Vec u={0,0};for(int i=0;i<4;i++)u=add(u,scale(co>>(2*i)&3,W[i]));int s=co>>8;Dir d;for(int i=0;i<4;i++){d.d[i]=det(u,W[i]);d.e[i]=sc[s][W[i].x];}d.d[4]=0;d.e[4]=u.x;dirs.push_back(d);}
 // The two-coordinate e5 projection is always injective for any nonzero c.
 int hist[342]{},notscat=0,wins=0;long long used=0;
 for(int j=start;j<end;j++){int n=compute(ex[j]);if(n<0)notscat++;else if(n==0)wins++;else{hist[n]++;used+=n;}if((j-start+1)%1000==0)cerr<<"through "<<j+1<<" wins "<<wins<<" notscat "<<notscat<<" mean "<<double(used)/(j-start+1-notscat-wins)<<endl;}
 cout<<"range "<<start<<" "<<end<<" wins "<<wins<<" early notscat "<<notscat<<" mean "<<double(used)/(end-start-notscat-wins)<<" histogram";for(int i=1;i<=341;i++)if(hist[i])cout<<' '<<i<<':'<<hist[i];cout<<endl;
}
