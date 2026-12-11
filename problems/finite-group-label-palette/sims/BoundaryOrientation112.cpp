#include <cstdint>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <algorithm>
using namespace std;
using R=array<int,4>;using C=array<int,8>;
const array<pair<int,int>,6> es={{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
const array<array<int,4>,3> match={{{1,0,3,2},{2,3,0,1},{3,2,1,0}}};
vector<R> rows(){vector<R>r;for(int a=0;a<=4;a++)for(int b=0;b<=4-a;b++)for(int c=0;c<=4-a-b;c++)r.push_back({a,b,c,4-a-b-c});return r;}
int su(R a,int U){int v=0;for(int i=0;i<4;i++)if(U>>i&1)v+=a[i];return v;}
struct Ext {R a,b,col;C mincut;vector<C> req[3];};
// All exterior rows have sum four. The nonregular center contributes at
// most one exterior incidence; the distinguished leaf boundary gives the
// coordinate lower bounds. The row ordering only removes duplicate profiles.
vector<Ext> extlist(bool diamond){vector<Ext>out;auto rr=rows();for(auto a:rr)for(auto b:rr){if(diamond&&b!=rr[0])continue;if(!diamond&&b<a)continue;Ext e{a,b,{},{},{}};for(int i=0;i<4;i++)e.col[i]=a[i]+(diamond?0:b[i]);if(e.col[0]>1)continue;if(diamond){if(e.col[2]<1||e.col[3]<1)continue;}else if(e.col[1]<2||e.col[2]<2||e.col[3]<2)continue;
 for(int U=1;U<8;U++){int k=su(a,U),l=su(b,U);e.mincut[U]=4-min(k,4-k)-(diamond?0:min(l,4-l));}
 for(int M=0;M<3;M++){if(!diamond&&M!=0)continue;for(int neg=0;neg<4;neg++)for(int phase=0;phase<2;phase++){R w{1,1,1,1};w[neg]=-5;w[match[M][neg]]=3;int p=phase?2:-2,q=-p;int deleted=0;if(diamond){w[0]+=phase?-1:1;w[1]+=phase?-1:1;deleted=1;}
 // For each cut, maximize the required internal crossing count over all
 // placements of exterior vertices. In the diamond remove its one positive
 // central pair, so add one to the original-cut requirement when it crosses.
 C req{};for(int U=1;U<8;U++){int k=su(a,U),l=su(b,U);int m=su(w,U);for(int X=0;X<(diamond?2:4);X++){int sum=m+((X&1)?p:0)+((X&2)?q:0);int cost=((X&1)?4-k:k)+(diamond?0:((X&2)?4-l:l));int z=abs(sum)-cost;if(deleted&&((U^(U>>1))&1))z++;req[U]=max(req[U],z);}}
 e.req[M].push_back(req);}}
 out.push_back(e);
 }return out;}
// Cap each internal multiplicity at 7 (odd) or 8 (even) if it exceeds 8.
// This preserves marked degree parity, minimum degree and mincut >=4;
// enlarging the capped multiplicities never hurts any orientation inequality.
int main(){for(bool diamond:{false,true}){auto ext=extlist(diamond);cerr<<"ext "<<diamond<<" "<<ext.size()<<'\n';uint64_t tests=0,fail=0;array<int,6> k{};for(k[0]=1;k[0]<=8;k[0]++)for(k[1]=1;k[1]<=8;k[1]++)for(k[2]=1;k[2]<=8;k[2]++)for(k[3]=diamond?1:0;k[3]<=8;k[3]++)for(k[4]=diamond?1:0;k[4]<=8;k[4]++)for(k[5]=0;k[5]<=8;k[5]++){R d{};C cuts{};for(int i=0;i<6;i++){auto [u,v]=es[i];d[u]+=k[i];d[v]+=k[i];for(int U=1;U<8;U++)if(((U>>u)^(U>>v))&1)cuts[U]+=k[i];}
 for(auto&e:ext){bool ok=true;for(int i=0;i<4;i++)if(d[i]+e.col[i]<5||((d[i]+e.col[i])&1)==0)ok=false;if(!ok)continue;for(int U=1;U<8;U++)if(cuts[U]<e.mincut[U])ok=false;if(!ok)continue;for(int M=0;M<3;M++){if(!diamond&&M!=0)continue;tests++;bool orient=false;for(auto&r:e.req[M]){bool good=true;for(int U=1;U<8;U++)if(cuts[U]<r[U])good=false;if(good){orient=true;break;}}if(!orient){fail++;if(fail<=10){cout<<"FAIL diamond "<<diamond<<" M "<<M<<" k ";for(int x:k)cout<<x<<' ';cout<<" ext ";for(int x:e.a)cout<<x<<' ';for(int x:e.b)cout<<x<<' ';cout<<'\n';}}}}
 }cout<<"diamond "<<diamond<<" tests "<<tests<<" failures "<<fail<<'\n';
 assert(fail==0);assert(tests==(diamond?986205:2488410));}}
