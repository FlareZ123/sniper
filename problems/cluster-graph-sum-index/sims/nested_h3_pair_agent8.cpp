// Exact h=3 paired-fiber sieve; every integer shift checked, C++17.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;using Vec=vector<int>;using U=__uint128_t;
const int N=512,OFF=256;using Mask=bitset<N>;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int maxU(U x){assert(x);uint64_t y=x>>64;return y?127-__builtin_clzll(y):63-__builtin_clzll((uint64_t)x);}
int minU(U x){assert(x);uint64_t y=x;return y?__builtin_ctzll(y):64+__builtin_ctzll((uint64_t)(x>>64));}
struct UHash{size_t operator()(U x)const{return hash<uint64_t>{}((uint64_t)x)^ (hash<uint64_t>{}((uint64_t)(x>>64))*0x9e3779b97f4a7c15ULL);}};
U umask(const Vec&v){U m=0;for(int x:v){assert(0<=x&&x<128);m|=U(1)<<x;}return m;}
Mask wide(U m){Mask out;for(int i=0;i<128;++i)if((m>>i)&1)out.set(i+OFF);return out;}
Vec unmask(const Mask&m){Vec v;for(int i=0;i<N;++i)if(m[i])v.push_back(i-OFF);return v;}
Vec unU(U m){Vec v;for(int i=0;i<128;++i)if((m>>i)&1)v.push_back(i);return v;}
Mask shift(const Mask&m,int d){assert(abs(d)<N);Mask r=d>=0?m<<d:m>>(-d);assert(r.count()==m.count());return r;}
U ushift(U m,int d){assert(0<=d&&d<128);assert(!m||maxU(m)+d<128);return m<<d;}
U rsumU(const Vec&a,U m){U r=0;for(int x:a){m^=U(1)<<x;r|=ushift(m,x);}return r;}
U sumU(const Vec&a,U m){U r=0;for(int x:a)r|=ushift(m,x);return r;}
void choose_holes(int a,int b,int k,const function<void(const Vec&)>&visit){if(k<0||k>b-a+1)return;Vec holes;function<void(int,int)> rec=[&](int p,int left){if(!left){Vec v;size_t j=0;for(int x=a;x<=b;++x){if(j<holes.size()&&holes[j]==x){++j;continue;}v.push_back(x);}visit(v);return;}for(int x=p;x<=b-left+1;++x){holes.push_back(x);rec(x+1,left-1);holes.pop_back();}};rec(a,k);}
struct Hull{Vec v;U m,r;int k;};
vector<Hull> hulls(int v,int kmax){vector<Hull>out;assert(v>=2);for(int k=0;k<=kmax;++k)choose_holes(1,v+k-2,k,[&](const Vec&mid){Vec a{0};a.insert(a.end(),mid.begin(),mid.end());a.push_back(v+k-1);assert((int)a.size()==v);U m=umask(a);out.push_back({a,m,rsumU(a,m),k});});return out;}
struct Shape{U sm,lm,cross,rs,rl;int cmax,ss,ks,kl;};
vector<Shape> shapes(int t){vector<Shape>out;int cap=2*t-7;for(int s=2;s<=8;++s){int M=t-s;auto small=hulls(s,s<=4?3+2*s-4:3);auto large=hulls(M,s<=4?2*s-4:3);
 for(const auto&L:large){if(pc(L.r)>cap)continue;for(const auto&S:small){int c=pc(sumU(S.v,L.m))-(t-1);if(c<1||c>3)continue;if(s>(c==1?4:3*c-1))continue;
  if(c<=s-2){if(S.k>c||L.k>c)continue;}else{assert(s<=4);int D=S.v.back();if(D>s-1+c+L.k)continue;int slots=(M+L.k)/D;assert(slots>=1);if(D-L.k/slots>s-1+c)continue;}
  U cross=sumU(S.v,L.m);out.push_back({S.m,L.m,cross,S.r,L.r,maxU(cross),s,S.k,L.k});
 }} }return out;}
