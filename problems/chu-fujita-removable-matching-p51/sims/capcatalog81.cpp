#define main oldmain
#include "mixedcaps81.cpp"
#undef main
#include <map>
// order of stub subsets and partitions: d1, d2 same and split, d3 same, each two-plus-one, all three.
struct Sig {array<int,14> vals; int n; vector<Edge> edges; int v; array<int,3> ports;};
vector<pair<int,vector<int>>> states(){vector<pair<int,vector<int>>> s;for(int a=1;a<8;++a){s.push_back({a,{a}});if(pc(a)==2){s.push_back({a,{int(a&-a),int(a^(a&-a))}});}if(a==7){for(int j=0;j<3;j++)s.push_back({7,{1<<j,7^(1<<j)}});s.push_back({7,{1,2,4}});}}return s;}
vector<pair<int,vector<int>>> ST=states();
array<int,14> signature(int N,const vector<Edge>& e,int gone,array<int,3> ports){
 vector<Edge> f;for(auto [a,b]:e)if(a!=gone&&b!=gone)f.emplace_back(a,b);int m=f.size();array<int,14> best;best.fill(100);
 array<Mask,20> adj{};Mask full=((Mask(1)<<N)-1)^(Mask(1)<<gone);
 for(auto [a,b]:f){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
 auto ham=[&](int start,int end){auto dfs=[&](auto&&self,int v,Mask left)->bool{if(!left)return end<0||v==end;if(v==end)return false;for(Mask m=adj[v]&left;m;m&=m-1){int w=first(m);if(self(self,w,left^(Mask(1)<<w)))return true;}return false;};return dfs(dfs,start,full^(Mask(1)<<start));};
 auto matching=[&](auto&&self,int j,Mask used,Mask del,int k)->bool{
  if(k==0){Mask seen=full&-full;for(int z=0;z<N;z++){Mask old=seen;for(int t=0;t<m;t++)if(!(del>>t&1)){auto [a,b]=f[t];if((seen>>a&1)||(seen>>b&1))seen|=(Mask(1)<<a)|(Mask(1)<<b);}if(seen==full)return true;if(old==seen)return false;}return false;}
  if(m-j<k)return false;
  for(int t=j;t<=m-k;t++){auto [a,b]=f[t];Mask bits=(Mask(1)<<a)|(Mask(1)<<b);if(!(bits&used)&&self(self,t+1,used|bits,del|(Mask(1)<<t),k-1))return true;}return false;
 };
 int l0=!matching(matching,0,0,0,(N-2)/2);
 array<int,14> lower{};for(int si=0;si<14;si++){auto &[a,parts]=ST[si];int d=pc(a),k=parts.size();int lb=max(l0,2*k-d);if(k==1&&d==1)lb=max(lb,ham(ports[first(a)],-1)?1:2);if(k==1&&d==2){int i=first(a),j=first(a^(1<<i));lb=max(lb,ham(ports[i],ports[j])?0:1);}lower[si]=lb;}
 for(Mask mask=0;mask<(Mask(1)<<m);++mask){int k=N-1-pc(mask);if(k<1||k>3)continue;
  array<int,20> p{};iota(p.begin(),p.end(),0);auto root=[&](int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;};
  array<int,20> deg{};bool tree=true;for(int j=0;j<m;j++)if(mask>>j&1){auto [a,b]=f[j];deg[a]++;deg[b]++;a=root(a);b=root(b);if(a==b){tree=false;break;}p[a]=b;}
  if(!tree)continue;
  array<int,3> roots{root(ports[0]),root(ports[1]),root(ports[2])};int lf=0;for(int j=0;j<N;j++)if(j!=gone&&deg[j]==1)lf++;
  for(int si=0;si<(int)ST.size();si++){auto &[a,parts]=ST[si];if((int)parts.size()!=k)continue;array<int,3> comp{};int c=0;bool ok=true;
   for(int part:parts){int r=roots[first(part)];for(int j=0;j<3;j++)if((part>>j&1)&&roots[j]!=r)ok=false;for(int j=0;j<c;j++)if(comp[j]==r)ok=false;comp[c++]=r;}
   if(!ok)continue;int cost=lf;for(int j=0;j<3;j++)if(a>>j&1){int d=deg[ports[j]];cost+=(d==0)-(d==1);}best[si]=min(best[si],cost);assert(best[si]>=lower[si]);
  }
  if(best==lower)break;
 }
 return best;
}
array<int,14> canonical(const array<int,14>& s){array<int,3> p{0,1,2};array<int,14> best=s;auto mapmask=[&](int m){int r=0;for(int j=0;j<3;j++)if(m>>j&1)r|=1<<p[j];return r;};do{array<int,14> a{};for(int i=0;i<14;i++){auto [m,v]=ST[i];m=mapmask(m);for(int &x:v)x=mapmask(x);sort(v.begin(),v.end());for(int j=0;j<14;j++){auto [n,w]=ST[j];sort(w.begin(),w.end());if(n==m&&v==w)a[j]=s[i];}}best=min(best,a);}while(next_permutation(p.begin(),p.end()));return best;}
struct PortSearch:Search {
 map<array<int,14>,Sig> &out;map<array<int,14>,uint64_t> counts;
 PortSearch(int n,map<array<int,14>,Sig>&o):Search(n,0),out(o){}
 void process2(){raw++;vector<int> order(N);iota(order.begin(),order.end(),0);if(seen.count(encode(order)))return;types++;for(int i=0;i<N;i++){vector<int> o{i};markOrbit(o,Mask(1)<<i,0);}if(!threeConnected())return;conn++;auto e=edges();cout<<N;for(auto [a,b]:e)cout<<" "<<a<<" "<<b;cout<<"\n";}
 void row2(int i,int frontier){if(i==N){assert(frontier==N);process2();return;}if(i>=frontier)return;int need=3-pc(adj[i]);assert(need>=0);vector<int>a;for(int j=i+1;j<frontier;j++)if(pc(adj[j])<3)a.push_back(j);auto go=[&](auto&&self,int j,int k)->void{if(j==(int)a.size()){if(frontier+k>N)return;for(int v=frontier;v<frontier+k;v++){adj[i]|=Mask(1)<<v;adj[v]|=Mask(1)<<i;}row2(i+1,frontier+k);for(int v=frontier;v<frontier+k;v++){adj[i]^=Mask(1)<<v;adj[v]^=Mask(1)<<i;}return;}self(self,j+1,k);if(k){int v=a[j];adj[i]|=Mask(1)<<v;adj[v]|=Mask(1)<<i;self(self,j+1,k-1);adj[i]^=Mask(1)<<v;adj[v]^=Mask(1)<<i;}};go(go,0,need);}
 void run2(){row2(0,1);cerr<<"N="<<N<<" raw="<<raw<<" types="<<types<<" 3conn="<<conn<<"\n";}
};
int main(int argc,char**argv){if(argc<3)return 2;if(string(argv[1])=="generate"){map<array<int,14>,Sig> all;for(int n=4;n<=atoi(argv[2]);n+=2){PortSearch s(n,all);s.run2();}return 0;}if(string(argv[1])!="signatures"||argc<4)return 2;int lo=atoi(argv[2]),hi=atoi(argv[3]);int id=0,N;while(cin>>N){vector<Edge> e(3*N/2);for(auto&[a,b]:e)cin>>a>>b;int z=id++;if(z<lo||z>=hi)continue;vector<Mask> adj(N);for(auto[a,b]:e){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}map<array<int,14>,int> counts;for(int v=0;v<N;v++){array<int,3> ports{};int j=0;for(Mask m=adj[v];m;m&=m-1)ports[j++]=first(m);auto s=canonical(signature(N,e,v,ports));counts[s]++;}cout<<z<<" "<<N;for(auto&[s,c]:counts){cout<<" ";for(int x:s)cout<<x;cout<<":"<<c;}cout<<"\n";}}
