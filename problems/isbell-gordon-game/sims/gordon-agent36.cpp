// Exact minimax, absolute states, scale-invariant cache only at shallow r.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;using K=uint64_t;using Clock=chrono::steady_clock;
int p, tablebits, maxsec, startmove, whitestep, canon, half, highbits;
U all,hmask;vector<U> low[32],high[32];vector<K> tt;K mask;
uint64_t calls[32]={},hits[32]={},wins[32]={},misses[32]={},total=0;auto start=Clock::now();
struct Abort{};
inline U rot(U x,int d){return ((x<<d)|(x>>(p-d)))&all;}
inline U scale(U x,int y){return low[y][x&hmask]|high[y][x>>half];}
inline K mix(K x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
inline int mod(int a){return a>=p?a-p:a;}
inline int diff(int a,int b){return mod(a+p-b);}
inline U replies(U v,U d,int x,int y){return (v&rot(d,y))&~(1u<<mod(y+diff(y,x)));}
inline K key(U v,U d,int x,int r){if(r<=canon&&x!=1){v=scale(v,x);d=scale(d,x);}return ((K(v>>1)<<(p-1))|(d>>1))<<2;}
void stats(){double sec=chrono::duration<double>(Clock::now()-start).count();cerr<<"elapsed="<<sec<<" total="<<total<<"\n";for(int r=p-2;r>=1;r--)if(calls[r])cerr<<r<<" calls "<<calls[r]<<" hits "<<hits[r]<<" win/new "<<wins[r]<<"/"<<misses[r]<<"\n";}
inline bool win3(U v,U d,int x,U m){while(m){int y=__builtin_ctz(m);m&=m-1;if(!replies(v,d,x,y))return true;}return false;}
inline bool win4(U v,U d,int x,U m){while(m){int y=__builtin_ctz(m);m&=m-1;U n=replies(v,d,x,y);if(!win3(v&~(1u<<y),d&~(1u<<diff(y,x)),y,n))return true;}return false;}
bool win(U v,U d,int x,int r){++calls[r];if((++total&((1u<<20)-1))==0&&chrono::duration_cast<chrono::seconds>(Clock::now()-start).count()>=maxsec)throw Abort{};
 U m=v&rot(d,x);if(!m)return false;if(r==2)return true;if(r==3)return win3(v,d,x,m);if(r==4)return win4(v,d,x,m);
 K k=key(v,d,x,r),slot=mix(k)&mask,z=tt[slot];if((z&~3ull)==k&&z){++hits[r];return (z&2)!=0;}
 ++misses[r];struct Child{int y,mob;};Child ch[32];int n=0;bool result=false;
 while(m){int y=__builtin_ctz(m);m&=m-1;U next=replies(v,d,x,y);if(!next){result=true;goto finish;}ch[n++]={y,__builtin_popcount(next)};}
 for(int i=1;i<n;i++){Child t=ch[i];int j=i;while(j>0&&ch[j-1].mob>t.mob){ch[j]=ch[j-1];--j;}ch[j]=t;}
 for(int i=0;i<n;i++){int y=ch[i].y;if(!win(v&~(1u<<y),d&~(1u<<diff(y,x)),y,r-1)){result=true;break;}}
 finish:wins[r]+=result;tt[slot]=k|1ull|(result?2ull:0ull);return result;
}
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):23;tablebits=argc>2?atoi(argv[2]):24;maxsec=argc>3?atoi(argv[3]):15;startmove=argc>4?atoi(argv[4]):3;whitestep=argc>5?atoi(argv[5]):0;canon=argc>6?atoi(argv[6]):10;if(p>31||p<3||tablebits<10||tablebits>28)return 2;for(int a=2;a*a<=p;a++)if(p%a==0)return 2;all=(1u<<p)-1;half=(p+1)/2;highbits=p-half;hmask=(1u<<half)-1;mask=(1ull<<tablebits)-1;tt.assign(mask+1,0);
 for(int y=1;y<p;y++){int inv=1;while(inv*y%p!=1)++inv;low[y].resize(1u<<half);high[y].resize(1u<<highbits);for(U b=1;b<low[y].size();b++){int t=__builtin_ctz(b);low[y][b]=low[y][b&(b-1)]|(1u<<((t*inv)%p));}for(U b=1;b<high[y].size();b++){int t=__builtin_ctz(b);high[y][b]=high[y][b&(b-1)]|(1u<<(((t+half)%p*inv)%p));}}
 U v=all&~3u,d=v,m=v&rot(d,1);vector<pair<int,int>> ch;while(m){int y=__builtin_ctz(m);m&=m-1;ch.push_back({__builtin_popcount(replies(v,d,1,y)),y});}sort(ch.begin(),ch.end());
 try{for(auto [mob,y]:ch){if(startmove&&y!=startmove)continue;cerr<<"Black candidate next vertex "<<y<<" mobility="<<mob<<"\n";U vv=v&~(1u<<y),dd=d&~(1u<<(y-1));bool cw;
 if(whitestep){if(!(vv&rot(dd,y)&(1u<<whitestep)))return 2;cw=win(vv&~(1u<<whitestep),dd&~(1u<<diff(whitestep,y)),whitestep,p-4);cout<<"Black at (1,"<<y<<","<<whitestep<<"): "<<(cw?"WIN":"LOSS")<<" p="<<p<<"\n";stats();return cw?0:3;}
 cw=win(vv,dd,y,p-3);cerr<<"White response state "<<(cw?"WIN":"LOSS")<<"\n";if(!cw){cout<<"BLACK wins for p="<<p<<", reply y="<<y<<"\n";stats();return 0;}}cout<<"All tested Black replies losing\n";stats();return 0;}catch(Abort&){cerr<<"TIME BUDGET\n";stats();return 1;}}
