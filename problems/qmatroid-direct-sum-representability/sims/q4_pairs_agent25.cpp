// Exact q=4 four-height-two pair-normalized covering, adapted from A53.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <numeric>
#include <chrono>
using namespace std;using U=uint64_t;
#ifndef DEG
#define DEG 9
#endif
constexpr int m=DEG,N=1<<(2*m),M=N-1,P=M/3;constexpr U even=0x5555555555555555ULL;
inline U scale(U x,int a){if(!a)return 0;if(a==1)return x;U lo=x&even,hi=(x>>1)&even;U y=hi|((lo^hi)<<1);return a==2?y:y^x;}
vector<int> ex(2*M),lg(N,-1),lp(N,-1),orb(N,-1),rep,fr,ol,omin;int poly;
inline int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
inline int inv(int a){assert(a);return ex[M-lg[a]];}
inline int shmul(int x,int p){int a=x>>(2*m-2);return ((x<<2)&M)^scale(p,a);}
inline int diff(int a,int b){int d=a-b;return d<0?d+P:d;}
int n;vector<array<int,2>> lines[5],pairs;vector<int> coeffpts[5];
int projcoeff(int x){assert(x);int i=(31-__builtin_clz((unsigned)x))/2,d=x>>(2*i)&3;return scale(x,d==1?1:5-d);}
void setup(){for(int p=1;p<N;p++){if(p%4==0)continue;int x=1,k=0;do{x=shmul(x,p);k++;}while(x!=1&&x&&k<M);if(k!=M||x!=1)continue;poly=p;for(k=0;k<M;k++){assert(lg[x]<0);ex[k]=ex[k+M]=x;lg[x]=k;lp[x]=k%P;x=shmul(x,p);}assert(x==1);break;}assert(poly);
for(int r=4;r<N;r++)if(orb[r]<0){int k=rep.size();rep.push_back(r);vector<int>v{r};orb[r]=k;for(size_t i=0;i<v.size();i++){int x=v[i];for(int y:{x^1,(int)scale(x,2),inv(x)})if(orb[y]<0){assert(y>=4);orb[y]=k;v.push_back(y);}}assert(v.size()==12||v.size()==60);}n=rep.size();fr.resize(n);omin.resize(n);ol.resize(P);for(int i=0;i<P;i++)ol[i]=orb[ex[i]];for(int i=0;i<n;i++)fr[i]=orb[ex[4LL*lg[rep[i]]%M]];for(int i=0;i<n;i++){int j=i,lo=i;for(int k=0;k<m;k++){j=fr[j];lo=min(lo,j);}assert(j==i);omin[i]=lo;}
for(int d:{3,4}){int L=1<<(2*d);vector<int>pi(L,-1);for(int x=1;x<L;x++)if(projcoeff(x)==x){int k=coeffpts[d].size();coeffpts[d].push_back(x);for(int s=1;s<4;s++)pi[scale(x,s)]=k;}int h=coeffpts[d].size();vector<vector<bool>>used(h,vector<bool>(h));for(int i=0;i<h;i++)for(int j=0;j<i;j++)if(!used[i][j]){int a=coeffpts[d][i],b=coeffpts[d][j];int p[5]={i,j,pi[a^b],pi[a^scale(b,2)],pi[a^scale(b,3)]};for(int u:p)for(int v:p)if(u!=v)used[u][v]=true;lines[d].push_back({i,j});}assert(lines[d].size()==(d==3?21:357));}
for(int a=0;a<n;a++)if(omin[a]==a)for(int b=a+1;b<n;b++){int x=a,y=b;bool ok=true;for(int k=1;k<m;k++){x=fr[x];y=fr[y];if(min(x,y)<a||(min(x,y)==a&&max(x,y)<b)){ok=false;break;}}if(ok)pairs.push_back({a,b});}cerr<<"m="<<m<<" poly="<<poly<<" classes="<<n<<" canonical pairs="<<pairs.size()<<"\n";}
inline void points(const int*b,int d,int*logs){int s[256];s[0]=0;int len=1,j=0;for(int k=0;k<d;k++){int a=b[k];for(int i=0;i<len;i++){s[len+i]=s[i]^a;logs[j++]=lp[s[len+i]];assert(logs[j-1]>=0);}if(k+1<d){int a2=scale(a,2),a3=a^a2;for(int i=0;i<len;i++){s[2*len+i]=s[i]^a2;s[3*len+i]=s[i]^a3;}}len*=4;}assert(j==(d==3?21:85));}
vector<int> exscales(int a,int b){int r=rep[a],s=rep[b];int A[5]={1,r,r^1,r^2,r^3},B[5]={1,s,s^1,s^2,s^3};vector<int>v;for(int x:A)for(int y:B)v.push_back(diff(lp[x],lp[y]));sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());assert(v.size()==25);return v;}
int reduce(int x,const array<int,m>&e){for(int i=m-1;i>=0;i--)if(e[i])x^=scale(e[i],x>>(2*i)&3);return x;}
pair<array<int,m>,vector<int>> echelon(const array<int,4>&B){array<int,m>e{};vector<int>bs;for(int b:B){int x=reduce(b,e);if(x){int i=(31-__builtin_clz((unsigned)x))/2,d=x>>(2*i)&3;e[i]=scale(x,d==1?1:5-d);bs.push_back(b);}}return {e,bs};}
inline array<int,2> canpair(int a,int b){array<int,2>v{min(a,b),max(a,b)};for(int k=1;k<m;k++){a=fr[a];b=fr[b];v=min(v,array<int,2>{min(a,b),max(a,b)});}return v;}
struct Cover{int a,b,k,w,active;vector<int> ids,map;vector<U> tab,bits;vector<char>live;vector<array<int,2>> tail;bool sparse=false;U remain=0,visits=0;vector<int> inc;Cover(int a_,int b_,const vector<int>&exc):a(a_),b(b_),map(n,-1){vector<char> bad(n);int ra=rep[a],rb=rep[b];for(int t:exc){int u=ex[t];auto [e,bs]=echelon({1,ra,u,mul(u,rb)});assert(bs.size()==3);int p[21];points(bs.data(),3,p);for(auto l:lines[3]){int c=ol[diff(p[l[0]],p[l[1]])];assert(c>=0);bad[c]=1;}}
array<int,2>ab{a,b};for(int c=b+1;c<n;c++)if(!bad[c]&&omin[c]>=a&&canpair(a,c)>=ab&&canpair(b,c)>=ab){map[c]=ids.size();ids.push_back(c);}k=ids.size();w=(k+63)/64;tab.resize((size_t)k*w);bits.resize(w);live.resize(k);active=0;for(int i=0;i<k;i++){U* p=&tab[(size_t)i*w];for(int j=i+1;j<k;j++){// If both orbit minima exceed a, their pair cannot precede ab.
if((omin[ids[i]]>a&&omin[ids[j]]>a)||canpair(ids[i],ids[j])>=ab){p[j/64]|=1ULL<<(j%64);live[i]=1;remain++;}}active+=live[i];}inc.reserve(357);}
void maketail(){tail.clear();for(int i=0;i<k;i++)if(live[i]){U*p=&tab[(size_t)i*w];for(int j=i/64;j<w;j++){U x=p[j];while(x){int z=__builtin_ctzll(x);x&=x-1;tail.push_back({i,j*64+z});}}}remain=tail.size();sparse=remain<=512;if(!sparse)tail.clear();}
bool visit(const array<int,4>&B){if(!active)return true;visits++;fill(bits.begin(),bits.end(),0);inc.clear();int p[85];points(B.data(),4,p);for(auto l:lines[4]){int c=ol[diff(p[l[0]],p[l[1]])];assert(c>=0);int i=map[c];if(i<0)continue;U b=1ULL<<(i%64);if(bits[i/64]&b)continue;bits[i/64]|=b;inc.push_back(i);}
if(sparse){size_t z=0;for(auto p:tail){if((bits[p[0]/64]>>(p[0]%64)&1)&&(bits[p[1]/64]>>(p[1]%64)&1))continue;tail[z++]=p;}tail.resize(z);remain=z;return z==0;}
for(int i:inc)if(live[i]){U *p=&tab[(size_t)i*w];U any=0;for(int j=i/64;j<w;j++){p[j]&=~bits[j];any|=p[j];}if(!any){live[i]=0;active--;}}
if(!active){remain=0;return true;}if(active<=16||(visits%64==0&&active<=k/4)){maketail();if(sparse&&tail.empty())return true;}return false;}
};
bool cover(int a,int b,U&visits,int&maxcand){auto exc=exscales(a,b);Cover c(a,b,exc);maxcand=max(maxcand,c.k);if(!c.active)return true;int ra=rep[a],rb=rep[b];int shift=(int)((U(a+1)*11400714819323198485ull+U(b+1)*6364136223846793005ull)%P),stride=97;while(gcd(stride,P)!=1)stride+=2;for(int i=0,t=shift;i<P;i++,t=(t+stride)%P){if(binary_search(exc.begin(),exc.end(),t))continue;int u=ex[t];if(c.visit({1,ra,u,mul(u,rb)})){visits+=c.visits;return true;}}
for(int t:exc){int u=ex[t];auto[e,bs]=echelon({1,ra,u,mul(u,rb)});assert(bs.size()==3);vector<int> ext{0};for(int i=0;i<m;i++)if(!e[i]){int l=ext.size();for(int s=1;s<4;s++)for(int j=0;j<l;j++)ext.push_back(ext[j]^(s<<(2*i)));}for(int x:ext)if(x&&projcoeff(x)==x)if(c.visit({bs[0],bs[1],bs[2],x})){visits+=c.visits;return true;}}
if(!c.sparse)c.maketail();cerr<<"UNCOVERED pair "<<a<<","<<b<<" ratios "<<ra<<","<<rb<<" remain "<<c.remain<<" visits "<<c.visits<<"\n";for(auto p:c.tail)cerr<<"quad "<<ra<<","<<rb<<","<<rep[c.ids[p[0]]]<<","<<rep[c.ids[p[1]]]<<"\n";return false;}
int main(int argc,char**argv){setup();int from=argc>1?stoi(argv[1]):0,to=argc>2?stoi(argv[2]):pairs.size();to=min(to,(int)pairs.size());assert(from>=0&&from<to);U total=0,maxv=0;int maxc=0;auto start=chrono::steady_clock::now();for(int i=from;i<to;i++){auto[a,b]=pairs[i];U v=0;if(!cover(a,b,v,maxc)){cerr<<"index "<<i<<"\n";return 1;}total+=v;maxv=max(maxv,v);if((i-from+1)%100==0)cerr<<"done "<<i+1<<" visits "<<total<<" max "<<maxv<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}cout<<"PASS q=4 m="<<m<<" range="<<from<<":"<<to<<" of "<<pairs.size()<<" visits="<<total<<" max="<<maxv<<" max candidates="<<maxc<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
