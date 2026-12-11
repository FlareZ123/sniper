// Exact bounded conductor-23 search. Build: g++ -O3 -std=c++17 eleven23.cpp -o eleven23
// Usage: ./eleven23 B [LO HI]. Validated for B<=5; do not extend without overflow review.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <unordered_map>
#include <cstdint>
#include <cstdlib>
using I=long long;
using J=__int128_t;
constexpr int P=11,Q=23;
using V=std::array<I,P+1>;
using Key=std::array<I,4>;
int B,LO=0,HI=1000000000;
int plusi[P][P], minusi[P][P];
struct H {
  size_t operator()(const Key& k) const {
    size_t r=0x9e3779b97f4a7c15ULL;
    for(I x:k) {size_t a=(size_t)x; a^=a>>30; a*=0xbf58476d1ce4e5b9ULL; a^=a>>27; a*=0x94d049bb133111ebULL; a^=a>>31; r^=a+(r<<6)+(r>>2);}
    return r;
  }
};
I sum(const V&a){I s=0;for(int i=0;i<P;i++)s+=a[i];return s;}
J tr(const V&a,const V&b){J s=0;for(int i=0;i<P;i++)s+=(J)a[i]*b[i];I sa=sum(a),sb=sum(b);return Q*s-2*(J)sa*sb-(J)a[P]*sb-(J)b[P]*sa+P*(J)a[P]*b[P];}
inline void add(V&r,int k,I t){if(k==P)r[k]+=2*t;else r[k]+=t;}
V sq(const V&a){
  V r{};
  for(int i=0;i<P;i++)
    for(int j=i;j<P;j++){I t=a[i]*a[j]*(i==j?1:2);add(r,plusi[i][j],t);add(r,minusi[i][j],t);}
  for(int k=0;k<P;k++)r[k]+=2*a[P]*a[k];r[P]+=a[P]*a[P];
  return r;
}
V mul(const V&a,const V&b){
  V r{};
  for(int i=0;i<P;i++)
    for(int j=0;j<P;j++){I t=a[i]*b[j];add(r,plusi[i][j],t);add(r,minusi[i][j],t);}
  for(int k=0;k<P;k++)r[k]+=a[P]*b[k]+b[P]*a[k];r[P]+=a[P]*b[P];
  return r;
}
bool canonical(const V&a){
  for(int i=1;i<P;i++){if(a[i]!=0)continue;for(int j=0;j<P;j++){if(a[j]<a[(i+j)%P])break; if(a[j]>a[(i+j)%P])return false;}}
  return true;
}
void print(const V&a){for(auto x:a)std::cout<<x<<" ";std::cout<<"\n";}
void printj(J a){if(a<0){std::cout<<'-';a=-a;}char b[50];int n=0;do{b[n++]=char('0'+a%10);a/=10;}while(a);while(n)std::cout<<b[--n];}
uint64_t pack(const V&a){uint64_t s=0;for(int i=0;i<P;i++)s|=uint64_t(a[i])<<(4*i);return s;}
V unpack(uint64_t u){V a{};I S=0;for(int i=0;i<P;i++){a[i]=(u>>(4*i))&15;S+=a[i];}for(int i=0;i<P;i++)a[i]=P*a[i]-S;return a;}
std::unordered_map<Key,uint64_t,H> seen;
std::unordered_multimap<Key,uint64_t,H> others;
I n=0,c5=0,c9=0;
bool done=false;
void check(V&v,I S,I S2){
  I norm=P*S2-S*S;
  if(norm<LO||norm>=HI||!canonical(v))return;
  n++;
  V a{};for(int i=0;i<P;i++)a[i]=P*v[i]-S;
  V b=sq(a);
  I p2=(I)tr(a,a),p3=(I)tr(a,b),p4=(I)tr(b,b);
  V c=mul(a,b);
  I p5=(I)tr(b,c);
  Key k{p2,p3,p4,p5};
  auto it=seen.find(k);
  uint64_t packed=pack(v);
  if(it==seen.end()){seen.emplace(k,packed);return;}
  c5++;
  J p6=tr(c,c);
  V a4=sq(b),a5=mul(b,c);
  J p7=tr(c,a4),p8=tr(a4,a4),p9=tr(a4,a5);
  auto test=[&](uint64_t u){
    V other=unpack(u),b2=sq(other),b3=mul(other,b2);
    if(p6!=tr(b3,b3))return;
    V b4=sq(b2);
    if(p7!=tr(b3,b4)||p8!=tr(b4,b4))return;
    V b5=mul(b2,b3);
    if(p9!=tr(b4,b5))return;
    c9++;
    J p10=tr(a5,a5),oth10=tr(b5,b5);
    if(p10==oth10)return;
    std::cout<<"FOUND q=23 B="<<B<<"\n";print(a);print(other);
    std::cout<<"T1=0 T2..9="<<p2<<" "<<p3<<" "<<p4<<" "<<p5<<" ";printj(p6);std::cout<<" ";printj(p7);std::cout<<" ";printj(p8);std::cout<<" ";printj(p9);std::cout<<" T10=";printj(p10);std::cout<<" vs ";printj(oth10);std::cout<<"\n";
    done=true;
  };
  test(it->second);
  if(done)return;
  auto range=others.equal_range(k);for(auto jt=range.first;jt!=range.second;++jt){test(jt->second);if(done)return;}
  others.emplace(k,packed);
}
void rec(V&a,int i,I s,I s2){
  if(done)return;
  if(i==P){check(a,s,s2);return;}
  for(int x=0;x<=B;x++){a[i]=x;rec(a,i+1,s+x,s2+x*x);if(done)return;}
}
int main(int argc,char**argv){
  if(argc<2)return 2;
  B=atoi(argv[1]);if(B<0||B>5)return 2;
  if(argc>=4){LO=atoi(argv[2]);HI=atoi(argv[3]);}
  int u[P],index[Q];u[0]=1;for(int i=1;i<P;i++)u[i]=u[i-1]*5%Q;
  for(int i=0;i<P;i++){index[u[i]]=i;index[Q-u[i]]=i;}index[0]=P;
  for(int i=0;i<P;i++)for(int j=0;j<P;j++){plusi[i][j]=index[(u[i]+u[j])%Q];minusi[i][j]=index[(u[i]+Q-u[j])%Q];}
  V a{};rec(a,1,0,0);
  std::cout<<"checked="<<n<<" first5 collisions="<<c5<<" first9 collisions="<<c9<<" found="<<done<<"\n";
}
