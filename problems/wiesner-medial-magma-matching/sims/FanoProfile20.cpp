// Exact normalized Fano E=28 histogram population search. C++17, x86 SSE2.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <vector>
#include <numeric>
#include <map>
#include <chrono>
#include <tuple>
#include <set>
#include <emmintrin.h>
using namespace std;
using H=array<uint8_t,8>;using U=uint64_t;using Bits=vector<U>;
const int G[7][7]={{8,2,2,0,0,0,0},{0,8,0,2,0,2,0},{0,0,8,2,0,0,2},{2,0,0,8,2,0,0},{0,2,0,0,8,0,2},{0,0,2,0,2,8,0},{2,0,0,0,0,2,8}};
int ov(const H&a,const H&b){U aa,bb;memcpy(&aa,a.data(),8);memcpy(&bb,b.data(),8);__m128i x=_mm_cvtsi64_si128(aa),y=_mm_cvtsi64_si128(bb);return _mm_cvtsi128_si32(_mm_sad_epu8(_mm_min_epu8(x,y),_mm_setzero_si128()));}
int C2(int x){return x*(x-1)/2;}
int gm[7],gq[7][128];vector<int> gsub[7];
const int NC=6,offset[NC]={212,278,-112,-46,-42,24};
struct Row{H h;array<int,NC> c;int sm,am,mx;array<int,7> mm,need,minm,maxm; array<uint8_t,128> maxU;array<int,16> marks,dem;};
struct Sig{H m;array<int,7> mm;array<uint8_t,128> su;};
map<H,array<int,7>> sigmap[8];vector<Sig> sig[8];
int fixedQ,fixedR,starAllow[4],want[4];
void genSig(int b,H&h,array<int,7>&c){if(b==7){int k=(c[0]==0)+2*(c[3]==0)+4*(c[6]==0);auto&mm=sigmap[k][h];for(int j=0;j<7;j++)mm[j]|=1<<c[j];return;}for(int z=0;z<7;z++)if(G[b][z]){++h[z];c[b]=z;genSig(b+1,h,c);--h[z];}}
vector<Row> rows[2];
void gen(int z,int left,H&h,int p){if(z<7){int cap=z==0?3:15;for(int x=0;x<=min(cap,left);x++){h[z]=x;gen(z+1,left-x,h,p);}return;}if(left)return;for(int b=0;b<7;b++){int s=h[0];for(int c=1;c<7;c++)s+=min<int>(h[c],G[b][c]);if(s>9)return;}
 Row row{};row.h=h;row.mx=*max_element(h.begin(),h.end());row.c.fill(1000);row.minm.fill(3);for(int c=0;c<7;c++)if(h[c])row.sm|=1<<c;
 for(int k=0;k<8;k++)if(starAllow[h[0]]>>k&1)for(const auto&m:sig[k]){bool ok=true;int w=0,u=0,s=0,t=0,am=0;for(int c=0;c<7;c++){if(m.m[c]>h[c]){ok=false;break;}int a=h[c]-m.m[c];w+=C2(a);u=max(u,a);s+=(m.m[c]>0);t+=(m.m[c]==3);if(a)am|=1<<c;}if(!ok)continue;for(int z=0;z<7;z++){row.minm[z]=min<int>(row.minm[z],m.m[z]);row.maxm[z]=max<int>(row.maxm[z],m.m[z]);}for(int U=1;U<128;U++)row.maxU[U]=max(row.maxU[U],m.su[U]);row.am|=am;for(int b=0;b<7;b++)row.mm[b]|=m.mm[b];int wd=w-u+1;int v[NC]={w,wd,w+6*s-t,wd+6*s-t,w+5*s-3*t,wd+5*s-3*t};for(int c=0;c<NC;c++)row.c[c]=min(row.c[c],v[c]);}
 if(row.c[0]==1000)return;for(int z=0;z<7;z++){row.need[z]=h[z]-row.maxm[z];}for(int k=1;k<=15;k++)for(int c=0;c<7;c++)if(h[c]>=k){row.marks[k]|=1<<c;row.dem[k]+=h[c];}
 rows[h[0]>0].push_back(row);
}
struct Interval{int lo,hi;};
Interval loops(vector<int> h,vector<int> q){sort(h.rbegin(),h.rend());sort(q.rbegin(),q.rend());int a=h.size(),m=q.size(),mass=accumulate(h.begin(),h.end(),0)-accumulate(q.begin(),q.end(),0);int lo=0,hi=min(a,mass),Hk=0;for(int k=0;k<=a;k++){if(k)Hk+=h[k-1];int bcap=0;for(int x:q)bcap+=min(x,k);int Qt=0;for(int t=0;t<=m;t++){if(t)Qt+=q[t-1];int R=Hk+Qt-bcap,C0=0,C1=0;for(int i=0;i<a;i++){int v=k+t-(i<k);C0+=min(h[i],v);C1+=min(h[i],v+1);}int need=R-C0,slack=C1-R;if(need>k||slack<0)return{1,0};lo=max(lo,need);hi=min(hi,k+slack);}}if((lo^mass)&1)lo++;if((hi^mass)&1)hi--;return{lo,hi};}
int floorStar[13][6][4];
struct SFOpt{int q,r,b,l,e;};vector<SFOpt> sfopts[13];
void makeFloor(int p,int q,int r){
 for(auto&x:floorStar)for(auto&y:x)for(int&v:y)v=99999;
 want[0]=12-p;want[1]=p-q;want[2]=q-r;want[3]=r;
 vector<int> h;for(int z=1;z<=3;z++)for(int j=0;j<want[z];j++)h.push_back(z);
 if(p<8||q<r||q>p||q>5||r>3||p+q+r<12)return;
 vector<int>u8,u2;for(int m=0;m<(1<<p);m++){int n=__builtin_popcount((unsigned)m);if(n==8)u8.push_back(m);if(n==2)u2.push_back(m);}
 map<vector<int>,Interval> cache;set<array<int,3>> opts;int valid=0;
 starAllow[0]=1;for(int U:u8)for(int P:u2)for(int Q:u2){vector<int>d;int mask[12];bool ok=true;for(int i=0;i<p;i++){mask[i]=((U>>i)&1)+2*((P>>i)&1)+4*((Q>>i)&1);int v=h[i]-__builtin_popcount((unsigned)mask[i]);if(v<0){ok=false;break;}d.push_back(v);}if(!ok)continue;d.resize(12,0);sort(d.begin(),d.end());auto it=cache.find(d);if(it==cache.end())it=cache.emplace(d,loops(d,{})).first;auto in=it->second;if(in.lo>in.hi)continue;valid++;for(int i=0;i<p;i++)starAllow[h[i]]|=1<<mask[i];int b=2-__builtin_popcount((unsigned)(U&P&Q));for(int l=in.lo;l<=in.hi;l+=2)opts.insert({b,l,(p+q+r-12-l)/2});}
 vector<int>D,E;for(int z=0;z<6;z++)for(int i=0;i<12;i++){D.push_back(i);for(int j=i+1;j<12;j++)E.push_back(i+j);}sort(D.begin(),D.end());sort(E.begin(),E.end());
 for(auto o:opts){int b=o[0],l=o[1],e=o[2];sfopts[p].push_back({q,r,b,l,e});floorStar[p][q][r]=min(floorStar[p][q][r],C2(p)+C2(q)+C2(r)+180+2-b+accumulate(D.begin(),D.begin()+12-l,0)+accumulate(E.begin(),E.begin()+66-e,0));}
 cerr<<"star patterns "<<valid<<" allow "<<starAllow[0]<<' '<<starAllow[1]<<' '<<starAllow[2]<<' '<<starAllow[3]<<" options "<<opts.size()<<" floor "<<floorStar[p][q][r]<<endl;
}

