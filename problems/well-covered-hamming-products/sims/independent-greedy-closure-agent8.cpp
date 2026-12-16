// Independent exact finite closure for Ma--Vu--Zhang Conjecture 5.6.
// g++ -std=c++17 -O3 hamming-review.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using V=vector<int>;
const int N=4000000;
vector<bool> isp(N+1,true);
V primes,pp;
map<int,int> base;
bool fits(long long x,int e,int D){assert(e>=0);return e>=40||x<=1+(1LL<<e)*D;}
int power(int p,int n){int z=p;while(z<n)z*=p;return z;}
void prepare(){isp[0]=isp[1]=false;for(int i=2;i<=N/i;++i)if(isp[i])for(int j=i*i;j<=N;j+=i)isp[j]=false;for(int i=2;i<=N;++i)if(isp[i])primes.push_back(i);int cnt=0,old=37;assert(isp[37]);bool straddle=false;for(int p:primes)if(p>37){assert(20LL*p<=23LL*old);++cnt;if(p>3800000){straddle=true;break;}old=p;}assert(straddle);cout<<"prime pairs through 3.8e6: "<<cnt<<endl;for(int p:primes){if(p>221)break;for(int q=p;q<=221;q*=p){base[q]=p;pp.push_back(q);if(q>221/p)break;}}sort(pp.begin(),pp.end());}
bool sys(const V& a,int D){int A=a.back(),g=int(a.size())-1;for(int q:pp){if(q>A)break;if(q<a[g-1])continue;int p=base[q];for(int B=power(p,max(q,g));B<=D+1;B*=p){bool good=true;for(int i=0;i<g;++i)if(!fits(1LL*B*a[i],B-g+i,D)){good=false;break;}if(good)return true;}}return false;}
V pack(const V& a){V b;int A=a.back();for(int i=0;i+1<int(a.size());){int v=a[i],prod=1;while(i+1<int(a.size())&&a[i]==v){if(prod>A/v){b.push_back(prod);prod=1;}prod*=v;++i;}if(prod>1)b.push_back(prod);}sort(b.begin(),b.end());b.push_back(A);return b;}
bool sys_binary_partitions(const V&a,int D){int A=a.back(),binary=count(a.begin(),a.end()-1,2),mx=0;V g(a.begin()+binary,a.end()-1);while((1<<(mx+1))<=A)++mx;function<bool(int,int)> rec=[&](int left,int k){if(left==0){V b=g;sort(b.begin(),b.end());b.push_back(A);return sys(b,D);}if(k==0)return false;int orig=g.size();for(int c=0;c*k<=left;++c){if(rec(left-c*k,k-1)){g.resize(orig);return true;}g.push_back(1<<k);}g.resize(orig);return false;};return rec(binary,mx);}
bool quotient(const V&a,int D){int m=a.size();for(int l:primes){if(l>D/2)break;if(l<max(m,a.back()))continue;bool good=true;for(int i=0;i<m;++i){int j=l-m+i+1;if(!fits(1LL*(j+1)*l*a[i],j-1,D)){good=false;break;}}if(good)return true;}return false;}
bool larger(int A,int m,int D,int M){for(int C:pp){if(C<A)continue;if(C>2*D)break;int B=power(base[C],max(C,m));if(B<=2*D&&M*min(D+1,B)>C*B)return true;}return false;}
bool syndrome(const V&a,int D){int A=a.back(),m=a.size();for(int M:pp){if(M<A)continue;if(M>2*D)break;int p=base[M],E=power(p,max(M,m));if(E>2*D)continue;int countp=count_if(a.begin(),a.end(),[&](int x){return x%p==0;});if(countp<(M-1)/(p-1))continue;if(E>D+1&&M<p*A)continue;if(larger(A,m,D,M))return true;}return false;}
struct Constraint{int k;array<int,3> i,d;};
bool moment(const V&a,int D){int m=a.size(),A=a.back();vector<Constraint> cs;for(int i=0;i<m;++i)for(int j=i+1;j<m;++j){for(int x=1;x<a[i];++x){int y=A-x;if(y>0&&y<a[j])cs.push_back({2,{i,j,0},{x,y,0}});}for(int k=j+1;k<m;++k)for(int x=1;x<a[i];++x)for(int y=1;y<a[j];++y){int z=2*A-x-y;if(z>0&&z<a[k])cs.push_back({3,{i,j,k},{x,y,z}});}}
vector<vector<Constraint>> by(m);for(auto c:cs)by[c.i[0]].push_back(c);
for(int l:primes){if(l>D)break;if(l<=A||l<m)continue;bool palette=true;for(int i=0;i<m;++i){int j=l-m+i+1;if(!fits(1LL*(j+1)*l*a[i],j,D)){palette=false;break;}}if(!palette)continue;V u(m,-1);auto search=[&](int){
for(int step=1;step<l;++step)for(int shift=0;shift<l;++shift){
fill(u.begin(),u.end(),-1);vector<bool> used(l);bool all=true;
for(int i=m-1;i>=0;--i){bool found=false;for(int z=0;z<l;++z){int v=(shift+step*z)%l;if(used[v])continue;u[i]=v;bool ok=true;for(auto c:by[i]){int s=0;for(int j=0;j<c.k;++j)s+=u[c.i[j]]*c.d[j];if(s%l==0){ok=false;break;}}if(ok){used[v]=true;found=true;break;}}if(!found){all=false;break;}}
if(all)return true;}
return false;};if(search(m-1)){set<int> distinct(u.begin(),u.end());assert(int(distinct.size())==m&&*distinct.begin()>=0&&*distinct.rbegin()<l);for(auto c:cs){int s=0;for(int j=0;j<c.k;++j)s+=u[c.i[j]]*c.d[j];assert(s%l!=0);}return true;}}
return false;}
bool explicit_ternary(const V&a,int D){vector<V> tags;if(a==V{2,2,2,3,3})tags={{4,5,3,0,1,2,3,0,1,2,3,4,2,4,5,3,0,1,1,2,0,4,5,6},{3,4,6,1,3,0,0,1,2,2,4,3,2,5,1,0,2,4,4,3,5,5,0,1}};else if(a==V{2,2,2,2,3})tags={{0,3,1,0,4,1,2,3,5,2,3,1,0,4,5,0},{3,1,2,0,0,3,4,2,4,2,3,1,1,4,0,3}};else return false;vector<V> words;V v;function<void(int)> rec=[&](int i){if(i==int(a.size())-1){V w=v;w.push_back((3-accumulate(v.begin(),v.end(),0)%3)%3);words.push_back(w);return;}for(int x=0;x<a[i];++x){v.push_back(x);rec(i+1);v.pop_back();}};rec(0);assert(words.size()<=size_t(1+4*D));for(int k=0;k<2;++k){assert(words.size()==tags[k].size());for(size_t i=0;i<words.size();++i){assert(0<=tags[k][i]&&tags[k][i]<1+(1<<k)*D);words[i].push_back(tags[k][i]);}for(size_t i=0;i<words.size();++i)for(size_t j=0;j<i;++j){int dist=0;for(size_t h=0;h<words[i].size();++h)dist+=words[i][h]!=words[j][h];assert(dist>=k+3);}}return true;}
bool universal(int A,int D){int S=D-A+1,n=(A>=16?(D-A+11)/4:(D-A+7)/3);for(int l:primes){if(l>D)break;if(l>=max(A,n)&&2*l<=D&&fits(1LL*(l-n+2)*l*A,l-n,D))return true;if(2*S<3*A&&l>max({A,3*S/2,S})&&l>=S+1&&fits(1LL*(l-S+1)*l*A,l-S,D))return true;}return false;}
string certify(const V&a,int D){V g=pack(a);if(sys(a,D)||sys(g,D))return "direct field";if(quotient(a,D)||quotient(g,D))return "quotient";if(syndrome(a,D))return "syndrome";if(moment(a,D)||moment(g,D))return "moment";if(a.back()==3&&explicit_ternary(a,D))return "explicit ternary";return "FAIL";}
long long run(int A,int Dlo,int Dhi){map<string,long long> totals;long long all=0;V a;function<void(int,int,int,int)> gen=[&](int v,int degree,int ev,int tri){if(v>A){if(a.size()<3||degree<Dlo||degree>Dhi||a.back()!=A)return;++all;string z=certify(a,degree);if(z=="FAIL"){cerr<<"FAIL A="<<A<<" D="<<degree<<" a=";for(int x:a)cerr<<x<<",";cerr<<endl;abort();}++totals[z];return;}int low=v==A?1:0;int hi=(Dhi-degree)/(v-1);if(A==3){if(v==2)hi=min(hi,6);else hi=min(hi,3);}if(A>=5&&A<=7){if(v%2==0)hi=min(hi,14-ev);if(v%3==0)hi=min(hi,12-tri);}for(int k=low;k<=hi;++k){a.insert(a.end(),k,v);gen(v+1,degree+k*(v-1),ev+(v%2==0?k:0),tri+(v%3==0?k:0));a.resize(a.size()-k);}};gen(2,0,0,0);cout<<"A="<<A<<" D="<<Dlo<<".."<<Dhi<<" residual="<<all;for(auto [k,v]:totals)cout<<" "<<k<<"="<<v;cout<<endl;return all;}
int main(){prepare();assert(run(3,5,12)==17);assert(run(5,9,110)==30356);assert(run(6,11,110)==89502);assert(run(7,13,110)==720471);long long residual=run(8,15,29);int pairs=0;for(int A=16;A<=36;++A)for(int D=2*A-1;D<=110;++D){assert(universal(A,D));++pairs;}assert(pairs==1260);cout<<"universal medium pairs "<<pairs<<endl;for(int A=9;A<=15;++A)for(int D=2*A-1;D<=92;++D)if(!universal(A,D))residual+=run(A,D,D);assert(residual==19759);cout<<"All independently constructed certificates pass.\n";}
