#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <unordered_map>
#include <set>
#include <cstdint>
#include <chrono>
#include <cassert>
using namespace std;
using U128=__uint128_t;
using U64=uint64_t;
using A4=array<int,4>;
const array<A4,5> shapes={{{4,5,6,8},{4,5,8,9},{4,5,8,10},{4,5,8,12},{4,5,8,14}}};
A4 E; int U[8],base[16];
U128 HIGH=0; struct Atom{U128 need;uint8_t b,n;}; vector<Atom> atoms[20];
struct Fiber {uint32_t c;int sum;array<uint32_t,5> scaled;bool constant;};
vector<Fiber> fib[6]; vector<A4> perms;
vector<int> balls[16]; unordered_map<U64,uint8_t> cache;
long long tested=0,raw=0,excluded=0,remaining=0,nodes=0,checks=0,hitcache=0;
 bool hit(int a,int b){return __builtin_parity(a&b);}
int first(U128 c){U64 lo=(U64)c;if(lo)return __builtin_ctzll(lo)/5;return (64+__builtin_ctzll((U64)(c>>64)))/5;}
int nib(uint32_t c,int s){return (c>>(4*s))&15;}
U128 encode(uint32_t c,int i){U128 x=0;for(int s=0;s<5;s++)x|=(U128)nib(c,s)<<(5*(5*i+s));return x;}
void genAtoms(int lo,int n,int sum,int b,U128 c,vector<int>& vals){
 if(n&&sum%5==0){bool min=true;for(int a=1;a<(1<<n)-1&&min;a++){int s=0;for(int i=0;i<n;i++)if(a>>i&1)s+=vals[i]%5;if(s%5==0)min=false;}
  if(min)atoms[vals[0]].push_back({c,(uint8_t)b,(uint8_t)n});return;}
 if(n==5)return;
 for(int x=lo;x<20;x++){vals.push_back(x);genAtoms(x,n+1,sum+x%5,b^E[x/5],c+((U128)1<<(5*x)),vals);vals.pop_back();}
}
void genFib(int m,int s,int left,uint32_t c,int sum){
 if(s==4){c|=(uint32_t)left<<16;sum=(sum+4*left)%5;if(nib(c,0)==2*m+1)return;Fiber a{c,sum,{},false};for(int t=1;t<=4;t++){a.scaled[t]=0;for(int v=0;v<5;v++)a.scaled[t]|=(uint32_t)nib(c,v)<<(4*((t*v)%5));if(nib(c,t)==2*m+1)a.constant=true;}fib[m].push_back(a);return;}
 for(int k=0;k<=left;k++)genFib(m,s+1,left-k,c|((uint32_t)k<<(4*s)),sum+k*s);
}
void genBalls(){for(int n=8;n<=15;n++)for(int x=0;x<(1<<n);x++)if(__builtin_popcount(x)<=4)balls[n].push_back(x);}
uint8_t cover(U64 B,int k){
 auto it=cache.find(B);if(it!=cache.end()){hitcache++;return it->second;} checks++;
 int n=8+k,R[16];copy(base,base+16,R);int j=8;
 for(int g=0;g<16;g++)for(int v=0;v<(int)((B>>(4*g))&15);v++){for(int w=0;w<16;w++)R[w]|=hit(w,g)<<j;j++;}
 assert(j==n&&n<=15);int N=1<<n;static uint16_t stamp[1<<15];static uint16_t tick=0;if(++tick==0){fill(stamp,stamp+(1<<15),0);tick=1;}
 for(int w=0;w<16;w++)for(int mask:balls[n])stamp[R[w]^mask]=tick;
 uint8_t ans=0;for(int z=0;z<N;z++)if(stamp[z]!=tick){ans|=1;if(!__builtin_parity(z)){ans|=2;break;}}
 cache.emplace(B,ans);return ans;
}
bool search(U128 c,U64 B,int k){
 nodes++;
 if(c){if(k>=7||cover(B,k)&1)return true;}
 else {if(k>=8)return true;if(cover(B,k)&2)return true;for(int b=0;b<16;b++)if((B>>(4*b))&15)if(k-1>=7||(cover(B-((U64)1<<(4*b)),k-1)&1))return true;return false;}
 int i=first(c);
 for(auto &a:atoms[i])if((((c|HIGH)-a.need)&HIGH)==HIGH){if(search(c-a.need,B+((U64)1<<(4*a.b)),k+1))return true;}
 return false;
}
void genPerms(){
 // Enumerate all invertible 2x2 high/low maps and arbitrary low translations of high bits.
 set<A4> P;
 for(int a=1;a<=3;a++)for(int b=1;b<=3;b++)if(a!=b)for(int c=1;c<=3;c++)for(int d=1;d<=3;d++)if(c!=d)for(int x=0;x<4;x++)for(int y=0;y<4;y++){
  A4 q;bool ok=true;for(int i=0;i<4;i++){int h=E[i]>>2,l=E[i]&3;int hh=(h&1?a:0)^(h&2?b:0),ll=(l&1?c:0)^(l&2?d:0)^(h&1?x:0)^(h&2?y:0);int g=4*hh+ll;auto it=find(E.begin(),E.end(),g);if(it==E.end()){ok=false;break;}q[i]=it-E.begin();}if(ok)P.insert(q);
 }
 perms.assign(P.begin(),P.end());
}
bool canonical(const array<const Fiber*,4>& f){for(auto q:perms)for(int t=1;t<=4;t++){for(int i=0;i<4;i++){auto a=f[q[i]]->scaled[t],b=f[i]->c;if(a<b)return false;if(a>b)break;}}return true;}
int main(int argc,char**argv){int sh=argc>1?atoi(argv[1]):4;E=shapes[sh];string path=argc>2?argv[2]:"/tmp/quadcomp113.out";ofstream out(path);
 int ui=0;for(int g=4;g<16;g++)if(find(E.begin(),E.end(),g)==E.end())U[ui++]=g;for(int w=0;w<16;w++)for(int i=0;i<8;i++)base[w]|=hit(w,U[i])<<i;
 for(int i=0;i<20;i++)HIGH|=(U128)16<<(5*i);vector<int> v;genAtoms(0,0,0,0,0,v);int na=0;for(auto &a:atoms){sort(a.begin(),a.end(),[](auto &x,auto &y){if(x.n!=y.n)return x.n<y.n;if(x.b!=y.b)return x.b<y.b;return x.need<y.need;});na+=a.size();}
 genBalls();genPerms();for(int m=0;m<=5;m++)genFib(m,0,2*m+1,0,0);
 cout<<"shape="<<sh<<" atoms="<<na<<" perms="<<perms.size()<<endl;
 auto start=chrono::steady_clock::now();
 for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++)for(int c=0;c<=5-a-b;c++){int d=5-a-b-c;A4 m={a,b,c,d};long long oldt=tested,oldr=remaining,oldx=excluded,oldraw=raw;for(auto &fa:fib[a])for(auto &fb:fib[b])for(auto &fc:fib[c])for(auto &fd:fib[d]){
  if((fa.sum+fb.sum+fc.sum+fd.sum)%5)continue;
  raw++;array<const Fiber*,4> f={&fa,&fb,&fc,&fd};if(!canonical(f))continue;
  tested++;
  U128 code=encode(fa.c,0)|encode(fb.c,1)|encode(fc.c,2)|encode(fd.c,3);
  if(search(code,0,0)){excluded++;continue;}
  remaining++;out<<a<<' '<<b<<' '<<c<<' '<<d<<' '<<fa.c<<' '<<fb.c<<' '<<fc.c<<' '<<fd.c<<'\n';
 }
 cout<<"m="<<a<<b<<c<<d<<" raw+="<<raw-oldraw<<" canon+="<<tested-oldt<<" comp+="<<excluded-oldx<<" survivors+="<<remaining-oldr<<" total="<<remaining<<" nodes="<<nodes<<" cache="<<cache.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;out.flush();
 }
 cout<<"DONE raw="<<raw<<" canonical="<<tested<<" compressed="<<excluded<<" survivors="<<remaining<<" nodes="<<nodes<<" cache="<<cache.size()<<" checks="<<checks<<" cachehits="<<hitcache<<endl;
}
