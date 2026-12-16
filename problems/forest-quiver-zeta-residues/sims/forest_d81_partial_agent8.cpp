#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
constexpr int d=81, cut=2*d, N=(cut+64)/64;
struct U {array<uint64_t,N> a{}; explicit operator bool()const{for(auto v:a)if(v)return true;return false;} U& operator^=(const U& b){for(int i=0;i<N;i++)a[i]^=b.a[i];return *this;} friend U operator^(U a,const U& b){return a^=b;} int lo()const{for(int i=0;i<N;i++)if(a[i])return 64*i+countr_zero(a[i]);return cut+1;} int hi()const{for(int i=N-1;i>=0;i--)if(a[i])return 64*i+63-countl_zero(a[i]);return -1;} static U bit(int i){U r;if(i<=cut)r.a[i/64]=uint64_t(1)<<(i%64);return r;}};
struct Type { int l,w,s,budget,pen; U mask; bool small; };
int beta(int x) { if(x%2==0)return 0; int b=1;while(x%3==0){x/=3;b*=3;}return b; }
int cost(int w){int s=1;while(w%3==0){w/=3;s*=3;}return s;}
U geom(int z,int p){U r;for(int e=z;e<=cut;e+=p)r^=U::bit(e);return r;}
U geom2(int z,int p,int q){U r;for(int e=z;e<=cut;e+=p)r^=geom(e,q);return r;}
U branch(int b,int l,int w){U r=geom(l,b+l);if(w)r^=geom2(w+l,b+l,b+w+l);return r;}
U target(int b,int eps,bool nearest){int b2=d-2*b,b3=d-b+eps;U r=geom(eps,d+eps)^geom(eps+d-b,d+eps);if(nearest){r^=U::bit(d+2*b);r^=U::bit(d+b-eps);r^=geom(d,b2+b3);}return r;}
struct Basis{array<U,cut+1> a{};void add(U x){while(x){int i=x.hi();if(a[i])x^=a[i];else{a[i]=x;return;}}}bool has(U x)const{while(x){int i=x.hi();if(!a[i])return false;x^=a[i];}return true;}};
struct Search{
 int b,eps,L,B,P,small,need;bool nearest;
 vector<Type> types; vector<Basis> bases; vector<unsigned char> built; vector<vector<int>> byleaf;vector<int> path,solution;uint64_t nodes=0;
 Search(int b_,int ep,int ll,bool ne):b(b_),eps(ep),L(ll),nearest(ne){int b2=d-2*b,b3=d-b+eps;small=0; int t=nearest?3:9; for(int c=1;c<=b;c++)if(c<=b2||81LL*(d+b2)*(1+c)*(2+c)<=100LL*t*d*(1+b2)*(2+b2))small=c;need=d+L;B=2*b-eps-2*L-1;P=L-min(d,beta(b2))-min(d,beta(b3))-beta(b);assert(B>=0&&P>=0);
  for(int l=1;l<=B;l++){
   types.push_back({l,0,0,l,0,branch(b,l,0),false});
   for(int w=1;w+l<=B;w+=2)types.push_back({l,w,0,w+l,0,branch(b,l,w),l<=small});
   for(int s:{1,3,9,27})for(int w=2*s;w-2*s+l<=B;w+=2*s)if(cost(w)==s){int p=min(s,beta(l));if(p<=P)types.push_back({l,w,s,w-2*s+l,p,branch(b,l,w),l<=small});}
  }
  sort(types.begin(),types.end(),[](auto&a,auto&b){if(a.l!=b.l)return a.l<b.l;if(a.s!=b.s)return a.s>b.s;return a.w<b.w;});
  bases.resize((B+2)*(B+1)*2); built.resize(bases.size()); byleaf.resize(B+1); for(int i=0;i<(int)types.size();i++)byleaf[types[i].l].push_back(i);
 }
 Basis& base(int l,int r,int used){int idx=(l*(B+1)+r)*2+used;auto &z=bases[idx];if(built[idx])return z;built[idx]=1;if(l>r)return z;z=base(l+1,r,used);for(int i:byleaf[l]){auto&t=types[i];if(t.budget<=r&&(!used||!t.small))z.add(t.mask);}return z;}
 bool dfs(int st,int r,int p,int used,int fc,int fn,U mask){nodes++;
   if(!mask&&fc>=need&&fc%d==L%d&&fn>=4){solution=path;return true;}
   if(st>=(int)types.size()||r<=0)return false;
   int l=types[st].l;
   if(l>r)return false;
   int maxdeg=mask.lo();
   if(l>maxdeg||!base(l,r,used).has(mask))return false;
   int more=0;while(fc+27*more<need||fn+more<4)more++;
   if(more){int minbudget=more*max(l,small+1);if(!used&&l<=small)minbudget-=max(l,small+1)-l;if(minbudget>r)return false;}
   for(int i=st;i<(int)types.size();i++){
      auto &t=types[i];if(t.l>min(r,maxdeg))break;
      if(t.budget>r||t.pen>p||(used&&t.small))continue;
      path.push_back(i);if(dfs(t.s?i:i+1,r-t.budget,p-t.pen,used||t.small,fc+t.s,fn+(t.s>0),mask^t.mask))return true;path.pop_back();
   }
   return false;
 }
};
int main(int argc,char**argv){uint64_t total=0;int cases=0,found=0;int blo=argc>1?atoi(argv[1]):34,bhi=argc>2?atoi(argv[2]):39;for(int b=blo;b<=bhi;b++){for(int eps=1;eps<2*b;eps++)if(eps!=b){int b2=d-2*b,b3=d-b+eps;int Pin=beta(b)+min(d,beta(b2))+min(d,beta(b3));for(int L=Pin;2*L<2*b-eps;L++)for(bool near:{false,true}){if(2*b-eps-2*L-1<4)continue;Search S(b,eps,L,near);cases++;bool ok=S.dfs(0,S.B,S.P,0,0,0,target(b,eps,near));total+=S.nodes;if(ok){found++;cout<<"SURVIVOR b="<<b<<" eps="<<eps<<" L="<<L<<" near="<<near<<" nodes="<<S.nodes<<" branches";for(int i:S.solution){auto&t=S.types[i];cout<<" ("<<t.l<<","<<t.w<<","<<t.s<<")";}cout<<endl;}else if(S.nodes>10000000)cerr<<"hard b="<<b<<" eps="<<eps<<" L="<<L<<" near="<<near<<" nodes="<<S.nodes<<endl;}}cerr<<"DONE b="<<b<<" cases="<<cases<<" nodes="<<total<<" survivors="<<found<<endl;}
 cout<<"RESULT cases="<<cases<<" nodes="<<total<<" survivors="<<found<<endl;
 return found?1:0;
}
