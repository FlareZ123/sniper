
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Cut { int B,S,c; };
int n,sz[3],g[10],H[10][10],dev[10],totaldev[10],ALL,GM[4],anchorA; 
vector<pair<int,int>> ext, in; vector<int> groups[4]; 
vector<vector<int>> perms;
int pc(int x){return __builtin_popcount((unsigned)x);}
int first(int x){return __builtin_ctz((unsigned)x);}
vector<int> vs(int x){vector<int> r;for(;x;x&=x-1)r.push_back(first(x));return r;}
int maskg(int d){return GM[d];}
int nb[3][10];
void setnb(){for(int d=0;d<3;d++)for(int u=0;u<n;u++){nb[d][u]=0;for(int v=0;v<n;v++)if(v!=u&&H[u][v]!=d)nb[d][u]|=1<<v;}}
bool compat(int S,int a){return pc(S)<2||(pc(S)==2&&H[first(S)][first(S&(S-1))]==a);}
bool exactW(int a){
 for(int d=0;d<3;d++){
  int W=0;
  for(int u=0;u<n;u++){
   int N=nb[d][u];if(pc(N)<=2&&compat(N,a))W|=1<<u;
   if(pc(N)>3)continue;
   for(int v=u+1;v<n;v++)if(pc(nb[d][v])<=3){
    int T=(1<<u)|(1<<v),S=(N|nb[d][v])&~T;
    if(pc(S)<=2&&compat(S,a))W|=T;
   }
  }
  if(W!=maskg(d))return false;
 }
 return true;
}
bool largecut(int a){
 for(int d=0;d<3;d++)for(int S=0;S<=ALL;S++)if(pc(S)<=2&&compat(S,a)){
  int rem=ALL^S;int seen=0;unsigned sums=1;
  while(rem){
   int C=1<<first(rem),work=C;
   while(work){int u=first(work);work&=work-1;int add=nb[d][u]&rem&~C;C|=add;work|=add;}
   rem&=~C;sums|=sums<<pc(C);
  }
  for(int k=3;k<=n-pc(S)-3;k++)if((sums>>k)&1)return true;
 }
 return false;
}
vector<Cut> cuts(int a,int d,int X){
 // Enumerate all separator-compatible constant cuts on X, via non-d components.
 vector<Cut> ans;
 for(int S=X;;S=(S-1)&X){
  if(pc(S)<=2&&compat(S,a)){
   int rem=X^S;vector<int>C;
   while(rem){
    int x=1<<first(rem),work=x;
    while(work){int u=first(work);work&=work-1;int add=nb[d][u]&rem&~x;x|=add;work|=add;}
    C.push_back(x);rem&=~x;
   }
   for(int t=1;t<(1<<(int)C.size())-1;t++){
    int B=0;for(int j=0;j<(int)C.size();j++)if(t>>j&1)B|=C[j];ans.push_back({B,S,d});
   }
  }
  if(!S)break;
 }
 return ans;
}
bool subembed(Cut t,int X,int r,int s,int rep){
 // Assignment with root labels available only to shared vertices.
 auto B=vs(t.B),S=vs(t.S); int D=X&~((1<<r)|(1<<s));
 // degree/colour ordering: first vertices with most non-repeat neighbours
 sort(B.begin(),B.end(),[&](int u,int v){return pc(nb[rep][u]&t.B)>pc(nb[rep][v]&t.B);});
 int f[10], tar[10];int k=S.size();
 for(int o=0;o<(k?2:1);o++){
  for(int j=0;j<k;j++){tar[j]=S[j];f[j]=((j^o)==0?r:s);}
  for(int j=0;j<(int)B.size();j++)tar[k+j]=B[j];
  function<bool(int)> rec=[&](int i){
   if(i==k+(int)B.size())return true;
   int u=tar[i];
   for(int d=D;d;d&=d-1){
    int w=first(d);bool ok=true;
    for(int j=0;j<i;j++)if(H[u][tar[j]]!=(w==f[j]?rep:H[w][f[j]])){ok=false;break;}
    if(ok){f[i]=w;if(rec(i+1))return true;}
   }
   return false;
  };
  if(rec(k))return true;
 }
 return false;
}
bool direct(int X,int a,int b){
 vector<Cut> T[3];for(int c=0;c<3;c++){T[c]=cuts(a,c,X);if(T[c].empty())return true;}
 int twin[10];fill(twin,twin+10,-1);
 auto V=vs(X);
 for(int u:V)for(int v:V)if(u<v){
  bool ok=true;for(int w:V)if(w!=u&&w!=v&&H[u][w]!=H[v][w]){ok=false;break;}
  if(ok)twin[u]=twin[v]=H[u][v];
 }
 for(int u:V)for(int v:V)if(u<v&&H[u][v]==b)for(int rep=0;rep<3;rep++){
  if(rep==twin[u]||rep==twin[v])continue;
  for(int c=0;c<3;c++){
   bool ok=true;
   // short side first
   for(auto t:T[c])if(subembed(t,X,u,v,rep)){ok=false;break;}
   if(ok)return true;
  }
 }
 return false;
}
bool surj(int X){int m=0;for(int b=X;b;b&=b-1){int u=first(b);for(int c=0;c<3;c++)if((X^(1<<u))&~nb[c][u])m|=1<<c;}return m==7;}
bool disconnected(int X,int d){
 if(!X)return false;
 int C=1<<first(X),work=C;
 while(work){int u=first(work);work&=work-1;int add=nb[d][u]&X&~C;C|=add;work|=add;}
 return C!=X;
}
bool safeall(int X){
 if(!surj(X))return false;
 int bad[3]={};
 for(int d=0;d<3;d++){
  if(disconnected(X,d)){bad[d]=7;continue;}
  for(int u:vs(X))if(disconnected(X^(1<<u),d)){bad[d]=7;break;}
  if(bad[d]==7)continue;
  for(int u:vs(X))for(int v:vs(X))if(u<v&&disconnected(X^((1<<u)|(1<<v)),d))bad[d]|=1<<H[u][v];
 }
 for(int a:vs(bad[0]&bad[1]&bad[2]))for(int b=0;b<3;b++)if(a!=b&&!direct(X,a,b))return false;
 return true;
}
bool canadd(int D,int X,int z){
 int cap[3];for(int c=0;c<3;c++)cap[c]=pc(X)-pc(nb[c][z]&X);
 for(int d=0;d<3;d++){
  bool ok=true;
  for(int bits=D;bits;bits&=bits-1){
   int u=first(bits);bool bad=true;
   for(int c=0;c<3;c++)if(c!=d&&pc(D)-1-pc(nb[c][u]&D)>cap[c])bad=false;
   if(bad){ok=false;break;}
  }
  if(ok)return true;
 }
 return false;
}
bool extension(int X,int D){
 if(X==ALL)return true;
 for(int z:vs(ALL^X))if(canadd(D,X,z)&&extension(X|(1<<z),D))return true;
 return false;
}
bool corefix(){
 // Search base D, first test extension and only then gadgets.
 for(int k=n-1;k>=3;k--)for(int D=1;D<=ALL;D++)if(pc(D)==k&&surj(D)&&extension(D,D)&&safeall(D))return true;
 return false;
}
string word(){string s;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)s+='0'+H[u][v];return s;}
U encode(){U z=0;for(auto [u,v]:ext)z=3*z+H[u][v];return z;}
void decode(U z){for(int i=(int)ext.size()-1;i>=0;i--){auto [u,v]=ext[i];H[u][v]=H[v][u]=z%3;z/=3;}}
void generateperms(int d,vector<int>&p){if(d==4){perms.push_back(p);return;}auto G=groups[d];do{for(int j=0;j<(int)G.size();j++)p[groups[d][j]]=G[j];generateperms(d+1,p);}while(next_permutation(G.begin(),G.end()));}
unordered_set<U> skels;
void genext(int j){
 if(j==(int)ext.size()){skels.insert(encode());return;}
 auto[u,v]=ext[j];
 for(int c=0;c<3;c++){
  int du=c!=g[u],dv=g[v]<3&&c!=g[v];
  if(dev[u]+du>2||dev[v]+dv>2)continue;
  H[u][v]=H[v][u]=c;dev[u]+=du;dev[v]+=dv;
  genext(j+1);dev[u]-=du;dev[v]-=dv;
 }
}
long long leaves=0, wcount[3]={},large[3]={},extcount[3]={},directcount[3]={},fail[3]={};
unordered_map<U,bool> corecache;
// Complete candidate; no group-preserving orbit reduction for interior edges necessary.
void process(){
 leaves++;
 setnb();int eligible=0;
 for(int a=0;a<3;a++)if(exactW(a)){
  wcount[a]++;
  if(largecut(a)){large[a]++;continue;}
  eligible|=1<<a;
 }
 if(!eligible)return;
 // A core extension proves every actual transition.
 bool core=corefix();
 for(int a:vs(eligible)){
  if(core){extcount[a]++;continue;}
  bool ok=true;
  for(int b=0;b<3;b++)if(a!=b&&!direct(ALL,a,b))ok=false;
  if(ok){directcount[a]++;continue;}
  fail[a]++;cout<<"FAIL "<<a<<" "<<word()<<"\n";
 }
}
bool possibleW(int a){
 for(int d=0;d<3;d++){
  int W=0, N[10]={};
  for(int u:groups[d])for(int v=0;v<n;v++)if(v!=u&&H[u][v]!=d)N[u]|=1<<v;
  auto possibly=[&](int S){if(pc(S)<2)return true;if(pc(S)>2)return false;int c=H[first(S)][first(S&(S-1))];return c<0||c==a;};
  for(int u:groups[d]){
   if(possibly(N[u]))W|=1<<u;
   for(int v:groups[d])if(v>u){int T=(1<<u)|(1<<v);if(possibly((N[u]|N[v])&~T))W|=T;}
  }
  if(W!=GM[d])return false;
 }
 return true;
}

