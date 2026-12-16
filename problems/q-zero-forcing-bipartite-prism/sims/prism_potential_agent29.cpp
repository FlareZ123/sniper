#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <algorithm>
using S=std::array<int,8>;
using Mask=std::vector<int>;
struct Board{
 int n; Mask blue;
 explicit Board(const S&s):n(s[0]+s[1]+s[2]+s[3]){
  for(int j=0;j<8;++j) for(int k=0;k<s[j];++k)blue.push_back(j%4);
 }
 int side(int i)const{return i>=n;}
 S counts(const Mask&c)const{S s{};for(int i=0;i<(int)c.size();++i)++s[4*side(i)+c[i]];return s;}
 Mask all()const{Mask w=blue;for(int&i:w)i^=3;return w;}
 std::vector<Mask> components()const{
  int z=2*blue.size();std::vector<int> p(z);std::iota(p.begin(),p.end(),0);
  auto root=[&](int a){while(a!=p[a])a=p[a];return a;};
  auto join=[&](int a,int b){p[root(a)]=root(b);};
  for(int i=0;i<(int)blue.size();++i)if(blue[i]==0)join(2*i,2*i+1);
  for(int i=0;i<n;++i)for(int j=n;j<(int)blue.size();++j)for(int l=0;l<2;++l)
   if(!(blue[i]&(1<<l))&&!(blue[j]&(1<<l)))join(2*i+l,2*j+l);
  std::vector<Mask> ans;std::vector<int> idx(z,-1);
  for(int i=0;i<(int)blue.size();++i)for(int l=0;l<2;++l)if(!(blue[i]&(1<<l))){
   int r=root(2*i+l);if(idx[r]<0){idx[r]=ans.size();ans.emplace_back(blue.size(),0);}ans[idx[r]][i]|=1<<l;
  }return ans;
 }
 S close(const Mask&selected)const{
  Mask c=blue;
  while(true){
   int count[2][2]{},last[2][2]{};
   for(int i=0;i<(int)c.size();++i)for(int l=0;l<2;++l)
    if((selected[i]&(1<<l))&&!(c[i]&(1<<l))){++count[side(i)][l];last[side(i)][l]=i;}
   Mask next=c;
   for(int i=0;i<(int)c.size();++i)for(int l=0;l<2;++l)if(c[i]&(1<<l)){
    int v=!!(selected[i]&~c[i]&(1<<(1-l))),s=1-side(i);
    if(v+count[s][l]==1){if(v)next[i]|=1<<(1-l);else next[last[s][l]]|=1<<l;}
   }
   if(next==c)return counts(c);
   c.swap(next);
  }
 }
};
Mask unite(Mask a,const Mask&b){for(size_t i=0;i<a.size();++i)a[i]|=b[i];return a;}
S canon(S s){S p=s,l=s,b=s;for(int i=0;i<8;++i){p[i]=s[i^4];int k=(i&4)|((i&1)<<1)|((i&2)>>1);l[i]=s[k];b[i]=s[k^4];}return std::min({s,p,l,b});}
uint32_t key(const S&s){uint32_t k=0;for(int i:s){assert(i<=8);k=9*k+i;}return k;}
std::unordered_map<uint32_t,int> memo;
int F(S s){
 s=canon(s);uint32_t k=key(s);if(auto it=memo.find(k);it!=memo.end())return it->second;
 if(s[0]+s[1]+s[2]+s[4]+s[5]+s[6]==0)return memo[k]=0;
 Board g(s);S t=g.close(g.all());if(t!=s)return memo[k]=F(t);
 int ans=100;
 for(int j=0;j<8;++j)if(s[j])for(int l=0;l<2;++l)if(!(j&(1<<l))){S z=s;--z[j];++z[j|(1<<l)];ans=std::min(ans,1+F(z));}
 auto cs=g.components();
 for(size_t i=0;i<cs.size();++i)for(size_t j=0;j<i;++j){S a=g.close(cs[i]),b=g.close(cs[j]),c=g.close(unite(cs[i],cs[j]));if(a!=s&&b!=s&&c!=s)ans=std::min(ans,std::max({F(a),F(b),F(c)}));}
 assert(ans<100);return memo[k]=ans;
}
int P(S s){int e=std::max(0,s[0]-2)+std::max(0,s[4]-2);for(int&i:s)i=std::min(i,2);return e+F(s);}
int main(){
 assert(P({2,0,0,0,2,0,0,0})==4);long states=0,tokens=0,closures=0,pairs=0;
 for(int k=0;k<390625;++k){S s{};int v=k;for(int&i:s){i=v%5;v/=5;}
  if(s[0]+s[1]+s[2]+s[3]<2||s[4]+s[5]+s[6]+s[7]<2)continue;
  // No symmetry reduction of the verification domain.
  ++states;int x=P(s);Board g(s);
  for(int j=0;j<8;++j)if(s[j])for(int l=0;l<2;++l)if(!(j&(1<<l))){S z=s;--z[j];++z[j|(1<<l)];int y=P(z);assert(x-1<=y&&y<=x);++tokens;}
  assert(P(g.close(g.all()))>=x);++closures;
  auto cs=g.components();std::vector<int> single;for(const auto&w:cs)single.push_back(P(g.close(w)));
  for(size_t i=0;i<cs.size();++i)for(size_t j=0;j<i;++j){assert(std::max({single[i],single[j],P(g.close(unite(cs[i],cs[j])) )})>=x);++pairs;}
 }
 std::cout<<"PASS states="<<states<<" token="<<tokens<<" closure="<<closures<<" pairs="<<pairs<<" memo="<<memo.size()<<"\n";
}
