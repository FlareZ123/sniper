#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}int bit(U x){return __builtin_ctzll(x);}bool singleton(U x){return x&&!(x&(x-1));}
struct G {int n;vector<U>a;U all;G(int n_):n(n_),a(n),all((1ULL<<n)-1){};U nb(U s)const{U r=0;while(s){int i=bit(s);s&=s-1;r|=a[i];}return r;}bool indep(U s)const{return !(nb(s)&s);}int alpha()const{int ans=0;for(U s=all;;s=(s-1)&all){if(pc(s)>ans&&indep(s))ans=pc(s);if(!s)break;}return ans;}bool bipartite()const{vector<int>c(n,-1);for(int i=0;i<n;i++)if(c[i]<0){c[i]=0;vector<int>q={i};for(int k=0;k<(int)q.size();k++){int x=q[k];for(U m=a[x];m;m&=m-1){int y=bit(m);if(c[y]<0)c[y]=1-c[x],q.push_back(y);else if(c[y]==c[x])return false;}}}return true;}bool trianglefree()const{for(int i=0;i<n;i++)for(U s=a[i];s;s&=s-1)if(a[i]&a[bit(s)])return false;return true;}int delta_max()const{int d=0;for(U s:a)d=max(d,pc(s));return d;}};
U core(const G&g,U R,U T){bool change=true;while(change){change=false;for(U q=R;q;q&=q-1){U h=g.a[bit(q)]&T;if(singleton(h)){T^=h;change=true;}}}return T;}
bool feasible(const G&g,U E,U D){U F=g.all&~(E|D),R=g.all&~(E|g.nb(E));for(U q=F;q;q&=q-1){U c=q&-q;if(!(core(g,R,D|c)&c))return false;}return true;}
bool hall(const G&g,U R,U D){for(U s=D;s;s=(s-1)&D)if(pc(g.nb(s)&R)<pc(s))return false;return true;}
struct Res{int zir=1000;U E=0,D=0;long long maximal=0;long long adjempty=0;};
Res solve(const G&g){Res ans;vector<int>p(g.n+1,1);for(int i=1;i<=g.n;i++)p[i]=3*p[i-1];vector<char>f(p[g.n]);for(int s=p[g.n]-1;s>=0;s--){int t=s;U E=0,D=0;for(int i=0;i<g.n;i++,t/=3){if(t%3==0)E|=1ULL<<i;else if(t%3==1)D|=1ULL<<i;}
 bool ext=false;for(U q=E|D;q;q&=q-1)if(f[s+p[bit(q)]]){ext=true;break;}if(ext){f[s]=1;continue;}if(!feasible(g,E,D))continue;f[s]=1;ans.maximal++;U R=g.all&~(E|g.nb(E)),J=E&g.nb(E);assert(hall(g,R,D));for(U q=J;q;q&=q-1){U e=q&-q;int count=0;for(U w=g.all&~E;w;w&=w-1)if((g.a[bit(w)]&E)==e)count++;assert(count>=2);}int sz=2*(g.n-pc(E))-pc(D);if(g.bipartite())assert(sz>=2*(g.n-g.alpha())+pc(J));if(J)ans.adjempty++;if(sz<ans.zir){ans.zir=sz;ans.E=E;ans.D=D;}}
 return ans;}
int main(){int n;long long total=0,maximal=0,adjempty=0,bip=0,tf=0,subcubic=0,tfneg=0,cubicneg=0;bool gotTf=false,gotCubic=false;while(cin>>n){G g(n);for(U&x:g.a)cin>>x;auto s=solve(g);int a=g.alpha(),target=2*(n-a);assert(s.zir<=target);total++;maximal+=s.maximal;adjempty+=s.adjempty;if(g.bipartite()){bip++;assert(s.zir==target);}if(g.trianglefree()){tf++;if(s.zir<target){tfneg++;if(!gotTf){cout<<"trianglefree counterexample n="<<n<<" alpha="<<a<<" zir="<<s.zir<<" E="<<s.E<<" D="<<s.D<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g.a[i]&(1ULL<<j))cout<<i<<"-"<<j<<",";cout<<"\n";gotTf=true;}}}if(g.delta_max()<=3){subcubic++;if(s.zir<target){cubicneg++;if(!gotCubic){cout<<"subcubic counterexample n="<<n<<" alpha="<<a<<" zir="<<s.zir<<" E="<<s.E<<" D="<<s.D<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g.a[i]&(1ULL<<j))cout<<i<<"-"<<j<<",";cout<<"\n";gotCubic=true;}}}}
 cout<<"PASS "<<total<<" bases "<<maximal<<" maximal states "<<adjempty<<" adjacent-empty states; bip="<<bip<<" trianglefree="<<tf<<" tfneg="<<tfneg<<" subcubic="<<subcubic<<" subcubicneg="<<cubicneg<<"\n";}
