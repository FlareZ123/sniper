#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
U H[32],up[32];
// Upper zeta transform on subsets, self-inverse mod 2.
U zeta(U x){U z=0;while(x){int s=first(x);x&=x-1;for(int a=s;;a=(a-1)&s){z^=U(1)<<a;if(!a)break;}}return z;}
std::vector<U> ker3,ker2;
std::vector<U> kernel(int d){std::vector<U> v{0};for(int a=0;a<32;a++)if(pc(a)>d){U t=zeta(U(1)<<a);size_t n=v.size();for(size_t j=0;j<n;j++)v.push_back(v[j]^t);}return v;}
int mom(U x,int s){return pc(x&up[s]);}
struct Scan{
 U O,F;int p;int M[32]={};
 unsigned long long ne=0,nd=0,ng=0,nt=0,good=0;
 std::vector<U> minimal;
 int T[32]={};
 Scan(U o,U f):O(o),F(f),p((27-pc(o))/2){M[0]=24;for(int s=1;s<32;s++)if(pc(s)<=3){int v=0;for(int t=s;;t=(t-1)&s){int w=t&&!(O>>t&1)?4:0;v+=(pc(s^t)%2?-w:w);if(!t)break;}int denom=1<<(pc(s)-1);if(pc(s)%2==0)v=-v;assert(v%denom==0);M[s]=(v/denom+32)%(8/denom);}}
 void emit(){nt++;U req=0;int C[32]={};int total=0;for(int a=0;a<32;a++)total+=T[a];assert(total==24);for(int g=1;g<32;g++){int w=0;for(int a=0;a<32;a++)if(H[g]>>a&1)w+=T[a];assert(w%4==0);assert(w>=0&&w<=24);int c=w/4-3;assert((c+4)%2==int(O>>g&1));C[g]=c;if(c>=2||c<=-2)req|=U(1)<<g;}for(int a=0;a<32;a++){int w=0;for(int g=1;g<32;g++)w+=(H[g]>>a&1)?-C[g]:C[g];assert(w==3-4*T[a]);}if(req&F||pc(req)>p)return;good++;for(U s:minimal)if((s&req)==s)return;minimal.erase(std::remove_if(minimal.begin(),minimal.end(),[&](U s){return(s&req)==req;}),minimal.end());minimal.push_back(req);}
 void add8(int left,int start){if(!left){emit();return;}for(int a=start;a<32;a++){T[a]+=8;add8(left-1,a);T[a]-=8;}}
 void gamma(int left,int start,int targetXor,int wantedParity,int gammaWeight,U g,int rem){if(left==0){if(targetXor||wantedParity)return;ng++;for(int a=0;a<32;a++)if(g>>a&1)T[a]+=4;add8((rem-4*gammaWeight)/8,0);for(int a=0;a<32;a++)if(g>>a&1)T[a]-=4;return;}
  if(left==1){if(!wantedParity||targetXor<start||targetXor>=32)return;gamma(0,targetXor+1,0,0,gammaWeight,g|(U(1)<<targetXor),rem);return;}
  for(int a=start;a<=32-left;a++)gamma(left-1,a+1,targetXor^a,wantedParity^1,gammaWeight,g|(U(1)<<a),rem);
 }
 void delta(U e,U d){int rem=24-pc(e)-2*pc(d);if(rem<0)return;nd++;assert(rem%4==0);int targetXor=0;int parity=rem/4%2;for(int i=0;i<5;i++){int s=1<<i;int v=M[s]-mom(e,s)-2*mom(d,s);assert(v%4==0);if((v/4)&1)targetXor|=s;}
  for(int a=0;a<32;a++)T[a]=(e>>a&1)+2*(d>>a&1);
  for(int k=parity;k<=rem/4;k+=2)gamma(k,0,targetXor,parity,k,0,rem);
 }
 void scan(){U rhs=0;for(int s=0;s<32;s++)if(pc(s)<=3&&(M[s]&1))rhs|=U(1)<<s;U e0=zeta(rhs);
  for(U e1:ker3){U e=e0^e1;if(pc(e)>24)continue;ne++;U rhs2=0;for(int s=0;s<32;s++)if(pc(s)<=2){int v=M[s]-mom(e,s);assert(v%2==0);if((v/2)&1)rhs2|=U(1)<<s;}U d0=zeta(rhs2);for(U d1:ker2)delta(e,d0^d1);}
  std::sort(minimal.begin(),minimal.end());printf("O=%08x p=%d F=%08x epsilon=%llu delta=%llu gamma=%llu t=%llu good=%llu minimal=%zu",O,p,F,ne,nd,ng,nt,good,minimal.size());for(U m:minimal)printf(" %08x",m);puts("");fflush(stdout);
 }
};
int main(int argc,char**argv){for(int s=0;s<32;s++)for(int a=0;a<32;a++){if(pc(s&a)%2)H[s]|=U(1)<<a;if((a&s)==s)up[s]|=U(1)<<a;}ker3=kernel(3);ker2=kernel(2);assert(ker3.size()==64&&ker2.size()==65536);assert(zeta(zeta(0x1256abcf))==0x1256abcf);if(argc==3){Scan(strtoul(argv[1],nullptr,16),strtoul(argv[2],nullptr,16)).scan();return 0;}U o,f;unsigned long long nt=0,ngood=0,nmin=0;int n=0,affected=0;while(scanf("%x %x",&o,&f)==2){Scan s(o,f);s.scan();nt+=s.nt;ngood+=s.good;nmin+=s.minimal.size();affected+=!s.minimal.empty();n++;}printf("total cases=%d witnesses=%llu additional=%llu minimal=%llu affected=%d\n",n,nt,ngood,nmin,affected);assert(n==36&&nt==35968&&ngood==8672&&nmin==105&&affected==8);}
