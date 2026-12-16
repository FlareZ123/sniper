#define main orig_main
#include "projective7.cpp"
#undef main
using U64=uint64_t;
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 int c,A;map<int,vector<Graph>> cache;long long np=0;map<int,int> hist;while(cin>>c>>A){vector<int>E;Vec W{};W.fill(1);array<int,18> e{};for(int x=0;x<18;x++)if(A>>x&1){cin>>e[x];if(x!=17)for(int y=0;y<17;y++)W[y]=W[y]*ipow(md(y-x),e[x])%17;}else if(x<17)E.push_back(x);auto it=cache.find(A);if(it==cache.end()){vector<Graph> F;for(auto g:graphs(A,-1)){bool ok=true;for(int a=0;a<17&&ok;a++){int n[17]{};for(int x:E)if(++n[md(g.z[x]-a*x)]>6){ok=false;break;}}if(ok)F.push_back(g);}it=cache.emplace(A,move(F)).first;}
 vector<Vec> out;set<Vec> seen;for(auto&g:it->second){bool ok=true;for(int j=1;j<=4&&ok;j++)for(int k=0;k<=4-j&&ok;k++){int s=0;for(int x:E)s+=W[x]*ipow(x,k)*ipow(g.z[x],j);if(s%17)ok=false;}if(!ok)continue;Vec z{};int a=md((g.z[E[1]]-g.z[E[0]])*inv[md(E[1]-E[0])]),b=md(g.z[E[0]]-a*E[0]);int sc=0;for(int x:E){z[x]=md(g.z[x]-a*x-b);if(z[x]&&!sc)sc=inv[z[x]];}assert(sc);for(int x:E)z[x]=z[x]*sc%17;if(seen.insert(z).second)out.push_back(z);}
 assert(!out.empty());U64 key=0;for(int t=0;t<18;t++)key|=U64(e[t])<<(3*t);cout<<key<<" "<<A<<" "<<out.size();for(auto&z:out){cout<<" ";for(int x:E)cout<<char('a'+z[x]);}cout<<"\n";hist[out.size()]++;np+=out.size();}
 cerr<<"total profiles "<<np<<"\n";for(auto [k,v]:hist)cerr<<k<<" "<<v<<"\n";}
