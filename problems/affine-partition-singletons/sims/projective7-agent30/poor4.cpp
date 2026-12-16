#include <bits/stdc++.h>
using namespace std;using U=uint64_t;constexpr int q=17,N=18,INF=17,P=289;
int m(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(m(x*y)==1)return y;abort();}
vector<array<int,N>> pg;
U bit[N];int slope[P][P],inter[N][P];
int transform(int mask,const array<int,N>&p){int s=0;for(int a=0;a<N;a++)if(mask>>a&1)s|=1<<p[a];return s;}
U trcode(U code,const array<int,N>&p){U s=0;for(int a=0;a<N;a++)s|=((code>>(3*a))&7)<<(3*p[a]);return s;}
int support(U c){int s=0;for(int a=0;a<N;a++)if((c>>(3*a))&7)s|=1<<a;return s;}
struct Hasher{size_t operator()(U x)const {x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}};
using H=unordered_set<U,Hasher>;
vector<int> K;int KM;H pref[9],kpref[10];U kcode[4],bcode[9];int pts[9];long long visited[10],done=0;
void subs(U a,U b,int n,H *s,int at){if(!a){s[n].insert(b);return;}while(((a>>(3*at))&7)==0)at++;int c=(a>>(3*at))&7;a-=c*bit[at];for(int i=0;i<=c;i++)subs(a,b+i*bit[at],n+i,s,at+1);}
void dfs(int n,int start){visited[n]++;if(n==9){done++;cout<<KM;for(int a:pts)cout<<' '<<a;cout<<'\n';return;}
for(int p=start;p<P;p++){U code=0;bool ok=1;
for(int j=0;j<n;j++){int d=slope[p][pts[j]];U ncode=bcode[j]+bit[d];if(!pref[n].count(ncode)){ok=0;break;}code+=bit[d];}
if(!ok||!pref[n].count(code))continue;
for(int i=0;i<4;i++){int t=inter[K[i]][p];U c=kcode[i]+bit[t];if(!kpref[n+1].count(c)){ok=0;break;}}
if(!ok)continue;
for(int j=0;j<n;j++)bcode[j]+=bit[slope[p][pts[j]]];bcode[n]=code;for(int i=0;i<4;i++)kcode[i]+=bit[inter[K[i]][p]];pts[n]=p;dfs(n+1,p+1);for(int j=0;j<n;j++)bcode[j]-=bit[slope[p][pts[j]]];for(int i=0;i<4;i++)kcode[i]-=bit[inter[K[i]][p]];}
}
int main(int argc,char**argv){for(int a=0;a<N;a++)bit[a]=1ull<<(3*a);for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(a!=b){int dx=m(a/17-b/17),dy=m(a%17-b%17);slope[a][b]=dx?m(dy*inv(dx)):INF;}for(int d=0;d<N;d++)for(int a=0;a<P;a++)inter[d][a]=d==INF?a/17:m(a%17-d*(a/17));
for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,N>P;for(int x=0;x<N;x++){int u=x==INF?a:m(a*x+b),v=x==INF?c:m(c*x+d);P[x]=v?m(u*inv(v)):INF;}pg.push_back(P);}cerr<<pg.size()<<" PGL\n";
H all,seenCodes;ifstream in(argv[1]);int c,x;string es;while(in>>c>>es){U u=0;for(int i=0;i<N;i++)u+=(es[i]-'0')*bit[i];for(int i=0;i<18-c;i++)in>>x;if(!seenCodes.insert(u).second)continue;for(auto&p:pg)all.insert(trcode(u,p));}cerr<<all.size()<<" full patterns from "<<seenCodes.size()<<" root orbits\n";
for(U u:all)if(((u>>(3*INF))&7)==3){U f=u-3*bit[INF];subs(f,0,0,kpref,0);}cerr<<"K-point full patterns "<<kpref[9].size()<<'\n';
vector<int> reps;vector<char> seen(1<<N);for(int s=0;s<(1<<N);s++)if(__builtin_popcount((unsigned)s)==4&&(s>>INF&1)&&!seen[s]){reps.push_back(s);for(auto&p:pg)seen[transform(s,p)]=1;}cerr<<reps.size()<<" K orbits\n";
int orbit=argc>2?atoi(argv[2]):-1;for(int ri=0;ri<(int)reps.size();ri++){if(orbit>=0&&orbit!=ri)continue;KM=reps[ri];K.clear();U base=0;for(int a=0;a<N;a++)if(KM>>a&1){K.push_back(a);base+=bit[a];}for(auto&s:pref)s.clear();for(U u:all)if((support(u)&KM)==KM)subs(u-base,0,0,pref,0);cerr<<"orbit "<<ri<<" K "<<KM<<" pref sizes";for(auto&s:pref)cerr<<' '<<s.size();cerr<<'\n';fill(visited,visited+10,0);done=0;fill(kcode,kcode+4,0);pts[0]=0;pts[1]=1;bcode[0]=bcode[1]=bit[INF];for(int i=0;i<4;i++)kcode[i]=bit[inter[K[i]][0]]+bit[inter[K[i]][1]];dfs(2,2);cerr<<"orbit "<<ri<<" visits";for(int i=2;i<=9;i++)cerr<<' '<<visited[i];cerr<<" done "<<done<<'\n';}
}
