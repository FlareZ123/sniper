#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int MAXP=223;
struct Set {array<uint64_t,4>w{}; bool operator==(const Set&b)const{return w==b.w;}bool has(int i)const{return w[i>>6]>>(i&63)&1;}void add(int i){w[i>>6]|=1ull<<(i&63);}void rem(int i){w[i>>6]&=~(1ull<<(i&63));}int size()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}bool sub(const Set&b)const{for(int j=0;j<4;j++)if(w[j]&~b.w[j])return false;return true;}Set operator|(const Set&b)const{Set c;for(int i=0;i<4;i++)c.w[i]=w[i]|b.w[i];return c;}bool operator<(const Set&b)const{return w<b.w;}};
struct Hash {size_t operator()(const Set&a)const{size_t x=0x9E3779B97F4A7C15ull;for(uint64_t y:a.w)x^=y+0x9e3779b97f4a7c15ull+(x<<6)+(x>>2);return x;}};
int p,inv[MAXP],B[7],diff[MAXP],classes,ms,capD;vector<int>D,allowed;Set shifts[MAXP];long long bnodes,shapes,rectified,unodes,tcases,acases;bool found=false;unordered_set<Set,Hash>seen;
int md(int x){x%=p;return x<0?x+p:x;}int ud(int x){x=md(x);return min(x,p-x);}bool prime(int x){for(int i=2;i*i<=x;i++)if(x%i==0)return false;return x>=2;}
vector<int> elems(const Set&s){vector<int>v;for(int j=0;j<4;j++){uint64_t w=s.w[j];while(w){int i=__builtin_ctzll(w);v.push_back(j*64+i);w&=w-1;}}return v;}
Set canonical(const Set&s){auto v=elems(s);Set best;best.w.fill(~0ull);for(int a:v){Set x;for(int t:v)x.add(md(t-a));if(x<best)best=x;}return best;}
bool canonB(){array<int,7>v;for(int a:B)for(int b:B)if(a!=b){for(int i=0;i<7;i++)v[i]=md((B[i]-a)*inv[md(b-a)]);sort(v.begin(),v.end());if(lexicographical_compare(v.begin(),v.end(),B,B+7))return false;}return true;}
int width(){int best=p;array<int,7>v;for(int k=1;k<p;k++){for(int i=0;i<7;i++)v[i]=md(k*B[i]);sort(v.begin(),v.end());int g=p+v[0]-v[6];for(int i=1;i<7;i++)g=max(g,v[i]-v[i-1]);best=min(best,p-g);}return best;}
int pack(const array<bool,128>&masks){int dp[128];fill(dp,dp+128,-100);dp[0]=0;for(int j=1;j<128;j++)if(masks[j])for(int i=127;i>=0;i--)if(!(i&j)&&dp[i]>=0)dp[i|j]=max(dp[i|j],dp[i]+1);return *max_element(dp,dp+128);}
void print(const Set&s){for(int a:elems(s))cout<<a<<",";}
void testA(const vector<int>&A){++acases;array<int,MAXP>m{};int ss=0;for(int a:A)for(int j=0;j<7;j++){int t=md(a+B[j]);if(!m[t])ss++;m[t]|=1<<j;}if(ss>17)return;array<bool,128>masks{};for(int t=0;t<p;t++)if(m[t])masks[m[t]]=true;if(ss-pack(masks)<=10){cout<<"FOUND A p="<<p<<" B=";for(int b:B)cout<<b<<",";cout<<" A=";for(int a:A)cout<<a<<",";cout<<endl;found=true;}}
void dfsA(vector<int>&a,int i){if(found)return;if(a.size()==7){testA(a);return;}for(int j=i;j<=(int)D.size()-(7-(int)a.size());j++){if(!D[j])continue;a.push_back(D[j]);dfsA(a,j+1);a.pop_back();}}
int zerocount(const Set&s){int z=0;for(int i=0;i<p;i++)z+=shifts[i].sub(s);return z;}
void testT(const Set&t,int m){++tcases;int z=0;array<bool,128>masks{};for(int a=0;a<p;a++){int mask=0;for(int j=0;j<7;j++)if(!t.has(md(a+B[j])))mask|=1<<j;if(!mask)++z;else masks[mask]=true;}
 if(z+7<m)return;
 if(z+pack(masks)>=m){cout<<"FOUND T p="<<p<<" m="<<m<<" B=";for(int b:B)cout<<b<<",";cout<<" T=";print(t);cout<<endl;found=true;}}
