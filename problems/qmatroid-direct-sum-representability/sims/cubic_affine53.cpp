// Exact conditional search for cubic-ratio mixed endpoint in GF(4^9).
// Each (b,e) pair tests all c in K by affine images of universal bad sets.
// A heuristic selection of (b,e) pairs is NOT an exhaustive negative theorem.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <unordered_set>
using namespace std;
constexpr int Q=1<<18, E=64, F=4;
int m512[512][512], qlog[Q], qexp[2*(Q-1)];
int b2e[Q], e2b[Q], subE[E], subF[4]={0,1,512,513}, em[E][E], ei[E];
int r, re, re2, theta=2, th2;
uint32_t masks[E];
int binmul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&512)a^=529;}return x;}
int rawmul(int a,int b){int x=a&511,y=a>>9,z=b&511,w=b>>9;int p=m512[x][z],q=m512[y][w],s=m512[x^y][z^w];return (p^q)|((s^p)<<9);}
int rawpow(int a,int n){int z=1;while(n){if(n&1)z=rawmul(z,a);a=rawmul(a,a);n>>=1;}return z;}
int mul(int a,int b){return a&&b?qexp[qlog[a]+qlog[b]]:0;}
int inv(int a){assert(a);return qexp[Q-1-qlog[a]];}
int escale(int a,int b){return em[a][b];}
int qcode(int a){return subF[a];}
int ecode(int a){return (a&1)|((a&2)<<8);}
int evalpolyE(int a){int z=0;for(int j=2;j>=0;j--)z=mul(z,r)^subF[(a>>(2*j))&3];return z;}
void setup(){
 for(int a=0;a<512;a++)for(int b=0;b<512;b++)m512[a][b]=binmul(a,b);
 int g=2;for(;;g++){bool ok=true;for(int p:{3,7,19,73})if(rawpow(g,(Q-1)/p)==1)ok=false;if(ok)break;}
 int v=1;vector<char> seen(Q);for(int i=0;i<Q-1;i++){assert(v&&!seen[v]);seen[v]=1;qlog[v]=i;qexp[i]=qexp[i+Q-1]=v;v=rawmul(v,g);}assert(v==1);cerr<<"primitive "<<g<<"\n";
 r=336;assert(rawpow(r,7)==1&&r!=1);re=4;re2=16;th2=mul(theta,theta);
 for(int i=0;i<E;i++)subE[i]=evalpolyE(i);
 for(int i=0;i<E;i++)for(int j=0;j<E;j++){int z=mul(subE[i],subE[j]);int k=find(subE,subE+E,z)-subE;assert(k<E);em[i][j]=k;if(i&&k==1)ei[i]=j;}
 for(int i=0;i<Q;i++){int x=subE[i&63]^mul(theta,subE[(i>>6)&63])^mul(th2,subE[i>>12]);e2b[i]=x;b2e[x]=i;}
 for(int i=0;i<Q;i++)assert(e2b[b2e[i]]==i);
 int mf[4][4];for(int i=0;i<4;i++)for(int j=0;j<4;j++)mf[i][j]=em[i][j];
 int count=0;
 for(int f=1;f<E;f++){int first=0;while(((f>>(2*first))&3)==0)first++;if(((f>>(2*first))&3)!=1)continue;
  for(int z=0;z<E;z++){int d=0;for(int j=0;j<3;j++)d^=mf[(f>>(2*j))&3][(z>>(2*j))&3];if(!d)masks[z]|=1u<<count;}count++;}
 assert(count==21);
}
struct Dir{array<int,5> u;int p,t,l,li,xp0,xp1;vector<uint32_t> bad;};
vector<Dir> dirs;
uint32_t quotient_mask(const Dir &D,int z1,int z2,int z3){
 int vv[5]={D.xp0^em[re][z1]^em[re2][z2],z1,z2,D.xp1^em[re][z3],z3};
 uint32_t m=(1u<<21)-1;int vp=vv[D.p];
 for(int i=0;i<5;i++)if(i!=D.p)m &= masks[vv[i]^em[D.u[i]][vp]];
 return m;
}
void prepdirs(){
 for(int code=1;code<1024;code++){Dir D;for(int i=0;i<5;i++)D.u[i]=(code>>(2*i))&3;D.p=0;while(!D.u[D.p])D.p++;if(D.u[D.p]!=1)continue;
  int x0=D.u[0]^em[re][D.u[1]]^em[re2][D.u[2]],x1=D.u[3]^em[re][D.u[4]];
  int x=subE[x0]^mul(theta,subE[x1]);assert(x);D.xp0=x1?1:0;D.xp1=x1?0:1;
  D.t=mul(x1?1:theta,inv(x));D.l=mul(D.t,subE[x1])^subE[D.xp1];assert(D.l);D.li=inv(D.l);
  for(int z=0;z<Q;z++)if(quotient_mask(D,z&63,(z>>6)&63,z>>12))D.bad.push_back(z);
  dirs.push_back(move(D));
 }
 assert(dirs.size()==341);
 long total=0;for(auto&D:dirs)total+=D.bad.size();cerr<<"bad set points "<<total<<" mean "<<double(total)/(341*Q)<<"\n";
 // Put high-failure-probability directions first, randomize equal sizes.
 mt19937 gen(72913);shuffle(dirs.begin(),dirs.end(),gen);stable_sort(dirs.begin(),dirs.end(),[](auto&a,auto&b){return a.bad.size()>b.bad.size();});
}
struct Pair {int b,e,b0,b1,b2,e0,e1,e2,dinv;
 bool init(int B,int C){b=B;e=C;int x=b2e[b],y=b2e[e];b0=x&63;b1=(x>>6)&63;b2=x>>12;e0=y&63;e1=(y>>6)&63;e2=y>>12;
  int dt=em[b1][e2]^em[b2][e1];if(!dt)return false;dinv=ei[dt];return true;}
 bool bad(const Dir&D,int c,int base) const {int z=b2e[base^mul(D.l,c)],a=z&63,h=(z>>6)&63,k=z>>12;
  int z2=em[dinv][em[e2][h]^em[e1][k]],z3=em[dinv][em[b2][h]^em[b1][k]],z1=a^em[b0][z2]^em[e0][z3];
  return quotient_mask(D,z1,z2,z3)!=0;}
 int base(const Dir&D) const{return mul(D.t,subF[D.u[1]]^mul(b,subF[D.u[2]])^mul(e,subF[D.u[4]]));}
 int score(int c,int lim=341)const{int s=0;for(auto&D:dirs)if(bad(D,c,base(D))&&++s>lim)return s;return s;}
};
// Complete conditional search. Each bad c is counted exactly once per direction,
// since the map z -> c is a bijection. Threshold never removes a point of
// score <= threshold; remaining points are directly scored after sparse switch.
pair<int,int> search(const Pair&P,int lim){
 vector<unsigned char> failures(Q);int alive=Q;vector<int> active;int j=0;
 for(;j<(int)dirs.size();j++){
  const Dir&D=dirs[j];int A[64],B[64],C[64];int shift=mul(D.li,P.base(D));
  int lb=mul(D.li,P.b),le=mul(D.li,P.e);
  for(int z=0;z<64;z++){A[z]=mul(D.li,subE[z])^shift;B[z]=mul(lb,subE[z]);C[z]=mul(le,subE[z]);}
  // z2,z3 change slowly; grouping is unnecessary because the three tables are small.
  for(uint32_t z:D.bad){int c=A[z&63]^B[(z>>6)&63]^C[z>>12];if(failures[c]<=lim){if(++failures[c]>lim)alive--;}}
  if(!alive)return {lim+1,-1};
  if(alive<=1200){j++;break;}
 }
 int best=lim+1,c0=-1;for(int c=0;c<Q;c++)if(failures[c]<=lim){int s=failures[c];for(int k=j;k<(int)dirs.size()&&s<best;k++)s+=P.bad(dirs[k],c,P.base(dirs[k]));if(s<best){best=s;c0=c;}}
 if(c0!=-1)assert(P.score(c0)==best);
 return {best,c0};
}
// Exact orbit representatives of the E-projective lines of K/E under binary Frobenius.
void orbits(){
 vector<int> cls(Q,-1), reps;
 for(int a=0;a<Q;a++)if((b2e[a]>>6)!=0&&cls[a]<0){int id=reps.size();reps.push_back(a);for(int k=1;k<64;k++)for(int l=0;l<64;l++){int v=mul(a,subE[k])^subE[l];assert(cls[v]==-1);cls[v]=id;}}
 assert(reps.size()==65);vector<bool>seen(65);
 for(int i=0;i<65;i++)if(!seen[i]){int j=i,k=0;do{assert(!seen[j]);seen[j]=true;k++;j=cls[mul(reps[j],reps[j])];}while(j!=i);int a=reps[i];cout<<"theta "<<a<<" orbit "<<k<<" cubeE "<<((b2e[mul(mul(a,a),a)]>>6)==0)<<"\n";}
}
int main(int argc,char**argv){
 if(argc>4)theta=stoi(argv[4]);setup();if(argc>1&&string(argv[1])=="orbits"){orbits();return 0;}prepdirs();uint64_t seed=argc>1?stoull(argv[1]):5304;int iters=argc>2?atoi(argv[2]):1000;int lim=argc>3?atoi(argv[3]):7;int mode=argc>5?atoi(argv[5]):0;mt19937_64 gen(seed);
 int glob=lim+1,b0=0,e0=0,c0=0;uint64_t exact=0;vector<array<int,4>> elite;unordered_set<uint64_t> seen;
 vector<pair<int,int>> fixed;
 if(mode==3){for(int a=0;a<64;a++)for(int b=0;b<64;b++)fixed.push_back({32532^subE[a],98632^subE[b]});shuffle(fixed.begin(),fixed.end(),gen);iters=min(iters,(int)fixed.size());}
 else if(mode){for(int sw=0;sw<2;sw++)for(int a=1;a<64;a++)for(int b=1;b<64;b++)for(int ca=0;ca<(mode==1?1:4);ca++)for(int cb=0;cb<(mode==1?1:4);cb++)fixed.push_back({e2b[(a<<(sw?12:6))|ca],e2b[(b<<(sw?6:12))|cb]});shuffle(fixed.begin(),fixed.end(),gen);iters=min(iters,(int)fixed.size());}
 for(int it=0;it<iters;it++){int b,e;if(mode){b=fixed[it].first;e=fixed[it].second;}else if(it>0&&!elite.empty()&&(gen()%100)<80){auto h=elite[gen()%elite.size()];b=h[1];e=h[2];int flips=1+(gen()%3);for(int k=0;k<flips;k++){int bit=gen()%9;int delta=(1+gen()%3)<<(2*bit);if(gen()&1)b^=delta;else e^=delta;}}else{b=gen()&(Q-1);e=gen()&(Q-1);}
  Pair P;if(!P.init(b,e))continue;uint64_t key=uint64_t(b)*Q+e;if(!seen.insert(key).second)continue;auto [s,c]=search(P,lim);exact++;
  if(c>=0){elite.push_back({s,b,e,c});sort(elite.begin(),elite.end());if(elite.size()>30)elite.resize(30);
   if(s<glob){glob=s;b0=b;e0=e;c0=c;cout<<"BEST "<<s<<" b "<<b<<" e "<<e<<" c "<<c<<" d "<<(e^mul(r,c))<<" it "<<it<<" exact "<<exact<<" theta "<<theta<<endl;}
   if(s==0)return 0;
  }
  if(it%100==99)cout<<"progress "<<it+1<<" exact "<<exact<<" best "<<glob<<" elite "<<elite.size()<<endl;
 }
 cout<<"DONE exact "<<exact<<" best "<<glob<<" b "<<b0<<" e "<<e0<<" c "<<c0<<" theta "<<theta<<endl;
}
