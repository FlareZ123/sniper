// Exact, solver-free replay for the girth-six largest-mode equality theorem.
// C++17; read the decompressed certificate stream from stdin.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using I=int64_t;using W=__int128_t;using Key=std::tuple<I,I,I>;
I c2(I n){return n*(n-1)/2;}I c3(I n){return n*(n-1)*(n-2)/6;}
I root(I n){assert(n>=0);I l=0,h=n+1;while(h-l>1){I m=l+(h-l)/2;if(m<=n/m)l=m;else h=m;}return l;}
I moment4(I k,I j,I r){I q=j-r,L=(2*j<=k),marked=(r>1),a=L?3*k-2*k*marked:k-k*marked,b=L?k:2*k;return q*(4*j-a-std::max<I>(0,b-4*q));}
struct P{I th,mu,nu,h;};
constexpr P menu[]={
{40,60,82,2},{40,80,82,2},{40,100,82,2},{45,60,85,2},{45,80,88,2},{42,100,91,2},{48,70,88,2},{50,60,85,2},{45,40,82,2},{42,40,82,2},{40,40,82,2},{40,50,82,2},{45,90,90,2},{47,75,87,2},{50,75,88,2},
{30,110,93,3},{32,90,90,3},{35,60,88,3},{38,50,85,3},{28,120,95,3},
{55,60,85,2},{60,50,80,2},{45,110,93,2},{42,115,95,2},{40,120,93,2}};
I pairlo(I k,I t){return std::max({I(0),k*t-c2(t)-k,t-c2(t),(2*k*t-t*t+2*t-2*k+1)/2});}
bool cheap(I k,I t){I B=t,L=pairlo(k,t),U=B*(k-1),a=k/2;if(U<L)return true;I R=U+std::min(c2(k)-(k+1)/2,root(U*k*(k-1)));return L*(L+B)>2*B*(B*a*(a+1)+R);}
bool dual(I k,I t,P p){I B=t,z=4*t/5,D=100*t*k*k,L=p.th*(2*B-t+z)*k*k,mu=p.mu*t*k,nu=p.nu*t,bonus=p.th*t*k*k;assert(L>0);I peak=D/L+1,rc=std::min(k-1,std::max({I(2),peak,p.h+1,(8*p.nu+p.mu-1)/p.mu}));std::array<I,128> benefit{};assert(rc<(I)benefit.size());auto v=[&](I m){return D*m-L*c2(m)+(m>p.h?bonus:0);};for(I r=1;r<=rc;++r){I b=v(std::clamp(peak,I(0),std::min(r,p.h)));if(r>p.h)b=std::max(b,v(std::clamp(peak,p.h+1,r)));benefit[r]=b-mu*c2(r);}I sum=0;for(I j=1;j<k;++j){I best=0;for(I r=1;r<=std::min(j,rc);++r)best=std::max(best,benefit[r]-nu*moment4(k,j,r));sum+=best;}I C=B*t*(k+p.h)-k*t*(t+1)/2+c3(z+1)-t*(t-1)/2-B*t;W a=W(k)*t*D-W(B)*sum-W(mu)*(c2(k)-(k+1)/2)-W(p.th)*k*k*C;return a*4*p.th*B>W(k)*k*k*t*t*(100+p.th)*(100+p.th);}
I maxe(I n,I m){return std::min({n*m,n+c2(m),(n+root(n*n+4*n*m*(m-1)))/2});}
I fbound(I k,I t,I c){I a=k-c,best=0;for(I h=std::max<I>(0,t-a);h<=std::min(c,t);++h)best=std::max(best,maxe(t-h,c)+maxe(a,h)+h*(c-1));return std::min({k+c2(t),t+root(t*k*(k-1)),t*(k-1),2*(maxe(a,c)+c2(c)),best});}
struct Bounds{I lo,hi,fm;};
Bounds bounds(I k,I t,I c){I fm=fbound(k,t,c),L=std::max({I(1),k*t-fm-c2(t),k*t-c2(t)-k+(t+1)/2,(t*(k+c+1)+1)/2-k}),U=std::min({t*(k-c),t*(k-1)-(k-t),3*t*t-1-k}),lo=-1,hi=-1;for(I N=L;N<=U;++N){I n=k+N-t,q=n/t,r=n%t,sq=t*q*(q+1)*(2*q+1)/6+r*(q+1)*(q+1);if(t*k*k+sq<=(k+N)*(k+N-1)){if(lo<0)lo=N;hi=N;}}return {lo,hi,fm};}
I hall(I k,I j,I r,I u){I J=j+r-1;return (j-r)*(I(J>=u)-I(J<=k-u));}
bool single(I k,I t,I c,I lo){for(I u=1;u<=k;++u){std::vector<I> h;std::set<I> pos;for(I j=1;j<=k-c;++j){I v=std::numeric_limits<I>::max();for(I r=1;r<=std::min({c,j,k-j});++r)v=std::min(v,hall(k,j,r,u));assert(v!=std::numeric_limits<I>::max());h.push_back(v);if(v>0)pos.insert(v);}for(I q:pos){I g=q*lo;for(I v:h)g+=t*std::min<I>(0,v-q);if(g>0)return true;}}return false;}
// All rows have the form sum_x v(j,r,m) x + a F_H <= b.
struct Row{std::string name;I weight;int code;I a=0,b=0,c=0;};
bool prefix(const std::string&s,const std::string&p){return s.rfind(p,0)==0;}
std::vector<I> args(const std::string&s,size_t start){std::vector<I> v;size_t p=start;while(p<s.size()){size_t e=s.find(',',p);std::string a=s.substr(p,e==std::string::npos?e:e-p);size_t n=0;I z=std::stoll(a,&n);assert(n==a.size());v.push_back(z);if(e==std::string::npos)break;p=e+1;}return v;}
Row parse(std::string n,I w){assert(w>0&&w<=1000000000);Row a{n,w,0};
 const std::vector<std::string> plain={"marklower","markupper","numlower","numupper","selectedlower","selectedupper","lowinc","moment","pair","markedpair","lowpair","crosspair","global","allW","indcover","quadcover","quadallcover"};
 auto p=std::find(plain.begin(),plain.end(),n);if(p!=plain.end()){a.code=1+(p-plain.begin());return a;}
 const std::vector<std::pair<std::string,int>> pre={{"mono",18},{"pot",19},{"hall",20},{"quadall",21},{"quad",22},{"ind",23},{"bfs",24},{"deadline",25}};
 for(auto [s,i]:pre)if(prefix(n,s)){auto v=args(n,s.size());size_t need=i==18?2:(i==19||i==25?3:1);assert(v.size()==need);a.code=i;a.a=v[0];if(need>=2)a.b=v[1];if(need==3)a.c=v[2];if(i==18){assert(a.a>=-100&&a.a<=100&&a.b>=0&&a.b<=100);}else{assert(a.a>=0&&a.a<=10000&&a.b>=0&&a.b<=10000&&a.c>=0&&a.c<=10000);}return a;}
 assert(false);return a;
}
struct Triple{I k,t,c,lo,hi,fm;};
std::pair<I,I> rhs(const Triple&T,const Row&v){I k=T.k,t=T.t,c=T.c,s=k-t,al=k-c,a=v.a,b=v.b,d=v.c,af=0,r=0;switch(v.code){
case 1:af=-1;r=-k*t;break;case 2:af=1;r=k*t;break;case 3:r=-T.lo;break;case 4:r=T.hi;break;case 5:r=-s;break;case 6:r=s;break;case 7:r=-s;break;
case 8:break;case 9:r=c2(k)-(k+1)/2;break;case 10:af=1;r=c2(t)+k-(t+1)/2;break;case 11:r=c2(s);break;case 12:r=t*s;break;
case 13:r=k*(k-1)-T.lo*T.hi-t*k*k;break;case 14:break;
case 15:af=-c;r=c*t*(al-1)-std::max<I>(0,t-c)*std::max<I>(0,t-c);break;
case 16:r=(k-1)*(c*(k*t-t)-std::max<I>(0,t-c)*std::max<I>(0,t-c));break;
case 17:r=(k-1)*(c*(k*k-k)-(k-c)*(k-c));break;
case 18:case 19:break;case 20:assert(a>=1&&a<=k);break;
case 21:af=4*(k-1)*a;r=4*(k-1)*(k*k-k)+(k-1)*k*a*a;break;
case 22:af=4*(k-1)*a;r=4*(k-1)*(k*t-t)+(k-1)*k*a*a;break;
case 23:af=4*(a-1);r=4*t*(al-1)+k*a*a;break;
case 24:af=4*a;r=4*t*(k-1)+k*a*a;break;
case 25:assert(a>=1&&b<=t);af=4*t*(d-1);r=4*(t*t*(k+a)-k*t*(t+1)/2+c3(b+1)-t*(t-1)/2-t*t)+t*k*d*d;break;
default:assert(false);}return {af,r};}
I coeff(const Triple&T,const Row&v,I j,I r,I m){I k=T.k,t=T.t,c=T.c,al=k-c,X=(r>0),Y=1-X,q=j-r,l=r-m,E=c2(m),P=c2(r),EH=m*l,S=j+r-1,QH=m*(q+(k-1)*(r-1)),QA=r*(q+(k-1)*(r-1)),a=v.a,b=v.b,d=v.c;switch(v.code){
case 1:return -m;case 2:return m;case 3:return -X;case 4:return X;case 5:return -Y;case 6:return Y;case 7:return l-j*Y;
case 8:return X?moment4(k,j,r):0;case 9:return P;case 10:return E;case 11:return c2(l);case 12:return EH;case 13:return j*j-X*(2*k-1+T.lo+T.hi);case 14:return r*(q+1)-al*X;
case 15:return c*(2*E+EH);case 16:return c*QH;case 17:return c*QA;
case 18:{I A1=std::max<I>(0,a*k+b*S),A2=std::max<I>(0,a*k+b*(k-S)),eta=r>=2?std::min(4*q,A1):std::min<I>(0,4*q-A2);return q*(4*j-2*k+eta)*X;}
case 19:{I et1=a*(2*S-k)-d*k,end=std::max<I>(2,k-S),cap1=4*(r-1)-a*(4-k)+d*k,cap2=4*(r-1)*(end-1)-a*(2*end-k)+d*k,eta=r>=2?std::min({4*q+b*(2*S-k),cap1,cap2}):et1;return q*(4*j-2*k+eta)*X;}
case 20:return X*hall(k,j,r,a);case 21:return 4*QA;case 22:return 4*QH;case 23:return 4*(2*E+EH);case 24:return 4*(m*j-t*X);case 25:return 4*((t+b)*E-t*I(m>a&&X));default:assert(false);}return 0;}
using Pair=std::pair<I,I>;
I floordiv2(I a){return a>=0?a/2:-((-a+1)/2);}
std::map<Pair,I> extend(I k,I sig,std::map<Pair,I> p){assert(sig>=0&&sig<=1000000000);std::vector<Pair> all;for(I r=1;r<=k/2;++r)for(I j=r+1;j<=k-r;++j)all.emplace_back(j,r);std::set<Pair> aset(all.begin(),all.end());for(auto [x,v]:p){assert(aset.count(x));assert(v>=-1000000000000LL&&v<=1000000000000LL);}auto compatible=[&](Pair x,Pair y){return x.first+x.second+y.first+y.second-2<=k;};auto cost=[&](Pair x,Pair y){return (x.first-x.second)*y.second+(y.first-y.second)*x.second-k;};
 for(auto [x,v]:p)for(auto [y,w]:p)if(compatible(x,y))assert(v+w<=sig*cost(x,y));
 for(Pair x:all)if(!p.count(x)){I v=0;bool got=false;for(auto [y,w]:p)if(compatible(x,y)){I z=sig*cost(x,y)-w;if(!got||z<v)v=z;got=true;}if(!got)v=sig*k*k;if(compatible(x,x))v=std::min(v,floordiv2(sig*cost(x,x)));p[x]=v;}
 for(auto [x,v]:p)for(auto [y,w]:p)if(compatible(x,y))assert(v+w<=sig*cost(x,y));
 return p;
}
W gap(const Triple&T,const std::vector<Row>&rows,I sig,const std::map<Pair,I>&p){I k=T.k,t=T.t,c=T.c,s=k-t;W af=0,b=0;for(auto &v:rows){auto [a,z]=rhs(T,v);af+=W(v.weight)*a;b+=W(v.weight)*z;}W g=std::min<W>(0,af*T.fm)-b;for(I j=1;j<k;++j){W best=0;auto calc=[&](I r,I m){W a=0;for(auto&v:rows)a+=W(v.weight)*coeff(T,v,j,r,m);if(sig&&r>0&&j>r)a+=W(j-r)*(W(sig)*r+p.at({j,r}));best=std::min(best,a);};if(s>0)calc(0,0);if(j<=k-c)for(I r=1;r<=std::min({c,j,k-j});++r)for(I m=std::max<I>(0,r-s);m<=std::min(r,t);++m)calc(r,m);g+=t*best;}return g;}
void printw(W v){if(v<0){std::cout<<'-';v=-v;}std::string s;do{s.push_back(char('0'+v%10));v/=10;}while(v);std::reverse(s.begin(),s.end());std::cout<<s;}
int main(){I ncheap=0,ndual=0,npair=0,norder=0,ntriple=0,nbound=0,nsingle=0;std::map<Key,Triple> left;
for(I k=3;k<=1023;++k)for(I t=2;t<=k;++t){if(cheap(k,t)){++ncheap;continue;}bool ok=false;for(P p:menu)if(dual(k,t,p)){ok=true;break;}if(ok){++ndual;continue;}++npair;if(k+pairlo(k,t)>=3*t*t)continue;++norder;I cm=std::min({k-1,(t*t-2*t+2*k)/(2*t),(t*(k-1)+2*k)/(3*t)});for(I c=1;c<=cm;++c){++ntriple;Bounds b=bounds(k,t,c);if(b.lo<0){++nbound;continue;}if(single(k,t,c,b.lo)){++nsingle;continue;}left[{k,t,c}]={k,t,c,b.lo,b.hi,b.fm};}}
assert(ncheap+ndual+npair==522752);assert(ncheap==296098&&ndual==223041&&npair==3613);assert(norder==1081&&ntriple==12595&&nbound==120&&nsingle==2848&&left.size()==9627);
I count;assert(bool(std::cin>>count));assert(count>0&&count<=10000);
struct Cert {std::vector<Row> rows;I sig;std::map<Pair,I> p;};std::map<I,std::vector<Cert>> certs;
for(I z=0;z<count;++z){I k,nw,sig,np;assert(bool(std::cin>>k>>nw>>sig>>np));assert(k>=3&&k<=82&&nw>0&&nw<=10000&&np>=0&&np<=10000);std::vector<Row> rows;std::set<std::string> names;for(I i=0;i<nw;++i){std::string n;I w;assert(bool(std::cin>>n>>w));assert(names.insert(n).second);rows.push_back(parse(n,w));}std::map<Pair,I> seed;for(I i=0;i<np;++i){I j,r,v;assert(bool(std::cin>>j>>r>>v));assert(seed.emplace(Pair{j,r},v).second);}assert((sig==0&&np==0)||(sig>0&&np>0));certs[k].push_back({rows,sig,sig?extend(k,sig,seed):seed});}
std::string trailing;assert(!(std::cin>>trailing));I checked=0,ntrans=0;W mingap=-1;
for(auto &[key,T]:left){bool ok=false;for(auto &C:certs[T.k]){W g=gap(T,C.rows,C.sig,C.p);if(g>0){if(mingap<0||g<mingap)mingap=g;++checked;ntrans+=(C.sig>0);ok=true;break;}}if(!ok){std::cerr<<"FAILED "<<T.k<<' '<<T.t<<' '<<T.c<<'\n';return 1;}}
assert(checked==9627);std::cout<<"PASS "<<ncheap<<' '<<ndual<<' '<<npair<<" pairs; order survivors "<<norder<<"; triples "<<ntriple<<"; "<<nbound<<" square/bound, "<<nsingle<<" single Hall, "<<checked<<" exact duals ("<<ntrans<<" transport); menu "<<count<<"; min gap ";printw(mingap);std::cout<<'\n';}
