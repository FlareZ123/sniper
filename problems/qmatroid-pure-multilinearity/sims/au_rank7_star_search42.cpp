#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <chrono>
#include <cstring>
using namespace std;using M=__uint128_t;
M bit(int x){return M(1)<<x;}int ctz(M x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}int pop(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int mul(int a,int b,int mod){int r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&128)a^=mod;}return r;}
struct Plane{int x,y;int aut=0;vector<pair<int,M>> cand;M zs=0;};
vector<Plane> planes;int a[128],ai[128],iai[128],pid[128][128],prod[128][128],inv[128];M L[128],valid[128],swapmask[7];
vector<int> extras[128][128];int bz[128],n[2667],badpos[2667];vector<int> bad;uint64_t nodes[8]{},attempts[8]{},solutions=0,scalar=0,leaves=0;bool stop=false,field=false;int b0,mod,shard=-1;
chrono::steady_clock::time_point start;int seconds;
bool allowed(int k){return k==0||k==1||k==3||k==7;}
bool possible(int n,int u){return n<=7&&(allowed(n)||(n==2&&u>=1)||(n==4&&u>=3)||(n==5&&u>=2)||(n==6&&u>=1));}
M shifted(M x,int k){for(;k;k&=k-1){int j=__builtin_ctz(k),s=1<<j;M low=x&swapmask[j],high=x&~swapmask[j];x=(low<<s)|(high>>s);}return x;}
void setup(int c0){
 for(int j=0;j<7;j++)for(int x=0;x<128;x++)if(!(x>>j&1))swapmask[j]|=bit(x);
 if(mod){for(int x=0;x<128;x++){a[x]=mul(2,x,mod);for(int y=0;y<128;y++){prod[x][y]=mul(x,y,mod);if(prod[x][y]==1)inv[x]=y;}}}
 else { // F4^2 + F8, with a blockwise multiplication by t.
  auto smul=[](int x,int y,int f,int d){int r=0;for(;y;y>>=1){if(y&1)r^=x;x<<=1;if(x&(1<<d))x^=f;}return r;};
  auto hmul=[&](int h,int c){return smul(h&3,c,7,2)|(smul(h>>2,c,7,2)<<2);};
  auto a_block=[&](int z){return hmul(z&15,2)|(smul(z>>4,2,11,3)<<4);};
  vector<int> basis{17,a_block(17)};M span=bit(0)|bit(basis[0])|bit(basis[1])|bit(basis[0]^basis[1]);
  for(int j=0;j<7;j++)if(!(span&bit(1<<j))){basis.push_back(1<<j);span|=shifted(span,1<<j);}assert(basis.size()==7);
  int to[128]{},from[128]{};for(int x=0;x<128;x++){for(int j=0;j<7;j++)if(x>>j&1)to[x]^=basis[j];from[to[x]]=x;}
  for(int x=0;x<128;x++)a[x]=from[a_block(to[x])];
  // The centralizer contains all GL(2,F4) x F8^*. Use all maps taking
  // the anchor (1,0,1) to each point of its orbit.
  for(int z=1;z<128;z++){int h=to[z]&15,k=to[z]>>4;valid[z]=~M(0);if(!h||!k)continue;for(int hp=1;hp<16;hp++){if(hp==h||hp==hmul(h,2)||hp==hmul(h,3))continue;
    int gi[128];for(int x=0;x<128;x++){int u=to[x];int v=hmul(h,u&3)^hmul(hp,(u>>2)&3)^(smul(k,u>>4,11,3)<<4);gi[from[v]]=x;}
    for(int b=0;b<128;b++)if((gi[b]&124)<c0)valid[z]&=~bit(b);
  }}
 }
 assert(a[1]==2);M aa=0,iaa=0;for(int x=0;x<128;x++){assert(!(aa&bit(a[x]))&&!(iaa&bit(a[x]^x)));aa|=bit(a[x]);iaa|=bit(a[x]^x);ai[a[x]]=x;iai[a[x]^x]=x;L[x]=bit(0)|bit(x)|bit(a[x])|bit(x^a[x]);}
 field=mod!=0;for(int x=1;x<128;x++)if(!inv[x])field=false;
 for(int z=1;z<128;z++){if(mod){valid[z]=~M(0);if(inv[z])for(int b=0;b<128;b++)if((prod[b][inv[z]]&124)<c0)valid[z]&=~bit(b);}valid[z]&=~L[z];}
 if(shard>=0){assert(mod==0&&c0==4&&shard<128);valid[2]&=bit(shard);}
 memset(pid,-1,sizeof(pid));for(int x=1;x<128;x++)for(int y=x+1;y<128;y++){if(pid[x][y]>=0)continue;int z=x^y,id=planes.size();pid[x][y]=pid[y][x]=pid[x][z]=pid[z][x]=pid[y][z]=pid[z][y]=id;planes.push_back({x,y});}assert(planes.size()==2667);
 memset(badpos,-1,sizeof(badpos));
 for(int k=0;k<2667;k++){auto&p=planes[k];int x=p.x,y=p.y;M P=bit(0)|bit(x)|bit(y)|bit(x^y);M zs=0;for(int v:{x,y,x^y})zs|=bit(v)|bit(ai[v])|bit(iai[v]);for(M q=zs;q;q&=q-1){int z=ctz(q);if(L[z]==P){p.aut++;continue;}assert(pop(L[z]&P)==2);int r=ctz(P&~L[z]);M cos=0;for(M u=L[z];u;u&=u-1)cos|=bit(r^ctz(u));assert(pop(cos)==4);p.cand.push_back({z,cos});p.zs|=bit(z);for(M v=cos;v;v&=v-1)extras[z][ctz(v)].push_back(k);}
  n[k]=p.aut;if(!allowed(n[k])){badpos[k]=bad.size();bad.push_back(k);}
 }
 for(int z=1;z<128;z++)for(int b=0;b<128;b++)if(!(L[z]&bit(b)))assert(extras[z][b].size()==6);
}
void change(int p,int delta){int was=!allowed(n[p]);n[p]+=delta;int now=!allowed(n[p]);if(now&&!was){badpos[p]=bad.size();bad.push_back(p);}else if(!now&&was){int j=badpos[p],last=bad.back();assert(j>=0);bad[j]=last;badpos[last]=j;bad.pop_back();badpos[p]=-1;}}
void addz(int z,int b){bz[z]=b;for(int p:extras[z][b])change(p,1);}void remz(int z){for(int p:extras[z][bz[z]])change(p,-1);}
M choices(M H,int v,M C){for(M s=H;s;s&=s-1){int u=ctz(s);C&=shifted(valid[v^u],bz[u]);if(!C)return 0;}
 M co=shifted(H,v),newH=H|co;for(int p:bad){auto&pl=planes[p];int rem=pop(pl.zs&~newH);int cv=pop(pl.zs&co);if(!cv){if(!possible(n[p],rem))return 0;continue;}int minc=0,maxc=cv;while(minc<=cv&&!possible(n[p]+minc,rem))minc++;while(maxc>=0&&!possible(n[p]+maxc,rem))maxc--;if(minc==0&&maxc==cv)continue;
  M one=0,two=0,four=0,eight=0;for(auto [z,B]:pl.cand)if(co&bit(z)){M t=shifted(B,bz[z^v]);M carry=one&t;one^=t;M c2=two&carry;two^=carry;M c3=four&c2;four^=c2;eight^=c3;}
  M good=0;for(int j=minc;j<=maxc;j++)if(possible(n[p]+j,rem)){M mask=((j&1)?one:~one)&((j&2)?two:~two)&((j&4)?four:~four)&((j&8)?eight:~eight);good|=mask;}
  C&=good;if(!C)return 0;
 }
 return C;
}
void dfs(M H,int d);
void branch(M H,int d,int v,M C){M co=shifted(H,v),newH=H|co;for(M m=C;m;m&=m-1){int c=ctz(m);attempts[d+1]++;for(M s=H;s;s&=s-1){int u=ctz(s);addz(v^u,c^bz[u]);}dfs(newH,d+1);for(M s=H;s;s&=s-1)remz(v^ctz(s));if(stop)return;}}
void dfs(M H,int d){
 nodes[d]++;if((nodes[d]&4095)==0){if(seconds&&chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count()>=seconds)stop=true;}if(stop)return;
 if(d==7){leaves++;if(!bad.empty())return;solutions++;bool sc=true;for(int i=1;i<128&&sc;i++)if(bz[a[i]]!=a[bz[i]])sc=false;if(sc)scalar++;else{cout<<"NONSCLR ";for(int j=0;j<7;j++)cout<<bz[1<<j]<<",";cout<<"\n"<<flush;}return;}
 // Every currently invalid plane must receive more positive incidences.
 int best=10000,idx=-1;for(int p:bad){auto&pl=planes[p];int rem=pop(pl.zs&~H);if(!possible(n[p],rem))return;int sum=0;for(auto[z,B]:pl.cand)if(!(H&bit(z)))sum+=pop(B&valid[z]);if(!sum)return;if(sum<best){best=sum;idx=p;}}
 if(idx>=0&&d<=5){ // partition by first qualifying future input for a violated plane
  auto&pl=planes[idx];vector<pair<int,M>> old;for(auto [z,B]:pl.cand)if(!(H&bit(z))){M prev=valid[z],candidate=B&prev;if(candidate){M C=choices(H,z,candidate);if(C)branch(H,d,z,C);}old.push_back({z,prev});valid[z]=prev&~B;if(stop)break;}
  for(auto[z,prev]:old)valid[z]=prev;return;
 }
 // No bad planes, or final coset: choose one basis extension, all values exact.
 int v=ctz(~H);M C=choices(H,v,~M(0));if(C)branch(H,d,v,C);
}
int main(int argc,char**argv){mod=argc>1?atoi(argv[1]):131;b0=argc>2?atoi(argv[2]):4;seconds=argc>3?atoi(argv[3]):60;shard=argc>4?atoi(argv[4]):-1;setup(b0);bz[0]=0;start=chrono::steady_clock::now();if(valid[1]&bit(b0)){addz(1,b0);dfs(bit(0)|bit(1),1);}cout<<"mod="<<mod<<" b0="<<b0<<" shard="<<shard<<" stop="<<stop<<" solutions="<<solutions<<" scalar="<<scalar<<" leaves="<<leaves<<" nodes=";for(int j=1;j<=7;j++)cout<<nodes[j]<<",";cout<<" attempts=";for(int j=1;j<=7;j++)cout<<attempts[j]<<",";cout<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
