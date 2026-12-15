#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <chrono>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t; using V=array<int,6>;
constexpr int P=17,r=6,lim=64,D=14;
int inv[P];
int size(Mask m){return __builtin_popcountll(m);}
Mask bit(int x){return Mask(1)<<(x-1);}
int rankmask(Mask m){
 int gb[6]{}; int n=0; Mask u=m;
 while(u){int x=__builtin_ctzll(u)+1;u&=u-1;for(int j=r-1;j>=0;j--)if(x>>j&1){if(gb[j])x^=gb[j];else{gb[j]=x;n++;break;}}if(n==r)return r;}
 int a[6][6]{}; n=0;
 while(m){int x=__builtin_ctzll(m)+1; m&=m-1;int v[6];for(int j=0;j<r;j++)v[j]=x>>j&1;
 for(int j=0;j<r;j++)if(v[j]){if(a[j][j]){int k=v[j];for(int l=j;l<r;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}else{int k=inv[v[j]];for(int l=j;l<r;l++)a[j][l]=v[l]*k%P;n++;break;}}if(n==r)return r;}return n;
}
void sortedvec(int d,function<void(V)> f){V a{};function<void(int,int)> rec=[&](int i,int lo){if(i==r){f(a);return;}for(int k=lo;k<=d;k++){a[i]=k;rec(i+1,k);}};rec(0,-d);}
Mask valid(const V& a,int q){int sums[64]{};Mask m=0;for(int x=1;x<lim;x++){int j=__builtin_ctz(x);sums[x]=sums[x^(1<<j)]+a[j];if(sums[x]==0||sums[x]==q)m|=bit(x);}return m;}
int gcdv(V a,int q=0){for(int i=0;i<r;i++)q=gcd(q,a[i]);return q;}
vector<Mask> planes;
vector<Mask> makeplanes(){unordered_set<Mask> h;sortedvec(6,[&](V a){if(gcdv(a)!=1)return;Mask m=valid(a,0);if(rankmask(m)!=r-1)return;do{h.insert(valid(a,0));}while(next_permutation(a.begin(),a.end()));});vector<Mask> h2(h.begin(),h.end());sort(h2.begin(),h2.end(),[](Mask a,Mask b){if(size(a)!=size(b))return size(a)>size(b);return a<b;});return h2;}
unordered_map<Mask,bool> memo;
bool cover(Mask s){if(size(s)<=10)return true;if(auto it=memo.find(s);it!=memo.end())return it->second;bool yes=false;for(Mask h:planes){Mask t=s&~h;if(size(t)<=5){yes=true;break;}if(size(t)>=32)continue;if(rankmask(t)<6){yes=true;break;}}memo.emplace(s,yes);return yes;}
struct Form{V a;int q;Mask m;};
vector<Form> ex,actual;
void classify(){long long all=0,large=0;sortedvec(D,[&](V a){Mask sums[169]{};int val[64]{};if(count(a.begin(),a.end(),0)>2)return;for(int x=1;x<lim;x++){int j=__builtin_ctz(x);val[x]=val[x^(1<<j)]+a[j];sums[val[x]+84]|=bit(x);}for(int q=1;q<=D;q++){if(gcdv(a,q)!=1)continue;all++;Mask m=sums[84]|sums[84+q];if(size(m)<14)continue;large++;if(!cover(m))ex.push_back({a,q,m});}});cout<<"primitive forms "<<all<<" large "<<large<<" cover memo "<<memo.size()<<" exceptions "<<ex.size()<<endl;}

vector<array<int,64>> permmap;
void init_perms(){array<int,6> p{0,1,2,3,4,5};do{array<int,64> f{};for(int x=0;x<64;x++)for(int i=0;i<6;i++)if(x>>i&1)f[x]|=1<<p[i];permmap.push_back(f);}while(next_permutation(p.begin(),p.end()));}
Mask canon(Mask s){Mask best=s;for(auto& f:permmap){Mask t=0,u=s;while(u){int x=__builtin_ctzll(u)+1;u&=u-1;t|=bit(f[x]);}best=min(best,t);}return best;}
// Check the projected capacity condition, with fourteen nonzero distinct
// points and one extra occurrence of a point in X union {0}.
struct Count{uint64_t all=0,base=0,valid=0;};
Count check(Mask s){
 vector<int> xs;for(Mask u=s;u;u&=u-1)xs.push_back(__builtin_ctzll(u));
 int k=xs.size();vector<Mask> hh;for(Mask h:planes){Mask t=h&s;if(size(t)>=8)hh.push_back(t);}
 sort(hh.begin(),hh.end(),[](Mask x,Mask y){if(size(x)!=size(y))return size(x)>size(y);return x<y;});hh.erase(unique(hh.begin(),hh.end()),hh.end());
 vector<Mask> maximal;for(Mask h:hh){bool dominated=false;for(Mask g:maximal)if((h&g)==h){dominated=true;break;}if(!dominated)maximal.push_back(h);}
 vector<Mask> compressed;for(Mask h:maximal){Mask z=0;for(int j=0;j<k;j++)if(h>>xs[j]&1)z|=Mask(1)<<j;compressed.push_back(z);}
 Count c;
 Mask x=(Mask(1)<<14)-1, lim=Mask(1)<<k;
 while(x<lim){c.all++;bool ok=true;Mask saturated=0;for(Mask h:compressed){Mask t=h&x;int p=size(t);if(p>8){ok=false;break;}if(p==8)saturated|=t;}
  if(ok){c.base++;if(saturated!=x){c.valid++;cout<<"COUNTEREXAMPLE candidate capacity mask "<<hex<<s<<" local selected "<<x<<" unsaturated "<<(x&~saturated)<<dec<<endl;}}
  // Gosper's hack: next integer of the same population count.
  Mask low=x&(-x),next=x+low;x=next|(((x^next)>>2)/low);
 }
 return c;
}
int main(){for(int a=1;a<P;a++)for(int b=1;b<P;b++)if(a*b%P==1)inv[a]=b;planes=makeplanes();assert(planes.size()==28875);cout<<"planes "<<planes.size()<<endl;classify();assert(ex.size()==39);for(auto f:ex){do{actual.push_back({f.a,f.q,valid(f.a,f.q)});}while(next_permutation(f.a.begin(),f.a.end()));}assert(actual.size()==1876);cout<<"actual "<<actual.size()<<endl;long long sizepass=0,hard=0,triple=0,triplelarge=0;unordered_set<Mask> hardm;for(auto f:ex)for(auto g:actual){if(f.a==g.a&&f.q==g.q)continue;Mask s=f.m&g.m;if(size(s)<14)continue;sizepass++;if(cover(s))continue;hard++;hardm.insert(s);
 for(auto h:actual){if((h.a==f.a&&h.q==f.q)||(h.a==g.a&&h.q==g.q))continue;triple++;Mask t=s&h.m;if(size(t)>=14)triplelarge++;if(size(t)>=14&&!cover(t)){cerr<<"unexpected 9-column context"<<endl;return 3;}}}assert(sizepass==20975&&hard==835&&hardm.size()==816);cout<<"sizepass "<<sizepass<<" hard "<<hard<<" distinct hardm "<<hardm.size()<<endl;cout<<"third forms "<<triple<<" size >=14 "<<triplelarge<<" noncoverable 0"<<endl;
 init_perms();set<Mask> classes;for(auto s:hardm)classes.insert(canon(s));assert(classes.size()==103);map<int,int> sizes;for(auto s:classes)sizes[size(s)]++;assert(sizes[23]==89&&sizes[27]==14&&sizes.size()==2);cout<<"classes "<<classes.size()<<" 23: "<<sizes[23]<<" 27: "<<sizes[27]<<endl;
 Count total;int done=0;for(auto s:classes){auto c=check(s);total.all+=c.all;total.base+=c.base;total.valid+=c.valid;if(++done%10==0)cout<<"checked "<<done<<" all "<<total.all<<" base "<<total.base<<" valid "<<total.valid<<endl;}
 cout<<"TOTAL "<<total.all<<" base "<<total.base<<" valid "<<total.valid<<endl;assert(total.all==353546110&&total.base==288&&total.valid==0);cout<<"PASS rank-six pair projected capacity exclusion"<<endl;
}