const int caps[7][16]={{12,12,5,3,0,0,0,0,0,0,0,0,0,0,0,0},
{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},
{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},
{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1}};
struct Search{
 vector<Row>a;int n,W,target;uint64_t nodes=0,leaves=0,solutions=0,limit;bool stopped=false;vector<Bits>adj;Bits group[2],sg[4],threshold[7][16],aa[7],mp[7][128];vector<int>cur;int cnt[7][16]{},ac[7]{},mc[7][128]{},I=0;array<int,NC>C{};uint64_t rej[10]{},depthNodes[13]{};chrono::steady_clock::time_point begin=chrono::steady_clock::now();
 Search(int p,uint64_t l):target(p),limit(l){a=rows[1];a.insert(a.end(),rows[0].begin(),rows[0].end());n=a.size();W=(n+63)/64;adj.assign(n,Bits(W));vector<int>deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((a[i].am&a[j].am)&&ov(a[i].h,a[j].h)<=9){deg[i]++;deg[j]++;}vector<int>ord(n);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=a;for(int i=0;i<n;i++)a[i]=old[ord[i]];
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((a[i].am&a[j].am)&&ov(a[i].h,a[j].h)<=9){adj[i][j/64]|=1ull<<(j%64);adj[j][i/64]|=1ull<<(i%64);}
 auto mark=[&](Bits&v,auto pred){v.assign(W,0);for(int i=0;i<n;i++)if(pred(a[i]))v[i/64]|=1ull<<(i%64);};for(int g=0;g<2;g++)mark(group[g],[&](const Row&v){return (v.h[0]>0)==g;});for(int g=0;g<4;g++)mark(sg[g],[&](const Row&v){return v.h[0]==g;});for(int z=0;z<7;z++){mark(aa[z],[&](const Row&v){return v.am>>z&1;});for(int t=1;t<=15;t++)mark(threshold[z][t],[&](const Row&v){return v.h[z]>=t;});}for(int b=0;b<7;b++)for(int s:gsub[b])mark(mp[b][s],[&](const Row&v){return v.mm[b]&s;});
 cerr<<"graph ready "<<n<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<'\n';
 }
 int first(const Bits&x){for(int w=0;w<W;w++)if(x[w])return 64*w+__builtin_ctzll(x[w]);return -1;}
 int count(const Bits&x){int n=0;for(U w:x)n+=__builtin_popcountll(w);return n;}
 void clear(Bits&x,int i){x[i/64]&=~(1ull<<(i%64));}
 void push(int k){const auto&v=a[k];for(int j:cur)I+=ov(v.h,a[j].h);cur.push_back(k);for(int z=0;z<7;z++){ac[z]+=(v.am>>z&1);for(int t=1;t<=v.h[z];t++)cnt[z][t]++;}for(int b=0;b<7;b++)for(int s:gsub[b])mc[b][s]+=(bool)(v.mm[b]&s);for(int c=0;c<NC;c++)C[c]+=v.c[c];}
 void pop(){auto&v=a[cur.back()];cur.pop_back();for(int j:cur)I-=ov(v.h,a[j].h);for(int z=0;z<7;z++){ac[z]-=(v.am>>z&1);for(int t=1;t<=v.h[z];t++)cnt[z][t]--;}for(int b=0;b<7;b++)for(int s:gsub[b])mc[b][s]-=(bool)(v.mm[b]&s);for(int c=0;c<NC;c++)C[c]-=v.c[c];}
 void remaining(int *r){int d=cur.size();r[0]=want[0]-(d-cnt[0][1]);r[1]=want[1]-(cnt[0][1]-cnt[0][2]);r[2]=want[2]-(cnt[0][2]-cnt[0][3]);r[3]=want[3]-cnt[0][3];}
 int floorNow(){return floorStar[target][fixedQ][fixedR];}
 int rankFloorPartial(){
  int d=cur.size(),rem=12-d,rp=target-cnt[0][1],q=cnt[0][2],r=cnt[0][3];
  int low[12][7]{},high[12][7]{};
  for(int z=1;z<7;z++)for(int i=0;i<d;i++){
   int h=a[cur[i]].h[z],l=0;for(int j=0;j<d;j++)l+=(a[cur[j]].h[z]>h||(j<i&&a[cur[j]].h[z]==h));
   low[i][z]=l;high[i][z]=l+(h<15?min(rem,caps[z][h+1]-cnt[z][h+1]):0);
  }
  int pm=0;
  for(int i=0;i<d;i++)for(int b=0;b<7;b++){
   int m=a[cur[i]].mm[b],base=0,pen[7]{};for(int z=1;z<7;z++)if(G[b][z]){pen[z]=max(0,G[b][z]-1-high[i][z]);base+=pen[z];}
   int best=9999;for(int z=0;z<7;z++)if(m>>z&1)best=min(best,base-pen[z]+(z?max(0,low[i][z]-(G[b][z]-1)):0));pm+=best;
  }
  auto slots=[&](int diag,int lambda){
   int base=0,forced=0;vector<int>gain;array<int,9> cost{};
   for(int i=0;i<d;i++)for(int j=diag?i:0;j<=(diag?i:i-1);j++){
    int m=a[cur[i]].am&a[cur[j]].am,unused=0,pen[7]{};for(int z=1;z<7;z++){pen[z]=max(0,lambda-high[i][z]-(diag?0:high[j][z]));unused+=pen[z];}
    int best=9999;for(int z=1;z<7;z++)if(m>>z&1)best=min(best,unused-pen[z]+max(0,low[i][z]+(diag?0:low[j][z])-lambda));
    if(best==9999){if(!(m&1)){cost.fill(9999);return cost;}forced++;base+=unused;}else{base+=best;if(m&1&&best>unused)gain.push_back(best-unused);}
   }
   sort(gain.rbegin(),gain.rend());int v=base;for(int k=0;k<9;k++){if(k<forced)cost[k]=9999;else{if(k>forced&&k-forced<=int(gain.size()))v-=gain[k-forced-1];cost[k]=v;}}return cost;
  };
  auto P=slots(0,6),D0=slots(1,0),D1=slots(1,1);
  int ans=99999;
  for(auto&o:sfopts[target])if(o.q>=q&&o.q<=q+rp&&o.r>=r&&o.r<=r+o.q-q){int L=12-o.l,E=66-o.e;
   int val=C2(target)+C2(o.q)+C2(o.r)+180+max(2-o.b,pm)+6*E-132+P[o.e]+max(D0[o.l],L-6+D1[o.l]);ans=min(ans,val);}
  return ans;
 }
 bool marked(){int d=cur.size(),rem=12-d;for(int t=5;t<=15;t++){int dem=0,cap=0;for(int k:cur){auto&v=a[k];dem+=v.dem[t];cap+=(v.marks[t]&v.am)?1+rem:0;}if(!dem)continue;for(int i=0;i<d;i++)for(int j=0;j<i;j++){auto&u=a[cur[i]];auto&v=a[cur[j]];int s=u.am&v.am;cap+=(u.marks[t]&v.marks[t]&s)?2:(bool)((u.marks[t]|v.marks[t])&s);}
  int cheap=0,rowcap=0;for(int z=0;z<7;z++)cheap+=min(8,cnt[z][t])+2*min(2,cnt[z][t]);for(int i:cur)rowcap+=a[i].maxU[a[i].marks[t]];cheap=min(cheap,rowcap);if(dem>cap+cheap)return false;
  if(dem>cap+cheap-4){int mix=0;for(int b=0;b<7;b++){int best=12;for(int s=gm[b];;s=(s-1)&gm[b]){int k=gq[b][gm[b]^s];for(int j:cur)k+=(bool)(a[j].marks[t]&a[j].mm[b]&s);best=min(best,k);if(!s)break;}mix+=best;}if(dem>cap+mix)return false;}
 }return true;}
 bool supportHall(){int rem=12-cur.size();for(int i:cur){const Row&u=a[i];for(int mask=u.sm;mask;mask=(mask-1)&u.sm){int dem=0,cap=((u.am&mask)?rem:0)+u.maxU[mask];for(int z=0;z<7;z++)if(mask>>z&1)dem+=u.h[z];for(int j:cur)cap+=(bool)(u.am&a[j].am&mask);if(dem>cap)return false;}}return true;}
 bool partialLoops(){int d=cur.size(),rem=12-d,rp=target-cnt[0][1],sumlo=0,sumhi=0;for(int z=0;z<7;z++){int pre[20]{};int cap=z==0?3:15;for(int t=1;t<=19;t++){int future=t<=cap?min(z==0?rp:rem,caps[z][t]-cnt[z][t]):0;pre[t]=pre[t-1]+(t<=cap?cnt[z][t]+future:0);}int lo=0,hi=min(12,pre[19]-12);if(hi<0)return false;int Q[4]={0,8,10,12};for(int k=0;k<=d;k++){int top=0;for(int t=1;t<=cap;t++)top+=min(k,cnt[z][t]);int B=min(8,k)+2*min(2,k);for(int l=0;l<=3;l++){int t=k+l,R=top+Q[l]-B;int C0=pre[t]-(t&&t<=cap?min(k,cnt[z][t]):0);int C1=pre[t+1]-(t+1<=cap?min(k,cnt[z][t+1]):0);int need=R-C0,slack=C1-R;if(need>k||slack<0)return false;lo=max(lo,need);hi=min(hi,k+slack);}}if(lo>hi)return false;sumlo+=lo;sumhi+=hi;}return sumlo<=12&&sumhi>=12;}
 bool basic(){int d=cur.size(),rem=12-d,rr[4];remaining(rr);for(int x:rr)if(x<0)return false;for(int z=0;z<7;z++){if(cnt[z][1]+rem<8)return false;for(int t=1;t<=15;t++)if(cnt[z][t]>caps[z][t])return false;for(int i:cur)if(ac[z]+rem<a[i].need[z])return false;}for(int b=0;b<7;b++)for(int s:gsub[b])if(mc[b][s]+rem<gq[b][s])return false;if(!marked())return false;if(d>=6&&!partialLoops())return false;if(d>=8&&!supportHall())return false;return true;}
 void filter(Bits&v,const Bits&mask,bool keep){for(int w=0;w<W;w++)v[w]&=keep?mask[w]:~mask[w];}
 void both(Bits&p,Bits&z,const Bits&m,bool keep){filter(p,m,keep);filter(z,m,keep);}
 bool filters(Bits&p,Bits&z){int rem=12-cur.size();for(int c=0;c<7;c++){for(int t=1;t<=15;t++)if(caps[c][t]&&cnt[c][t]==caps[c][t])both(p,z,threshold[c][t],false);if(cnt[c][1]+rem==8)both(p,z,threshold[c][1],true);int need=0;for(int i:cur)need=max(need,a[i].need[c]);if(ac[c]+rem==need)both(p,z,aa[c],true);}for(int b=0;b<7;b++)for(int s:gsub[b])if(mc[b][s]+rem==gq[b][s])both(p,z,mp[b][s],true);return true;}