struct Labels{Mask even,odd;};
struct Choice{Mask small,must,maybe;vector<Mask> large;};
struct Group{vector<Labels> labels;vector<Choice> choices;};
void compress(Group&g,int phase){
 unordered_map<Mask,unordered_set<Mask>> bySmall;
 for(const auto&a:g.labels){const Mask&S=phase==0?a.odd:a.even;const Mask&L=phase==0?a.even:a.odd;bySmall[S].insert(L);}
 for(auto&[S,ls]:bySmall){Choice c;c.small=S;c.must.set();for(const Mask&L:ls){c.must&=L;c.maybe|=L;c.large.push_back(L);}g.choices.push_back(move(c));}
 vector<Labels>().swap(g.labels);
}
bool avoids(const Choice&a,const Mask&b){if((a.must&b).any())return false;if((a.maybe&b).none())return true;for(const Mask&L:a.large)if((L&b).none())return true;return false;}
bool compatible(const Group&a,const Group&b,bool compressed){if(compressed){for(const auto&S:a.choices)for(const auto&T:b.choices)if((S.must&T.small).none()&&(T.must&S.small).none()&&avoids(S,T.small)&&avoids(T,S.small))return true;return false;}
 for(const auto&S:a.labels)for(const auto&T:b.labels)if((S.even&T.even).none()&&(S.odd&T.odd).none())return true;return false;
}
struct Counts{uint64_t shapes=0,bases=0,placements=0,unions=0,basesWithUnions=0;};
void run(int t){Counts c;auto ss=shapes(t);c.shapes=ss.size();int cap=2*t-7;unordered_set<U,UHash>bases,shortCross;for(const auto&sh:ss){if(pc(sh.cross)==t+2)bases.insert(sh.cross);else shortCross.insert(sh.cross);}
 for(U A:shortCross)for(U B:shortCross)for(int a=0;a<=maxU(A);++a){U C=A|ushift(B,a);if(pc(C)<=t+2)bases.insert(C);}
 c.bases=bases.size();
 size_t bi=0;for(U H:bases){++bi;int B=maxU(H);assert(minU(H)==0);vector<pair<const Shape*,int>> fits;for(const auto&sh:ss)for(int a=0;a+sh.cmax<=B;++a)if((ushift(sh.cross,a)&~H)==0)fits.emplace_back(&sh,a);
  // |u1-u2| <= 10 by large-palette prefix bound. A small/large self-palette
  // intersection is necessary (combined separate lower bounds >= 2t-6).
  // Hence some u_i+u_j in [-t,B+10]; all u_i in the range below.
  int lo=-(t+1)/2-10,hi=(B+11)/2+10;array<map<int,unordered_map<Mask,Group>>,2>groups;
  for(const auto&[sh,a]:fits){Mask mrl=wide(sh->rl),mrs=wide(sh->rs),ml=wide(sh->lm),ms=wide(sh->sm);for(int phase=0;phase<2;++phase)for(int u=lo;u<=hi;++u){int w=a-u;Mask W=shift(mrl,2*u+phase)|shift(mrs,2*w+1-phase);if((int)W.count()>cap)continue;Mask L=shift(ml,u),S=shift(ms,w);if(t>=21){Mask relevance;for(int z=-u-10;z<=B-t+1-u+20;++z){assert(-OFF<=z&&z<N-OFF);relevance.set(z+OFF);}L&=relevance;}groups[phase][u][W].labels.push_back(phase==0?Labels{L,S}:Labels{S,L});++c.placements;}}
  if(t>=21)for(int p=0;p<2;++p)for(auto&[u,gu]:groups[p])for(auto&[P,g]:gu)compress(g,p);
  unordered_set<Mask> unions;
  for(int p=0;p<2;++p)for(int q=p;q<2;++q){if(p==q&&t>=21)continue;
   for(const auto&[u,gu]:groups[p])for(auto it=groups[q].lower_bound(u-10);it!=groups[q].end()&&it->first<=u+10;++it){if(p==q&&it->first<u)continue;const auto&gv=it->second;
    for(const auto&[P,lp]:gu)for(const auto&[Q,lq]:gv){Mask W=P|Q;if((int)W.count()>cap||unions.count(W))continue;if(compatible(lp,lq,t>=21))unions.insert(W);}
   }
  }
  c.unions+=unions.size();if(!unions.empty()){++c.basesWithUnions;cerr<<"t="<<t<<" H=";for(int x:unU(H))cerr<<x<<",";cerr<<" unions="<<unions.size()<<"\n";}if(bi%20==0)cerr<<"t="<<t<<" base="<<bi<<"/"<<bases.size()<<" fits="<<fits.size()<<" groups="<<groups[0].size()<<"/"<<groups[1].size()<<" unions="<<unions.size()<<"\n";
 }
 cout<<t<<" "<<c.shapes<<" "<<c.bases<<" "<<c.placements<<" "<<c.unions<<" "<<c.basesWithUnions<<endl;
}
int main(int argc,char**argv){int a=argc>1?stoi(argv[1]):17,b=argc>2?stoi(argv[2]):57;assert(17<=a&&a<=b&&b<=57);cout<<"t shapes bases placements union-palettes bases-with-unions\n";for(int t=a;t<=b;++t)run(t);}
