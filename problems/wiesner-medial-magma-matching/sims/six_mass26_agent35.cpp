#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <immintrin.h>
using namespace std;
using H=array<int,6>;using U=uint64_t;using Bits=vector<U>;
const int N=6, INF=100000000;
int bin(int x){return x*(x-1)/2;}
int ov(const H&a,const H&b){int s=0;for(int z=0;z<N;z++)s+=min(a[z],b[z]);return s;}
void comps(int k,int l,H&h,vector<H>&a){if(k==5){h[k]=l;if(h[0]<=9){bool ok=true;for(int z=1;z<6;z++)if(min(6,h[0])+min(4,h[z])>9)ok=false;if(ok)a.push_back(h);}return;}for(int x=0;x<=l;x++){h[k]=x;comps(k+1,l-x,h,a);}}
void setbit(Bits&p,int i){p[i>>6]|=1ULL<<(i&63);}
void clearbit(Bits&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
bool nonempty(const Bits&p){for(U x:p)if(x)return true;return false;}
vector<int> elems(const Bits&p){vector<int>a;for(int w=0;w<(int)p.size();w++){U x=p[w];while(x){int i=64*w+__builtin_ctzll(x);x&=x-1;a.push_back(i);}}return a;}
struct Graph{
 vector<H>a;vector<Bits>adj;int n,L;vector<int>wt;uint64_t nodes=0,lim;bool limited=false;
 Graph(vector<H>v,uint64_t l):a(move(v)),n(a.size()),L((n+63)/64),lim(l){vector<Bits>old(n,Bits(L));vector<int>d(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){int o=ov(a[i],a[j]);if(o>=1&&o<=9){setbit(old[i],j);setbit(old[j],i);d[i]++;d[j]++;}}vector<int>ord(n),inv(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){if(d[i]!=d[j])return d[i]>d[j];return i<j;});for(int i=0;i<n;i++)inv[ord[i]]=i;adj.assign(n,Bits(L));vector<H>b(n);for(int i=0;i<n;i++){b[i]=a[ord[i]];for(int j:elems(old[ord[i]]))setbit(adj[i],inv[j]);}a=move(b);wt.resize(n);}
 bool dfs(Bits p,int target){if(target<=0)return true;if(lim&&nodes>=lim){limited=true;return true;}nodes++;vector<int>vs,bd;auto rem=p;int base=0;while(nonempty(rem)){auto avail=rem;int m=0;for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);m=max(m,wt[i]);vs.push_back(i);bd.push_back(base+m);clearbit(rem,i);clearbit(avail,i);for(int k=w;k<L;k++)avail[k]&=~adj[i][k];}base+=m;}for(int k=(int)vs.size()-1;k>=0;k--){if(bd[k]<target)return false;int i=vs[k];clearbit(p,i);auto q=p;for(int w=0;w<L;w++)q[w]&=adj[i][w];if(dfs(move(q),target-wt[i]))return true;}return false;}
 int run(int z,int target){nodes=0;limited=false;Bits p(L);for(int i=0;i<n;i++){wt[i]=z<0?1:a[i][z];if(wt[i]>0)setbit(p,i);}bool x=dfs(move(p),target);return limited?2:x?1:0;}
 int count(int z,int target){nodes=0;limited=false;Bits p(L);for(int i=0;i<n;i++){wt[i]=1;if(a[i][z]>0)setbit(p,i);}bool x=dfs(move(p),target);return limited?2:x?1:0;}
};
struct Pattern{H x;int mass,code;U cost;};
vector<Pattern>pat[6];vector<int>bycap[6][1024][16];int pairid[6][6];U low=0,high=0,owner[7]={};uint16_t cliqueMass[7][32768];
vector<H> hist;int W;Bits masks[6][1024],starMask[10];array<H,6> G;int e[6]={};vector<H> perms;int E;uint64_t lim;
uint64_t visits[7]={},leaves=0,canonical=0,skipM=0,ex[20]={},unknown=0,gnodes=0;
int capsum(U c){return __builtin_popcountll(c&low)+2*__builtin_popcountll((c>>1)&low);}
bool feasible(U c,U p){return (((c|high)-p)&high)==high;}
int code(H x,int b){int k=0,c=0;for(int z=0;z<6;z++)if(z!=b){c|=x[z]<<(2*k);k++;}return c;}
void prep(){int k=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){pairid[i][j]=pairid[j][i]=k;low|=1ULL<<(3*k);high|=4ULL<<(3*k);for(int z=0;z<=j;z++)owner[z]|=3ULL<<(3*k);k++;}
 int sm[64]={},sz[64]={};for(int s=0;s<64;s++){sz[s]=__builtin_popcount(s);for(int i=0;i<6;i++)if(s>>i&1)for(int j=i+1;j<6;j++)if(s>>j&1)sm[s]|=1<<pairid[i][j];}
 for(int m=0;m<32768;m++){int best[6]={};for(int s=1;s<64;s++)if((m&sm[s])==sm[s])for(int i=0;i<6;i++)if(s>>i&1)best[i]=max(best[i],sz[s]-1);for(int z=5;z>=0;z--)cliqueMass[z][m]=cliqueMass[z+1][m]+best[z];}
 for(int z=0;z<6;z++)for(int c=0;c<1024;c++){Pattern p{};p.code=c;int q=c;for(int i=0;i<6;i++)if(i!=z){p.x[i]=q&3;q>>=2;p.mass+=p.x[i];}if(z==0&&!is_sorted(p.x.begin()+1,p.x.end()))continue;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int v=i==z?p.x[j]:j==z?p.x[i]:min(p.x[i],p.x[j]);p.cost|=U(v)<<(3*pairid[i][j]);}if(capsum(p.cost)>45)continue;int id=pat[z].size();pat[z].push_back(p);for(int a=0;a<1024;a++){bool ok=true;for(int u=0;u<5;u++)if(((a>>(2*u))&3)<((c>>(2*u))&3)){ok=false;break;}if(ok)bycap[z][a][p.mass].push_back(id);}}
 H h{};comps(0,19,h,hist);W=(hist.size()+63)/64;for(int t=0;t<=9;t++){starMask[t].assign(W,0);for(int i=0;i<(int)hist.size();i++)if(hist[i][0]>=1&&hist[i][0]<=t)setbit(starMask[t],i);}
 for(int b=0;b<6;b++)for(int c=0;c<1024;c++){H q{};int t=c,s=0;for(int z=0;z<6;z++)if(z!=b){q[z]=t&3;t>>=2;s+=q[z];}if(s>9)continue;q[b]=13-s;q[0]+=6;auto &m=masks[b][c];m.assign(W,0);for(int i=0;i<(int)hist.size();i++){int o=ov(hist[i],q);if(o>=1&&o<=9)setbit(m,i);}}
 cerr<<"PREP hist "<<hist.size()<<" words "<<W<<"\n";
}
void makeperms(){perms.clear();H p={0,1,2,3,4,5};do{bool ok=true;for(int i=1;i<6;i++)if(G[i][0]!=G[p[i]][0])ok=false;if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));}
bool canon(){for(auto&p:perms){int cmp=0;for(int z=1;z<6&&!cmp;z++)for(int i=0;i<6;i++)if(G[i][z]!=G[p[i]][p[z]]){cmp=G[i][z]<G[p[i]][p[z]]?-1:1;break;}if(cmp>0)return false;}return true;}
int check(){int st=e[0]>=6?5:e[0]==5?7:9;int codes[6],sum[6]={},h[6],support[6],caps[6]={};for(int b=0;b<6;b++){codes[b]=code(G[b],b);h[b]=13-e[b];support[b]=0;for(int z=0;z<6;z++){int x=b==z?h[b]:G[b][z];sum[z]+=x;if(x>0){support[b]|=1<<z;caps[z]++;}}}vector<H>a;int weight=0;
 for(int w=0;w<W;w++){U q=starMask[st][w];for(int b=0;b<6&&q;b++)q&=masks[b][codes[b]][w];while(q){int i=64*w+__builtin_ctzll(q);q&=q-1;a.push_back(hist[i]);weight+=hist[i][0];}}
 if(weight<sum[0])return 0;if((int)a.size()<h[0])return 1;
 {Graph gr(move(a),lim);int q=gr.run(0,sum[0]);gnodes+=gr.nodes;if(q==0)return 2;q=gr.count(0,h[0]);gnodes+=gr.nodes;if(q==0)return 3;}
 int req[64]={};for(int u=1;u<63;u++)for(int b=0;b<6;b++)req[u]+=(support[b]&~u)==0;vector<int>us;for(int u=1;u<63;u++)if(req[u])us.push_back(u);
 vector<H>d;for(int w=0;w<W;w++){U q=~0ULL;for(int b=0;b<6&&q;b++)q&=masks[b][codes[b]][w];while(q){int i=64*w+__builtin_ctzll(q);q&=q-1;auto &x=hist[i];if(x[0]>st)continue;bool ok=true;for(int z=0;z<6;z++)if(x[z]>13+caps[z])ok=false;for(int u:us){int s=0;for(int z=0;z<6;z++)if(u>>z&1)s+=x[z];if(s<req[u]){ok=false;break;}}if(ok)d.push_back(x);}}
 if((int)d.size()<13)return 4;Graph gr(move(d),lim);for(int z=0;z<6;z++){int q=gr.run(z,sum[z]);gnodes+=gr.nodes;if(q==0)return 5+2*z;q=gr.count(z,h[z]);gnodes+=gr.nodes;if(q==0)return 6+2*z;}int q=gr.run(-1,13);gnodes+=gr.nodes;if(q==0)return 17;return -1;
}
void leaf(){leaves++;int M=0;for(int b=0;b<6;b++){M+=bin(13-e[b]);for(int z=0;z<6;z++)if(b!=z)M+=bin(G[b][z]);}if(M>(e[0]>=6?347:350)){skipM++;return;}if(!canon())return;canonical++;int x=check();if(x<0){unknown++;cout<<E<<' '<<M;for(int b=0;b<6;b++)for(int z=0;z<6;z++)cout<<' '<<(b==z?13-e[b]:G[b][z]);cout<<endl;}else ex[x]++;if(canonical%100000==0)cerr<<"PROGRESS canonical="<<canonical<<" leaves="<<leaves<<" unresolved="<<unknown<<" graphnodes="<<gnodes<<"\n";}
int maxfuture(int z,U cap){U a=cap&low,b=(cap>>1)&low;return cliqueMass[z][_pext_u64(a|b,low)]+cliqueMass[z][_pext_u64(b,low)]+cliqueMass[z][_pext_u64(a&b,low)];}
void dfs(int z,int rem,U cap){visits[z]++;if(rem<0)return;if(z==6){if(rem==0)leaf();return;}if(rem>capsum(cap&owner[z])||2*rem>capsum(cap)+3*(6-z))return;int erem=0;for(int i=0;i<6;i++)erem+=min(9-e[i],3*(6-z-(i>=z)));if(rem>erem||rem>maxfuture(z,cap))return;
 int cv=0,k=0;for(int i=0;i<6;i++)if(i!=z){int c=min(int((cap>>(3*pairid[z][i]))&3),9-e[i]);cv|=c<<(2*k);k++;}int lo=max(0,rem-maxfuture(z+1,cap)),hi=min(rem,15);if(z==5)lo=hi=rem;if(lo>15||hi<lo)return;
 for(int m=hi;m>=lo;m--)for(int id:bycap[z][cv][m]){auto&p=pat[z][id];if(!feasible(cap,p.cost))continue;U nc=cap-p.cost;if(rem-m>capsum(nc&owner[z+1])||2*(rem-m)>capsum(nc)+3*(5-z))continue;for(int i=0;i<6;i++){G[i][z]=p.x[i];e[i]+=p.x[i];}if(z==0)makeperms();dfs(z+1,rem-m,nc);for(int i=0;i<6;i++)e[i]-=p.x[i];}
}
int main(int argc,char**argv){E=argc>1?atoi(argv[1]):26;lim=argc>2?stoull(argv[2]):1000000;assert(E>=20&&E<=31);prep();dfs(0,E,3*low);cerr<<"TOTAL E="<<E<<" leaves="<<leaves<<" skipM="<<skipM<<" canonical="<<canonical<<" unresolved="<<unknown<<" graphnodes="<<gnodes<<"\n";for(int i=0;i<7;i++)cerr<<"depth "<<i<<' '<<visits[i]<<'\n';for(int i=0;i<20;i++)if(ex[i])cerr<<"exclusion "<<i<<' '<<ex[i]<<'\n';}
