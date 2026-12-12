#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using ll=long long; using P=pair<ll,ll>;using S=vector<P>;
const P Z={0,0};const int R=16, CUT=256; const vector<int> primes=[](){vector<int>v;for(int p=CUT+1;p<=100000;p++){bool b=true;for(int d=2;d*d<=p;d++)if(p%d==0){b=false;break;}if(b)v.push_back(p);}return v;}();
P add(P a,P b){return {a.first+b.first,a.second+b.second};} P sub(P a,P b){return {a.first-b.first,a.second-b.second};}P mul(P a,ll c){return {a.first*c,a.second*c};}ll cross(P a,P b){return a.first*b.second-a.second*b.first;}P signnorm(P a){return a<Z?mul(a,-1):a;}
vector<P> dif(const S&a){vector<P> d;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)d.push_back(signnorm(sub(a[i],a[j])));sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d;}
S canon1(S a){sort(a.begin(),a.end());ll z=a[0].first,g=0;for(auto& x:a){assert(!x.second);x.first-=z;g=gcd(g,x.first);}assert(g);for(auto&x:a)x.first/=g;S b=a;ll span=a.back().first;for(auto& x:b)x.first=span-x.first;reverse(b.begin(),b.end());return min(a,b);}
S canon2(S a){auto d=dif(a);ll g=0;for(auto x:d)for(auto y:d)g=gcd(g,abs(cross(x,y)));assert(g>0);S best;for(auto x:d)for(auto yy:d)for(int sx:{1,-1})for(int sy:{1,-1}){x=mul(x,sx);auto y=mul(yy,sy);ll k=cross(x,y);if(abs(k)!=g){x=mul(x,sx);continue;}S b;ll xmin=1e9,ymin=1e9;for(auto z:a){ll u=cross(z,y),v=cross(x,z);assert(u%k==0&&v%k==0);u/=k;v/=k;xmin=min(xmin,u);ymin=min(ymin,v);b.push_back({u,v});}for(auto&z:b){z.first-=xmin;z.second-=ymin;}sort(b.begin(),b.end());if(best.empty()||b<best)best=b;x=mul(x,sx);}assert(!best.empty());return best;}
int mod(ll a,int p){a%=p;return a<0?a+p:a;}int inv(int a,int p){ll x=1,b=a,e=p-2;while(e){if(e&1)x=x*b%p;b=b*b%p;e>>=1;}return x;}
vector<int> canonmod(vector<int>a,int p){sort(a.begin(),a.end());vector<int> best;for(int x:a)for(int y:a)if(x!=y){int t=inv(mod(y-x,p),p);vector<int>b;for(int z:a)b.push_back(mod((ll)(z-x)*t,p));sort(b.begin(),b.end());if(best.empty()||b<best)best=b;}return best;}
int diffmod(const vector<int>&a,int p){vector<int>d;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++){int z=abs(a[i]-a[j]);d.push_back(min(z,p-z));}sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d.size();}
set<S> out1,out2;map<int,set<vector<int>>> outex;long long calls1,calls2,projcalls,exchecks,gen1,gen2,raw1,raw2;
void checkmod(const S&a,int p){exchecks++;vector<int>b;for(auto x:a)b.push_back(mod(x.first,p));sort(b.begin(),b.end());if(adjacent_find(b.begin(),b.end())!=b.end()||diffmod(b,p)>R)return;outex[p].insert(canonmod(b,p));}
void handle1(S a){calls1++;sort(a.begin(),a.end());if(adjacent_find(a.begin(),a.end())!=a.end())return;ll g=0;for(auto x:a)g=gcd(g,x.first-a[0].first);assert(g); // p|g cannot realize distinct points
 a=canon1(a);auto d=dif(a);if((int)d.size()<=R){gen1++;out1.insert(a);return;}
 // Among any 17 unsigned nonzero differences some two coincide up to sign in F_p.
 assert((int)d.size()>=17);set<int> cand;for(int i=0;i<17;i++)for(int j=0;j<i;j++)for(ll q:{d[i].first-d[j].first,d[i].first+d[j].first}){q=abs(q);assert(q&&q<=100000);if(q<=CUT)continue;for(int p:primes){if(p>q)break;if(q%p==0)cand.insert(p);}}for(int p:cand)checkmod(a,p);
}
void handle2(S a){calls2++;sort(a.begin(),a.end());assert(adjacent_find(a.begin(),a.end())==a.end());auto d=dif(a);if((int)d.size()<=R){gen2++;out2.insert(canon2(a));return;}
 set<P> dirs;for(int i=0;i<17;i++)for(int j=0;j<i;j++)for(P v:{sub(d[i],d[j]),add(d[i],d[j])}){assert(v!=Z);ll g=gcd(abs(v.first),abs(v.second));assert(g<=CUT);v=signnorm({v.first/g,v.second/g});dirs.insert(v);}for(auto v:dirs){S b;for(auto x:a)b.push_back({cross(x,v),0});projcalls++;handle1(b);}
}
void extendmodel(const S&a,int dim){set<P> cand,old;for(auto x:a)old.insert(mul(x,2));for(auto x:a)for(auto y:a){cand.insert(add(x,y));for(auto z:a)cand.insert(mul(add(x,sub(y,z)),2));}S b(old.begin(),old.end());for(auto x:cand){if(old.count(x))continue;b.push_back(x);if(dim==1){raw1++;handle1(b);}else{raw2++;handle2(b);}b.pop_back();}}
void extendex(int p,const vector<int>&a){set<int>cand,old(a.begin(),a.end());for(int x:a)for(int y:a){cand.insert(mod((ll)(x+y)*((p+1)/2),p));for(int z:a)cand.insert(mod(x+y-z,p));}for(int x:cand)if(!old.count(x)){auto b=a;b.push_back(x);sort(b.begin(),b.end());if(diffmod(b,p)<=R)outex[p].insert(canonmod(b,p));}}
int main(int argc,char**argv){ifstream f(argv[1]);int n=atoi(argv[2]),dim;S a(n);int c1=0,c2=0,ce=0;while(f>>dim){if(dim==0){int p;f>>p;vector<int>b(n);for(int&x:b)f>>x;extendex(p,b);ce++;continue;}for(auto&x:a)f>>x.first>>x.second;if(dim==1)c1++;else c2++;extendmodel(a,dim);if((c1+c2)%2000==0)cerr<<"inputs "<<c1<<" "<<c2<<" outputs "<<out1.size()<<" "<<out2.size()<<'\n';}
 ofstream o(argv[3]);for(auto& a:out1){o<<1;for(auto x:a)o<<' '<<x.first<<' '<<x.second;o<<'\n';}for(auto&a:out2){o<<2;for(auto x:a)o<<' '<<x.first<<' '<<x.second;o<<'\n';}int ex=0;for(auto&[p,bs]:outex)for(auto&b:bs){ex++;o<<0<<' '<<p;for(auto x:b)o<<' '<<x;o<<'\n';}cerr<<"input "<<c1<<" "<<c2<<" "<<ce<<" raw "<<raw1<<" "<<raw2<<" projections "<<projcalls<<" calls "<<calls1<<" "<<calls2<<" generic accepts "<<gen1<<" "<<gen2<<" exception checks "<<exchecks<<" final "<<out1.size()<<" "<<out2.size()<<" "<<ex<<'\n';for(auto&[p,bs]:outex)cerr<<"exception "<<p<<" "<<bs.size()<<'\n';}
