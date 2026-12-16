// Exact independent-color rank-profile projection for bounded signed regret.
namespace profiles {
#ifndef PROFILE_LIMIT
#define PROFILE_LIMIT 8
#endif
constexpr int a=12, MAX=PROFILE_LIMIT;
constexpr uint16_t ALL=(1<<a)-1;
uint64_t unit[a];
int edgeidx[a][a];
struct AS{uint64_t deg,edge;uint16_t diag;uint8_t D,P,c;};
vector<AS> aa[MAX+1];
map<array<int,5>, vector<AS>> starAA[MAX+1];
struct Slot{int r,u,w,id;};vector<Slot> slots;
void aas(int i,AS v){if(i==(int)slots.size()){aa[v.c].push_back(v);return;}auto x=slots[i];bool base=x.w<0;aas(i+1,v);int c=abs(x.w);if(v.c+c>MAX)return;v.c+=c;int sign=base?-1:1;v.deg+=sign*unit[x.r];if(x.u>=0){v.deg+=sign*unit[x.u];v.edge^=1ULL<<x.id;v.P+=sign;}else{v.diag^=1<<x.r;v.D+=sign;}aas(i+1,v);}
struct Mask{uint16_t mask;uint8_t c;uint64_t deg;};vector<Mask> masks[a+1];
void init(){AS v{};int id=0;for(int r=0;r<a;r++)unit[r]=1ULL<<(5*r);for(int r=0;r<a;r++)for(int u=0;u<a;u++)edgeidx[r][u]=-1;
 for(int r=0;r<a;r++){int w=r-1;if(abs(w)<=MAX){slots.push_back({r,-1,w,-1});if(w<0){v.deg+=unit[r];v.diag|=1<<r;v.D++;}}for(int u=r+1;u<a;u++){w=r+u-6;if(abs(w)>MAX)continue;assert(id<64);edgeidx[r][u]=edgeidx[u][r]=id;slots.push_back({r,u,w,id});if(w<0){v.deg+=unit[r]+unit[u];v.edge|=1ULL<<id;v.P++;}id++;}}
 aas(0,v);for(int c=0;c<=MAX;c++)for(auto x:aa[c]){array<int,5> k{int(x.diag&1),int(x.diag>>1&1),int(x.edge>>edgeidx[0][1]&1),int(x.deg&31),int(x.deg>>5&31)};starAA[c][k].push_back(x);}for(int m=0;m<=ALL;m++){int q=__builtin_popcount(m),ranks=0;uint64_t p=0;for(int r=0;r<a;r++)if(m>>r&1){ranks+=r;p+=unit[r];}int c=ranks-q*(q-1)/2;if(c<=MAX)masks[q].push_back({uint16_t(m),uint8_t(c),p});}for(auto&v:masks)sort(v.begin(),v.end(),[](auto&x,auto&y){return x.c<y.c;});}
// q plus two distinguished-row membership bits. Sort by multiplicity/flags.
struct Local{array<int,7> q;int h,k,d,f,x,star,s,t,B;auto key() const{return array<int,16>{q[0],q[1],q[2],q[3],q[4],q[5],q[6],h,k,d,f,x,star,s,t,B};}};
struct Value{int D,P,U,V,c;};vector<vector<Value>> pool;map<array<int,16>,int> lookup;
struct Mix{uint64_t deg;uint16_t RH,RK;uint8_t c;};
void mixed(const Local&L,int i,Mix v,vector<Mix>&out){if(i==7){out.push_back(v);return;}int q=L.q[i]>>2,sh=(L.q[i]>>1)&1,sk=L.q[i]&1;for(auto&x:masks[q]){if(v.c+x.c>L.B)break;uint16_t rh=v.RH&(sh?x.mask:ALL^x.mask),rk=L.t?(v.RK&(sk?x.mask:ALL^x.mask)):ALL;if(!rh||!rk)continue; mixed(L,i+1,{v.deg+x.deg,rh,rk,uint8_t(v.c+x.c)},out);}}
int make(Local L){sort(L.q.begin(),L.q.end());auto key=L.key();auto it=lookup.find(key);if(it!=lookup.end())return it->second;
 vector<Mix> ms;uint16_t RH=L.star?1:ALL,RK=L.star&&L.t?2:ALL;mixed(L,0,{0,RH,RK,0},ms);map<array<int,4>,int> best;
 for(auto&m:ms)for(int c=0;c+m.c<=L.B;c++){const vector<AS>*av=&aa[c];if(L.star&&L.t){int a0=L.s-int(m.deg&31),a1=L.t-int(m.deg>>5&31);auto it=starAA[c].find({L.d,L.f,L.x,a0,a1});if(it==starAA[c].end())continue;av=&it->second;}for(auto&v:*av){
  uint16_t rh=m.RH&(L.d?v.diag:ALL^v.diag),rk=L.t?(m.RK&(L.f?v.diag:ALL^v.diag)):ALL;if(!rh||!rk)continue;
  uint64_t p=m.deg+v.deg;int cnt[a],last=20;bool ok=true;int U=-L.h,V=-L.k;uint16_t mh=0,mk=0;
  for(int r=0;r<a;r++){int z=(p>>(5*r))&31;cnt[r]=z;if(z>last){ok=false;break;}last=z;U+=min(z,L.h);V+=min(z,L.k);if(z==L.h)mh|=1<<r;if(z==L.k)mk|=1<<r;}
  if(!ok)continue;rh&=mh;if(!rh)continue;if(L.t){rk&=mk;if(!rk)continue;bool has=false;for(int r=0;r<a&&!has;r++)if(rh>>r&1)for(int u=0;u<a;u++)if(u!=r&&(rk>>u&1)){int id=edgeidx[r][u];bool e=id>=0&&(v.edge>>id&1);if(e==L.x){has=true;break;}}if(!has)continue;}
  if(L.star){if(cnt[0]!=L.s)continue;if(L.t){if(cnt[1]!=L.t)continue;if(L.t<=3){for(int r=2;r<a;r++)if(cnt[r]>L.t)ok=false;}else{int cap2=L.t==5?3:4;for(int r=2;r<a;r++)if(cnt[r]>(r==2|| (r==3&&L.s==4)?cap2:3))ok=false;}}else if(cnt[1]>3)ok=false;if(!ok)continue;}
  array<int,4> k{v.D,v.P,U,V};int cost=c+m.c;auto [it,new_]=best.emplace(k,cost);if(!new_)it->second=min(it->second,cost);
 }}
 int id=pool.size();vector<Value> vals;for(auto&[k,c]:best)vals.push_back({k[0],k[1],k[2],k[3],c});pool.push_back(move(vals));lookup.emplace(key,id);return id;
}
struct DP{int D,P,U,V,c;};
// Pack additive totals (D<=12,P<=66,U,V<=99,c<=7) into a single integer.
uint32_t pack(int D,int P,int U,int V){return (((D*67+P)*100+U)*100+V);}
DP unpack(uint32_t x,int c){int V=x%100;x/=100;int U=x%100;x/=100;int P=x%67;return {int(x/67),P,U,V,c};}
map<array<int,9>,bool> globalCache;
long long tested=0,passed=0,cacheHits=0;
bool check(const Mat&g,const A&H,const A&K,const A&ph,const A&pk,const A&dh,const A&dk,const A&shared,int cs,int S){int t=K[0],delta=t?9-ov(H,K):0;array<int,7> ids;for(int z=0;z<7;z++){Local L{};for(int b=0;b<7;b++)L.q[b]=4*g[b][z]+2*(ph[b]==z)+(t&&pk[b]==z);L.h=H[z];L.k=K[z];L.d=dh[z];L.f=dk[z];L.x=shared[z];L.star=z==0;L.s=H[0];L.t=t;L.B=z?S-cs:S;ids[z]=make(L);if(pool[ids[z]].empty())return false;}
 sort(ids.begin(),ids.end());array<int,9> key{ids[0],ids[1],ids[2],ids[3],ids[4],ids[5],ids[6],delta,S};auto it=globalCache.find(key);if(it!=globalCache.end()){cacheHits++;return it->second;}tested++;
 // A cheap aggregate range test before convolution.
 int minU=0,maxU=0,minV=0,maxV=0,minC=0;for(int id:ids){int lu=100,hu=0,lv=100,hv=0,lc=100;for(auto v:pool[id]){lu=min(lu,v.U);hu=max(hu,v.U);lv=min(lv,v.V);hv=max(hv,v.V);lc=min(lc,v.c);}minU+=lu;maxU+=hu;minV+=lv;maxV+=hv;minC+=lc;}
 if(minU>99||maxU<99-S+minC|| (t&&(minV>99||maxV<99-S+minC))||minC>S){globalCache[key]=false;return false;}
 sort(ids.begin(),ids.end(),[](int a,int b){return pool[a].size()<pool[b].size();});unordered_map<uint32_t,int> dp{{0,0}};for(int id:ids){unordered_map<uint32_t,int> nd;for(auto[k,c]:dp){auto a=unpack(k,c);for(auto b:pool[id]){int D=a.D+b.D,P=a.P+b.P,U=a.U+b.U,V=a.V+b.V,C=a.c+b.c;if(D>12||P>66||U>99||V>99||C>S)continue;auto k=pack(D,P,U,V);auto [it,new_]=nd.emplace(k,C);if(!new_)it->second=min(it->second,C);}}dp.swap(nd);if(dp.empty())break;}
 bool yes=false;for(auto[k,c]:dp){auto a=unpack(k,c);if(a.D!=12||a.P!=66)continue;int d=99-a.U;if(d>S-c)continue;if(t){int e=99-a.V;if(e>S-c||d+e-delta>S-c)continue;}yes=true;break;}
 globalCache[key]=yes;if(yes)passed++;return yes;
}
}
