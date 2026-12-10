#define main orig_main
#include "projective7.cpp"
#undef main
using U64=uint64_t;using V=vector<int>;using Mat=vector<V>;using Seven=array<int,7>;
struct Result{int rank;Mat ker;};
Result nullspace(Mat M,int n){int r=0;V pivot;for(int j=0;j<n;j++){int t=r;while(t<(int)M.size()&&M[t][j]==0)t++;if(t==(int)M.size())continue;swap(M[r],M[t]);int v=inv[M[r][j]];for(int k=j;k<n;k++)M[r][k]=md(M[r][k]*v);for(int i=0;i<(int)M.size();i++)if(i!=r&&M[i][j]){int z=M[i][j];for(int k=j;k<n;k++)M[i][k]=md(M[i][k]-z*M[r][k]);}pivot.push_back(j);r++;}Mat K;for(int j=0;j<n;j++)if(find(pivot.begin(),pivot.end(),j)==pivot.end()){V a(n);a[j]=1;for(int k=0;k<r;k++)a[pivot[k]]=md(-M[k][j]);K.push_back(a);}return {r,K};}
struct Mob{int a,b,c,d;array<int,18> p;};
vector<Mob> grp;
struct Loc{U64 key;int mask;vector<Vec> z;};
vector<Loc>L;unordered_map<U64,pair<int,int>> maps;
U64 bit(int t){return U64(1)<<(3*t);}
int pop(int m){return __builtin_popcount((unsigned)m);}
int root(int a,int b){int da=md(a/17-b/17),db=md(a%17-b%17);return da?md(-db*inv[da]):17;}
Seven canon(Seven p){Seven best;best.fill(290);for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(i!=j){int a=md(p[j]/17-p[i]/17),b=md(p[j]%17-p[i]%17),c=inv[a?a:b];Seven x;for(int k=0;k<7;k++)x[k]=17*md((p[k]/17-p[i]/17)*c)+md((p[k]%17-p[i]%17)*c);sort(x.begin(),x.end());best=min(best,x);}return best;}
Seven canon_stab(Seven p,int K){Seven best;best.fill(290);for(auto&m:grp){int kp=0;for(int t=0;t<18;t++)if(K>>t&1)kp|=1<<m.p[t];if(kp!=K)continue;Seven s;for(int i=0;i<7;i++){int x=p[i]/17,y=p[i]%17;s[i]=17*md(m.d*x+m.c*y)+md(m.b*x+m.a*y);}best=min(best,canon(s));}return best;}
vector<Vec> get_profiles(U64 key,V E){auto [li,gi]=maps.at(key);auto &l=L[li];auto &m=grp[gi];set<Vec> seen;vector<Vec> out;for(auto&zz:l.z){Vec z{};for(int x=0;x<17;x++)if(!(l.mask>>x&1)){int y=m.p[x],den=md(m.c*x+m.d);assert(y<17&&den);z[y]=zz[x]*inv[den]%17;}int a=md((z[E[1]]-z[E[0]])*inv[md(E[1]-E[0])]),b=md(z[E[0]]-a*E[0]);int sc=0;for(int x:E){z[x]=md(z[x]-a*x-b);if(z[x]&&!sc)sc=inv[z[x]];}assert(sc);for(int x:E)z[x]=z[x]*sc%17;if(seen.insert(z).second)out.push_back(z);}return out;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){if(!md(a*d-b*c))continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;Mob m{a,b,c,d,{}};for(int x=0;x<17;x++){int n=md(a*x+b),den=md(c*x+d);m.p[x]=den?md(n*inv[den]):17;}m.p[17]=c?md(a*inv[c]):17;grp.push_back(m);}assert(grp.size()==4896);
 ifstream f(argv[1]);U64 key;int A,n;string g;maps.reserve(2000000);while(f>>key>>A>>n){Loc l{key,A,{}};while(n--){f>>g;Vec z{};int j=0;for(int x=0;x<17;x++)if(!(A>>x&1))z[x]=g[j++]-'a';assert(j==(int)g.size());l.z.push_back(z);}int li=L.size();L.push_back(l);for(int gi=0;gi<(int)grp.size();gi++){auto&m=grp[gi];U64 v=0;for(int t=0;t<18;t++)if((key>>(3*t))&7)v+=((key>>(3*t))&7)*bit(m.p[t]);if((v>>(3*17))&7)maps.emplace(v,make_pair(li,gi));}}
 cerr<<"map "<<maps.size()<<"\n";
 ifstream geo(argv[2]);set<pair<int,Seven>> seen;long long nGeo=0,nTuples=0,nSurv=0;map<pair<int,int>,long long> dist;int id,K;
 vector<pair<int,int>> tests;for(int u=0;u<=9;u++)for(int k=0;k<=9-u;k++)tests.push_back({u,k});int M=tests.size();
 while(geo>>id>>K){Seven p;for(int&x:p)geo>>x; // cheap translation/scale canonical; stabilizer optional
 p=canon(p);if(!seen.insert({K,p}).second)continue;nGeo++;
 int D=1<<17;for(int t=0;t<17;t++)if(K>>t&1)D|=1<<md(-t);V S;Vec W{};for(int x=0;x<17;x++)if(!(D>>x&1)){S.push_back(x);W[x]=1;for(int t=0;t<17;t++)if(D>>t&1)W[x]=md(W[x]*(x-t));}assert(S.size()==12);
 int Y[7][17]{},mult[17][17]{};for(int x:S)for(int i=0;i<7;i++){Y[i][x]=md(p[i]/17*x+p[i]%17);mult[x][Y[i][x]]++;}
 vector<pair<int,int>> crosses;for(int x:S)for(int y=0;y<17;y++)if(mult[x][y]>1)crosses.push_back({x,y});
 vector<vector<Mat>> cols(7);vector<vector<vector<Vec>>> graphs(7);array<int,7> cs{};
 vector<pair<int,int>> groups;int N=0;for(int i=0;i<7;i++){U64 k=0;for(int t=0;t<18;t++)if(D>>t&1)k+=bit(t);for(int j=0;j<7;j++)if(i!=j)k+=bit(root(p[i],p[j]));int c=0;for(int t=0;t<18;t++)c+=((k>>(3*t))&7)!=0;cs[i]=c;V E;for(int x:S)if(mult[x][Y[i][x]]==1)E.push_back(x);assert(E.size()==18-c);
 if(c==12){graphs[i].push_back({});}else if(c==6){Mat L1;for(int u=0;u<4;u++){V row;for(int j=2;j<(int)E.size();j++){int x=E[j],v=ipow(x,u);for(int t=0;t<17;t++)if((k>>(3*t))&7)v=v*ipow(md(x-t),(k>>(3*t))&7)%17;row.push_back(v);}L1.push_back(row);}auto res=nullspace(L1,E.size()-2);vector<Vec> basis;for(auto&v:res.ker){Vec z{};for(int j=2;j<(int)E.size();j++)z[E[j]]=v[j-2];basis.push_back(z);}assert(basis.size()==6);graphs[i].push_back(basis);}else{assert(c==7||c==8);for(auto&z:get_profiles(k,E))graphs[i].push_back({z});}
 int ni=graphs[i][0].size();groups.push_back({N,N+ni});N+=ni;for(auto&gs:graphs[i]){assert(gs.size()==ni);Mat m;for(auto&g:gs){V col;for(auto [u,k]:tests){int sum=0;for(int x:E)sum+=W[x]*g[x]%17*ipow(x,u)%17*ipow(Y[i][x],k)%17;col.push_back(md(sum));}m.push_back(col);}cols[i].push_back(m);}}
 int off=N;N+=crosses.size();Mat mat(M,V(N));for(int j=0;j<(int)crosses.size();j++){auto [x,y]=crosses[j];for(int row=0;row<M;row++){auto [u,k]=tests[row];mat[row][off+j]=W[x]*ipow(x,u)%17*ipow(y,k)%17;}}
 array<int,7> choice;auto rec=[&](auto&&self,int i)->void{if(i==7){nTuples++;auto res=nullspace(mat,N);if(res.ker.empty())return;for(auto [a,b]:groups){if(a==b)continue;bool good=false;for(auto&v:res.ker)for(int j=a;j<b;j++)if(v[j])good=true;if(!good)return;}nSurv++;dist[{count(cs.begin(),cs.end(),6),(int)res.ker.size()}]++;cout<<id<<" "<<K<<" "<<N<<" "<<crosses.size();for(int x:p)cout<<" "<<x;for(int c:cs)cout<<" "<<c;for(int j:choice)cout<<" "<<j;cout<<" "<<res.ker.size();for(auto&v:res.ker){cout<<" ";for(int a:v)cout<<char('a'+a);}cout<<"\n";return;}auto [a,b]=groups[i];for(int k=0;k<(int)cols[i].size();k++){choice[i]=k;for(int j=a;j<b;j++)for(int row=0;row<M;row++)mat[row][j]=cols[i][k][j-a][row];self(self,i+1);}};rec(rec,0);
 }
 cerr<<"geo "<<nGeo<<" tuples "<<nTuples<<" survivors "<<nSurv<<"\n";for(auto [t,n]:dist)cerr<<"dist c6 "<<t.first<<" dim "<<t.second<<" count "<<n<<"\n";
}
