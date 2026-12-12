#include "model.hpp"
long long calls[4],raw[4],projs[4],accepted[4],exchecks=0,exhits=0;
set<S> out[4],seen[4];map<int,set<vector<int>>> outex;int k;
ll egcd(ll a,ll b,ll&x,ll&y){if(!b){x=a>=0?1:-1;y=0;return abs(a);}ll u,v;ll g=egcd(b,a%b,u,v);x=v;y=u-(a/b)*v;return g;}
// Integer unimodular change of coordinates sends the primitive relation to e_0.
S quotient(S a,P v,int dim){int j=0;while(!v[j])j++;if(j){swap(v[0],v[j]);for(P& x:a)swap(x[0],x[j]);}
 for(int i=1;i<dim;i++){ll x,y,g=egcd(v[0],v[i],x,y);assert(g);ll u=-v[i]/g,w=v[0]/g;assert(x*w-y*u==1);for(P& z:a){ll p=z[0],q=z[i];z[0]=x*p+y*q;z[i]=u*p+w*q;}v[0]=g;v[i]=0;}
 assert(abs(v[0])==1);for(P& x:a){for(int i=0;i<dim-1;i++)x[i]=x[i+1];x[dim-1]=0;}return a;}
void checkmod(const S&a,int p,int oldr){exchecks++;vector<int>b;for(P x:a)b.push_back(mod(x[0],p));vector<int> old(b.begin(),b.begin()+k);sort(old.begin(),old.end());if(adjacent_find(old.begin(),old.end())!=old.end()||diffmod(old,p)!=oldr)return;sort(b.begin(),b.end());if(adjacent_find(b.begin(),b.end())!=b.end()||diffmod(b,p)>R)return;exhits++;outex[p].insert(canonmod(b,p));}
set<int> bigfactors(ll v){v=abs(v);assert(v);set<int>s;for(ll d=2;d*d<=v;d++)if(v%d==0){if(d>CUT)s.insert(d);while(v%d==0)v/=d;}if(v>CUT){assert(v<=1000000);s.insert(v);}return s;}
void accept(S a,int dim){accepted[dim]++;sort(a.begin(),a.end());P z=a[0];for(P& x:a)x=sub(x,z);ll g=0;for(P x:a)g=gcd(g,gcdp(x));assert(g);for(P& x:a)for(ll& y:x)y/=g;if(seen[dim].insert(a).second)out[dim].insert(canon(a,dim));}
void handle(S a,int dim,int oldr){calls[dim]++;S sorted=a;sort(sorted.begin(),sorted.end());if(adjacent_find(sorted.begin(),sorted.end())!=sorted.end())return;
 S old(a.begin(),a.begin()+k);auto od=dif(old);if((int)od.size()!=oldr)return; // protected exact pattern
 auto d=dif(a);int r=d.size();if(r<=R)accept(a,dim);
 // At dimension one, any additional signed collision forces p to divide
 // one of the nonzero integer differences below. If admissible, also collect
 // exact patterns at all exceptional primes (even when generic is accepted).
 vector<P> nd;for(P x:old)nd.push_back(signnorm(sub(a.back(),x)));sort(nd.begin(),nd.end());nd.erase(unique(nd.begin(),nd.end()),nd.end());
 vector<P> un;for(P v:nd)if(!binary_search(od.begin(),od.end(),v))un.push_back(v);
 if(un.empty())return;
 set<P> dirs;set<int> primes;
 auto rel=[&](P v){if(v==Z)return;ll g=gcdp(v);assert(g);if(dim==1){auto z=bigfactors(g);primes.insert(z.begin(),z.end());return;}assert(smooth(g));for(ll& x:v)x/=g;dirs.insert(signnorm(v));};
 if(r>R){
  // If more than R-oldr new classes remain, select the first R-oldr+1.
  // In an admissible projection either one hits an old class, or two of
  // these coincide. This is exhaustive while preserving the old pattern.
  int t=R-oldr+1;assert(t>=1&&t<=(int)un.size());for(int i=0;i<t;i++){for(P v:od){rel(sub(un[i],v));rel(add(un[i],v));}for(int j=0;j<i;j++){rel(sub(un[i],un[j]));rel(add(un[i],un[j]));}}
 }else{
  // Generic pattern already admissible. Also collect every possible
  // extra equality involving the new point so next extension has exact
  // protected old pattern. Old-old identifications cannot occur.
  for(int i=0;i<(int)un.size();i++){for(P v:od){rel(sub(un[i],v));rel(add(un[i],v));}for(int j=0;j<i;j++){rel(sub(un[i],un[j]));rel(add(un[i],un[j]));}}
 }
 if(dim==1){for(int p:primes)checkmod(a,p,oldr);return;}
 for(P v:dirs){projs[dim]++;handle(quotient(a,v,dim),dim-1,oldr);}
}
void extendmodel(S a,int dim){auto d=dif(a);int oldr=d.size();assert(oldr<=R);set<P> cand,old;for(P x:a)old.insert(mul(x,2));for(P x:a)for(P y:a){cand.insert(add(x,y));for(P z:a)cand.insert(mul(add(x,sub(y,z)),2));}S b(old.begin(),old.end());for(P x:cand){if(old.count(x))continue;b.push_back(x);raw[dim]++;handle(b,dim,oldr);b.pop_back();}
 if(oldr+k<=R){assert(dim<3);P x=Z;x[dim]=1;b.push_back(x);raw[dim+1]++;handle(b,dim+1,oldr);b.pop_back();}}
void extendex(int p,const vector<int>&a){set<int>cand,old(a.begin(),a.end());for(int x:a)for(int y:a){cand.insert(mod((ll)(x+y)*((p+1)/2),p));for(int z:a)cand.insert(mod(x+y-z,p));}if(diffmod(a,p)+k<=R)for(int x=0;x<p;x++)cand.insert(x);for(int x:cand)if(!old.count(x)){auto b=a;b.push_back(x);sort(b.begin(),b.end());if(diffmod(b,p)<=R)outex[p].insert(canonmod(b,p));}}
int main(int argc,char**argv){ifstream f(argv[1]);k=atoi(argv[2]);int dim;S a(k);int c[4]={};while(f>>dim){c[dim]++;if(dim==0){int p;f>>p;vector<int>b(k);for(int&x:b)f>>x;extendex(p,b);continue;}for(P& x:a)for(ll& y:x)f>>y;extendmodel(a,dim);if((c[1]+c[2]+c[3])%5000==0)cerr<<"inputs "<<c[1]<<' '<<c[2]<<' '<<c[3]<<" outputs "<<out[1].size()<<' '<<out[2].size()<<' '<<out[3].size()<<'\n';}
 ofstream o(argv[3]);for(int i=1;i<=3;i++)for(S a:out[i]){o<<i;for(P x:a)for(ll v:x)o<<' '<<v;o<<'\n';}int ex=0;for(auto&[p,bs]:outex)for(auto&b:bs){ex++;o<<0<<' '<<p;for(int x:b)o<<' '<<x;o<<'\n';}for(int i=1;i<=3;i++)cerr<<"dim "<<i<<" input "<<c[i]<<" raw "<<raw[i]<<" calls "<<calls[i]<<" projections "<<projs[i]<<" accepts "<<accepted[i]<<" distinct "<<out[i].size()<<'\n';cerr<<"exceptions checks "<<exchecks<<" hits "<<exhits<<" final "<<ex<<'\n';for(auto&[p,bs]:outex)cerr<<"exception "<<p<<' '<<bs.size()<<'\n';}
