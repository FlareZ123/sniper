// Independent complete endpoint sweep for max degree 5..15.
// C++17, exact rational thresholds, __int128 for algebraic signs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using I=long long; using W=__int128_t;
struct R { I p,q; R(I p_,I q_=1):p(p_),q(q_) { assert(q>0); I g=std::gcd(p,q); p/=g;q/=g; } };
bool operator<(R x,R y){return W(x.p)*y.q<W(y.p)*x.q;}
bool operator==(R x,R y){return x.p==y.p&&x.q==y.q;}
using P=std::array<I,4>;
P prod(P x,P y){P z{}; for(int i=0;i<4;i++)for(int j=0;j<4;j++) if(x[i]&&y[j]){assert(i+j<4);z[i+j]+=x[i]*y[j];}return z;}
P plus(P x,P y,I k){for(int i=0;i<4;i++)x[i]+=k*y[i];return x;}
bool ge(P f,R r){ W A=W(f[0])*r.q+W(f[2])*r.p,B=W(f[1])*r.q+W(f[3])*r.p; if(A>=0&&B>=0)return true;if(A<=0&&B<=0)return A==0&&B==0;return A>=0?A*A*r.q>=B*B*r.p:B*B*r.p>=A*A*r.q; }
struct V { I n; P d; };
V value(I b,I t,R r){return ge(P{b*(2-b)-t,b,0,0},r)?V{t,P{2-b,1,0,0}}:V{b,P{1,0,0,0}};}
R rad(I a,I s,I b,I t){I q=b*s+a*t;return R((2*(a*a+b*b)+4)*q-16*a*a*b*b,q);}
int main(){for(I D=5;D<=15;D++){
 R r0(std::max((D-1)*(D-1),2*D*D-7*D+4)),r1(std::min((2*D-2)*(2*D-2),400LL));
 I n=0,checks=0;
 for(I a=1;a<=D;a++)for(I s=a;s<=a*D;s++){
 I h=a*(a-2)+s; R cap=std::min(r1,R(h*h,a*a));if(cap<r0)continue;
 std::vector<R> events{r0};
 for(I b=1;b<=D;b++)if(a+b-1<=s&&s<=b+(a-1)*D)
 for(I t=a+b-1;t<=a+(b-1)*D;t++){R r=rad(a,s,b,t);if(r0<r&&!(cap<r))events.push_back(r);}
 std::sort(events.begin(),events.end());events.erase(std::unique(events.begin(),events.end()),events.end());
 for(R r:events){n++;std::array<I,16> T{};std::array<V,16> v{};
 // Invert the edge inequality at each endpoint from scratch; no changed-type shortcuts.
 for(I b=1;b<=D;b++)if(a+b-1<=s&&s<=b+(a-1)*D){
 I H=(2*(a*a+b*b)+4)*r.q-r.p,t=a+(b-1)*D;
 if(H>0){I numerator=16*a*a*b*b*r.q-b*s*H;if(numerator<0)continue;t=std::min(t,numerator/(a*H));}
 if(t>=a+b-1){assert(!(r<rad(a,s,b,t)));if(t<a+(b-1)*D)assert(r<rad(a,s,b,t+1));T[b]=t;v[b]=value(b,t,r);}}
 for(I b=1;b<=D;b++)if(T[b]){
 if(a*b==s){checks++;P f=prod(P{2-a,1,0,0},v[b].d);f[0]-=v[b].n;assert(ge(f,r));}
 if(a*b<s)for(I e=b+1;e<=D;e++)if(T[e]&&s<a*e){checks++;P f=prod(prod(P{2-a,1,0,0},v[b].d),v[e].d);for(auto &z:f)z*=a*(e-b);f=plus(f,v[e].d,-(a*e-s)*v[b].n);f=plus(f,v[b].d,-(s-a*b)*v[e].n);if(!ge(f,r)){std::cerr<<D<<" "<<a<<" "<<s<<" "<<b<<" "<<e<<" "<<r.p<<"/"<<r.q<<"\n";return 1;}}
 }
 }
 }
 std::cout<<D<<" "<<n<<" "<<checks<<" PASS\n";
}}