 int intercap(const Bits&x,const Bits&m,const Bits&g,int cap,bool keep){if(cap==0)return 0;int n=0;for(int w=0;w<W;w++){n+=__builtin_popcountll(x[w]&g[w]&(keep?m[w]:~m[w]));if(n>=cap)return cap;}return n;}
 bool cover(Bits&p,Bits&z,const int*rr,Bits&forced){int d=cur.size(),rem=12-d;auto test=[&](const Bits&m,int need,bool keep){if(need<=0)return true;int x[4],t=0;for(int h=0;h<4;h++)t+=(x[h]=intercap(h?p:z,m,sg[h],rr[h],keep));if(t<need)return false;if(t==need){for(int h=0;h<4;h++)if(x[h]){Bits&v=h?p:z;if(x[h]==rr[h])for(int w=0;w<W;w++)v[w]&=~sg[h][w]|(keep?m[w]:~m[w]);else for(int w=0;w<W;w++)forced[w]|=v[w]&sg[h][w]&(keep?m[w]:~m[w]);}}return true;};for(int c=0;c<7;c++){if(!test(threshold[c][1],8-cnt[c][1],true))return false;int need=0;for(int i:cur)need=max(need,a[i].need[c]);if(!test(aa[c],need-ac[c],true))return false;for(int t=2;t<=15;t++)if(caps[c][t]>0&&caps[c][t]<12)if(!test(threshold[c][t],rem-caps[c][t]+cnt[c][t],false))return false;}for(int b=0;b<7;b++)for(int s:gsub[b])if(!test(mp[b][s],gq[b][s]-mc[b][s],true))return false;for(int w=0;w<W;w++)if(forced[w]&~(p[w]|z[w]))return false;return true;}
 int overlapUpper=0;
 bool scores(const Bits&p,const Bits&z,const int*rr,int goal){int d=cur.size(),rem=12-d,base=128;int hist[4][NC+1][256]{};int mmhist[4][2][7][4]{};for(int h=0;h<2;h++){const Bits&v=h?p:z;for(int w=0;w<W;w++)for(U bits=v[w];bits;bits&=bits-1){int k=64*w+__builtin_ctzll(bits),g=a[k].h[0];if(!rr[g])continue;int s=0;for(int i:cur)s+=ov(a[k].h,a[i].h);hist[g][0][s+base]++;for(int z=0;z<7;z++){mmhist[g][0][z][a[k].minm[z]]++;mmhist[g][1][z][a[k].maxm[z]]++;}for(int c=0;c<NC;c++){int v=s-a[k].c[c]+base;if(v<0||v>=256)exit(4);hist[g][c+1][v]++;}}}
 for(int z=0;z<7;z++){int lo=0,hi=0;for(int i:cur){lo+=a[i].minm[z];hi+=a[i].maxm[z];}for(int g=0;g<4;g++){int k=rr[g],j=k;for(int x=0;x<4&&k;x++){int l=min(k,mmhist[g][0][z][x]);lo+=l*x;k-=l;}for(int x=3;x>=0&&j;x--){int l=min(j,mmhist[g][1][z][x]);hi+=l*x;j-=l;}if(k||j)return false;}if(lo>12||hi<12)return false;}
 for(int c=0;c<=NC;c++){int total=I+9*C2(rem)-(c?C[c-1]:0);for(int g=0;g<4;g++){int k=rr[g];for(int x=min(255,base+9*d);x>=0&&k;x--){int l=min(k,hist[g][c][x]);total+=l*(x-base);k-=l;}if(k)return false;}if(c==0)overlapUpper=total;if(total<(c?offset[c-1]:goal))return false;}return true;}