void extras(Set&t,const vector<int>&v,int pos,int left,int m){if(found)return;if(!left){testT(t,m);return;}for(int i=pos;i<=(int)v.size()-left;i++){t.add(v[i]);extras(t,v,i+1,left-1,m);t.rem(v[i]);if(found)return;}}
// U is a connected union of translates of B. Exact actual T is contained in U+D.
void dfsU(Set u){if(found)return;u=canonical(u);if(!seen.insert(u).second)return;++unodes;int sz=u.size(),z=zerocount(u);auto v=elems(u);Set extra;
 bool made=false;for(int m:allowed){if(sz>m+3||z+7<m)continue;int k=m+3-sz;if(k>4)continue; // actual z>=m-7; CD gives <=4 extra, and any smaller T can be padded below.
 if(!made){for(int a:v)for(int d:D){int x=md(a+d);if(!u.has(x))extra.add(x);}made=true;}
 auto e=elems(extra); // test all sizes <=k. Padding in U+D harmless, so use min(k,#available).
 Set t=u;extras(t,e,0,min(k,(int)e.size()),m);if(found)return;
 }
 if(sz>=ms+3)return;
 Set candidates;for(int t:v)for(int b:B)candidates.add(md(t-b));for(int a:elems(candidates)){
  if(shifts[a].sub(u))continue;Set next=u|shifts[a];if(next.size()<=ms+3)dfsU(next);if(found)return;
 }
}
bool admissible(int m,int d){int c=p-m-3;if(c<m||c<11||p<m+14)return false;int tmax=max(min(m,p-m),min(c,p-c));for(int t=1;t<=tmax;t++){int total=0;for(int i=0;i<t;i++)total+=min(p,1+(i/5)*(d-1));if(total>t*t)return false;}return true;}
void handle(){if(classes<7||classes>8||!canonB())return;++shapes;allowed.clear();int h=width();for(int m=7;m<=14;m++)if(admissible(m,2*classes+1)&&p<=m*h)allowed.push_back(m);if(allowed.empty()){++rectified;return;}ms=allowed.back();D.clear();D.push_back(0);for(int d=1;d<p;d++)if(diff[ud(d)])D.push_back(d);
 if(allowed.front()==7){vector<int>A{0};dfsA(A,1);if(found)return;}
 for(int a=0;a<p;a++){shifts[a]=Set{};for(int b:B)shifts[a].add(md(a+b));}
 seen.clear();dfsU(shifts[0]);
}
void dfsB(int k,int last){++bnodes;if(found)return;if(k==7){handle();return;}vector<int>cand;if(k>capD-classes){bool used[MAXP]={};for(int i=0;i<k;i++){for(int d=1;d<=p/2;d++)if(diff[d]){int z=md(B[i]+d);if(z>last&&!used[z]){used[z]=1;cand.push_back(z);}z=md(B[i]-d);if(z>last&&!used[z]){used[z]=1;cand.push_back(z);}}for(int j=0;j<i;j++){int z=md((B[i]+B[j])*inv[2]);if(z>last&&!used[z]){used[z]=1;cand.push_back(z);}}}sort(cand.begin(),cand.end());}else for(int z=last+1;z<p;z++)cand.push_back(z);
 for(int z:cand){if(p-z<7-k)continue;int ds[7];for(int i=0;i<k;i++){ds[i]=ud(z-B[i]);if(diff[ds[i]]++==0)++classes;}if(classes<=capD){B[k]=z;dfsB(k+1,z);}for(int i=0;i<k;i++)if(--diff[ds[i]]==0)--classes;if(found)return;}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):23,hi=argc>2?atoi(argv[2]):211;long long bn=0,bs=0,br=0,bu=0,bt=0,ba=0;for(p=lo;p<=hi;p++){if(!prime(p))continue;for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1){inv[a]=b;break;}bnodes=shapes=rectified=unodes=tcases=acases=0;B[0]=0;B[1]=1;fill(diff,diff+MAXP,0);diff[1]=1;classes=1;capD=8;dfsB(2,1);cerr<<p<<" Bnodes="<<bnodes<<" shapes="<<shapes<<" rectified="<<rectified<<" U="<<unodes<<" T="<<tcases<<" A="<<acases<<endl;bn+=bnodes;bs+=shapes;br+=rectified;bu+=unodes;bt+=tcases;ba+=acases;if(found)return 1;}cerr<<"TOTAL Bnodes="<<bn<<" shapes="<<bs<<" rectified="<<br<<" U="<<bu<<" T="<<bt<<" A="<<ba<<endl;}
