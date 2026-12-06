// Exact clique-sum cap-nine and cap-ten certificate. GNU C++17; assertions required.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using R=array<int,4>; using A=array<unsigned,10>;
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R xm(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
long long dot(R a,R b){long long z=0;for(int i=0;i<4;i++)z+=1LL*a[i]*b[i];return z;}
A decode(U g,int n){A a{};int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if((g>>b)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
U encode(const A&a,int n,const int*p){U g=0;int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if((a[p[j]]>>p[i])&1)g|=1ull<<b;return g;}
// Canonical color-refinement routine adapted from A67's complete library.
U canon(const A&a,int n){int c[10],p[10],nc[10],m=0;U s[10];for(int i=0;i<n;i++){c[i]=__builtin_popcount(a[i]);p[i]=i;}for(;;){for(int i=0;i<n;i++){U sig=0;for(unsigned t=a[i];t;t&=t-1)sig+=1ull<<(4*c[__builtin_ctz(t)]);s[i]=(U(c[i])<<48)|sig;}sort(p,p+n,[&](int i,int j){return s[i]<s[j];});int k=0;for(int j=0;j<n;j++){if(j&&s[p[j]]!=s[p[j-1]])k++;nc[p[j]]=k;}++k;for(int i=0;i<n;i++)c[i]=nc[i];if(k==m)break;m=k;if(k==n)return encode(a,n,p);}
 unsigned earlier[10]{},masks[10]{};for(int i=0;i<n;i++){masks[c[i]]|=1u<<i;for(int j=0;j<i;j++)if(c[i]==c[j]&&((a[i]^a[j])&~((1u<<i)|(1u<<j)))==0)earlier[i]|=1u<<j;}
 U best=~0ull;int seq[10];auto dfs=[&](auto&&self,int d,unsigned used)->void{if(d==n){best=min(best,encode(a,n,seq));return;}unsigned cand=masks[c[p[d]]]&~used;while(cand){int v=__builtin_ctz(cand);cand&=cand-1;if(earlier[v]&~used)continue;seq[d]=v;self(self,d+1,used|(1u<<v));}};dfs(dfs,0,0);assert(best!=~0ull);return best;}
A append(A a,int n,unsigned S){a[n]=S;for(int j=0;j<n;j++)if(S>>j&1)a[j]|=1u<<n;return a;}
struct Entry{int n,k;R r;};
vector<Entry> library(){vector<Entry>L;vector<U>prev{0};R v[512];int clique[512];const size_t known[]={1,1,2,4,11,34,156,1044,12346,274668};const size_t counts[]={0,1,2,4,9,21,54,152,471,1638,6380};for(int n=1;n<=10;n++){unordered_set<U>next;set<pair<int,R>>res;for(U g:prev){auto a=decode(g,n-1);v[0]={1,0,0,0};clique[0]=0;unsigned full=(1u<<(n-1))-1;for(unsigned s=1;s<=full;s++){int i=__builtin_ctz(s);unsigned t=s&(s-1);v[s]=add(v[t],xm(v[t&a[i]]));clique[s]=max(clique[t],1+clique[t&a[i]]);}for(unsigned S=0;S<=full;S++){res.emplace(max(clique[full],1+clique[S]),add(v[full],xm(v[S])));if(n<10)next.insert(canon(append(a,n-1,S),n));}}assert(res.size()==counts[n]);for(auto [k,r]:res)L.push_back({n,k,r});if(n<10){assert(next.size()==known[n]);prev.assign(next.begin(),next.end());}}return L;}
struct Hash{size_t operator()(const R&r)const{U h=0;for(int x:r)h=(h^(U(uint32_t(x))+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)));return h;}};
void exclude(const vector<Entry>&L,const array<R,11>&K,int cap,int smax,R D,size_t expected){int B=-D[0],mn=INT_MAX;map<R,int> edges;unordered_set<R,Hash>seen;vector<R>q;for(auto e:L)if(e.n<=cap)for(int s=0;s<=min({e.k,e.n-1,smax});s++){R z=sub(e.r,K[s]);long long w=dot(z,D);assert(w>0&&w<INT_MAX);mn=min(mn,int(w));if(w>B)continue;edges[z]=w;if(s==0&&seen.insert(z).second)q.push_back(z);}assert(mn>0);R target={-1,0,0,0};size_t seeds=q.size();for(size_t i=0;i<q.size();i++){R z=q[i];assert(z!=target);long long w=dot(z,D);for(auto [v,c]:edges)if(w+c<=B){R y=add(z,v);if(seen.insert(y).second)q.push_back(y);}}assert(q.size()==expected);cout<<"EXCLUDED cap="<<cap<<" adhesion="<<smax<<" min="<<mn<<" seeds="<<seeds<<" edges="<<edges.size()<<" states="<<q.size()<<'\n';}
int mod(long long x,int m){return (x%m+m)%m;}
void cap10(const vector<Entry>&L,const array<R,11>&K);
int main(){const auto L=library();array<R,11>K{};K[0]={1,0,0,0};for(int j=1;j<=10;j++)K[j]=add(K[j-1],xm(K[j-1]));exclude(L,K,8,7,{-18095,5243,6734,-3762},28);exclude(L,K,9,7,{-48531,1033,19334,-5699},304529);
 const R D={33359,997,-13538,826},g={5108,0,-2051,187};const int M=2991,den=997;R target=sub(R{},K[8]);assert((target==R{-7,24,-21,48}));assert(dot(target,D)==114361);vector<int>w(M,INT_MAX);for(auto e:L)if(e.n<=9)for(int s=0;s<=min(e.k,e.n-1);s++){R z=sub(e.r,K[s]);long long slack=den*(e.n-s)-dot(z,D);assert(slack>=0&&slack<INT_MAX);int c=mod(dot(z,g),M);if(c)w[c]=min(w[c],int(slack));}assert(count_if(w.begin(),w.end(),[](int a){return a<INT_MAX;})==2450);int tc=mod(dot(target,g),M);assert(tc==1336);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;if(x==tc)break;for(int c=1;c<M;c++)if(w[c]!=INT_MAX){int y=(x+c)%M;long long nd=dist+w[c];if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}assert(d[tc]==111958);assert((dot(target,D)+d[tc]+den-1)/den+8==235);cout<<"quotient distance "<<d[tc]<<" lower 235\n";
 // Independently count every clique of the five nine-vertex witness pieces.
 struct Piece{U code;int s,mult;R residue;};vector<Piece>P={{68585242590ull,5,9,{-43,-11,-107,1}},{68719460318ull,6,4,{-30,-27,-79,-47}},{68719476735ull,8,11,{48,7,120,21}},{67907773873ull,5,1,{-11,1,-20,6}},{17179869180ull,7,1,{-17,-9,-42,-10}}};R sum=K[8];sum[1]+=162;int N=8+162;vector<long long>coef(10);for(int S=0;S<256;S++)coef[__builtin_popcount((unsigned)S)]++;coef[1]+=162;
 for(auto p:P){auto a=decode(p.code,9);R r{};int k=0;R mon={1,0,0,0};array<R,10>powers{};for(int j=0;j<=9;j++){powers[j]=mon;mon=xm(mon);}vector<long long>cv(10),sv(10);for(unsigned S=0;S<512;S++){bool ok=true;for(unsigned t=S;t;t&=t-1){int i=__builtin_ctz(t);if((S&~(1u<<i))&~a[i]){ok=false;break;}}if(ok){int j=__builtin_popcount(S);k=max(k,j);r=add(r,powers[j]);cv[j]++;}}assert(k>=p.s);assert(sub(r,K[p.s])==p.residue);for(int S=0;S<(1<<p.s);S++)sv[__builtin_popcount((unsigned)S)]++;for(int j=0;j<=9;j++)coef[j]+=p.mult*(cv[j]-sv[j]);for(int i=0;i<4;i++)sum[i]+=p.mult*p.residue[i];N+=p.mult*(9-p.s);}
 assert(N==235&&sum==R{});assert(coef[0]==1&&coef[1]==235);cout<<"witness coefficients";for(auto x:coef)cout<<' '<<x;cout<<"\nPASS cap9\n";cap10(L,K);
}

// Normalize at a maximum clique: projected z=(z0,z2,z3), cost=n-s-z1.
void cap10(const vector<Entry>&L,const array<R,11>&K){
 const R sep={-15609,0,6076,-615},D9={17414,0,-7307,1086},D10={-976,0,0,-1493},g={-23,0,0,75};
 const int M=6938,L9=3027,L10=3469;vector<int>w(M,INT_MAX);
 for(auto e:L)for(int s=0;s<=min(e.k,e.n-1);s++){R z=sub(e.r,K[s]);int c=e.n-s-z[1];
  if(e.k<=8)assert(dot(sep,z)>=0);
  if(e.k<=9)assert(L9*1LL*c-dot(D9,z)>=0);
  long long slack=L10*1LL*c-dot(D10,z);assert(slack>=0&&slack<INT_MAX);
  int a=mod(dot(g,z),M);if(a)w[a]=min(w[a],int(slack));
 }
 for(int r=4;r<=8;r++)assert(dot(sep,sub(R{},K[r]))<0);
 R T9=sub(R{},K[9]),T10=sub(R{},K[10]);assert(dot(D9,T9)==101839&&9-K[9][1]==26);
 assert(26+(101839+L9-1)/L9==60);assert(dot(D10,T10)==250234&&10-K[10][1]==-28);
 int tc=mod(dot(g,T10),M);assert(tc==274);assert(count_if(w.begin(),w.end(),[](int a){return a<INT_MAX;})==3495);
 vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});
 while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;if(x==tc)break;for(int a=1;a<M;a++)if(w[a]!=INT_MAX){int y=(x+a)%M;long long nd=dist+w[a];if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}
 assert(d[tc]==16879&&-28+(250234+d[tc]+L10-1)/L10==49);
 cout<<"cap10 omega<=8 impossible; omega9 >=60; omega10 quotient distance "<<d[tc]<<" lower 49\n";
 vector<long long>cv(11),sepcoef(11);for(unsigned S=0;S<(1u<<10);S++)cv[__builtin_popcount(S)]++;for(unsigned S=0;S<64;S++)sepcoef[__builtin_popcount(S)]++;
 R sum=K[10];array<R,11>power{};power[0]={1,0,0,0};for(int j=1;j<=10;j++)power[j]=xm(power[j-1]);
 vector<pair<U,R>>P={{32985348831117ull,{-32,-35,-84,-61}},{8796093005790ull,{-50,-34,-132,-53}}};
 for(auto [code,z]:P){auto a=decode(code,10);R r{};int k=0;vector<long long>b(11);for(unsigned S=0;S<(1u<<10);S++){bool ok=true;for(unsigned t=S;t;t&=t-1){int i=__builtin_ctz(t);if((S&~(1u<<i))&~a[i]){ok=false;break;}}if(ok){int j=__builtin_popcount(S);k=max(k,j);r=add(r,power[j]);b[j]++;}}assert(k>=6&&sub(r,K[6])==z);sum=add(sum,z);for(int j=0;j<=10;j++)cv[j]+=b[j]-sepcoef[j];}
 sum[1]+=31;sum[2]+=11;cv[1]+=31;cv[2]+=11;assert(sum==R{}&&cv[1]==49);assert((cv==vector<long long>{1,49,105,238,349,332,229,121,45,10,1}));
 cout<<"cap10 witness coefficients";for(auto a:cv)cout<<' '<<a;cout<<"\nPASS cap10\n";
}
