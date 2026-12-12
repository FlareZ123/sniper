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
#include <emmintrin.h>
using namespace std;
using H=array<uint8_t,8>;using U=uint64_t;using Bits=vector<U>;
const int G[7][7]={{8,2,2,0,0,0,0},{0,8,0,2,0,2,0},{0,0,8,2,0,0,2},{2,0,0,8,2,0,0},{0,2,0,0,8,0,2},{0,0,2,0,2,8,0},{2,0,0,0,0,2,8}};
int ov(const H&a,const H&b){U aa,bb;memcpy(&aa,a.data(),8);memcpy(&bb,b.data(),8);__m128i x=_mm_cvtsi64_si128(aa),y=_mm_cvtsi64_si128(bb);return _mm_cvtsi128_si32(_mm_sad_epu8(_mm_min_epu8(x,y),_mm_setzero_si128()));}
int C2(int x){return x*(x-1)/2;}
int gm[7],gq[7][128];vector<int> gsub[7];
const int NC=6,offset[NC]={212,278,-112,-46,-42,24};
struct Row{H h;array<int,NC> c;int sm,am,mx;array<int,7> mm,need;array<int,16> marks,dem;};
struct Sig{H m;array<int,7> mm;};
map<H,array<int,7>> sigmap[2];vector<Sig> sig[2];
void genSig(int b,H&h,array<int,7>&c){if(b==7){for(int k=0;k<2;k++)if(k==0||c[0]==0){auto&mm=sigmap[k][h];for(int j=0;j<7;j++)mm[j]|=1<<c[j];}return;}for(int z=0;z<7;z++)if(G[b][z]){++h[z];c[b]=z;genSig(b+1,h,c);--h[z];}}
vector<Row> rows[2];
void gen(int z,int left,H&h,int p){if(z<7){int cap=z==0?3:15;for(int x=0;x<=min(cap,left);x++){h[z]=x;gen(z+1,left-x,h,p);}return;}if(left)return;for(int b=0;b<7;b++){int s=h[0];for(int c=1;c<7;c++)s+=min<int>(h[c],G[b][c]);if(s>9)return;}
 Row row{};row.h=h;row.mx=*max_element(h.begin(),h.end());row.c.fill(1000);for(int c=0;c<7;c++)if(h[c])row.sm|=1<<c;
 for(const auto&m:sig[(p==8&&h[0])?1:0]){bool ok=true;int w=0,u=0,s=0,t=0,am=0;for(int c=0;c<7;c++){if(m.m[c]>h[c]){ok=false;break;}int a=h[c]-m.m[c];w+=C2(a);u=max(u,a);s+=(m.m[c]>0);t+=(m.m[c]==3);if(a)am|=1<<c;}if(!ok)continue;row.am|=am;for(int b=0;b<7;b++)row.mm[b]|=m.mm[b];int wd=w-u+1;int v[NC]={w,wd,w+6*s-t,wd+6*s-t,w+5*s-3*t,wd+5*s-3*t};for(int c=0;c<NC;c++)row.c[c]=min(row.c[c],v[c]);}
 if(row.c[0]==1000)return;for(int z=0;z<7;z++){row.need[z]=h[z];for(int b=0;b<7;b++)row.need[z]-=(row.mm[b]>>z&1);row.need[z]=max(0,row.need[z]);}for(int k=1;k<=15;k++)for(int c=0;c<7;c++)if(h[c]>=k){row.marks[k]|=1<<c;row.dem[k]+=h[c];}
 rows[h[0]>0].push_back(row);
}
struct Interval{int lo,hi;};
Interval loops(vector<int> h,vector<int> q){sort(h.rbegin(),h.rend());sort(q.rbegin(),q.rend());int a=h.size(),m=q.size(),mass=accumulate(h.begin(),h.end(),0)-accumulate(q.begin(),q.end(),0);int lo=0,hi=min(a,mass),Hk=0;for(int k=0;k<=a;k++){if(k)Hk+=h[k-1];int bcap=0;for(int x:q)bcap+=min(x,k);int Qt=0;for(int t=0;t<=m;t++){if(t)Qt+=q[t-1];int R=Hk+Qt-bcap,C0=0,C1=0;for(int i=0;i<a;i++){int v=k+t-(i<k);C0+=min(h[i],v);C1+=min(h[i],v+1);}int need=R-C0,slack=C1-R;if(need>k||slack<0)return{1,0};lo=max(lo,need);hi=min(hi,k+slack);}}if((lo^mass)&1)lo++;if((hi^mass)&1)hi--;return{lo,hi};}
int floorStar[13][6][4];
void makeFloor(){vector<int>D,E;for(int z=0;z<6;z++)for(int i=0;i<12;i++){D.push_back(i);for(int j=i+1;j<12;j++)E.push_back(i+j);}sort(D.begin(),D.end());sort(E.begin(),E.end());for(int p=0;p<=12;p++)for(int q=0;q<6;q++)for(int r=0;r<4;r++){int&lb=floorStar[p][q][r];lb=99999;if(p<8||q>p||r>q)continue;int mass=p+q+r-12;for(int b=0;b<=2;b++)for(int a=0;a<=2*b;a++)if(8+a<=p&&2-a+b<=q&&2-b<=r)for(int l=0;l<=mass;l++)if((mass-l)%2==0){int e=(mass-l)/2;lb=min(lb,C2(p)+C2(q)+C2(r)+180+2-b+accumulate(D.begin(),D.begin()+12-l,0)+accumulate(E.begin(),E.begin()+66-e,0));}}}
const int caps[7][16]={{12,12,5,3,0,0,0,0,0,0,0,0,0,0,0,0},
{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},
{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},
{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1}};
struct Search{
 vector<Row>a;int n,W,target;uint64_t nodes=0,leaves=0,solutions=0,limit;bool stopped=false;vector<Bits>adj;Bits group[2],threshold[7][16],aa[7],mp[7][128];vector<int>cur;int cnt[7][16]{},ac[7]{},mc[7][128]{},I=0;array<int,NC>C{};uint64_t rej[10]{};chrono::steady_clock::time_point begin=chrono::steady_clock::now();
 Search(int p,uint64_t l):target(p),limit(l){a=rows[1];a.insert(a.end(),rows[0].begin(),rows[0].end());n=a.size();W=(n+63)/64;adj.assign(n,Bits(W));vector<int>deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((a[i].am&a[j].am)&&ov(a[i].h,a[j].h)<=9){deg[i]++;deg[j]++;}vector<int>ord(n);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=a;for(int i=0;i<n;i++)a[i]=old[ord[i]];
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((a[i].am&a[j].am)&&ov(a[i].h,a[j].h)<=9){adj[i][j/64]|=1ull<<(j%64);adj[j][i/64]|=1ull<<(i%64);}
 auto mark=[&](Bits&v,auto pred){v.assign(W,0);for(int i=0;i<n;i++)if(pred(a[i]))v[i/64]|=1ull<<(i%64);};for(int g=0;g<2;g++)mark(group[g],[&](const Row&v){return (v.h[0]>0)==g;});for(int z=0;z<7;z++){mark(aa[z],[&](const Row&v){return v.am>>z&1;});for(int t=1;t<=15;t++)mark(threshold[z][t],[&](const Row&v){return v.h[z]>=t;});}for(int b=0;b<7;b++)for(int s:gsub[b])mark(mp[b][s],[&](const Row&v){return v.mm[b]&s;});
 cerr<<"graph ready "<<n<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<'\n';
 }
 int first(const Bits&x){for(int w=0;w<W;w++)if(x[w])return 64*w+__builtin_ctzll(x[w]);return -1;}
 int count(const Bits&x){int n=0;for(U w:x)n+=__builtin_popcountll(w);return n;}
 void clear(Bits&x,int i){x[i/64]&=~(1ull<<(i%64));}
 void push(int k){const auto&v=a[k];for(int j:cur)I+=ov(v.h,a[j].h);cur.push_back(k);for(int z=0;z<7;z++){ac[z]+=(v.am>>z&1);for(int t=1;t<=v.h[z];t++)cnt[z][t]++;}for(int b=0;b<7;b++)for(int s:gsub[b])mc[b][s]+=(bool)(v.mm[b]&s);for(int c=0;c<NC;c++)C[c]+=v.c[c];}
 void pop(){auto&v=a[cur.back()];cur.pop_back();for(int j:cur)I-=ov(v.h,a[j].h);for(int z=0;z<7;z++){ac[z]-=(v.am>>z&1);for(int t=1;t<=v.h[z];t++)cnt[z][t]--;}for(int b=0;b<7;b++)for(int s:gsub[b])mc[b][s]-=(bool)(v.mm[b]&s);for(int c=0;c<NC;c++)C[c]-=v.c[c];}
 int floorNow(){int q=cnt[0][2],r=cnt[0][3],rp=target-cnt[0][1],lb=99999;for(int Q=q;Q<=min(5,q+rp);Q++)for(int R=r;R<=min(3,r+Q-q);R++)lb=min(lb,floorStar[target][Q][R]);return lb;}
 bool marked(){int d=cur.size(),rem=12-d;for(int t=5;t<=15;t++){int dem=0,cap=0;for(int k:cur){auto&v=a[k];dem+=v.dem[t];cap+=(v.marks[t]&v.am)?1+rem:0;}if(!dem)continue;for(int i=0;i<d;i++)for(int j=0;j<i;j++){auto&u=a[cur[i]];auto&v=a[cur[j]];int s=u.am&v.am;cap+=(u.marks[t]&v.marks[t]&s)?2:(bool)((u.marks[t]|v.marks[t])&s);}
  int cheap=0;for(int z=0;z<7;z++)cheap+=min(8,cnt[z][t])+2*min(2,cnt[z][t]);if(dem>cap+cheap)return false;
  if(dem>cap+cheap-4){int mix=0;for(int b=0;b<7;b++){int best=12;for(int s=gm[b];;s=(s-1)&gm[b]){int k=gq[b][gm[b]^s];for(int j:cur)k+=(bool)(a[j].marks[t]&a[j].mm[b]&s);best=min(best,k);if(!s)break;}mix+=best;}if(dem>cap+mix)return false;}
 }return true;}
 bool supportHall(){int rem=12-cur.size();for(int i:cur){const Row&u=a[i];for(int mask=u.sm;mask;mask=(mask-1)&u.sm){int dem=0,cap=(u.am&mask)?rem:0;for(int z=0;z<7;z++)if(mask>>z&1)dem+=u.h[z];for(int b=0;b<7;b++)cap+=(bool)(u.mm[b]&mask);for(int j:cur)cap+=(bool)(u.am&a[j].am&mask);if(dem>cap)return false;}}return true;}
 bool basic(){int d=cur.size(),rem=12-d;for(int z=0;z<7;z++){if(cnt[z][1]+rem<8)return false;for(int t=1;t<=15;t++)if(cnt[z][t]>caps[z][t])return false;for(int i:cur)if(ac[z]+rem<a[i].need[z])return false;}for(int b=0;b<7;b++)for(int s:gsub[b])if(mc[b][s]+rem<gq[b][s])return false;if(!marked())return false;if(d>=9&&!supportHall())return false;return true;}
 void filter(Bits&v,const Bits&mask,bool keep){for(int w=0;w<W;w++)v[w]&=keep?mask[w]:~mask[w];}
 void both(Bits&p,Bits&z,const Bits&m,bool keep){filter(p,m,keep);filter(z,m,keep);}
 bool filters(Bits&p,Bits&z){int rem=12-cur.size();for(int c=0;c<7;c++){for(int t=1;t<=15;t++)if(caps[c][t]&&cnt[c][t]==caps[c][t])both(p,z,threshold[c][t],false);if(cnt[c][1]+rem==8)both(p,z,threshold[c][1],true);int need=0;for(int i:cur)need=max(need,a[i].need[c]);if(ac[c]+rem==need)both(p,z,aa[c],true);}for(int b=0;b<7;b++)for(int s:gsub[b])if(mc[b][s]+rem==gq[b][s])both(p,z,mp[b][s],true);return true;}
 // Upper bound: all future pairs <=9, and select the best scores in each group.
 bool scores(const Bits&p,const Bits&z,int rp,int rz,int goal){int d=cur.size(),rem=rp+rz,base=128;int hist[2][NC+1][256]{};for(int g=0;g<2;g++){if((g?rp:rz)==0)continue;const Bits&v=g?p:z;for(int w=0;w<W;w++)for(U bits=v[w];bits;bits&=bits-1){int k=64*w+__builtin_ctzll(bits);int s=0;for(int i:cur)s+=ov(a[k].h,a[i].h);hist[g][0][s+base]++;for(int c=0;c<NC;c++){int v=s-a[k].c[c]+base;if(v<0||v>=256)exit(4);hist[g][c+1][v]++;}}}
 for(int c=0;c<=NC;c++){int total=I+9*C2(rem)-(c?C[c-1]:0);for(int g=0;g<2;g++){int k=g?rp:rz;for(int x=255;x>=0&&k;x--){int l=min(k,hist[g][c][x]);total+=l*(x-base);k-=l;}if(k)return false;}if(total<(c?offset[c-1]:goal))return false;}return true;}
 int rankBound(){int rank[12][7],idx[12];for(int z=0;z<7;z++){iota(idx,idx+12,0);stable_sort(idx,idx+12,[&](int i,int j){return a[cur[i]].h[z]>a[cur[j]].h[z];});for(int i=0;i<12;i++)rank[idx[i]][z]=i;}int A=0,M=0;for(int i=0;i<12;i++)for(int j=0;j<=i;j++){int best=9999;for(int z=0;z<7;z++)if(a[cur[i]].am&a[cur[j]].am&(1<<z))best=min(best,rank[i][z]+(i==j?0:rank[j][z]));A+=best;}
 for(int b=0;b<7;b++){int off[2],k=0;for(int z=0;z<7;z++)if(G[b][z]==2)off[k++]=z;int dp[3][3],next[3][3];for(auto&v:dp)fill(v,v+3,9999);dp[0][0]=0;for(int i=0;i<12;i++){for(auto&v:next)fill(v,v+3,9999);for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<7;z++)if(a[cur[i]].mm[b]>>z&1){int u=x+(z==off[0]),v=y+(z==off[1]);if(u<3&&v<3)next[u][v]=min(next[u][v],dp[x][y]+rank[i][z]);}memcpy(dp,next,sizeof dp);}M+=dp[2][2];}
 return M+max(A,247);}
 bool leaf(){leaves++;if(!basic()||I<floorNow()){rej[4]++;return false;}for(int c=0;c<NC;c++)if(I<C[c]+offset[c]){rej[5]++;return false;}if(I<rankBound()){rej[6]++;return false;}
 Interval in[128];int lo=0,hi=0;auto get=[&](int mask){vector<int>h(12),q(7);for(int i=0;i<12;i++)for(int z=0;z<7;z++)if(mask>>z&1)h[i]+=a[cur[i]].h[z];for(int b=0;b<7;b++)for(int z=0;z<7;z++)if(mask>>z&1)q[b]+=G[b][z];return loops(h,q);};for(int z=0;z<7;z++){in[1<<z]=get(1<<z);if(in[1<<z].lo>in[1<<z].hi){rej[7]++;return false;}lo+=in[1<<z].lo;hi+=in[1<<z].hi;}if(lo>12||hi<12){rej[7]++;return false;}for(int mask=1;mask<64;mask++)if(mask&(mask-1)){in[mask]=get(mask);if(in[mask].lo>in[mask].hi){rej[7]++;return false;}}
 int l[7];auto dfs=[&](auto&&self,int z,int rem)->bool{if(z==7){if(rem)return false;for(int mask=1;mask<64;mask++){int s=0;for(int j=0;j<6;j++)if(mask>>j&1)s+=l[j];if(s<in[mask].lo||s>in[mask].hi)return false;}return true;}for(int k=in[1<<z].lo;k<=min(rem,in[1<<z].hi);k+=2){l[z]=k;if(self(self,z+1,rem-k))return true;}return false;};if(!dfs(dfs,0,12)){rej[8]++;return false;}solutions++;cout<<"SURVIVOR I="<<I<<" p="<<target<<" nodes="<<nodes<<" leaves="<<leaves<<endl;for(int j:cur){for(int z=0;z<7;z++)cout<<int(a[j].h[z])<<' ';cout<<'\n';}cout<<flush;return true;}
 void color(Bits p,vector<int>&ord,vector<int>&col){for(int c=1;first(p)>=0;c++){Bits q=p;for(int w=0;w<W;w++){while(q[w]){int v=64*w+__builtin_ctzll(q[w]);ord.push_back(v);col.push_back(c);clear(p,v);clear(q,v);for(int k=w;k<W;k++)q[k]&=~adj[v][k];}}}}
 bool dfs(Bits p,Bits z){if(++nodes>limit){stopped=true;return true;}if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" depth "<<cur.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<'\n';int d=cur.size(),rp=target-cnt[0][1],rz=12-target-(d-cnt[0][1]);if(rp<0||rz<0)exit(5);if(!rp&&!rz)return leaf();if(!basic()){rej[0]++;return false;}int goal=floorNow();if(goal==99999){rej[0]++;return false;}if(!rp)fill(p.begin(),p.end(),0);if(!rz)fill(z.begin(),z.end(),0);filters(p,z);int np=count(p),nz=count(z);if(np<rp||nz<rz){rej[1]++;return false;}
 if(d>=2&&!scores(p,z,rp,rz,goal)){rej[2]++;return false;}bool g=rp&&(!rz||1LL*np*rz<=1LL*nz*rp);Bits&v=g?p:z;int rem=g?rp:rz;vector<int>ord,col;color(v,ord,col);if(ord.empty()||col.back()<rem){rej[3]++;return false;}
 for(int k=int(ord.size())-1;k>=0;k--){if(col[k]<rem)return false;int i=ord[k];push(i);if(basic()){Bits pp(W),zz(W);for(int w=0;w<W;w++){pp[w]=p[w]&adj[i][w];zz[w]=z[w]&adj[i][w];}if(dfs(move(pp),move(zz))){pop();return true;}}pop();clear(v,i);}return false;
 }
 void run(){dfs(group[1],group[0]);cout<<"target "<<target<<" nodes "<<nodes<<" leaves "<<leaves<<" solutions "<<solutions<<" stopped "<<stopped<<" rejections";for(auto x:rej)cout<<' '<<x;cout<<endl;}
};
int main(int argc,char**argv){int p=argc>1?atoi(argv[1]):12;uint64_t lim=argc>2?stoull(argv[2]):1000000000;for(int b=0;b<7;b++){for(int z=0;z<7;z++)if(G[b][z])gm[b]|=1<<z;for(int s=gm[b];s;s=(s-1)&gm[b]){gsub[b].push_back(s);for(int z=0;z<7;z++)if(s>>z&1)gq[b][s]+=G[b][z];}}H h{};array<int,7>c{};genSig(0,h,c);for(int k=0;k<2;k++)for(auto&[m,mm]:sigmap[k])sig[k].push_back({m,mm});gen(0,19,h,p);makeFloor();cerr<<"domain "<<rows[1].size()<<' '<<rows[0].size()<<" signatures "<<sig[0].size()<<' '<<sig[1].size()<<'\n';if(rows[0].size()!=16321||sig[0].size()!=827||(p!=8&&rows[1].size()!=9630))return 3;Search s(p,lim);s.run();}
