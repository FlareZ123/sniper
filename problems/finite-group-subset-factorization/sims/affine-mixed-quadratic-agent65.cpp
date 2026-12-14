// Exhaustive paired-difference test for quadratic b with multiple trace monomials.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <cstdlib>
#include <chrono>
using namespace std;
using W=__uint128_t;
constexpr int Q=127;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&128)a^=131;}return c;}
int trace(int a){int r=0;for(int k=0;k<7;k++){r^=a;a=mul(a,a);}if(r>1)abort();return r;}
array<array<uint8_t,128>,128> M;array<uint8_t,128>T{};array<int,Q>pw,lg;
using Fn=array<uint8_t,128>;
W bit(int x){return W(1)<<x;}int pop(W x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(W x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
void prep(){for(int a=0;a<128;a++){T[a]=trace(a);for(int b=0;b<128;b++)M[a][b]=mul(a,b);}pw[0]=1;for(int i=1;i<Q;i++)pw[i]=mul(pw[i-1],2);if(set<int>(pw.begin(),pw.end()).size()!=Q||mul(pw.back(),2)!=1)abort();for(int i=0;i<Q;i++)lg[pw[i]-1]=i;}
vector<array<int,3>> cubes(){vector<array<int,3>> out;for(int a=1;a<=63;a++)for(int b=a+1;b<=63;b++)for(int c=b+1;c<=63;c++){array<int,3>d={a,b,c};set<int>J;for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];J.insert(s%Q);}if(J.size()!=8)continue;array<int,3> z=d;bool ok=true;for(int k=1;k<7;k++){for(int&x:z){x=2*x%Q;x=min(x,Q-x);}sort(z.begin(),z.end());if(z<d){ok=false;break;}}if(ok)out.push_back(d);}return out;}
array<Fn,28> basis(const array<int,3>&d){array<Fn,28> F{};int exps[4]={3,5,9,1};int js[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];js[e]=s%Q;}for(int k=0;k<28;k++){Fn b{};int r=exps[k/7];for(int h=0;h<Q;h++)b[pw[h]]=T[M[1<<(k%7)][pw[h*r%Q]]];array<int,Q> a{};for(int h=0;h<Q;h++){int v=0;for(int j:js)v^=b[pw[(h+Q-j)%Q]];a[h]=v?pw[h]:0;}int s=0;for(int x:a)s^=x;if(s)abort();for(int j:d){array<int,Q> c{};int h=0,s=0;for(int i=1;i<Q;i++){int prev=h;h=(h+j)%Q;c[h]=c[prev]^a[h];s^=c[h];}if((c[0]^c[Q-j])!=a[0])abort();for(int&x:c)x^=s;a=c;}for(int h=0;h<Q;h++)F[k][pw[h]]=a[h]|(b[pw[h]]<<7);}return F;}
void xorf(Fn&f,const Fn&g){for(int i=0;i<128;i++)f[i]^=g[i];}
W affine3(W C){if(pop(C)<8)return 0;for(W a=C;a;){int x=first(a);a^=bit(x);W D=0;for(W b=a;b;){int y=first(b);b^=bit(y);D|=bit(y^x);}for(W b=D;b;){int y=first(b);b^=bit(y);for(W c=b;c;){int z=first(c);c^=bit(z);int yz=y^z;if(!(D&bit(yz)))continue;for(W d=c;d;){int u=first(d);d^=bit(u);if(u==yz)continue;W P=bit(u^y)|bit(u^z)|bit(u^yz);if((D&P)==P)return bit(x)|bit(x^y)|bit(x^z)|bit(x^yz)|bit(x^u)|bit(x^u^y)|bit(x^u^z)|bit(x^u^yz);}}}}return 0;}
struct Check{alignas(64) W images[128][256];long long tested=0,large[2]={},nonflat[2]={},survive[2]={};int maxcomp[2]={};Check(const array<int,3>&d){int j[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];j[e]=pw[s%Q];}for(int x=1;x<128;x++)for(int f=0;f<128;f++){images[x][f]=bit(f);W v=0;for(int a:j)v|=bit(f^M[x][a]);images[x][f|128]=v;}}
 void check(const Fn&f,int id,unsigned params){tested++;W S0=0,S1=0;bool a=true,b=true;int x=1;
 // A block early-exit cannot hide a valid complement: image sets only grow.
 for(;x<128;x+=8){for(int i=x;i<min(x+8,128);i++){if(a)S0|=images[i][f[i]];if(b)S1|=images[i][f[i]^128];}if(a&&pop(S0)>120){a=false;large[0]++;}if(b&&pop(S1)>120){b=false;large[1]++;}if(!a&&!b)return;}
 for(int w=0;w<2;w++)if(w?b:a){W C=~(w?S1:S0);maxcomp[w]=max(maxcomp[w],pop(C));W flat=affine3(C);if(!flat){nonflat[w]++;continue;}survive[w]++;cout<<"SURVIVE "<<id<<" params="<<params<<" w="<<w<<" comp="<<pop(C)<<" flat=";for(W s=flat;s;){int q=first(s);s^=bit(q);cout<<q<<",";}cout<<"\n";}
 }
};
int main(int argc,char**argv){prep();auto ds=cubes();if(ds.size()!=5490)abort();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size();int mode=argc>3?atoi(argv[3]):2;long long tested=0,large[2]={},nonflat[2]={},survive[2]={};int maxcomp[2]={};auto t0=chrono::steady_clock::now();for(int id=lo;id<hi;id++){auto d=ds[id];auto F=basis(d);Check C(d);
 if(mode==2){for(int r=0;r<3;r++)for(int s=r+1;s<3;s++){Fn f=F[7*r];unsigned p=0;for(unsigned i=1;i<(1u<<14);i++){int k=__builtin_ctz(i);p^=1u<<k;xorf(f,F[(k<7?7*s:21-7)+k]);if((p&127)==0)continue;unsigned params=(1u<<(7*r))|((p&127)<<(7*s))|((p>>7)<<21);C.check(f,id,params);}}}
 else if(mode==3){Fn f=F[0];unsigned p=0;for(unsigned i=1;i<(1u<<21);i++){int k=__builtin_ctz(i);p^=1u<<k;xorf(f,F[7+k]);if(!(p&127)||!(p&16256))continue;C.check(f,id,1u|(p<<7));}}
 else abort();
 tested+=C.tested;for(int w=0;w<2;w++){large[w]+=C.large[w];nonflat[w]+=C.nonflat[w];survive[w]+=C.survive[w];maxcomp[w]=max(maxcomp[w],C.maxcomp[w]);}if(id%100==0||C.survive[0]+C.survive[1]){cout<<"END "<<id<<" d="<<d[0]<<","<<d[1]<<","<<d[2]<<" tested="<<C.tested<<" max="<<C.maxcomp[0]<<","<<C.maxcomp[1]<<" survive="<<C.survive[0]<<","<<C.survive[1]<<"\n";cout.flush();}}
 cerr<<"DONE "<<lo<<" "<<hi<<" mode="<<mode<<" tested="<<tested<<" large="<<large[0]<<","<<large[1]<<" nonflat="<<nonflat[0]<<","<<nonflat[1]<<" survive="<<survive[0]<<","<<survive[1]<<" max="<<maxcomp[0]<<","<<maxcomp[1]<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";}
