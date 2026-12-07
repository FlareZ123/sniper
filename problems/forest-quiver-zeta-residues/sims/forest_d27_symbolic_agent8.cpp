#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using U=uint64_t;
constexpr int d=27, cut=2*d;
struct Type { int l,w,s,budget,pen; U mask; bool small; };
int beta(int x) { if(x%2==0)return 0; int b=1;while(x%3==0){x/=3;b*=3;}return b; }
int cost(int w){int s=1;while(w%3==0){w/=3;s*=3;}return s;}
U geom(int z,int p){U r=0;for(int e=z;e<=cut;e+=p)r^=U(1)<<e;return r;}
U geom2(int z,int p,int q){U r=0;for(int e=z;e<=cut;e+=p)r^=geom(e,q);return r;}
U branch(int b,int l,int w){U r=geom(l,b+l);if(w)r^=geom2(w+l,b+l,b+w+l);return r;}
U target(int b,int eps,bool nearest){int b2=d-2*b,b3=d-b+eps;U r=geom(eps,d+eps)^geom(eps+d-b,d+eps);if(nearest){r^=U(1)<<(d+2*b);r^=U(1)<<(d+b-eps);r^=geom(d,b2+b3);}return r;}
struct Basis{array<U,cut+1> a{};void add(U x){while(x){int i=63-countl_zero(x);if(a[i])x^=a[i];else{a[i]=x;return;}}}bool has(U x)const{while(x){int i=63-countl_zero(x);if(!a[i])return false;x^=a[i];}return true;}};
struct Search{
 int b,eps,L,B,P,small,need;bool nearest;
 vector<Type> types; vector<Basis> bases;vector<int> path,solution;uint64_t nodes=0;
 Search(int b_,int ep,int ll,bool ne):b(b_),eps(ep),L(ll),nearest(ne){int b2=d-2*b,b3=d-b+eps;small=min({b,b2,b3});need=d+L;B=2*b-eps-2*L-1;P=L-min(d,beta(b2))-min(d,beta(b3))-beta(b);assert(B>=0&&P>=0);
  for(int l=1;l<=B;l++){
   types.push_back({l,0,0,l,0,branch(b,l,0),false});
   for(int w=1;w+l<=B;w+=2)types.push_back({l,w,0,w+l,0,branch(b,l,w),l<=small});
   for(int s:{1,3,9})for(int w=2*s;w-2*s+l<=B;w+=2*s)if(cost(w)==s){int p=min(s,beta(l));if(p<=P)types.push_back({l,w,s,w-2*s+l,p,branch(b,l,w),l<=small});}
  }
  sort(types.begin(),types.end(),[](auto&a,auto&b){if(a.l!=b.l)return a.l<b.l;if(a.s!=b.s)return a.s>b.s;return a.w<b.w;});
  bases.resize((B+2)*(B+1)*2);
  for(int r=0;r<=B;r++)for(int used=0;used<=1;used++)for(int l=B;l>=1;l--){auto &z=base(l,r,used);z=base(l+1,r,used);for(auto&t:types)if(t.l==l&&t.budget<=r&&(!used||!t.small))z.add(t.mask);}
 }
 Basis& base(int l,int r,int used){return bases[(l*(B+1)+r)*2+used];}
 bool dfs(int st,int r,int p,int used,int fc,int fn,U mask){nodes++;
   if(!mask&&fc>=need&&fc%d==L%d&&fn>=4){solution=path;return true;}
   if(st>=(int)types.size()||r<=0)return false;
   int l=types[st].l;
   if(l>r)return false;
   int maxdeg=mask?countr_zero(mask):cut+1;
   if(l>maxdeg||!base(l,r,used).has(mask))return false;
   int more=0;while(fc+9*more<need||fn+more<4)more++;
   if(more){int minbudget=more*max(l,small+1);if(!used&&l<=small)minbudget-=max(l,small+1)-l;if(minbudget>r)return false;}
   for(int i=st;i<(int)types.size();i++){
      auto &t=types[i];if(t.l>min(r,maxdeg))break;
      if(t.budget>r||t.pen>p||(used&&t.small))continue;
      path.push_back(i);if(dfs(t.s?i:i+1,r-t.budget,p-t.pen,used||t.small,fc+t.s,fn+(t.s>0),mask^t.mask))return true;path.pop_back();
   }
   return false;
 }
};
int main(){uint64_t total=0;int cases=0,found=0;for(int b=11;b<=13;b++)for(int eps=1;eps<2*b;eps++)if(eps!=b){int b2=d-2*b,b3=d-b+eps;int Pin=beta(b)+min(d,beta(b2))+min(d,beta(b3));for(int L=Pin;2*L<2*b-eps;L++)for(bool near:{false,true}){Search S(b,eps,L,near);if(S.B<4)continue;cases++;bool ok=S.dfs(0,S.B,S.P,0,0,0,target(b,eps,near));total+=S.nodes;if(ok){found++;cout<<"SURVIVOR b="<<b<<" eps="<<eps<<" L="<<L<<" near="<<near<<" nodes="<<S.nodes<<" branches";for(int i:S.solution){auto&t=S.types[i];cout<<" ("<<t.l<<","<<t.w<<","<<t.s<<")";}cout<<endl;}else if(S.nodes>10000000)cerr<<"hard b="<<b<<" eps="<<eps<<" L="<<L<<" near="<<near<<" nodes="<<S.nodes<<endl;}}
 cout<<"RESULT cases="<<cases<<" nodes="<<total<<" survivors="<<found<<endl;
}
