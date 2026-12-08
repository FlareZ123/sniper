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

// Exact single-column neighborhoods: for each old direction u_j=0,
// a scattered 3-space T extends by h iff h is outside union_{Fv<=T}(T+Ev).
// If T itself is not scattered that old direction fails for all choices.
int eline[Q];vector<array<int,3>> p3;
void prep_line(){
 for(int x=1;x<Q;x++){int z=b2e[x];int a=z&63;if(!a)a=(z>>6)&63;if(!a)a=z>>12;eline[x]=b2e[mul(x,subE[ei[a]])];}
 for(int i=1;i<64;i++){array<int,3> a={(i&3),((i>>2)&3),(i>>4)};int k=0;while(!a[k])k++;if(a[k]==1)p3.push_back(a);}assert(p3.size()==21);
}
struct Triple{int b,c,e,s;};
// Rank-one F-linear perturbation of arbitrary normal functional l.
// Old directions lie in ker(l), and all changed graph columns are normalized
// by a shear and scale before evaluating the remaining directions.
Triple rankonesearch(Triple T,int lcode,int lim,mt19937_64 &gen,bool randomize){
 int ell[5],lp=0;for(int k=0;k<5;k++)ell[k]=(lcode>>(2*k))&3;while(!ell[lp])lp++;assert(ell[lp]==1);
 int x[5]={1,r,mul(r,r),theta,mul(r,theta)},y[5]={0,1,T.b,T.c,T.e^mul(r,T.c)};
 int xx[4],yy[4],id[4],pos=0;for(int i=0;i<5;i++)if(i!=lp){id[pos]=i;xx[pos]=x[i]^mul(subF[ell[i]],x[lp]);yy[pos]=y[i]^mul(subF[ell[i]],y[lp]);pos++;}
 vector<unsigned char> fails(Q);vector<uint16_t> seen(Q);int forced=0,epoch=0;
 vector<const Dir*> outside;
 for(const Dir &D:dirs){int lu=0;for(int i=0;i<5;i++)lu^=em[ell[i]][D.u[i]];if(lu){outside.push_back(&D);continue;}
  int xu=0,yu=0;for(int k=0;k<5;k++){xu^=mul(x[k],subF[D.u[k]]);yu^=mul(y[k],subF[D.u[k]]);}assert(xu);
  int p=0;while(!D.u[id[p]])p++;
  int h[3],pos=0;for(int k=0;k<4;k++)if(k!=p)h[pos++]=mul(xu,yy[k])^mul(yu,xx[k]);assert(pos==3);
  int vs[21],ids[21],n=0;bool core=true;
  for(auto a:p3){int v=mul(h[0],subF[a[0]])^mul(h[1],subF[a[1]])^mul(h[2],subF[a[2]]);if(!v){core=false;break;}int i=eline[v];for(int k=0;k<n;k++)if(ids[k]==i)core=false;if(!core)break;vs[n]=v;ids[n++]=i;}
  if(!core){if(++forced>lim)return {0,0,0,lim+1};continue;}
  int xi=inv(xu),shift=y[lp]^mul(xi,mul(yu,x[lp]));int hs[3];for(int k=0;k<3;k++)hs[k]=mul(xi,h[k]);++epoch;
  for(int n=0;n<21;n++){auto a=p3[n];int p=0;while(!a[p])p++;int p1=(p+1)%3,p2=(p+2)%3;int v=mul(xi,vs[n]);int vv[64];for(int k=0;k<64;k++)vv[k]=mul(v,subE[k]);
   for(int a1=0;a1<4;a1++)for(int a2=0;a2<4;a2++){int c=shift^mul(hs[p1],subF[a1])^mul(hs[p2],subF[a2]);for(int k=0;k<64;k++){int b=c^vv[k];if(seen[b]!=epoch){seen[b]=epoch;if(fails[b]<=lim)fails[b]++;}}}
  }
 }
 assert(outside.size()==256);int best=lim+1,nb=0;Triple res{0,0,0,lim+1};vector<Triple> choices;
 // Check unperturbed score of old directions as a diagnostic.
 {Pair P;assert(P.init(T.b,T.e));int old=0;for(auto&D:dirs){int lu=0;for(int i=0;i<5;i++)lu^=em[ell[i]][D.u[i]];if(!lu)old+=P.bad(D,T.c,P.base(D));}assert(old==fails[0]+forced||old>lim);}
 int e0=subF[ell[0]],e1=subF[ell[1]],l1=e1^mul(e0,r);
 int h2=subF[ell[2]]^mul(e0,x[2]),h3=subF[ell[3]]^mul(e0,x[3]),h4=subF[ell[4]]^mul(e0,x[4]);
 for(int a=0;a<Q;a++){int s=fails[a]+forced;if(s>lim)continue;int k=1^mul(l1,a);if(!k)continue;int ki=inv(k);int b=mul(ki,y[2]^mul(h2,a)),c=mul(ki,y[3]^mul(h3,a)),d=mul(ki,y[4]^mul(h4,a));int e=d^mul(r,c);Pair P;if(!P.init(b,e))continue;
  int bound=randomize?min(lim,best+1):best-1;for(auto D:outside){if(s>bound)break;s+=P.bad(*D,c,P.base(*D));}
  Triple out{b,c,e,s};if(s<best){best=s;res=out;nb=1;}else if(s==best){if(gen()%++nb==0)res=out;}
  if(randomize&&s<=lim)choices.push_back(out);
 }
 if(randomize){vector<Triple> good;for(auto a:choices)if(a.s<=best+1)good.push_back(a);if(!good.empty())res=good[gen()%good.size()];}
 if(res.s<=lim){Pair P;assert(P.init(res.b,res.e));assert(P.score(res.c)==res.s);}return res;
}
int main(int argc,char**argv){if(argc>1)theta=stoi(argv[1]);setup();prepdirs();prep_line();uint64_t seed=argc>2?stoull(argv[2]):53;int iters=argc>3?atoi(argv[3]):10000;mt19937_64 gen(seed);vector<Triple> pool;int glob=342;
 auto report=[&](Triple T,int it){if(T.s<glob){glob=T.s;cout<<"BEST "<<T.s<<" b "<<T.b<<" e "<<T.e<<" c "<<T.c<<" d "<<(T.e^mul(r,T.c))<<" it "<<it<<" theta "<<theta<<endl;}if(T.s<=3){pool.push_back(T);sort(pool.begin(),pool.end(),[](auto a,auto b){return a.s<b.s;});if(pool.size()>50)pool.resize(50);}};
 Triple T;if(theta==1056)T={49909,1189,65176,1};else if(theta==1028)T={90472,55672,39816,2};else if(theta==1036)T={106732,116960,192040,2};else if(theta==173136)T={32532,118571,98632,2};else T={34981,84419,155069,3};Pair P;assert(P.init(T.b,T.e));assert(P.score(T.c)==T.s);report(T,-1);
 vector<int> ls;for(auto&D:dirs){int l=0;for(int i=0;i<5;i++)l|=D.u[i]<<(2*i);ls.push_back(l);}shuffle(ls.begin(),ls.end(),gen);
 // Complete first neighborhood of the best seed, then best-first random walks.
 Triple root=T;for(int i=0;i<iters;i++){
  bool sweep=i<341;int l=sweep?ls[i]:ls[gen()%ls.size()];if(sweep)T=root;else if(i%11==0||T.s>3){T=pool[gen()%pool.size()];}
  auto A=rankonesearch(T,l,sweep?root.s-1:min(3,T.s+1),gen,!sweep);
  if(A.s<=3){T=A;report(T,i);if(!T.s)return 0;}
  if(i%100==99)cout<<"progress "<<i+1<<" best "<<glob<<" pool "<<pool.size()<<endl;
 }
 cout<<"DONE best "<<glob<<endl;
}