map<vector<int>,vector<U>> core_reps;
const vector<U>& core_orbits(const vector<int>& part){
 auto it=core_reps.find(part);if(it!=core_reps.end())return it->second;
 int k=accumulate(part.begin(),part.end(),0), M=k*(k-1)/2;
 vector<pair<int,int>>edges;int ind[10][10]={};
 for(int u=0;u<k;u++)for(int v=u+1;v<k;v++){ind[u][v]=ind[v][u]=edges.size();edges.push_back({u,v});}
 vector<U>pw(M+1,1);for(int i=1;i<=M;i++)pw[i]=3*pw[i-1];
 vector<vector<int>> maps;vector<int>p(k);iota(p.begin(),p.end(),0);
 function<void(int,int)> perm=[&](int i,int pos){
  if(i==(int)part.size()){
   vector<int>mp;for(auto[u,v]:edges)mp.push_back(ind[p[u]][p[v]]);maps.push_back(mp);return;
  }
  do{perm(i+1,pos+part[i]);}while(next_permutation(p.begin()+pos,p.begin()+pos+part[i]));
 };
 perm(0,0);
 vector<bool> seen(pw[M]);vector<U>reps;int color[40];
 for(U z=0;z<pw[M];z++)if(!seen[z]){
  reps.push_back(z);U x=z;for(int e=0;e<M;e++){color[e]=x%3;x/=3;}
  for(const auto&mp:maps){U y=0;for(int e=0;e<M;e++)y+=color[e]*pw[mp[e]];seen[y]=true;}
 }
 cerr<<"CORE ORBITS";for(int s:part)cerr<<" "<<s;cerr<<" reps "<<reps.size()<<"\n";
 return core_reps.emplace(part,move(reps)).first->second;
}
void generic(){
 for(auto [u,v]:in)if(g[u]==3)H[u][v]=H[v][u]=-1;
 if(!possibleW(0)&&!possibleW(1)&&!possibleW(2))return;
 map<vector<int>,vector<int>> byprofile;
 for(int u:groups[3]){
  vector<int>q;for(int v=0;v<n;v++)if(g[v]<3)q.push_back(H[u][v]);byprofile[q].push_back(u);
 }
 vector<vector<int>> blocks;for(auto&[q,v]:byprofile)blocks.push_back(v);
 sort(blocks.begin(),blocks.end(),[](auto&a,auto&b){return a.size()>b.size();});
 vector<int>part,order;for(auto&v:blocks){part.push_back(v.size());order.insert(order.end(),v.begin(),v.end());}
 const auto&reps=core_orbits(part);
 vector<pair<int,int>>edges;for(int i=0;i<(int)order.size();i++)for(int j=i+1;j<(int)order.size();j++)edges.push_back({order[i],order[j]});
 for(U z:reps){U x=z;for(auto[u,v]:edges){H[u][v]=H[v][u]=x%3;x/=3;}process();}
}
void genin(int j){
 if(j==(int)in.size()||g[in[j].first]==3){generic();return;}
 auto[u,v]=in[j];
 for(int c=0;c<3;c++){
  int du=c!=g[u],dv=c!=g[v];
  if(totaldev[u]+du>3||totaldev[v]+dv>3)continue;
  H[u][v]=H[v][u]=c;totaldev[u]+=du;totaldev[v]+=dv;
  genin(j+1);totaldev[u]-=du;totaldev[v]-=dv;
 }
}
int main(int argc,char**argv){
 n=atoi(argv[1]);for(int d=0;d<3;d++)sz[d]=atoi(argv[d+2]);ALL=(1<<n)-1;
 int k=0;for(int d=0;d<4;d++){int s=d<3?sz[d]:n-k;for(int j=0;j<s;j++){g[k]=d;groups[d].push_back(k++);}}
 for(int u=0;u<n;u++){GM[g[u]]|=1<<u;for(int v=u+1;v<n;v++)if(g[u]!=g[v])ext.push_back({u,v});else in.push_back({u,v});}
 // Process intergroup before outside for strong budget pruning.
 stable_sort(ext.begin(),ext.end(),[](auto p,auto q){return (g[p.second]==3)<(g[q.second]==3);});
 genext(0);cerr<<"RAW "<<skels.size()<<"\n";
 vector<int>p(n);iota(p.begin(),p.end(),0);generateperms(0,p);
 long long orbit=0;
 while(!skels.empty()){
  U z=*skels.begin();decode(z);
  for(auto &p:perms){U x=0;for(auto [u,v]:ext)x=3*x+H[p[u]][p[v]];skels.erase(x);}
  fill(totaldev,totaldev+n,0);
  for(auto[u,v]:ext){if(H[u][v]!=g[u])totaldev[u]++;if(g[v]<3&&H[u][v]!=g[v])totaldev[v]++;}
  genin(0);orbit++;
  if(orbit%100==0)cerr<<"progress "<<orbit<<" left "<<skels.size()<<" leaves "<<leaves<<" fail "<<fail[0]+fail[1]+fail[2]<<"\n";
 }
 cerr<<"DONE "<<n<<" "<<sz[0]<<" "<<sz[1]<<" "<<sz[2]<<" orbits "<<orbit<<" leaves "<<leaves<<"\n";
 for(int a=0;a<3;a++)cerr<<"a "<<a<<" exact "<<wcount[a]<<" large "<<large[a]<<" core "<<extcount[a]<<" direct "<<directcount[a]<<" fail "<<fail[a]<<"\n";
 return fail[0]+fail[1]+fail[2]?1:0;
}
