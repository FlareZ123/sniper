#include <bits/stdc++.h>
using namespace std;
using R=vector<vector<int>>; using U=uint32_t;using B=uint64_t;
// Canonical rooted rotation code. Try every directed root and both orientations.
string rooted(const R& r,int a,int b,int s){int n=r.size();vector<int> idx(n,-1),par(n,-1),q{a};idx[a]=0;par[a]=b;string c;for(int z=0;z<n;z++){int u=q[z],d=r[u].size(),k=find(r[u].begin(),r[u].end(),par[u])-r[u].begin();assert(k<d);c+=char(d);for(int i=0;i<d;i++){int v=r[u][(k+s*i+d)%d];if(idx[v]<0){idx[v]=q.size();q.push_back(v);par[v]=u;}c+=char(idx[v]);}}return c;}
string canon(const R& r){string best;for(int a=0;a<(int)r.size();a++)for(int b:r[a])for(int s:{1,-1}){auto c=rooted(r,a,b,s);if(best.empty()||c<best)best=c;}return best;}
R fromcanon(const string& c){R r;for(size_t i=0;i<c.size();){int d=(unsigned char)c[i++];r.emplace_back();while(d--)r.back().push_back((unsigned char)c[i++]);}return r;}
int index(const vector<int>& r,int v){auto it=find(r.begin(),r.end(),v);assert(it!=r.end());return it-r.begin();}
// All splits at unordered pairs of distinct neighbors; both split vertices share
// the two endpoints. Insert n after v at a and before v at b.
R split(const R& r,int v,int i,int j){int n=r.size(),d=r[v].size();assert(i<j);int a=r[v][i],b=r[v][j];R t=r;t.push_back({});t[v].clear();for(int k=i;k<=j;k++)t[v].push_back(r[v][k]);t[v].push_back(n);for(int k=j;k<=d+i;k++)t[n].push_back(r[v][k%d]);t[n].push_back(v);for(int k=j+1;k<d+i;k++){int u=r[v][k%d];t[u][index(t[u],v)]=n;}
int ia=index(t[a],v),ib=index(t[b],v);t[a].insert(t[a].begin()+ia+1,n);t[b].insert(t[b].begin()+ib,n);return t;}
// Return cycles of predecessor rotation. Each directed edge belongs to one.
vector<vector<pair<int,int>>> faces(const R& r){int n=r.size();vector<vector<bool>> used(n);for(int i=0;i<n;i++)used[i].resize(r[i].size());vector<vector<pair<int,int>>> f;for(int u=0;u<n;u++)for(int j=0;j<(int)r[u].size();j++)if(!used[u][j]){vector<pair<int,int>> q;int v=u,k=j;do{assert(!used[v][k]);used[v][k]=1;int w=r[v][k];q.push_back({v,w});k=(index(r[w],v)+r[w].size()-1)%r[w].size();v=w;}while(v!=u||k!=j);f.push_back(q);}return f;}
R dual(const R& r){auto f=faces(r);assert(f.size()==2*r.size()-4);map<pair<int,int>,int> ids;for(int i=0;i<(int)f.size();i++){assert(f[i].size()==3);for(auto p:f[i])ids[p]=i;}R t(f.size());for(int i=0;i<(int)f.size();i++)for(auto [u,v]:f[i])t[i].push_back(ids.at({v,u}));assert(faces(t).size()==r.size());return t;}
using K=uint64_t;
struct Hash {size_t operator()(const pair<K,B>&p)const {K z=p.first*0x9e3779b97f4a7c15ull+p.second;z=(z^(z>>30))*0xbf58476d1ce4e5b9ull;z=(z^(z>>27))*0x94d049bb133111ebull;return z^(z>>31);}};
struct GGraph {
 int n,D,F;K mirror=0;R r;vector<int> off,deg,src,dst,opp,rad;vector<K> w;
 struct Local {vector<vector<int>> p,prev;vector<vector<int>> group;vector<vector<vector<int>>> members;int rev;};
 vector<Local> loc;vector<pair<int,int>> edges;
 GGraph(R R0):r(move(R0)){n=r.size();D=0;K total=1;for(int u=0;u<n;u++){off.push_back(D);int d=r[u].size();deg.push_back(d);D+=d;Local L;vector<int> p(d);iota(p.begin(),p.end(),0);do{if(p[0])break;L.p.push_back(p);vector<int> pr(d);for(int i=0;i<d;i++)pr[p[i]]=p[(i+d-1)%d];L.prev.push_back(pr);if(p[1]==d-1&&is_sorted(p.begin()+1,p.end(),greater<int>()))L.rev=L.p.size()-1;}while(next_permutation(p.begin()+1,p.end()));int a=L.p.size();w.push_back(total);rad.push_back(a);assert(total<=numeric_limits<K>::max()/a);total*=a;mirror+=w.back()*L.rev;
 L.group.resize(d,vector<int>(a));L.members.resize(d);for(int k=0;k<d;k++){map<vector<int>,int> ids;for(int i=0;i<a;i++){auto q=L.p[i];q.erase(find(q.begin(),q.end(),k));rotate(q.begin(),min_element(q.begin(),q.end()),q.end());auto [it,neww]=ids.emplace(q,ids.size());if(neww)L.members[k].emplace_back();int g=it->second;L.group[k][i]=g;L.members[k][g].push_back(i);}}loc.push_back(move(L));}
 assert(D<=64);F=2-n+D/2;src.resize(D);dst.resize(D);opp.resize(D);for(int u=0;u<n;u++)for(int i=0;i<deg[u];i++){int a=off[u]+i,v=r[u][i],b=off[v]+index(r[v],u);src[a]=u;dst[a]=v;opp[a]=b;if(u<v)edges.push_back({a,b});}assert(trace(0).f==F&&trace(mirror).f==F);}
 int rank(K m,int u)const{return (m/w[u])%rad[u];}
 K replace(K m,int u,int k)const{return m-rank(m,u)*w[u]+k*w[u];}
 struct Face{int f=0;B ids=0;array<int,64> id;};
 Face trace(K m,int a=-1,int b=-1)const{Face f;f.id.fill(-1);array<int,64> nxt;for(int d=0;d<D;d++)if(d!=a&&d!=b){int v=dst[d],k=rank(m,v),z=opp[d]-off[v];auto&pr=loc[v].prev[k];int c=off[v]+pr[z];if(c==a||c==b)c=off[v]+pr[pr[z]];assert(c!=a&&c!=b);nxt[d]=c;}B used=0;if(a>=0)used=(1ull<<a)|(1ull<<b);for(int d=0;d<D;d++)if(!(used>>d&1)){f.f++;f.ids|=1ull<<d;int p=d;do{assert(!(used>>p&1));used|=1ull<<p;f.id[p]=d;p=nxt[p];}while(p!=d);}return f;}
 B reduced(B ex,const Face&old,const Face&f,int a,int b)const{B x=1ull<<old.id[a],y=1ull<<old.id[b];if(x==y){assert(!ex);ex=x;}if(x!=y&&(ex&(x|y)))ex|=x|y;B ans=0;for(int d=0;d<D;d++)if(d!=a&&d!=b&&(ex>>old.id[d]&1))ans|=1ull<<f.id[d];assert(__builtin_popcountll(ans)<=2);assert((ans?1:0)+(F-1-f.f)/2==1);return ans;}
 vector<B> exceptions(const Face&f)const{if(f.f==F-2)return {0};assert(f.f==F);vector<B>q;for(int i=0;i<D;i++)if(f.ids>>i&1){q.push_back(1ull<<i);for(int j=i+1;j<D;j++)if(f.ids>>j&1)q.push_back((1ull<<i)|(1ull<<j));}return q;}
 vector<K> relaxed(int& tested,int& maxrev)const{unordered_map<K,int> fc;fc[0]=F;vector<K> q{0};unordered_set<K>seen{0};maxrev=0;for(size_t i=0;i<q.size();i++){K s=q[i];int nr=0;for(int u=0;u<n;u++)nr+=rank(s,u)==loc[u].rev;maxrev=max(maxrev,nr);for(auto[a,b]:edges){int u=src[a],v=src[b],ku=a-off[u],kv=b-off[v];auto&L=loc[u];auto&M=loc[v];int gu=L.group[ku][rank(s,u)],gv=M.group[kv][rank(s,v)];for(int x:L.members[ku][gu])for(int y:M.members[kv][gv]){K m=replace(replace(s,u,x),v,y);if(seen.count(m))continue;auto[it,fresh]=fc.try_emplace(m,-1);if(fresh)it->second=trace(m).f;if(it->second>=F-2){seen.insert(m);q.push_back(m);}}}}tested=fc.size();sort(q.begin(),q.end());return q;}
 int priority(K m)const{int p=0;for(int v=0;v<n;v++){auto&L=loc[v];int i=rank(m,v);if(i==L.rev)p+=2*deg[v];else{auto&x=L.prev[i];auto&y=L.prev[L.rev];for(int j=0;j<deg[v];j++)if(x[j]==y[j])p++;}}return p;}
 struct Rec{K m;B ex;int pred,e;};
 vector<Rec> certificate;
 int solve(int& num,int& cnt,int& plen){unordered_map<K,int> fc;unordered_map<K,Face> good;vector<Rec> S;unordered_map<pair<K,B>,int,Hash> seen;vector<unordered_set<pair<K,B>,Hash>> processed(edges.size());priority_queue<pair<int,int>> todo;Face f0=trace(0);good[0]=f0;fc[0]=F;
 auto add=[&](K m,B ex,int p,int e){auto [it,neww]=seen.emplace(make_pair(m,ex),S.size());if(neww){S.push_back({m,ex,p,e});todo.push({priority(m),-int(S.size()-1)});}return neww;};
 for(int d=0;d<D;d++)if(f0.ids>>d&1)add(0,1ull<<d,-1,-1);
 int goal=-1;while(!todo.empty()){int i=-todo.top().second;todo.pop();Rec s=S[i];if(s.m==mirror){goal=i;break;}auto old=good.at(s.m);for(int e=0;e<(int)edges.size();e++){auto[a,b]=edges[e];int u=src[a],v=src[b],ku=a-off[u],kv=b-off[v];auto&L=loc[u];auto&M=loc[v];int gu=L.group[ku][rank(s.m,u)],gv=M.group[kv][rank(s.m,v)];K sig=replace(replace(s.m,u,gu),v,gv);Face red=trace(s.m,a,b);B ex= reduced(s.ex,old,red,a,b);if(!processed[e].insert({sig,ex}).second)continue;
 for(int x:L.members[ku][gu])for(int y:M.members[kv][gv]){K m=replace(replace(s.m,u,x),v,y);auto[it,fresh]=fc.try_emplace(m,-1);if(fresh){auto f=trace(m);it->second=f.f;if(f.f>=F-2)good.emplace(m,f);}if(it->second<F-2)continue;const Face&f=good.at(m);for(B xx:exceptions(f))if(reduced(xx,f,red,a,b)==ex)add(m,xx,i,e);}
 }
 if(S.size()>1000000){num=good.size();cnt=S.size();plen=-1;return -1;}
 }
 num=good.size();cnt=S.size();plen=0;if(goal<0)return 0;vector<int>path;for(int i=goal;i>=0;i=S[i].pred)path.push_back(i);reverse(path.begin(),path.end());plen=path.size()-1;for(int i:path)certificate.push_back(S[i]);return 1;}
};
void printR(const R&r){cout<<"[";for(int u=0;u<(int)r.size();u++){if(u)cout<<",";cout<<"[";for(int j=0;j<(int)r[u].size();j++){if(j)cout<<",";cout<<r[u][j];}cout<<"]";}cout<<"]";}
int main(int argc,char**argv){
 bool cubic=argc>1&&string(argv[1])=="cubic";int maxn=argc>2?atoi(argv[2]):9;assert(4<=maxn&&maxn<=9);
 R tet={{1,2,3},{0,3,2},{0,1,3},{0,2,1}};set<string> level{canon(tet)};
 for(int n=4;n<=maxn;n++){
  int yes=0,no=0,unknown=0,maxp=0,i=0;
  for(auto&c:level){R primal=fromcanon(c),r=cubic?dual(primal):primal;GGraph g(r);int ng,ns,pl;int z=g.solve(ng,ns,pl);maxp=max(maxp,pl);
   cout<<"{\"level\":"<<n<<",\"index\":"<<i++<<",\"primal\":";printR(primal);cout<<",\"rotation\":";printR(r);cout<<",\"outcome\":"<<z;
   if(z==1){yes++;cout<<",\"path\":[";bool first=true;for(auto s:g.certificate){if(!first)cout<<",";first=false;int a=-1,b=-1;if(s.e>=0){auto [x,y]=g.edges[s.e];a=g.src[x];b=g.src[y];}cout<<"["<<s.m<<","<<s.ex<<","<<a<<","<<b<<"]";}cout<<"]";}
   else if(z==0){no++;int tested,mx;auto q=g.relaxed(tested,mx);assert(!binary_search(q.begin(),q.end(),g.mirror));cout<<",\"closed\":[";for(size_t j=0;j<q.size();j++){if(j)cout<<",";cout<<q[j];}cout<<"]";cerr<<"barrier "<<n<<" "<<i-1<<" reachable="<<q.size()<<" tested="<<tested<<" max_reversed="<<mx<<"\n";}
   else unknown++;
   cout<<"}\n";
  }
  cerr<<"level="<<n<<" vertices="<<(cubic?2*n-4:n)<<" total="<<level.size()<<" yes="<<yes<<" no="<<no<<" unknown="<<unknown<<" max_path="<<maxp<<"\n";assert(!unknown);
  if(n==maxn)break;set<string> next;
  for(auto&c:level){auto r=fromcanon(c);for(int v=0;v<n;v++)for(int i=0;i<(int)r[v].size();i++)for(int j=i+1;j<(int)r[v].size();j++){auto t=split(r,v,i,j);assert(faces(t).size()==2*t.size()-4);next.insert(canon(t));}}level=move(next);
 }
}
