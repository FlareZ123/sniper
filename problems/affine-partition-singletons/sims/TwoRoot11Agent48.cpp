// Exact all-bad two-crossing-anchor geometry, with local conic split necessity.
#define main splitmain
#include "SplitFeas11Agent48.cpp"
#undef main
using U=uint32_t;
int inv[17]; U mask17=(1u<<17)-1;
int cnt(U m){return __builtin_popcount(m);}
vector<int> elems(U m){vector<int> r;while(m){int i=__builtin_ctz(m);m&=m-1;r.push_back(i);}return r;}
vector<U> sets[6],normsets[6];
map<Profile,bool> cache;
bool local(Profile f){int c=0,d=0,m=0;for(int i:f){c+=i!=0;d+=i;m=max(m,i);}if(c<3)return true;if(c>5)return false;if(d<=5||m>=6)return false;auto it=cache.find(f);if(it!=cache.end())return it->second;bool s=splitcheck(f);for(int a=1;a<17;a++)for(int b=0;b<17;b++){Profile v{};for(int t=0;t<17;t++)v[(a*t+b)%17]=f[t];cache[v]=s;}return s;}
int main(){for(int s=0;s<17;s++){pw[s][0]=1;for(int k=1;k<12;k++)pw[s][k]=pw[s][k-1]*s%17;}
for(int s=1;s<17;s++)for(int t=1;t<17;t++)if(s*t%17==1)inv[s]=t;
for(U x=1;x<=mask17;x++){int c=cnt(x);if(c<=5){sets[c].push_back(x);if((x&3)==3)normsets[c].push_back(x);}}
long long pairs=0,geom=0,ok=0;for(int m=3;m<=5;m++)for(int n=1;n<=m;n++){int h=10-m-n;if(h<0||h>4)continue;long long gm=0,sm=0;
for(U A:normsets[m]){auto av=elems(A);for(U B:sets[n]){pairs++;auto bv=elems(B);U eligible=0;
 for(int y=1;y<17;y++){U z=0;for(int t:av)z|=1u<<(t*y%17);for(int t:bv)z|=1u<<((1+t*y)%17);if(cnt(z)<=5)eligible|=1u<<y;}
 if(cnt(eligible)<h)continue;vector<U> pa,pb;bool possible=true;
 for(int t:av){U p=1;for(int u:bv)if(t!=u)p|=1u<<inv[(t-u+17)%17];if(cnt(p)>5){possible=false;break;}pa.push_back(p);}if(!possible)continue;
 for(int u:bv){U p=1;for(int t:av)if(t!=u)p|=1u<<inv[(t-u+17)%17];if(cnt(p)>5){possible=false;break;}pb.push_back(p);}if(!possible)continue;
 auto test=[&](U H){for(U p:pa)if(cnt(p|H)>5)return;for(U p:pb)if(cnt(p|H)>5)return;gm++;auto hv=elems(H);
 for(int t:av){Profile f{};f[0]=m;for(int u:bv)if(t!=u)f[inv[(t-u+17)%17]]++;for(int y:hv)f[y]++;if(!local(f))return;}
 for(int u:bv){Profile f{};f[0]=n;for(int t:av)if(t!=u)f[inv[(t-u+17)%17]]++;for(int y:hv)f[y]++;if(!local(f))return;}
 for(int y:hv){Profile f{};for(int t:av)f[t*y%17]++;for(int t:bv)f[(1+t*y)%17]++;if(!local(f))return;}
 sm++;if(sm<6){cout<<"SURVIVE m "<<m<<" n "<<n<<" h "<<h<<" A "<<A<<" B "<<B<<" H "<<H<<endl;}
 };
 if(!h)test(0);else {auto walk=[&](auto&& self,U H,U avail,int left)->void{if(!left){test(H);return;}while(cnt(avail)>=left){U bit=avail&-avail;avail^=bit;self(self,H|bit,avail,left-1);}};walk(walk,0,eligible,h);}
 }}geom+=gm;ok+=sm;cout<<"m "<<m<<" n "<<n<<" h "<<h<<" geometry "<<gm<<" survived "<<sm<<" cache "<<cache.size()<<endl;}
cout<<"pairs "<<pairs<<" geometry "<<geom<<" survived "<<ok<<endl;
assert(pairs==4623235&&geom==2955&&ok==0);
}
