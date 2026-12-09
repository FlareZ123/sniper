#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
constexpr int q=3,m=8,Q=6561,M=Q-1;
int add(int a,int b){int v=0,p=1;for(int i=0;i<m;i++,p*=3,a/=3,b/=3)v+=((a%3+b%3)%3)*p;return v;}
int neg(int a){return add(a,a);}
int mulx(int a,int poly){int c=a/(Q/3),r=(a%(Q/3))*3;return c==0?r:add(r,c==1?neg(poly):poly);}
vector<int> ex(M),lg(Q,-1),orb(Q,-1),ng(Q);
int inv(int a){assert(a);return ex[(M-lg[a])%M];}
int ratio(int a,int b){assert(a&&b);return ex[(lg[a]-lg[b]+M)%M];}
int init(){int poly=0;for(int p=1;p<Q;p++){if(p%3==0)continue;fill(lg.begin(),lg.end(),-1);int x=1,i=0;while(i<M&&x&&lg[x]<0){ex[i]=x;lg[x]=i++;x=mulx(x,p);}if(i==M&&x==1){poly=p;break;}}assert(poly);for(int i=0;i<Q;i++)ng[i]=neg(i);cerr<<"primitive polynomial coefficient code "<<poly<<"\n";int n=0;for(int r=3;r<Q;r++)if(orb[r]<0){vector<int> stack{r};orb[r]=n;for(size_t i=0;i<stack.size();i++){int x=stack[i];for(int y:{add(x,1),ng[x],inv(x)})if(orb[y]<0){assert(y>=3);orb[y]=n;stack.push_back(y);}}n++;}cerr<<"ratio orbits "<<n<<"\n";return n;}
uint64_t c2(uint64_t a){return a*(a-1)/2;}uint64_t c3(uint64_t a){return a*(a-1)*(a-2)/6;}uint64_t c4(uint64_t a){return a*(a-1)*(a-2)*(a-3)/24;}
vector<int> span(const array<int,4>&b){vector<int>w{0};for(int a:b){if(find(w.begin(),w.end(),a)!=w.end())return{};int s=w.size();for(int j=0;j<s;j++)w.push_back(add(w[j],a));for(int j=0;j<s;j++)w.push_back(add(w[j],ng[a]));}return w;}
vector<int> incid(const array<int,4>&b,int n){auto w=span(b);if(w.empty())return{};vector<int> pts;for(int a:w)if(a&&a<ng[a])pts.push_back(a);assert(pts.size()==40);vector<bool>seen(n);for(int i=0;i<40;i++)for(int j=0;j<i;j++){int r=ratio(pts[i],pts[j]);assert(r>=3&&orb[r]>=0);seen[orb[r]]=true;}vector<int> out;for(int i=0;i<n;i++)if(seen[i])out.push_back(i);return out;}
int main(int argc,char**argv){int n=init(),words=(n+63)/64;uint64_t remain=c4(n);vector<uint64_t> covered(c3(n)*words,0);cerr<<"initial quadruples "<<remain<<"\n";mt19937 rng(53081206);ofstream cert(argc>1?argv[1]:"q3_m8_cover.txt");uint64_t steps=0;for(;steps<100000&&remain;){array<int,4>b{1,(int)(rng()%Q),(int)(rng()%Q),(int)(rng()%Q)};auto s=incid(b,n);if(s.empty())continue;steps++;vector<uint64_t> bits(words);for(int i:s)bits[i/64]|=1ULL<<(i%64);uint64_t prev=remain;for(int ci=0;ci<(int)s.size();ci++){int c=s[ci];if(ci<2||ci+1==(int)s.size())continue;int start=(c+1)/64,shift=(c+1)%64;for(int bi=1;bi<ci;bi++)for(int ai=0;ai<bi;ai++){uint64_t off=(c3(c)+c2(s[bi])+s[ai])*words;for(int w=start;w<words;w++){uint64_t v=bits[w];if(w==start&&shift)v&=(~0ULL<<shift);uint64_t d=v&~covered[off+w];remain-=__builtin_popcountll(d);covered[off+w]|=v;}}}if(remain<prev){cert<<b[0]<<' '<<b[1]<<' '<<b[2]<<' '<<b[3]<<'\n';}if(steps%100==0||remain==0)cerr<<steps<<" remain "<<remain<<"\n";}
cout<<"steps="<<steps<<" uncovered="<<remain<<"\n";return remain?1:0;}
