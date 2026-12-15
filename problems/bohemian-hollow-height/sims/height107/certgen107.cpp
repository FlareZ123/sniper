// Exact branch-and-bound certificates for signed interval partition polynomials.
// Input: n r sign cutoff. Output: prefix tokens (0 bound; 1+3v split;
// 2+3v monotone off; 3+3v monotone on; 1000 subset-pair bound), or failure with counterexample.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <unordered_map>
using namespace std; using ll=long long; using Mask=boost::multiprecision::uint256_t;
struct Term{Mask m;ll c;}; using Poly=vector<Term>;
struct Search{
 int n,r,sg,nv=0;ll h;int ids[25][25]{};vector<int> cert;long long nodes=0; Mask witness=0;ll val=0;
 Search(int n,int r,int sg,ll h):n(n),r(r),sg(sg),h(h){for(int l=2;l<=r;l++)for(int i=0;i+l<=n;i++)ids[i][l]=nv++;assert(nv<=256);}
 void gen(Poly&out,int i,int left,int k,Mask m){if(i==n){if(left==0)out.push_back({m,((k&1)==sg?1:-1)*(1LL<<k)});return;}if(left<0||left>n-i)return;gen(out,i+1,left,k,m);for(int l=2;l<=left&&i+l<=n;l++)gen(out,i+l,left-l,k+1,m|((Mask)1<<ids[i][l]));}
 static Poly combine(Poly a){sort(a.begin(),a.end(),[](auto&x,auto&y){return x.m<y.m;});Poly b;for(auto t:a){if(!b.empty()&&b.back().m==t.m)b.back().c+=t.c;else b.push_back(t);}b.erase(remove_if(b.begin(),b.end(),[](auto&t){return !t.c;}),b.end());return b;}
 static Poly sub(const Poly&a,int v,bool b){Poly q;Mask bit=(Mask)1<<v;for(auto t:a){if(t.m&bit){if(!b)continue;t.m^=bit;}q.push_back(t);}return b?combine(move(q)):q;}
 static int pc(Mask a){int p=0;while(a){p+=__builtin_popcountll((uint64_t)a);a>>=64;}return p;}
 static int pop(Mask&a){int v=0;Mask x=a;while(!(uint64_t)x){x>>=64;v+=64;}v+=__builtin_ctzll((uint64_t)x);a&=a-1;return v;}
 struct Hash {size_t operator()(Mask x)const {size_t h=0;while(x){h=(h^(uint64_t)x)*1099511628211ULL;x>>=64;}return h;}};
 static ll upper(const Poly&a){ll u=0;for(auto t:a)if(t.c>0||t.m==0)u+=t.c;return u;}
 // If N is a subset of P, then monomial(P) <= monomial(N).
 // Match available positive and negative integer weights; no weight is reused.
 ll matchUpper(const Poly&a,ll u){unordered_map<Mask,ll,Hash> neg;vector<Term> pos;for(auto t:a)if(t.m){if(t.c<0)neg[t.m]=-t.c;else pos.push_back(t);}sort(pos.begin(),pos.end(),[](auto x,auto y){int px=pc(x.m),py=pc(y.m);return px!=py?px<py:x.m<y.m;});for(auto&p:pos){for(Mask z=(p.m-1)&p.m;z;z=(z-1)&p.m){auto it=neg.find(z);if(it==neg.end()||!it->second)continue;ll d=min(p.c,it->second);u-=d;p.c-=d;it->second-=d;if(u<=h)return u;if(!p.c)break;}}return u;}
 bool matching;
 bool dfs(Poly a,Mask on){++nodes;while(true){ll u=upper(a);if(u<=h){cert.push_back(0);return true;}array<ll,256>p{},q{},constant{};Mask mask=0;for(auto t:a)if(t.m){mask|=t.m;Mask m=t.m;while(m){int v=pop(m);if(!m&&t.m==((Mask)1<<v))constant[v]=t.c;else if(t.c>0)p[v]+=t.c;else q[v]-=t.c;}}
 if(!mask){witness=on;val=u;return false;}
 int v=-1;bool b=false;Mask m=mask;while(m){int w=pop(m);if(constant[w]>=q[w]){v=w;b=true;break;}if(constant[w]+p[w]<=0){v=w;b=false;break;}}
 if(v>=0){cert.push_back(3*v+(b?3:2));a=sub(a,v,b);if(b)on|=(Mask)1<<v;continue;}
 if(matching && matchUpper(a,u)<=h){cert.push_back(1000);return true;}
 ll score=-1;m=mask;while(m){int w=pop(m);ll P=p[w]+max(0LL,constant[w]),Q=q[w]+max(0LL,-constant[w]);ll s=P+Q+3*min(P,Q);if(s>score){score=s;v=w;}}assert(v>=0);
 cert.push_back(3*v+1);return dfs(sub(a,v,false),on)&&dfs(sub(a,v,true),on|((Mask)1<<v));
 }}
 bool run(){Poly p;gen(p,0,r,0,0);p=combine(move(p));if(!dfs(move(p),0)){cerr<<"counterexample "<<val<<"\n";return false;}cerr<<"n="<<n<<" r="<<r<<" sign="<<sg<<" nodes="<<nodes<<" tokens="<<cert.size()<<"\n";for(int x:cert)cout<<x<<" ";cout<<"\n";return true;}
};
int main(int argc,char**argv){if(argc!=5&&argc!=6)return 2;Search s(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),atoll(argv[4]));s.matching=argc==5||atoi(argv[5]);return s.run()?0:1;}
