#include <array>
#include <vector>
#include <set>
#include <unordered_set>
#include <map>
#include <unordered_map>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <tuple>
using namespace std;using U=uint32_t;using V=array<int,3>;
struct Algebra{int n,N;U full;V reps[32];int perm[32][32],neg[32],ac[64][64];Algebra(int nn):n(nn),N(nn==2?8:32),full(nn==2?255u:~U(0)){
 for(int i=0;i<N;i++){int a=i%4,b=n==2?0:(i/4)%4,c=n==2?i/4:i/16;reps[i]=n==2?V{a,(a+2*c)%4,0}:V{a,b,(a+b+2*c)%4};auto v=reps[i];for(int& x:v)x=-x;neg[i]=id(v);}for(int i=0;i<N;i++)for(int j=0;j<N;j++){auto v=reps[i];for(int k=0;k<n;k++)v[k]+=reps[j][k];perm[i][j]=id(v);}for(int i=0;i<64;i++)for(int j=0;j<64;j++){int a=i,b=j,c=0;for(int k=0;k<3;k++){c|=min(3,a%4+b%4)<<(2*k);a/=4;b/=4;}ac[i][j]=c;}}
 int id(V v){for(int& x:v)x=(x+8)%4;if(n==2)return v[0]+4*((v[1]-v[0]+8)%4/2);return v[0]+4*v[1]+16*((v[2]-v[0]-v[1]+8)%4/2);}
 U tr(U s,int g){U t=0;while(s){int i=__builtin_ctz(s);s&=s-1;t|=U(1)<<perm[g][i];}return t;}
 U canon(U s){U t=s;for(U a=s;a;a&=a-1)t=min(t,tr(s,neg[__builtin_ctz(a)]));return t;}
 U sum(U a,U b){U s=0;while(b){int g=__builtin_ctz(b);b&=b-1;s|=tr(a,g);if(s==full)break;}return canon(s);}
 U group(V v,int p){U s=0;for(int a=0;a<=v[0];a++)for(int b=0;b<=v[1];b++)for(int c=0;c<=v[2];c++)if((a+b+c)%2==p)s|=U(1)<<id({a-p,b,c});return canon(s);}
 vector<U> minimal(set<U>&ss){if(ss.empty())return {full};vector<U> v(ss.begin(),ss.end()),ret,ts;sort(v.begin(),v.end(),[](U a,U b){int x=__builtin_popcount(a),y=__builtin_popcount(b);return x!=y?x<y:a<b;});for(U s:v){bool has=false;for(U t:ts)if((s&t)==t){has=true;break;}if(!has){ret.push_back(s);for(int g=0;g<N;g++)ts.push_back(tr(s,g));}}return ret;}
};
struct Gen{U s;int c,p,e,b,f;};
vector<U> close(Algebra& alg,int minimum,int L){int n=alg.n;set<tuple<U,int,int,int,int,int>> gset;for(int a=0;a<=5;a++)for(int b=0;b<=5;b++)for(int c=0;c<=(n==2?0:5);c++){V v{a,b,c};int m=a+b+c,rows=(a>0)+(b>0)+(c>0);if(m<2||(m==2&&rows!=2))continue;if(minimum&&m==3&&(n==2||v!=V{1,1,1}))continue;int cr=0,ex=0,dom=0;for(int i=0;i<n;i++){cr|=min({3,v[i],m-v[i]})<<(2*i);ex|=(m>=3?min(3,v[i]):0)<<(2*i);if(m>=3&&v[i]>0&&v[i]>=m-v[i])dom|=1<<i;}int par=(a&1)|((b&1)<<1)|((c&1)<<2);for(int p=0;p<2;p++){U s=alg.group(v,p);if(s==alg.full)continue;int pos=m==2&&p==0?(a==0?4:b==0?2:1):0;int f=m>=3?1:0;if(L<0||!(dom&L))gset.emplace(s,cr,par,ex,pos,f);if(L>=0&&rows==1&&m>=4&&m%2==0)gset.emplace(s,cr,par,0,0,0);}}
 vector<Gen> gen;for(auto [s,c,p,e,b,f]:gset)gen.push_back({s,c,p,e,b,f});unordered_set<uint64_t> seen;vector<uint64_t> todo;auto pack=[](U s,int c,int p,int e,int b,int f){return (uint64_t(s)<<19)|(f<<18)|(e<<12)|(b<<9)|(c<<3)|p;};auto add=[&](uint64_t k){if(seen.insert(k).second)todo.push_back(k);};add(pack(1,0,0,0,0,0));unordered_map<U,vector<U>> transitions;set<U> eligible;int goalPar=n==2?1:0;
 for(size_t i=0;i<todo.size();i++){auto x=todo[i];U s=x>>19;int c=(x>>3)&63,p=x&7,e=(x>>12)&63,b=(x>>9)&7,f=(x>>18)&1;bool act=true,credit=true;int ee=e,cc=c;for(int r=0;r<n;r++){int need=n==2?(r==0?1:2):(r==2?2:3);if(ee%4+__builtin_popcount(b&(r==0?3:r==1?5:6))<need)act=false;ee/=4;if(L<0?cc%4<2:cc%4!=((L>>r)&1?2:3))credit=false;cc/=4;}if(credit&&p==goalPar&&act&&f)eligible.insert(s);
 auto it=transitions.find(s);if(it==transitions.end()){vector<U> v;for(auto g:gen)v.push_back(alg.sum(s,g.s));it=transitions.emplace(s,move(v)).first;}for(int k=0;k<(int)gen.size();k++){U t=it->second[k];if(t==alg.full)continue;auto g=gen[k];add(pack(t,alg.ac[c][g.c],p^g.p,alg.ac[e][g.e],b|g.b,f|g.f));}}
 auto mins=alg.minimal(eligible);cout<<"n="<<n<<" min="<<minimum<<" L="<<L<<" gen="<<gen.size()<<" states="<<seen.size()<<" eligible="<<eligible.size()<<" minimal="<<mins.size()<<" : ";for(U s:mins)cout<<s<<",";cout<<"\n";return mins;}
bool fullResponse(Algebra&A,Algebra&B,U sa,U sb){bool seen[128]={};int total=0;for(int i=0;i<A.N;i++)if(sa>>i&1)for(int j=0;j<B.N;j++)if(sb>>j&1)for(int x=0;x<8;x++){int r[5]={A.reps[i][0]+((x>>0)&1)+((x>>1)&1),A.reps[i][1]+((x>>2)&1),B.reps[j][0]+((x>>0)&1),B.reps[j][1]+((x>>1)&1),B.reps[j][2]+((x>>2)&1)};int lo=0;for(int k=0;k<4;k++)lo|=(r[k]&1)<<k;int hi=((r[0]>>1)^(r[2]>>1))&1;hi|=(((r[0]>>1)^(r[3]>>1))&1)<<1;hi|=(((r[1]>>1)^(r[4]>>1))&1)<<2;int z=lo+16*hi;if(!seen[z]){seen[z]=1;total++;}}return total==128;}
int main(){Algebra A(2),B(3);auto ag=close(A,0,-1),bg=close(B,0,-1);assert((ag==vector<U>{61,109}));assert((bg==vector<U>{334318007,401165747,862808375,870934963,58097371,327053011,393079987,766743533,921292087,1295496937,1823709037,401435959,401460631,871222707,871230519,938240439,1518231259,1518238427,1518239323,1534754395}));for(U a:ag)for(U b:bg)assert(fullResponse(A,B,a,b));cout<<"all 40 antichain pairs full\n";}
