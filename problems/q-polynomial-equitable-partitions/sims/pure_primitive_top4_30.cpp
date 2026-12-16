// Four primary primes, d=4, primitive ordered pair (2,4): exact mask relaxation.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std;using Mask=uint64_t;using V=array<int,4>;using Col=array<int,7>;
struct State{int l,h,t;array<int,4> c;};vector<State> st;constexpr int DEG=4,UG=4;
Mask nz,firstmask,axis,M1,M2,B1,B2,B3,ge[4][9],le[4][9],shift[64][64],U;
int first(Mask m){assert(m);return __builtin_ctzll(m);}int pc(Mask m){return __builtin_popcountll(m);}int bits(int m){return __builtin_popcount((unsigned)m);}
template<class F> void each(Mask m,F f){while(m){int i=first(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask n=0;each(m,[&](int i){if(f(i))n|=1ULL<<i;});return n;}
Mask sm(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return 1ULL<<i;return 0;}
bool product(const State&a,const State&b,const State&c){for(int s=0;s<2;s++)if(c.c[s]>a.c[s]+b.c[s]||c.c[s+2]>a.c[s+2]+b.c[s]||c.c[s+2]>a.c[s]+b.c[s+2])return false;return true;}
void initStates(){st.push_back({0,1,2,{0,0,1,1}});st.push_back({0,2,2,{0,0,2,2}});for(int a=1;a<=DEG;a++)for(int b=a;b<=DEG;b++)if(a==b)st.push_back({a,b,3,{a,a,a,a}});else{st.push_back({a,b,0,{a,b,a,b}});st.push_back({a,b,1,{b,a,b,a}});if(b<=a+2)st.push_back({a,b,2,{a,a,b,b}});}
 assert(st.size()<64);nz=((1ULL<<st.size())-1)^3;firstmask=select(nz,[](int i){return st[i].l==1;});M1=sm(1,2,2);M2=sm(2,3,2);B1=sm(1,3,2);B2=sm(2,4,2);B3=sm(3,5,2);U=sm(2,UG,0);
 axis=select(nz,[](int i){return st[i].c[0]<=2&&st[i].c[1]<=2&&st[i].c[2]<=3&&st[i].c[3]<=3;})&~B1;
 for(int i=0;i<(int)st.size();i++)for(int k=0;k<4;k++)for(int v=0;v<=8;v++){if(st[i].c[k]<=v)le[k][v]|=1ULL<<i;if(st[i].c[k]>=v)ge[k][v]|=1ULL<<i;}
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++)if(product(st[i],st[j],st[k])&&product(st[i],st[k],st[j])&&product(st[j],st[k],st[i]))shift[i][j]|=1ULL<<k;
}
vector<Col> cols;void initCols(){Col c{};auto rec=[&](auto&&self,int i,int mx)->void{if(i>DEG||i>=7){if(mx==0)return;if(UG==4&&c[3]!=c[4])return;for(int z=0;z<=mx;z++){c[0]=z;cols.push_back(c);}return;}for(int k=0;k<=mx+1;k++){c[i]=k;self(self,i+1,max(mx,k));}};c[1]=0;rec(rec,2,0);}
bool coarser(const Col&a,const Col&b){for(int i=1;i<=DEG;i++)for(int j=i+1;j<=DEG;j++)if(b[i]==b[j]&&a[i]!=a[j])return false;return true;}
bool resok(int a,int b,const Col&f){auto x=st[a],y=st[b];int xl=f[x.l],xh=f[x.h],yl=f[y.l],yh=f[y.h];if(!((xl==yl&&xh==yh)||(xl==yh&&xh==yl)))return false;if(x.t!=2&&y.t!=2&&f[x.c[0]]!=f[y.c[0]])return false;return true;}
bool traceok(int i,int j,const array<Col,4>&c){auto a=st[i],b=st[j];if(a.l==0||b.l==0)return false;if(a.l==b.l&&a.h==b.h)return true;if(a.l==b.l||a.l==b.h||a.h==b.l||a.h==b.h)return false;if(a.l==a.h&&b.l==b.h)return false;for(int p=0;p<4;p++){int cc[7]={};auto f=c[p];cc[f[a.l]]++;cc[f[a.h]]++;cc[f[b.l]]--;cc[f[b.h]]--;int nonz=0;for(int k:cc)nonz+=(k!=0);if(nonz==2)return false;}return true;}
bool cut(Mask&x,Mask m,bool&chg){Mask v=x&m;if(x!=v){x=v;chg=true;}return x!=0;}
struct Model{array<Col,4> c;int sigma,ma,mb,coatom;array<Mask,16>d;array<Mask,4>ax;Mask wa,wb;bool tr[4][4]={};Mask trOK[64]={},res[4][64]={};
 Model(array<Col,4> cs,int sg,int a,int b,int co):c(cs),sigma(sg),ma(a),mb(b),coatom(co){
  for(int p=0;p<4;p++)for(int q=0;q<4;q++)tr[p][q]=p!=q&&coarser(c[p],c[q]);
  for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++){if(traceok(i,j,c))trOK[i]|=1ULL<<j;for(int p=0;p<4;p++)if(resok(i,j,c[p]))res[p][i]|=1ULL<<j;}
  for(int m=0;m<16;m++){
   Mask z=nz;if(m||sigma==1)z&=~(B1|B2|B3);if(DEG==4)z&=~B2;if(DEG==5)z&=~B3;
   z&=le[2][4]; // covering sheet0 pair, at least one pure0
   if(UG==4){z&=ge[1][bits(m)];if(bits(m)>=2)z&=~le[1][1];}
   else if(bits(m)>=3)z&=~le[1][1];
   if(bits(m)>=3||(m|ma)==15||(m|mb)==15)z&=le[2][3];
   if(coatom>=0&&bits(m)==3&&m!=(15^(1<<coatom)))z&=~firstmask;
   if(m==15)z=U;
   if(!m)z|=1ULL<<(sigma-1);
   d[m]=z;
  }
  wa=d[ma]&le[0][1];wb=d[mb]&le[0][1];
  for(int p=0;p<4;p++){
   ax[p]=axis&d[1<<p];auto f=c[p];Mask org=1ULL<<(sigma-1);int oi=first(org);ax[p]&=res[p][oi];
   bool early=f[1]!=f[2]&&f[1]!=f[3],present=early&&(f[0]==f[1]||f[sigma]==f[1]);
   if(early){if(!present&&(sigma!=2||f[0]!=f[2]||f[3]!=f[2]||f[4]!=f[1]))ax[p]=0;else ax[p]&=present?M1:(M2|sm(2,2,3));}
   // Every primary has at least one nonscalar axis rank (not necessarily the unit rank).
   Mask witness=axis&res[p][oi]&select(nz,[](int i){return st[i].l!=st[i].h;});
   if(early)witness&=present?M1:M2;
   ax[p]=select(ax[p],[&](int s){return bool(shift[s][s]&witness&res[p][s]);});
  }
 }
 bool triangle(Mask&a,Mask&b,Mask&k,bool&chg,Mask relation[64]=nullptr)const{Mask x=0,y=0,z=0;each(a,[&](int i){Mask bm=b;if(relation)bm&=relation[i];each(bm,[&](int j){Mask km=shift[i][j]&k;if(km){x|=1ULL<<i;y|=1ULL<<j;z|=km;}});});return x&&cut(a,x,chg)&&cut(b,y,chg)&&cut(k,z,chg);}
 bool globalGates(bool&chg){
  bool last=false;for(int m=0;m<16;m++)if(d[m]&select(nz,[](int i){return st[i].h==DEG;}))last=true;if(!last)return false;
  for(int p=0;p<4;p++){
   Mask all=0;bool mixed=false;for(int m=1;m<16;m++)if(m>>p&1){all|=d[m];if(d[m]&M1)mixed=true;}
   if(!mixed){if(!cut(ax[p],sm(1,2,0)|sm(1,2,1),chg))return false;for(int m=1;m<16;m++)if(m>>p&1)if(!cut(d[m],select(nz,[](int i){return st[i].t!=2;}),chg))return false;}
   auto sig=[&](int i,int q){int a=c[q][st[i].l],b=c[q][st[i].h];return 8*min(a,b)+max(a,b);};
   int sig0=-1;bool varied=false;each(all,[&](int i){int z=sig(i,p);if(sig0<0)sig0=z;else if(sig0!=z)varied=true;});if(!varied)return false;
   bool everything=true;for(int q=0;q<4;q++)if(q!=p){if(!tr[p][q]){int sigs[64];fill(sigs,sigs+64,-1);bool can=true;each(all,[&](int i){int a=sig(i,q),b=sig(i,p);if(sigs[a]<0)sigs[a]=b;else if(sigs[a]!=b)can=false;});if(can){tr[p][q]=true;chg=true;}}if(!tr[p][q])everything=false;}
   if(everything)return false;
  }return true;
 }
 bool prop(){bool chg=true;while(chg){chg=false;for(int m=0;m<16;m++)if(!d[m])return false;for(int p=0;p<4;p++)if(!ax[p])return false;if(!(d[0]&(1ULL<<(sigma-1))))return false;
   if(!cut(wa,d[ma],chg)||!cut(wb,d[mb],chg))return false;
   Mask u=U;if(!triangle(wa,wb,u,chg))return false;
   // At least one pure0 first factor (forced by U, also enforced explicitly).
   if(!(wa&ge[1][2])){if(!cut(wb,ge[1][2],chg))return false;}
   if(!(wb&ge[1][2])){if(!cut(wa,ge[1][2],chg))return false;}
   for(int p=0;p<4;p++){
    int bit=1<<p;auto f=c[p];bool early=f[1]!=f[2]&&f[1]!=f[3],present=early&&(f[0]==f[1]||f[sigma]==f[1]);
    if(!cut(ax[p],d[bit],chg))return false;
    if((ma&bit)&&!(wa&~le[2][1]))if(!cut(ax[p],le[2][2],chg))return false;
    if((mb&bit)&&!(wb&~le[2][1]))if(!cut(ax[p],le[2][2],chg))return false;
    // All states in a mask must have some state in the flipped mask, with the actual unit axis as difference.
    for(int m=0;m<16;m++)if(!(m&bit)){
     int n=m|bit;Mask a=0,b=0,k=0;bool sameTrace=false;for(int q=0;q<4;q++)if((m>>q&1)&&tr[q][p])sameTrace=true;
     each(d[m],[&](int i){Mask bm=d[n]&res[p][i];if(sameTrace)bm&=trOK[i];each(bm,[&](int j){if(present&&st[i].l!=0){auto x=st[i],y=st[j];if((x.l==1)!=(y.l==1)||(x.h==1)!=(y.h==1))return;for(int s=0;s<2;s++)if((x.c[s+2]==1&&y.c[s]!=1)||(y.c[s+2]==1&&x.c[s]!=1))return;}
      Mask km=shift[i][j]&ax[p];if(km){a|=1ULL<<i;b|=1ULL<<j;k|=km;}});});
     if(!a||!cut(d[m],a,chg)||!cut(d[n],b,chg)||!cut(ax[p],k,chg))return false;
    }
    for(int m=1;m<16;m++)if(m&bit){Mask a=0,k=0;each(ax[p],[&](int s){Mask bm=d[m];if((1ULL<<s)==M2)bm&=~firstmask|M1;if(bm){a|=bm;k|=1ULL<<s;}});if(!a||!cut(d[m],a,chg)||!cut(ax[p],k,chg))return false;}
   }
   if(!globalGates(chg))return false;
   // Every singleton sheet-one unit mask must have a first witness when UG=4.
   if(UG==4){for(int p=0;p<4;p++)if(!(d[1<<p]&le[1][1]))return false;}

  }return true;
 }
};
bool greatest(const array<Col,4>&c){for(int p=0;p<4;p++){bool all=true;for(int q=0;q<4;q++)if(!coarser(c[p],c[q]))all=false;if(all)return true;}return false;}
uint64_t tuples=0,covers=0,models=0,surv=0;
int main(){initStates();initCols();array<Col,4> cs{};
 auto rec=[&](auto&&self,int p,int lo)->void{if(p<4){for(int i=lo;i<(int)cols.size();i++){cs[p]=cols[i];self(self,p+1,i);}return;}
  if(greatest(cs))return;
  for(int sig=1;sig<=2;sig++){
   tuples++;int sat=0;for(int q=0;q<4;q++){auto f=cs[q];if(f[1]!=f[2]&&f[1]!=f[3]&&(f[0]==f[1]||f[sig]==f[1]))sat++;}
   if(sat>1)continue;
   for(int a=1;a<15;a++)for(int b=a+1;b<15;b++)if((a|b)==15){covers++;
    if(bits(a)==3&&bits(b)==3)continue;
    vector<int> cos;if(bits(a)==3)cos.push_back(first(15^a));else if(bits(b)==3)cos.push_back(first(15^b));else for(int q=0;q<4;q++)cos.push_back(q);
    for(int co:cos){models++;Model md(cs,sig,a,b,co);if(md.prop()){surv++;cout<<"survivor "<<sig<<' '<<a<<' '<<b<<' '<<co<<'\n';}}
   }
  }
 };rec(rec,0,0);cout<<"tuples="<<tuples<<" covers="<<covers<<" models="<<models<<" survivors="<<surv<<'\n';return surv?1:0;}
