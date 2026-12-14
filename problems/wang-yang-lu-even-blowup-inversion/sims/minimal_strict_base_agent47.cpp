#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using Rows=array<unsigned,10>;
int N;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
Rows decode(U c,int n){Rows r{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(c>>bit(i,j)&1)r[i]|=1u<<j;else r[j]|=1u<<i;return r;}
U encode(const Rows&r,const vector<int>&p){U c=0;for(int j=1;j<(int)p.size();j++)for(int i=0;i<j;i++)c|=U((r[p[i]]>>p[j])&1)<<bit(i,j);return c;}
U canon(const Rows&r,int n){
 vector<vector<int>> cells(1);for(int i=0;i<n;i++)cells[0].push_back(i);
 while(true){vector<vector<int>> next;for(auto&c:cells){vector<pair<U,int>> a;for(int v:c){U key=0;for(auto&d:cells){unsigned mask=0;for(int w:d)mask|=1u<<w;key=key*16+__builtin_popcount(r[v]&mask);}a.push_back({key,v});}sort(a.begin(),a.end());U old=~U(0);for(auto [key,v]:a){if(key!=old){next.push_back({});old=key;}next.back().push_back(v);}}
  if(next.size()==cells.size()){cells=move(next);break;}cells=move(next);
 }
 vector<int> p(n);U best=~U(0);
 auto rec=[&](auto&&self,int s,int off)->void{if(s==(int)cells.size()){best=min(best,encode(r,p));return;}auto&c=cells[s];sort(c.begin(),c.end());do{copy(c.begin(),c.end(),p.begin()+off);self(self,s+1,off+c.size());}while(next_permutation(c.begin(),c.end()));};rec(rec,0,0);return best;
}
vector<U> extend(const vector<U>&prev,int n){unordered_set<U> seen;for(U c:prev)for(unsigned b=0;b<(1u<<(n-1));b++){U x=c|(U(b)<<((n-1)*(n-2)/2));seen.insert(canon(decode(x,n),n));}vector<U>v(seen.begin(),seen.end());sort(v.begin(),v.end());return v;}
vector<uint8_t> rank1[8];
void initrank1(int n){if(n==0){rank1[n]={1};return;}rank1[n].assign(1u<<(n*(n-1)/2),0);vector<int> p(n);iota(p.begin(),p.end(),0);do{U c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(p[i]<p[j])c|=1ull<<bit(p[i],p[j]);for(unsigned s=0;s<(1u<<n);s++){U flip=0;for(int j=1;j<n;j++)if(s>>j&1)for(int i=0;i<j;i++)if(s>>i&1)flip|=1ull<<bit(i,j);rank1[n][c^flip]=1;}}while(next_permutation(p.begin(),p.end()));}
bool trans(const Rows&r,unsigned v){while(v){unsigned x=v;bool found=false;while(x){int i=__builtin_ctz(x);x&=x-1;if((r[i]&v)==(v^(1u<<i))){v^=1u<<i;found=true;break;}}if(!found)return false;}return true;}
bool rank1subset(const Rows&r,unsigned v){vector<int>p;while(v){int i=__builtin_ctz(v);v&=v-1;p.push_back(i);}return rank1[p.size()][encode(r,p)];}
// Exact first-vertex/domain search; use memo only for no states if necessary.
int allowed[4][2][8][2];
int parity(int a){return __builtin_parity(a);}
void initallow(){for(int k=0;k<=3;k++)for(int h=0;h<2;h++){if(h&&k!=2)continue;int L=1<<k;for(int a=0;a<L;a++)for(int b=0;b<L;b++){int v=h?(((a&1)*((b>>1)&1))^(((a>>1)&1)*(b&1))):parity(a&b);allowed[k][h][a][v]|=1<<b;}}}
// 128-bit state supports nine labels, no lossy key; store packed low64/high16.
using W=__uint128_t;
struct Hash{size_t operator()(W x)const{return size_t(x)^((size_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
struct RankSearch{
 const Rows&r;int k,h,n;unordered_set<W,Hash> no;
 bool solve(W D,unsigned V){if(!V)return true;if(no.count(D))return false;W candidates[80];unsigned rems[80];int ct=0;unsigned v=V;
  while(v){int i=__builtin_ctz(v);v&=v-1;unsigned R=V^(1u<<i);unsigned a0=(D>>(8*i))&255;
   while(a0){int a=__builtin_ctz(a0);a0&=a0-1;W nd=D&~(W(255)<<(8*i));unsigned w=R;bool ok=true, safe=true;
    while(w){int j=__builtin_ctz(w);w&=w-1;int old=(D>>(8*j))&255;int z=old&allowed[k][h][a][(r[j]>>i)&1];if(!z){ok=false;break;}if(z!=old){safe=false;nd=(nd&~(W(255)<<(8*j)))|(W(z)<<(8*j));}}
    if(!ok)continue;if(safe){bool res=solve(nd,R);if(!res)no.insert(D);return res;}candidates[ct]=nd;rems[ct++]=R;
   }
  }
  for(int j=0;j<ct;j++)if(solve(candidates[j],rems[j]))return true;no.insert(D);return false;
 }
 bool test(unsigned V){W D=0;for(int i=0;i<n;i++)if(V>>i&1)D|=W((1u<<(1<<k))-1)<<(8*i);return solve(D,V);}
};
long long stage[5]{};
bool rho3(const Rows&r,int n){unsigned full=(1u<<n)-1;
 // Cost<=3 iff there exists one of d=3,2,1,0 (padding deletions is unnecessary)
 for(unsigned S=0;S<=full;S++)if(__builtin_popcount(S)==3&&trans(r,full^S)){stage[0]++;return true;}
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(rank1subset(r,full^(1u<<i)^(1u<<j))){stage[1]++;return true;}
 for(int i=0;i<n;i++)for(int h=0;h<2;h++){RankSearch s{r,2,h,n};if(s.test(full^(1u<<i))){stage[2]++;return true;}}
 RankSearch s{r,3,0,n};if(s.test(full)){stage[3]++;return true;}stage[4]++;return false;
}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):9;initallow();for(int n=3;n<=7;n++)initrank1(n);vector<U>v={0};for(int n=2;n<=min(8,limit);n++){v=extend(v,n);cerr<<"classes "<<n<<" "<<v.size()<<"\n";if(n<7)continue;long long bad=0;fill(begin(stage),end(stage),0);for(U c:v){if(!rho3(decode(c,n),n)){bad++;cout<<"BAD "<<n<<" "<<c<<"\n";}}cerr<<"rho>3 "<<n<<" "<<bad<<" stage ";for(auto x:stage)cerr<<x<<" ";cerr<<"\n";}
 if(limit>=9){fill(begin(stage),end(stage),0);long long checked=0;unordered_set<U>bad;for(U c:v){for(unsigned b=0;b<256;b++){U x=c|(U(b)<<28);Rows r=decode(x,9);if(!rho3(r,9)){U z=canon(r,9);if(bad.insert(z).second)cout<<"BAD 9 "<<z<<"\n";}checked++;}if(checked%131072==0){cerr<<"checked "<<checked<<" bad "<<bad.size()<<" stage ";for(auto x:stage)cerr<<x<<" ";cerr<<"\n";}}cerr<<"done "<<checked<<" bad "<<bad.size()<<" stage ";for(auto x:stage)cerr<<x<<" ";cerr<<"\n";}
}