 int rankBound(){int rank[12][7],idx[12];for(int z=0;z<7;z++){iota(idx,idx+12,0);stable_sort(idx,idx+12,[&](int i,int j){return a[cur[i]].h[z]>a[cur[j]].h[z];});for(int i=0;i<12;i++)rank[idx[i]][z]=i;}int A=0,M=0;for(int i=0;i<12;i++)for(int j=0;j<=i;j++){int best=9999;for(int z=0;z<7;z++)if(a[cur[i]].am&a[cur[j]].am&(1<<z))best=min(best,rank[i][z]+(i==j?0:rank[j][z]));A+=best;}
 for(int b=0;b<7;b++){int off[2],k=0;for(int z=0;z<7;z++)if(G[b][z]==2)off[k++]=z;int dp[3][3],next[3][3];for(auto&v:dp)fill(v,v+3,9999);dp[0][0]=0;for(int i=0;i<12;i++){for(auto&v:next)fill(v,v+3,9999);for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<7;z++)if(a[cur[i]].mm[b]>>z&1){int u=x+(z==off[0]),v=y+(z==off[1]);if(u<3&&v<3)next[u][v]=min(next[u][v],dp[x][y]+rank[i][z]);}memcpy(dp,next,sizeof dp);}M+=dp[2][2];}
 return M+max(A,247);}
 bool leaf(){leaves++;if(!basic()||I<floorNow()){rej[4]++;return false;}for(int c=0;c<NC;c++)if(I<C[c]+offset[c]){rej[5]++;return false;}if(I<rankBound()){rej[6]++;return false;}
 Interval in[128];int lo=0,hi=0;auto get=[&](int mask){vector<int>h(12),q(7);for(int i=0;i<12;i++)for(int z=0;z<7;z++)if(mask>>z&1)h[i]+=a[cur[i]].h[z];for(int b=0;b<7;b++)for(int z=0;z<7;z++)if(mask>>z&1)q[b]+=G[b][z];return loops(h,q);};for(int z=0;z<7;z++){in[1<<z]=get(1<<z);if(in[1<<z].lo>in[1<<z].hi){rej[7]++;return false;}lo+=in[1<<z].lo;hi+=in[1<<z].hi;}if(lo>12||hi<12){rej[7]++;return false;}for(int mask=1;mask<64;mask++)if(mask&(mask-1)){in[mask]=get(mask);if(in[mask].lo>in[mask].hi){rej[7]++;return false;}}
 int l[7];auto dfs=[&](auto&&self,int z,int rem)->bool{if(z==7){if(rem)return false;for(int mask=1;mask<64;mask++){int s=0;for(int j=0;j<6;j++)if(mask>>j&1)s+=l[j];if(s<in[mask].lo||s>in[mask].hi)return false;}return true;}for(int k=in[1<<z].lo;k<=min(rem,in[1<<z].hi);k+=2){l[z]=k;if(self(self,z+1,rem-k))return true;}return false;};if(!dfs(dfs,0,12)){rej[8]++;return false;}solutions++;cout<<"SURVIVOR I="<<I<<" p="<<target<<" nodes="<<nodes<<" leaves="<<leaves<<endl;for(int j:cur){for(int z=0;z<7;z++)cout<<int(a[j].h[z])<<' ';cout<<'\n';}cout<<flush;return true;}
 void color(Bits p,vector<int>&ord,vector<int>&col){int n=count(p);if(n<=192){vector<vector<int>>classes;for(int w=0;w<W;w++)for(U bits=p[w];bits;bits&=bits-1){int v=w*64+__builtin_ctzll(bits),j=0;for(;j<(int)classes.size();j++){bool ok=true;for(int u:classes[j])if(adj[v][u/64]>>(u%64)&1){ok=false;break;}if(ok)break;}if(j==(int)classes.size())classes.emplace_back();classes[j].push_back(v);}for(int j=0;j<(int)classes.size();j++)for(int v:classes[j]){ord.push_back(v);col.push_back(j+1);}return;}for(int c=1;first(p)>=0;c++){Bits q=p;for(int w=0;w<W;w++){while(q[w]){int v=64*w+__builtin_ctzll(q[w]);ord.push_back(v);col.push_back(c);clear(p,v);clear(q,v);for(int k=w;k<W;k++)q[k]&=~adj[v][k];}}}}


 int prefixFloor=0;
 bool weightedPrune(Bits&p,Bits&z,vector<int>&ord,vector<int>&col,const int*rr,int goal,int g){
  int R=12-cur.size(),K=col.back(),N=ord.size();using V=array<int,NC+1>;
  vector<V>sc(N);vector<array<V,4>>best(K);for(auto&c:best)for(auto&v:c)v.fill(-10000);
  for(int j=0;j<N;j++){int v=ord[j],h=a[v].h[0],x=0;for(int i:cur)x+=ov(a[v].h,a[i].h);sc[j][0]=x;for(int e=1;e<=NC;e++)sc[j][e]=x-a[v].c[e-1];for(int e=0;e<=NC;e++)best[col[j]-1][h][e]=max(best[col[j]-1][h][e],sc[j][e]);}
  int total[NC+1]{},need[NC+1];for(int e=0;e<=NC;e++)need[e]=(e?offset[e-1]+C[e-1]:goal)-I-9*C2(R);
  using P=pair<int,int>;array<array<vector<P>,NC+1>,4> top;
  for(int h=0;h<4;h++)if(rr[h])for(int e=0;e<=NC;e++){auto&v=top[h][e];for(int j=0;j<K;j++)if(best[j][h][e]>-10000)v.emplace_back(best[j][h][e],j);sort(v.rbegin(),v.rend());if(int(v.size())<rr[h])return false;if(int(v.size())>rr[h]+1)v.resize(rr[h]+1);for(int j=0;j<rr[h];j++)total[e]+=v[j].first;}
  for(int e=0;e<=NC;e++)if(total[e]<need[e])return false;
  // Conditional on a chosen vertex, all other selected rows avoid its independent class.
  vector<int>vv,cc;vv.reserve(N);cc.reserve(N);for(int j=0;j<N;j++){int v=ord[j],h=a[v].h[0],cl=col[j]-1;bool ok=true;
   for(int e=0;e<=NC&&ok;e++){int s=sc[j][e];for(int x=0;x<4;x++){int k=rr[x]-(x==h);if(!k)continue;for(auto u:top[x][e])if(u.second!=cl){s+=u.first;if(!--k)break;}if(k){ok=false;break;}}if(s<need[e])ok=false;}
   if(ok){vv.push_back(v);cc.push_back(col[j]);}else clear(h?p:z,v);
  }
  if(vv.empty())return false;ord.swap(vv);col.swap(cc);
  // Recompute group class capacities after deleting impossible vertices.
  for(auto&c:best)for(auto&v:c)v.fill(-10000);
  for(int j=0;j<(int)ord.size();j++){int v=ord[j],h=a[v].h[0],x=0;for(int i:cur)x+=ov(a[v].h,a[i].h);for(int e=0;e<=NC;e++)best[col[j]-1][h][e]=max(best[col[j]-1][h][e],x-(e?a[v].c[e-1]:0));}
  int others[NC+1]{};for(int e=0;e<=NC;e++){for(int h=0;h<4;h++)if(h!=g&&rr[h]){vector<int>v;for(auto&c:best)if(c[h][e]>-10000)v.push_back(c[h][e]);if(int(v.size())<rr[h])return false;sort(v.rbegin(),v.rend());others[e]+=accumulate(v.begin(),v.begin()+rr[h],0);}}
  prefixFloor=0;for(int e=0;e<=NC;e++){vector<int>v;int j=0;for(;j<K;j++){int x=best[j][g][e];if(x>-10000){auto it=lower_bound(v.begin(),v.end(),x,greater<int>());v.insert(it,x);if(int(v.size())>rr[g])v.pop_back();}if(int(v.size())==rr[g]&&others[e]+accumulate(v.begin(),v.end(),0)>=need[e])break;}if(j==K)return false;prefixFloor=max(prefixFloor,j+1);}
  return true;
 }

 bool dfs(Bits p,Bits z){depthNodes[cur.size()]++;if(++nodes>limit){stopped=true;return true;}if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" depth "<<cur.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<'\n';int d=cur.size(),rr[4];remaining(rr);for(int x:rr)if(x<0)exit(5);if(d==12)return leaf();if(!basic()){rej[0]++;return false;}int goal=floorNow();if(goal==99999){rej[0]++;return false;}for(int h=0;h<4;h++)if(!rr[h])filter(h?p:z,sg[h],false);filters(p,z);int nn[4]={};auto counts=[&](){for(int h=0;h<4;h++){nn[h]=0;const Bits&v=h?p:z;for(int w=0;w<W;w++)nn[h]+=__builtin_popcountll(v[w]&sg[h][w]);if(nn[h]<rr[h])return false;}return true;};if(!counts()){rej[1]++;return false;}
 if(d>=4){Bits forced(W);if(!cover(p,z,rr,forced)){rej[1]++;return false;}int i=first(forced);if(i>=0){push(i);{Bits pp(W),zz(W);for(int w=0;w<W;w++){pp[w]=p[w]&adj[i][w];zz[w]=z[w]&adj[i][w];}bool ans=dfs(move(pp),move(zz));pop();return ans;}pop();return false;}if(!counts()){rej[1]++;return false;}}
 if(d>=2&&!scores(p,z,rr,goal)){rej[2]++;return false;}if(d>=4){goal=max(goal,rankFloorPartial());if(overlapUpper<goal){rej[2]++;return false;}}
 int g=-1;for(int h=0;h<4;h++)if(rr[h]&&(g<0||1LL*nn[h]*rr[g]<1LL*nn[g]*rr[h]))g=h;Bits&v=g?p:z;int rem=rr[g];vector<int>ord,col;Bits all(W);for(int w=0;w<W;w++)all[w]=p[w]|z[w];color(all,ord,col);if(ord.empty()||col.back()<12-d){rej[3]++;return false;}
 vector<int>cm(col.back());for(int k=0;k<(int)ord.size();k++)cm[col[k]-1]|=1<<a[ord[k]].h[0];for(int mask=1;mask<16;mask++){int need=0,got=0;for(int h=0;h<4;h++)if(mask>>h&1)need+=rr[h];if(!need)continue;for(int m:cm)got+=(bool)(m&mask);if(got<need){rej[3]++;return false;}}
 int minclass=0;if(d>=2&&ord.size()<=2500){if(!weightedPrune(p,z,ord,col,rr,goal,g)){rej[2]++;return false;}minclass=prefixFloor;}
 vector<int>vv,cc,cl;int old=0,nc=0;for(int k=0;k<(int)ord.size();k++)if(a[ord[k]].h[0]==g){if(col[k]!=old){old=col[k];nc++;}vv.push_back(ord[k]);cc.push_back(nc);cl.push_back(col[k]);}
 for(int k=int(vv.size())-1;k>=0;k--){if(cc[k]<rem||cl[k]<minclass)return false;int i=vv[k];if(d==0&&k%25==0)cerr<<"root index "<<k<<" / "<<vv.size()<<" nodes "<<nodes<<endl;push(i);{Bits pp(W),zz(W);for(int w=0;w<W;w++){pp[w]=p[w]&adj[i][w];zz[w]=z[w]&adj[i][w];}if(dfs(move(pp),move(zz))){pop();return true;}}pop();clear(v,i);}return false;
 }

 void run(){dfs(group[1],group[0]);cout<<"target "<<target<<","<<fixedQ<<","<<fixedR<<" nodes "<<nodes<<" leaves "<<leaves<<" solutions "<<solutions<<" stopped "<<stopped<<" rejections";for(auto x:rej)cout<<' '<<x;cout<<" depths";for(auto x:depthNodes)cout<<' '<<x;cout<<endl;}
};
int main(int argc,char**argv){int p=argc>1?atoi(argv[1]):8;fixedQ=argc>2?atoi(argv[2]):2;fixedR=argc>3?atoi(argv[3]):2;uint64_t lim=argc>4?stoull(argv[4]):1000000000;makeFloor(p,fixedQ,fixedR);if(sfopts[p].empty()){cout<<"infeasible star-only profile\n";return 0;}for(int b=0;b<7;b++){for(int z=0;z<7;z++)if(G[b][z])gm[b]|=1<<z;for(int s=gm[b];s;s=(s-1)&gm[b]){gsub[b].push_back(s);for(int z=0;z<7;z++)if(s>>z&1)gq[b][s]+=G[b][z];}}H h{};array<int,7>c{};genSig(0,h,c);for(int k=0;k<8;k++)for(auto&[m,mm]:sigmap[k]){Sig x{};x.m=m;x.mm=mm;for(int U=1;U<128;U++)x.su[U]=x.su[U&(U-1)]+m[__builtin_ctz((unsigned)U)];sig[k].push_back(x);}gen(0,19,h,p);cerr<<"domain "<<rows[1].size()<<' '<<rows[0].size()<<" signatures";for(int k=0;k<8;k++)cerr<<' '<<sig[k].size();cerr<<endl;Search s(p,lim);s.run();}
