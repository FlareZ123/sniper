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
vector<int> K;int KM;H pref[8],kpref[9];U kcode[5],bcode[8];int pts[8];long long visited[9],done=0;int Kused[5];
void subs(U a,U b,int n,H *s,int at){if(!a){s[n].insert(b);return;}while(((a>>(3*at))&7)==0)at++;int c=(a>>(3*at))&7;a-=c*bit[at];for(int i=0;i<=c;i++)subs(a,b+i*bit[at],n+i,s,at+1);}
// enumerate all B point codes with <=6 distinct rays; K guaranteed among roots
void genlow(int idx,int rem,U cur,int extra){if(idx==5){if(rem==0)subs(cur,0,0,pref,0);else if(extra>=0&&rem<=4)subs(cur+rem*bit[extra],0,0,pref,0);return;}for(int a=0;a<=min(3,rem);a++)genlow(idx+1,rem-a,cur+a*bit[K[idx]],extra);}
// K point: finite projections of 8 B points with <=5 occupied sites, at most 5 per site
// Here we only need exact c8 projection prefixes; c<=6 may be kept by support and caps.
void dfs(int n,int start){visited[n]++;if(n==8){done++;cout<<KM;for(int a:pts)cout<<' '<<a;cout<<'\n';return;}
for(int p=start;p<P;p++){if(p==0||p==1)continue;U code=0;bool ok=1;
for(int j=0;j<n;j++){int d=slope[p][pts[j]];U ncode=bcode[j]+bit[d];if(!pref[n].count(ncode)){ok=0;break;}code+=bit[d];}
if(!ok||!pref[n].count(code))continue;
for(int i=0;i<5;i++){int t=inter[K[i]][p];U c=kcode[i]+bit[t];int v=(c>>(3*t))&7;if(v>4){ok=0;break;}int count=__builtin_popcount((unsigned)support(c));if(count>5&&!kpref[n+1].count(c)){ok=0;break;}if(n==7&&count>5&&!kpref[8].count(c)){ok=0;break;}}
if(!ok)continue;
for(int j=0;j<n;j++)bcode[j]+=bit[slope[p][pts[j]]];bcode[n]=code;for(int i=0;i<5;i++)kcode[i]+=bit[inter[K[i]][p]];pts[n]=p;dfs(n+1,p+1);for(int j=0;j<n;j++)bcode[j]-=bit[slope[p][pts[j]]];for(int i=0;i<5;i++)kcode[i]-=bit[inter[K[i]][p]];}
}
int main(int argc,char**argv){for(int a=0;a<N;a++)bit[a]=1ull<<(3*a);for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(a!=b){int dx=m(a/17-b/17),dy=m(a%17-b%17);slope[a][b]=dx?m(dy*inv(dx)):INF;}for(int d=0;d<N;d++)for(int a=0;a<P;a++)inter[d][a]=d==INF?a/17:m(a%17-d*(a/17));
for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,N>P;for(int x=0;x<N;x++){int u=x==INF?a:m(a*x+b),v=x==INF?c:m(c*x+d);P[x]=v?m(u*inv(v)):INF;}pg.push_back(P);}cerr<<pg.size()<<" PGL\n";
H all;ifstream in(argv[1]);int R,kind,x;string es;while(in>>R>>es>>kind){U c=0;int j=0;for(int i=0;i<N;i++)if(R>>i&1)c+=(es[j++]-'0')*bit[i];for(int i=0;i<10;i++)in>>x;for(auto&p:pg)all.insert(trcode(c,p));}cerr<<all.size()<<" full c8 patterns\n";
for(U c:all)if(((c>>(3*INF))&7)==4){U f=c-4*bit[INF];subs(f,0,0,kpref,0);}cerr<<"K-point full c8 patterns "<<kpref[8].size()<<'\n';
vector<int> reps;vector<char> seen(1<<N);for(int s=0;s<(1<<N);s++)if(__builtin_popcount((unsigned)s)==5&&(s>>INF&1)&&!seen[s]){reps.push_back(s);for(auto&p:pg)seen[transform(s,p)]=1;}cerr<<reps.size()<<" K orbits\n";
int orbit=argc>2?atoi(argv[2]):-1;for(int ri=0;ri<(int)reps.size();ri++){if(orbit>=0&&orbit!=ri)continue;KM=reps[ri];K.clear();U base=0;for(int a=0;a<N;a++)if(KM>>a&1){K.push_back(a);base+=bit[a];}for(auto&s:pref)s.clear();genlow(0,7,0,-1);for(int a=0;a<N;a++)if(!(KM>>a&1))genlow(0,7,0,a);for(U c:all)if((support(c)&KM)==KM)subs(c-base,0,0,pref,0);cerr<<"orbit "<<ri<<" K "<<KM<<" pref sizes";for(auto&s:pref)cerr<<' '<<s.size();cerr<<'\n';fill(visited,visited+9,0);done=0;fill(kcode,kcode+5,0);pts[0]=0;pts[1]=1;bcode[0]=bcode[1]=bit[INF];for(int i=0;i<5;i++)kcode[i]=bit[inter[K[i]][0]]+bit[inter[K[i]][1]];dfs(2,2);cerr<<"orbit "<<ri<<" visits";for(int i=2;i<=8;i++)cerr<<' '<<visited[i];cerr<<" done "<<done<<'\n';}
}
