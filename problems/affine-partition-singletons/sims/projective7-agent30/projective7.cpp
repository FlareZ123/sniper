#include <bits/stdc++.h>
using namespace std;
constexpr int q=17, INF=17;
int md(int x){x%=17;return x<0?x+17:x;}
int inv[17];
int ipow(int a,int n){int r=1;while(n-- >0)r=r*a%17;return r;}
int val(int a,int b,int x){return md(a*x+b);}
using Mask=uint32_t;
using Vec=array<int,17>;
struct Poly { array<int,6> c; vector<int> roots; Vec v; };
struct Graph {Vec z; int kind, a, b;};
vector<array<int,18>> pgl;
vector<Mask> orbits(int n){vector<Mask> reps; vector<bool> seen(1<<18);for(Mask m=0;m<(1<<18);++m)if(__builtin_popcount(m)==n&&!seen[m]){Mask r=UINT32_MAX;for(auto &p:pgl){Mask u=0;for(int i=0;i<18;i++)if(m>>i&1)u|=1u<<p[i];seen[u]=true;if(u>>INF&1)r=min(r,u);}if(r==UINT32_MAX)abort();reps.push_back(r);}sort(reps.begin(),reps.end());return reps;}
vector<Poly> polys(Mask A,int mark){vector<int> pool;for(int i=0;i<18;i++)if(A>>i&1||i==mark)pool.push_back(i);vector<Poly> P;vector<int> roots;auto rec=[&](auto &&self,int j,int left,bool hit)->void{if(left==0){if(mark>=0&&!hit)return;Poly p{};p.roots=roots;p.c[0]=1;int d=0;for(int t:roots)if(t!=INF){array<int,6> n{};for(int k=0;k<=d;k++){n[k]=md(n[k]-t*p.c[k]);n[k+1]=md(n[k+1]+p.c[k]);}p.c=n;d++;}for(int x=0;x<17;x++){int v=0;for(int k=5;k>=0;k--)v=md(v*x+p.c[k]);p.v[x]=v;}P.push_back(p);return;}for(int k=j;k<(int)pool.size();k++){roots.push_back(pool[k]);self(self,k,left-1,hit||pool[k]==mark);roots.pop_back();}};rec(rec,0,5,false);return P;}
bool affine(const Vec &z,const vector<int>&E){int x=E[0],y=E[1],a=md((z[x]-z[y])*inv[md(x-y)]),b=md(z[x]-a*x);for(int t:E)if(val(a,b,t)!=z[t])return false;return true;}
vector<Graph> graphs(Mask A,int mark){vector<int>E;for(int x=0;x<17;x++)if(!(A>>x&1)&&x!=mark)E.push_back(x);vector<Graph> G;set<Vec> seen;auto add=[&](Vec z,int kind,int a,int b){if(affine(z,E))return; if(seen.insert(z).second)G.push_back({z,kind,a,b});};Vec v{};for(int x:E)v[x]=x*x%17;add(v,0,-1,-1);for(int t=0;t<17;t++)if(A>>t&1||t==mark){v={};for(int x:E)v[x]=inv[md(x-t)];add(v,1,t,-1);}
 vector<array<int,3>> qs;qs.push_back({0,0,1});for(int t=0;t<17;t++)qs.push_back({1,md(-2*t),t*t%17});if(E.size()==10)for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)qs.push_back({3,md(-3*(a+b)),md(3*a*b)});
 for(auto c:qs){Vec z{};vector<int> nz;bool ok=true;for(int x:E){int w=md(c[0]*x*x+c[1]*x+c[2]);int s=0;while(s<17&&s*s%17!=w)s++;if(s==17){ok=false;break;}z[x]=s;if(s)nz.push_back(x);}if(!ok)continue;for(int m=0;m<(1<<(nz.size()-1));m++){Vec zz=z;for(int k=1;k<(int)nz.size();k++)if(m>>(k-1)&1)zz[nz[k]]=17-zz[nz[k]];add(zz,2,c[0],0);}}
 return G;}
string rootstr(const vector<int>&r){string s;for(int t:r)s+=char('a'+t);return s;}
int main(int argc,char **argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){if(!md(a*d-b*c))continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;array<int,18> p;for(int x=0;x<17;x++){int n=md(a*x+b),den=md(c*x+d);p[x]=den?md(n*inv[den]):17;}p[17]=c?md(a*inv[c]):17;pgl.push_back(p);}assert(pgl.size()==4896);auto reps=orbits(7);cerr<<"orbits "<<reps.size()<<"\n";
 long long totalG=0,totalP=0,totalTests=0,totalPairs=0,totalRoot=0;int idx=0;for(Mask A:reps){if(argc>1&&stoi(argv[1])!=idx){idx++;continue;}cerr<<"A "<<idx<<" "<<A<<"\n";Vec W{};for(int x=0;x<17;x++){W[x]=1;for(int t=0;t<17;t++)if(A>>t&1)W[x]=md(W[x]*(x-t));}for(int mark=-1;mark<17;mark++){if(mark>=0&&(A>>mark&1))continue;vector<int>E;for(int x=0;x<17;x++)if(!(A>>x&1)&&x!=mark)E.push_back(x);auto P=polys(A,mark);auto G=graphs(A,mark);totalG+=G.size();totalP+=P.size();vector<vector<int>> hits(P.size());
for(int gi=0;gi<(int)G.size();gi++){auto &g=G[gi];int M[4][6]{};for(int x:E){int t=md(W[x]*g.z[x]),xp=t;for(int e=0;e<=8;e++){for(int k=0;k<4;k++)if(e>=k&&e-k<=5)M[k][e-k]+=xp;xp=xp*x%17;}}for(int k=0;k<4;k++)for(int h=0;h<6;h++)M[k][h]%=17;
for(int pi=0;pi<(int)P.size();pi++){auto &p=P[pi];totalTests++;bool ok=true;for(int k=0;k<4;k++){int s=0;for(int h=0;h<6;h++)s+=M[k][h]*p.c[h];if(s%17){ok=false;break;}}if(!ok)continue;for(int j=2;j<=4&&ok;j++)for(int k=0;k<=4-j&&ok;k++){int s=0;for(int x:E)s+=md(W[x]*p.v[x])*ipow(g.z[x],j)*ipow(x,k);if(s%17)ok=false;}if(ok){hits[pi].push_back(gi);totalPairs++;}}
}
int n=0;for(int pi=0;pi<(int)P.size();pi++)if(!hits[pi].empty()){n++;cout<<idx<<" "<<A<<" "<<mark<<" "<<rootstr(P[pi].roots)<<" "<<hits[pi].size();for(int gi:hits[pi]){auto &g=G[gi];cout<<" ";for(int x:E)cout<<char('a'+g.z[x]);}cout<<"\n";}totalRoot+=n;cerr<<" mark "<<mark<<" G="<<G.size()<<" P="<<P.size()<<" roots="<<n<<"\n";
}idx++;}
cerr<<"TOTAL G="<<totalG<<" P="<<totalP<<" tests="<<totalTests<<" pairs="<<totalPairs<<" root="<<totalRoot<<"\n";
return 0;
}
